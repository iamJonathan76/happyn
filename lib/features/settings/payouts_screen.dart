import 'package:flutter/material.dart';
import 'package:happyn/core/payments/pricing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:happyn/core/providers/payout_provider.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/utils/dates.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:happyn/l10n/app_localizations.dart';

/// « Recevoir mes paiements » — l'écran d'argent de l'organisateur.
///
/// Il répond à deux questions, et à rien d'autre :
///   1. Suis-je en mesure de recevoir mon argent ?
///   2. Combien, pour quel événement, et quand ?
///
/// La deuxième était la plus grosse absence du projet : un organisateur pouvait
/// vendre trente billets sans jamais voir ce que ça lui rapportait. Le détail
/// (brut, frais, commission) est affiché sans arrondi complaisant — annoncer un
/// net plus élevé que le virement réel serait pire que ne rien annoncer.
///
/// Le formulaire Stripe s'ouvre dans le navigateur et pas dans une WebView : il
/// demande des pièces d'identité et parfois une authentification bancaire, et
/// Stripe ne garantit ce parcours que dans un vrai navigateur. Au retour, l'app
/// rafraîchit l'état — d'où l'observateur de cycle de vie.
class PayoutsScreen extends ConsumerStatefulWidget {
  const PayoutsScreen({super.key});

  @override
  ConsumerState<PayoutsScreen> createState() => _PayoutsScreenState();
}

