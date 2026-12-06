import 'package:flutter/gestures.dart';
import 'auth_design.dart';
import 'package:happyn/core/navigation/app_page_route.dart';
import 'package:flutter/material.dart';
import 'package:happyn/features/settings/legal_page_screen.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:happyn/core/utils/age.dart';
import 'package:happyn/core/utils/support.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'package:happyn/features/auth/auth_routing.dart';

/// Le formulaire e-mail, connexion ou inscription. On y arrive depuis le
/// choix de la porte d'entrée (`AuthChoiceScreen`), qui garde Apple et Google.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.initialSignUp = false});

  final bool initialSignUp;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late bool _isLogin = !widget.initialSignUp;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  DateTime? _dob; // date de naissance (signup)
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  String _formatDob(DateTime d) =>
      MaterialLocalizations.of(context).formatMediumDate(d);

  Future<void> _pickDob() async {
    final now = DateTime.now();
    // Par défaut on ouvre sur ~18 ans en arrière (cas le plus courant).
    final initial = _dob ?? DateTime(now.year - 18, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      helpText: AppLocalizations.of(context).selectDateOfBirth,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            surface: AppColors.sheet,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _dob = picked);
  }

  Future<void> _authenticate() async {
    final l = AppLocalizations.of(context);
    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (email.isEmpty || password.isEmpty) {
        showAppSnack(context, l.errFillAllFields);
        return;
      }
      if (!_isLogin && _nameController.text.trim().isEmpty) {
        showAppSnack(context, l.errEnterName);
        return;
      }
      if (!_isLogin) {
        if (_dob == null) {
          showAppSnack(context, l.errEnterDob);
          return;
        }
        if ((ageFromDob(_dob) ?? 0) < kMinAccountAge) {
          showAppSnack(context, l.errMinAccountAge(kMinAccountAge));
          return;
        }
      }

      setState(() => _isLoading = true);

      if (_isLogin) {
        await Supabase.instance.client.auth.signInWithPassword(
          email: email,
          password: password,
        );

        if (mounted) await routeAfterAuth(context);
      } else {
        final res = await Supabase.instance.client.auth.signUp(
          email: email,
          password: password,
          data: {
            'full_name': _nameController.text.trim(),
            'date_of_birth': _dob!
                .toIso8601String()
                .split('T')
                .first, // YYYY-MM-DD
          },
        );

        // Si une session est créée direct (confirmation email désactivée),
        // on enchaîne sur l'onboarding. Sinon, message « check email ».
        if (res.session != null) {
          if (mounted) await routeAfterAuth(context);
          return;
        }

        /* final user = response.user;

        if (user != null) {
          await Supabase.instance.client.from('profiles').insert({
            'id': user.id,
            'email': email,
            'full_name': _nameController.text.trim(),
            'created_at': DateTime.now().toIso8601String(),
          });
        } */

        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l.accountCreatedCheckEmail)));
        }
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Envoie le courriel de reinitialisation.
  ///
  /// Le message de confirmation est volontairement le meme que l'adresse ait
  /// un compte ou non : repondre « aucun compte avec cette adresse »
  /// permettrait a n'importe qui de savoir qui est inscrit sur HAPPYN.
  Future<void> _sendPasswordReset(AppLocalizations l) async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      showAppSnack(context, l.resetNeedEmail);
      return;
    }
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        email,
        // Ou l'utilisateur atterrit en cliquant le lien. Cette URL doit etre
        // declaree dans Supabase (Authentication > URL Configuration) : sinon
        // la redirection est refusee — ce qui empeche qu'on fasse pointer le
        // lien vers un site tiers pour recuperer la session.
        redirectTo: kPasswordResetUrl,
      );
    } on AuthException catch (e) {
      debugPrint('resetPasswordForEmail: $e');
      // Un 5xx n'est pas une reponse sur le compte, c'est une panne chez nous
      // (courriel sortant mal configure, service indisponible). Le dire ne
      // revele rien : l'adresse n'a meme pas ete regardee.
      //
      // En dessous, on garde le message neutre. Un 4xx distingue les comptes
      // existants des autres, et l'annoncer transformerait ce bouton en
      // detecteur d'adresses inscrites.
      final code = e.statusCode?.toString() ?? '';
      if (code.isEmpty || code.startsWith('5')) {
        if (mounted) showAppSnack(context, l.resetFailed);
        return;
      }
    } catch (e) {
      // Panne reseau, delai depasse : rien n'est parti, et le dire n'apprend
      // rien sur le compte non plus.
      debugPrint('resetPasswordForEmail: $e');
      if (mounted) showAppSnack(context, l.resetFailed);
      return;
    }
    // Message volontairement neutre (« si cette adresse a un compte… ») : il
    // ne dit pas si le compte existe, sinon n'importe qui saurait quelles
    // adresses sont inscrites en les essayant une par une.
    if (mounted) showAppSnack(context, l.resetSent);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget field(String label, Widget input) => Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [AppLabel(label), input],
      ),
    );
    InputDecoration decoration(String hint) => appInputDecoration(
      hint,
      radius: 12,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          child: Center(
            child: SizedBox(
              width: 412,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                  const SizedBox(height: 14),
                  const Center(child: HappynWordmark()),
                  const SizedBox(height: 28),
                  Center(
                    child: Text(
                      _isLogin ? l.authLoginTitle : l.authSignUpTitle,
                      textAlign: TextAlign.center,
                      style: AppText.display.copyWith(
                        fontSize: 28,
                        color: AppColors.textHigh,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  if (!_isLogin) ...[
                    field(
                      l.fullName,
                      TextField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        autofillHints: const [AutofillHints.name],
                        textInputAction: TextInputAction.next,
                        decoration: decoration(l.fullName),
                      ),
                    ),
                    field(
                      l.dateOfBirth,
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          backgroundColor: AppColors.textHigh.withValues(
                            alpha: .055,
                          ),
                          foregroundColor: AppColors.textHigh,
                          side: BorderSide(
                            color: AppColors.textHigh.withValues(alpha: .15),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _pickDob,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _dob == null
                                    ? l.dateOfBirth
                                    : _formatDob(_dob!),
                                style: AppText.bodySm.copyWith(
                                  color: _dob == null
                                      ? AppColors.textMed
                                      : AppColors.textHigh,
                                ),
                              ),
                            ),
                            const Icon(Icons.calendar_today_outlined, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                  field(
                    l.emailAddress,
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      autofillHints: const [AutofillHints.email],
                      textInputAction: TextInputAction.next,
                      decoration: decoration(l.emailAddress),
                    ),
                  ),
                  field(
                    l.password,
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      autocorrect: false,
                      enableSuggestions: false,
                      autofillHints: [
                        _isLogin
                            ? AutofillHints.password
                            : AutofillHints.newPassword,
                      ],
                      onSubmitted: (_) {
                        if (!_isLoading) _authenticate();
                      },
                      decoration: decoration(l.password).copyWith(
                        suffixIcon: IconButton(
                          tooltip: _obscurePassword
                              ? l.authShowPassword
                              : l.authHidePassword,
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.textMed,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_isLogin)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => _sendPasswordReset(l),
                        child: Text(l.forgotPassword),
                      ),
                    ),
                  const SizedBox(height: 10),
                  AuthPrimaryButton(
                    label: _isLogin ? l.logIn : l.createAccount,
                    busy: _isLoading,
                    onPressed: _authenticate,
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: _isLoading
                          ? null
                          : () => setState(() => _isLogin = !_isLogin),
                      child: Text.rich(
                        TextSpan(
                          style: AppText.bodySm.copyWith(
                            color: AppColors.textMed,
                          ),
                          children: [
                            TextSpan(
                              text: _isLogin
                                  ? l.authNoAccount
                                  : l.authHaveAccount,
                            ),
                            const TextSpan(text: ' '),
                            TextSpan(
                              text: _isLogin ? l.createAccount : l.logIn,
                              style: const TextStyle(
                                color: AppColors.lavenderLight,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  if (!_isLogin) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: Text.rich(
                        TextSpan(
                          style: AppText.small.copyWith(
                            color: AppColors.textMed,
                          ),
                          children: [
                            TextSpan(text: l.bySigningUpAgree),
                            _legalLink(l.termsWord, 'terms'),
                            TextSpan(text: l.andConnector),
                            _legalLink(l.privacyWord, 'privacy'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// On accepte ces documents en s'inscrivant : il faut pouvoir les lire.
  TextSpan _legalLink(String text, String docId) => TextSpan(
    text: text,
    style: const TextStyle(color: AppColors.lavender),
    recognizer: TapGestureRecognizer()
      ..onTap = () => Navigator.of(
        context,
      ).push(AppPageRoute(builder: (_) => LegalPageScreen(docId: docId))),
  );
}
