import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:happyn/core/providers/locale_provider.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'auth_design.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});
  static const logoImage = AssetImage('assets/images/logo_h.png');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: bounds.maxHeight),
                child: Center(
                  child: SizedBox(
                    width: 460,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                      child: Column(
                        children: [
                          const Align(
                            alignment: Alignment.centerRight,
                            child: _LanguageSwitch(),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: (bounds.maxHeight * .48).clamp(
                              240.0,
                              400.0,
                            ),
                            child: const EventCollage(),
                          ),
                          const SizedBox(height: 20),
                          const HappynWordmark(),
                          const SizedBox(height: 20),
                          Text(
                            l.welcomeLine1,
                            textAlign: TextAlign.center,
                            style: AppText.h1.copyWith(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            l.welcomeLine2,
                            textAlign: TextAlign.center,
                            style: AppText.h1.copyWith(
                              fontSize: 26,
                              color: AppColors.lavenderLight,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 28),
                          AuthPrimaryButton(
                            label: l.getStarted,
                            onPressed: () =>
                                Navigator.of(context).pushNamed('/onboarding'),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () =>
                                Navigator.of(context).pushNamed('/login'),
                            child: Text(
                              l.welcomeHaveAccount,
                              textAlign: TextAlign.center,
                              style: AppText.bodySm.copyWith(
                                color: AppColors.lavenderLight,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// FR · EN, avant même d'avoir un compte.
///
/// L'app suit la langue du téléphone ; mais au Canada bilingue, un téléphone
/// réglé en anglais n'en dit rien sur la langue préférée de la personne. Le
/// choix fait ici est retenu et vaut pour toute l'app — les Réglages
/// proposent le même.
class _LanguageSwitch extends ConsumerWidget {
  const _LanguageSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final current = Localizations.localeOf(context).languageCode;

    Widget option(String code) {
      final selected = current == code;
      return GestureDetector(
        onTap: selected
            ? null
            : () => ref.read(localeProvider.notifier).setLocale(Locale(code)),
        behavior: HitTestBehavior.opaque,
        child: Container(
          // Une cible d'à peine 28 points ratait un toucher sur deux, vérifié
          // au simulateur : on vise les 44 points recommandés.
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: selected ? Colors.white.withValues(alpha: 0.14) : null,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            code.toUpperCase(),
            style: AppText.smallBold.copyWith(
              color: selected ? Colors.white : AppColors.textLow,
            ),
          ),
        ),
      );
    }

    return Semantics(
      label: l.language,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.fromLTRB(10, 3, 3, 3),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language, size: 16, color: AppColors.textMed),
            const SizedBox(width: 6),
            option('fr'),
            option('en'),
          ],
        ),
      ),
    );
  }
}