class _PayoutsScreenState extends ConsumerState<PayoutsScreen>
    with WidgetsBindingObserver {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Retour du navigateur : l'inscription a peut-être abouti entre-temps.
    // Sans ça, l'écran continuerait d'afficher « à terminer » sur un compte
    // désormais actif, et la personne relancerait le formulaire pour rien.
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(payoutAccountProvider);
      ref.invalidate(myPayoutsProvider);
    }
  }

  Future<void> _openLink({required bool dashboard}) async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    final link = await requestConnectLink(dashboard: dashboard);
    if (!mounted) return;
    setState(() => _busy = false);

    if (!link.ok) {
      showAppSnack(
        context,
        _linkError(l, link.error),
        background: AppColors.error,
      );
      return;
    }
    final uri = Uri.tryParse(link.url!);
    if (uri == null) {
      showAppSnack(context, l.payoutLinkFailed, background: AppColors.error);
      return;
    }
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      showAppSnack(context, l.payoutLinkFailed, background: AppColors.error);
    }
  }

  String _linkError(AppLocalizations l, String? code) => switch (code) {
    'suspended' => l.payoutAccountSuspended,
    'no_account' => l.payoutNoAccountYet,
    _ => l.payoutLinkFailed,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final account = ref.watch(payoutAccountProvider);
    final payouts = ref.watch(myPayoutsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 18,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: Text(
          l.payoutsTitle,
          style: AppText.h2.copyWith(color: Colors.white),
        ),
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        backgroundColor: AppColors.card,
        onRefresh: () async {
          ref.invalidate(payoutAccountProvider);
          ref.invalidate(myPayoutsProvider);
          // On attend vraiment le rechargement : sans ça l'indicateur
          // disparaîtrait aussitôt et le geste donnerait l'impression de
          // n'avoir rien fait. Les erreurs sont avalées ici parce que les
          // cartes les affichent déjà — les relancer ferait remonter une
          // exception non gérée depuis le RefreshIndicator.
          try {
            await Future.wait([
              ref.read(payoutAccountProvider.future),
              ref.read(myPayoutsProvider.future),
            ]);
          } catch (_) {}
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            ((MediaQuery.sizeOf(context).width - 640) / 2).clamp(
              20.0,
              double.infinity,
            ),
            8,
            ((MediaQuery.sizeOf(context).width - 640) / 2).clamp(
              20.0,
              double.infinity,
            ),
            40,
          ),
          children: [
            account.when(
              loading: () => const _LoadingCard(),
              error: (_, _) => _MessageCard(
                icon: Icons.cloud_off,
                color: AppColors.textLow,
                title: l.payoutStatusUnknown,
                body: l.payoutStatusUnknownBody,
              ),
              data: (a) => _statusCard(l, a),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _settingsRow(
                    Icons.info_outline,
                    l.financeHow,
                    () => _showHow(l),
                  ),
                  Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: AppColors.border,
                  ),
                  _settingsRow(
                    Icons.receipt_long_outlined,
                    l.financeHistory,
                    () => _showHistory(l),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(l.financePayouts, style: AppText.h2),
            const SizedBox(height: 10),
            payouts.when(
              loading: () => const _LoadingCard(),
              error: (_, _) => _MessageCard(
                icon: Icons.cloud_off,
                color: AppColors.textLow,
                title: l.payoutStatusUnknown,
                body: l.payoutStatusUnknownBody,
              ),
              data: (lines) =>
                  !lines.any(
                    (p) =>
                        p.netCents > 0 &&
                        !p.isPaid &&
                        p.status != 'cancelled' &&
                        p.status != 'skipped',
                  )
                  ? _MessageCard(
                      icon: Icons.receipt_long_outlined,
                      color: AppColors.textLow,
                      title: lines.isEmpty
                          ? l.financeEmpty
                          : l.financeNoUpcoming,
                      body: lines.isEmpty
                          ? l.financeEmptyBody
                          : l.financeNoUpcomingBody,
                      centered: true,
                    )
                  : Column(
                      children: [
                        for (final line in lines.where(
                          (p) =>
                              p.netCents > 0 &&
                              !p.isPaid &&
                              p.status != 'cancelled' &&
                              p.status != 'skipped',
                        ))
                          _payoutCard(l, line),
                      ],
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  color: AppColors.lavenderLight,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.financeFreeNote,
                    style: AppText.bodySm.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingsRow(
    IconData icon,
    String label,
    VoidCallback onTap,
  ) => Material(
    color: Colors.transparent,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Icon(icon, color: AppColors.lavenderLight),
      title: Text(label, style: AppText.h5),
      trailing: const Icon(Icons.chevron_right, color: AppColors.lavenderLight),
      onTap: onTap,
    ),
  );

  void _showHow(AppLocalizations l) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.sheet,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.financeHow, style: AppText.h2),
            const SizedBox(height: 16),
            Text(
              l.payoutReadyBody,
              style: AppText.body.copyWith(
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l.financeFreeNote,
              style: AppText.bodySm.copyWith(color: AppColors.lavenderLight),
            ),
          ],
        ),
      ),
    ),
  );

  void _showHistory(AppLocalizations l) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.background,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * .75,
        child: Consumer(
          builder: (context, ref, _) => ref
              .watch(myPayoutsProvider)
              .when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l.payoutStatusUnknownBody),
                ),
                data: (lines) {
                  final history = lines
                      .where(
                        (p) =>
                            p.isPaid ||
                            p.hasFailed ||
                            p.status == 'cancelled' ||
                            p.status == 'skipped',
                      )
                      .toList();
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                    children: [
                      Text(l.financeHistory, style: AppText.h2),
                      const SizedBox(height: 20),
                      if (history.isEmpty)
                        _MessageCard(
                          icon: Icons.receipt_long_outlined,
                          color: AppColors.lavenderLight,
                          title: l.financeNoHistory,
                          body: l.financeHistoryEmptyBody,
                          centered: true,
                        ),
                      for (final p in history) _payoutCard(l, p),
                    ],
                  );
                },
              ),
        ),
      ),
    ),
  );

  // ── L'état du compte ───────────────────────────────────────────────────────

  Widget _statusCard(AppLocalizations l, PayoutAccount a) {
    if (a.isReady) {
      return Column(
        children: [
          _MessageCard(
            icon: Icons.verified_outlined,
            color: AppColors.green,
            title: l.financeVerified,
            body: l.financeReady,
          ),
          const SizedBox(height: 12),
          _action(
            l.payoutManageAccount,
            filled: true,
            onTap: () => _openLink(dashboard: true),
          ),
        ],
      );
    }

    // Formulaire envoyé, Stripe vérifie. Aucun bouton : il n'y a rien à faire,
    // et en proposer un ferait recommencer une démarche déjà terminée.
    if (a.isPending) {
      return _MessageCard(
        icon: Icons.hourglass_bottom,
        color: AppColors.amber,
        title: l.payoutPending,
        body: l.payoutPendingBody,
      );
    }

    final (icon, color, title, body, cta) = a.blocked
        ? (
            Icons.error_outline,
            AppColors.error,
            l.payoutBlocked,
            l.payoutBlockedBody,
            l.payoutFixAccount,
          )
        : a.isIncomplete
        ? (
            Icons.pending_actions,
            AppColors.warning,
            l.payoutIncomplete,
            l.payoutIncompleteBody,
            l.payoutResume,
          )
        : (
            Icons.account_balance_outlined,
            AppColors.lavender,
            l.payoutNotStarted,
            l.payoutNotStartedBody,
            l.payoutStart,
          );

    return Column(
      children: [
        _MessageCard(icon: icon, color: color, title: title, body: body),
        const SizedBox(height: 12),
        _action(cta, filled: true, onTap: () => _openLink(dashboard: false)),
      ],
    );
  }

  Widget _action(
    String label, {
    required bool filled,
    required VoidCallback onTap,
  }) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      onPressed: _busy ? null : onTap,
      style: FilledButton.styleFrom(
        backgroundColor: filled ? AppColors.action : AppColors.cardDark,
        foregroundColor: AppColors.textHigh,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: _busy
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.textHigh,
              ),
            )
          : Row(
              children: [
                const Icon(Icons.account_balance_outlined, size: 22),
                const SizedBox(width: 12),
                Expanded(child: Text(label, style: AppText.h5)),
                const SizedBox(width: 8),
                const Icon(Icons.north_east, size: 20),
              ],
            ),
    ),
  );

  // ── Une ligne de versement ────────────────────────────────────────────────

  Widget _payoutCard(AppLocalizations l, PayoutLine p) {
    final (statusLabel, statusColor) = switch (p.status) {
      'paid' => (l.payoutStatusPaid, AppColors.green),
      'failed' => (l.payoutStatusFailed, AppColors.error),
      'skipped' => (l.payoutStatusNothing, AppColors.textLow),
      // Annule : jamais verse. Ne pas dire « a venir » d'un argent qui ne
      // viendra pas.
      'cancelled' => (l.payoutStatusCancelled, AppColors.textLow),
      _ => (l.payoutStatusScheduled, AppColors.amber),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  p.eventTitle.isEmpty ? l.payoutUntitledEvent : p.eventTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.h5.copyWith(color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusLabel,
                  style: AppText.microBold.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Le net en gros, le détail en dessous : c'est le chiffre qui arrive
          // sur le compte bancaire, et c'est celui qu'on vient chercher.
          Text(
            _money(p.netCents),
            style: AppText.display.copyWith(fontSize: 26, color: Colors.white),
          ),
          Text(
            l.payoutNetLabel,
            style: AppText.small.copyWith(color: AppColors.textLow),
          ),

          const SizedBox(height: 14),
          _line(l.payoutGross, _money(p.grossCents)),
          if (p.withheldCents > 0)
            _line(l.payoutRefunded, '− ${_money(p.withheldCents)}'),
          if (p.stripeFeeCents > 0)
            _line(l.payoutProcessingFees, '− ${_money(p.stripeFeeCents)}'),
          _line(l.payoutCommission, '− ${_money(p.platformFeeCents)}'),

          const SizedBox(height: 10),
          Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 10),
          Text(
            _timing(context, l, p),
            style: AppText.small.copyWith(color: AppColors.textLow),
          ),
        ],
      ),
    );
  }

  Widget _line(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppText.bodySm.copyWith(color: AppColors.textSecondary),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: AppText.bodySm.copyWith(color: AppColors.textSecondary),
        ),
      ],
    ),
  );

  /// Quand l'argent arrive — ou est arrivé. Une date manquante vaut mieux qu'une
  /// date inventée : on dit alors simplement « après l'événement ».
  String _timing(BuildContext context, AppLocalizations l, PayoutLine p) {
    if (p.isPaid && p.paidAt != null) {
      return l.payoutPaidOn(_day(context, p.paidAt!));
    }
    if (p.hasFailed) return l.payoutFailedBody;
    if (p.status == 'skipped') return l.payoutNothingBody;
    // Rembourse en entier ou non : c'est ce qui dit s'il reste quelque chose
    // a faire. Des remboursements en attente sur un evenement annule, c'est de
    // l'argent d'acheteurs que personne n'a rendu.
    if (p.status == 'cancelled') {
      return p.withheldCents >= p.grossCents
          ? l.payoutCancelledRefunded
          : l.payoutCancelledRefundsPending;
    }
    if (p.eligibleAt == null) return l.payoutAfterEvent;
    return l.payoutScheduledFor(_day(context, p.eligibleAt!));
  }

  /// `AppDates` prend une chaîne ISO, alors qu'on manipule des `DateTime` pour
  /// comparer les dates. L'aller-retour est volontaire : mieux vaut une
  /// conversion de plus qu'un deuxième format de date dans l'app, qui finirait
  /// par afficher « Jan 5 » à côté de « 5 janv. ».
  String _day(BuildContext context, DateTime d) =>
      AppDates.dayMonthYear(context, d.toIso8601String());

  /// Les cents viennent de Stripe ; la division n'a lieu qu'ici.
  String _money(int cents) =>
      Pricing.money(cents / 100, Localizations.localeOf(context).languageCode);
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) => Container(
    height: 120,
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
    ),
    child: const Center(
      child: CircularProgressIndicator(color: AppColors.primary),
    ),
  );
}

class _MessageCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final bool centered;
  const _MessageCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    this.centered = false,
  });
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.cardDark,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
    ),
    child: centered
        ? Column(
            children: [
              const SizedBox(height: 10),
              Icon(icon, color: AppColors.lavenderLight, size: 42),
              const SizedBox(height: 16),
              Text(title, textAlign: TextAlign.center, style: AppText.h4),
              const SizedBox(height: 10),
              Text(
                body,
                textAlign: TextAlign.center,
                style: AppText.bodySm.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 10),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.h4),
                    const SizedBox(height: 6),
                    Text(
                      body,
                      style: AppText.bodySm.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
  );
}
