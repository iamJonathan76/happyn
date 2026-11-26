import 'package:cached_network_image/cached_network_image.dart';
import 'package:happyn/core/navigation/app_page_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:happyn/core/payments/pricing.dart';
import 'package:happyn/core/providers/organizer_provider.dart';
import 'package:happyn/core/providers/organizer_dashboard_provider.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/utils/dates.dart';
import 'package:happyn/core/events/event_utils.dart';
import 'package:happyn/core/providers/events_provider.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:happyn/features/events/create_event_screen.dart';
import 'package:happyn/features/ticketing/scanner_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'package:happyn/core/providers/payout_provider.dart';
import 'package:happyn/features/settings/payouts_screen.dart';
import 'package:happyn/features/settings/widgets/payouts_needed_dialog.dart';

/// Tableau de bord d'un événement, pour son organisateur.
///
/// Il avait un menu, un scanner et un seul chiffre : le total vendu. Créer un
/// événement était possible, le gérer ne l'était pas — il ne savait ni comment
/// ses paliers se vendaient, ni qui venait, ni combien de personnes étaient
/// entrées pendant la soirée.
///
/// Toutes les données viennent de fonctions `SECURITY DEFINER` qui vérifient
/// elles-mêmes qu'on est bien l'organisateur : `tickets` n'est lisible que par
/// le détenteur de chaque billet, et ça doit le rester.
class OrganizerEventScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> event;
  const OrganizerEventScreen({super.key, required this.event});

  @override
  ConsumerState<OrganizerEventScreen> createState() =>
      _OrganizerEventScreenState();
}

class _OrganizerEventScreenState extends ConsumerState<OrganizerEventScreen> {
  final _search = TextEditingController();
  String _query = '';
  late String _status;

  /// Une annulation rembourse N billets : ca prend du temps, et deux appuis
  /// lanceraient deux series de remboursements.
  bool _busyLifecycle = false;

  String get _eventId => widget.event['id'] as String;

  @override
  void initState() {
    super.initState();
    _status = (widget.event['status'] ?? 'published') as String;
    _search.addListener(
        () => setState(() => _query = _search.text.trim().toLowerCase()));
  }

  // ── Cycle de vie de l'evenement ─────────────────────────────────
  //
  // Publier, depublier, annuler, supprimer vivent ici et nulle part ailleurs.
  // Ces actions etaient dispersees entre la fiche publique et l'onglet du
  // profil : on annulait un evenement depuis l'ecran que voient les acheteurs,
  // et on le supprimait depuis une liste qui ne montrait aucun chiffre. Or ce
  // sont precisement les decisions qu'on ne devrait prendre qu'en ayant les
  // ventes et les participants sous les yeux.

  /// Publier un evenement payant exige un compte de versement actif : sinon il
  /// s'afficherait en vente et le serveur refuserait chaque paiement. On le
  /// dit ici, au moment ou l'organisateur decide, avec le chemin pour y
  /// remedier.
  Future<void> _publish(AppLocalizations l) async {
    final hasPaidTier = await Supabase.instance.client
        .from('ticket_types')
        .select('id')
        .eq('event_id', _eventId)
        .gt('price', 0)
        .limit(1)
        .then((rows) => (rows as List).isNotEmpty, onError: (_) => false);
    if (hasPaidTier && !await myPayoutsReady(ref)) {
      if (!mounted) return;
      final go = await showPayoutsNeededDialog(context,
          body: l.payoutsNeededPublishBody, confirmLabel: l.payoutsSetUp);
      if (go && mounted) {
        await Navigator.of(context).push(
            AppPageRoute(builder: (_) => const PayoutsScreen()));
      }
      return;
    }
    await _setStatus('published', l.eventPublishedMsg);
  }

  Future<void> _setStatus(String newStatus, String toast) async {
    try {
      await Supabase.instance.client
          .from('events')
          .update({'status': newStatus}).eq('id', _eventId);
      widget.event['status'] = newStatus;
      if (!mounted) return;
      setState(() => _status = newStatus);
      ref.invalidate(eventsProvider);
      showAppSnack(context, toast);
    } catch (_) {
      if (mounted) {
        showAppSnack(context, AppLocalizations.of(context).actionFailed);
      }
    }
  }

  Future<void> _edit() async {
    await Navigator.of(context).push(AppPageRoute(
        builder: (_) => CreateEventScreen(event: widget.event)));
    if (!mounted) return;
    ref.invalidate(eventsProvider);
    await _refresh();
  }

  /// Annuler : on dit d'abord ce que ca coute, puis on rembourse vraiment.
  ///
  /// Le dialogue annonce « 12 billets vendus, 180 $ a rembourser » avant de
  /// laisser toucher le bouton rouge. Une action irreversible qui rend de
  /// l'argent merite qu'on la regarde en face — ca arrete une fausse manoeuvre
  /// bien mieux qu'un simple avertissement.
  Future<void> _confirmCancel() async {
    final l = AppLocalizations.of(context);

    // Le cout, lu en base. En cas d'echec on continue avec le texte generique
    // plutot que de bloquer une annulation : l'organisateur a peut-etre une
    // vraie urgence.
    int sold = 0;
    double refund = 0;
    try {
      final rows = await Supabase.instance.client
          .rpc('event_cancellation_preview', params: {'p_event': _eventId});
      final row = (rows as List).isEmpty
          ? null
          : Map<String, dynamic>.from((rows).first as Map);
      sold = (row?['ticket_count'] as num?)?.toInt() ?? 0;
      refund = (row?['refund_total'] as num?)?.toDouble() ?? 0;
    } catch (e) {
      debugPrint('apercu d\'annulation indisponible : $e');
    }

    if (!mounted) return;
    final lang = Localizations.localeOf(context).languageCode;
    final body = sold == 0
        ? l.cancelEventBody
        : l.cancelEventBodyWithSales(sold, Pricing.money(refund, lang));

    final ok = await _confirm(l.cancelEventTitle, body,
        confirmLabel: l.cancelEvent, keepLabel: l.keep);
    if (!ok || !mounted) return;

    setState(() => _busyLifecycle = true);
    try {
      final res = await Supabase.instance.client.functions
          .invoke('cancel-event', body: {'event_id': _eventId});
      final data = Map<String, dynamic>.from(res.data as Map? ?? {});
      final failed = (data['failed'] as num?)?.toInt() ?? 0;
      final refunded = (data['refunded'] as num?)?.toInt() ?? 0;

      widget.event['status'] = 'cancelled';
      if (!mounted) return;
      setState(() => _status = 'cancelled');
      ref.invalidate(eventsProvider);
      await _refresh();
      if (!mounted) return;

      // Un remboursement rate ne doit pas se cacher derriere « evenement
      // annule ». L'organisateur doit savoir qu'il reste de l'argent a rendre.
      showAppSnack(
        context,
        failed > 0
            ? l.eventCancelledPartly(refunded, failed)
            : (refunded > 0
                ? l.eventCancelledRefunded(refunded)
                : l.eventCancelledMsg),
      );
    } catch (e) {
      debugPrint('annulation echouee : $e');
      if (mounted) {
        showAppSnack(
          context,
          e.toString().contains('already_paid_out')
              ? AppLocalizations.of(context).errAlreadyPaidOut
              : AppLocalizations.of(context).actionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busyLifecycle = false);
    }
  }

  /// Faire revivre un evenement annule. La base refuse si quoi que ce soit a
  /// ete vendu : les acheteurs ont ete prevenus et rembourses, le ressusciter
  /// les obligerait a racheter. L'app ne fait que relayer ce refus.
  Future<void> _restore() async {
    final l = AppLocalizations.of(context);
    setState(() => _busyLifecycle = true);
    try {
      await Supabase.instance.client
          .rpc('restore_cancelled_event', params: {'p_event': _eventId});
      widget.event['status'] = 'draft';
      if (!mounted) return;
      setState(() => _status = 'draft');
      ref.invalidate(eventsProvider);
      showAppSnack(context, l.eventRestoredMsg);
    } catch (e) {
      debugPrint('republication refusee : $e');
      if (mounted) {
        showAppSnack(
          context,
          e.toString().contains('event_had_sales')
              ? l.errEventHadSales
              : l.actionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busyLifecycle = false);
    }
  }

  /// La suppression echoue en base si des billets ont ete vendus — c'est la
  /// base qui tranche, pas cet ecran : un organisateur ne doit pas pouvoir
  /// faire disparaitre un evenement que des gens ont paye. On traduit alors
  /// l'erreur en conseil : annuler, ce qui declenche les remboursements.
  Future<void> _confirmDelete() async {
    final l = AppLocalizations.of(context);
    final ok = await _confirm(l.deleteEventTitle, l.deleteEventBody,
        confirmLabel: l.delete, keepLabel: l.keep);
    if (!ok) return;
    try {
      await Supabase.instance.client
          .from('events')
          .delete()
          .eq('id', _eventId);
      ref.invalidate(eventsProvider);
      if (!mounted) return;
      showAppSnack(context, l.eventDeleted);
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
          context,
          e.toString().contains('event_has_tickets')
              ? l.cantDeleteHasTickets
              : l.couldNotDeleteEvent);
    }
  }

  Future<bool> _confirm(String title, String body,
      {required String confirmLabel, required String keepLabel}) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title, style: AppText.h4.copyWith(color: Colors.white)),
        content: Text(body, style: AppText.body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(keepLabel, style: AppText.body),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmLabel,
                style: AppText.body.copyWith(
                    fontWeight: FontWeight.w700, color: AppColors.error)),
          ),
        ],
      ),
    );
    return res == true;
  }

  Widget _lifecycleMenu(AppLocalizations l) {
    final past = isEventPast(widget.event);
    return PopupMenuButton<String>(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      position: PopupMenuPosition.under,
      icon: const Icon(Icons.more_horiz, color: Colors.white),
      onSelected: (v) {
        if (_busyLifecycle) return;
        if (v == 'edit') _edit();
        if (v == 'unpublish') _setStatus('draft', l.eventUnpublishedMsg);
        if (v == 'publish') _publish(l);
        if (v == 'cancel') _confirmCancel();
        if (v == 'restore') _restore();
        if (v == 'delete') _confirmDelete();
      },
      itemBuilder: (context) => [
        _menuItem('edit', Icons.edit_outlined, l.editEventTitle),
        // Un evenement termine ne se publie ni ne s'annule : proposer l'un ou
        // l'autre laisserait croire qu'on peut encore agir dessus.
        if (!past && _status != 'cancelled')
          _status == 'published'
              ? _menuItem(
                  'unpublish', Icons.visibility_off_outlined, l.unpublish)
              : _menuItem('publish', Icons.publish_outlined, l.publish),
        if (!past && _status != 'cancelled')
          _menuItem('cancel', Icons.cancel_outlined, l.cancelEvent,
              danger: true),
        // Republier n'apparait que sur un evenement annule. La base refusera
        // de toute facon si quelque chose a ete vendu — ce menu n'est qu'un
        // confort, pas une protection.
        if (_status == 'cancelled' && !past)
          _menuItem('restore', Icons.restart_alt, l.restoreEvent),
        _menuItem('delete', Icons.delete_outline, l.delete, danger: true),
      ],
    );
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label,
      {bool danger = false}) {
    final color = danger ? AppColors.error : Colors.white;
    return PopupMenuItem<String>(
      value: value,
      height: 42,
      child: Row(
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.bodySm.copyWith(color: color)),
          ),
        ],
      ),
    );
  }

  /// L'etat de l'evenement, a cote de son titre : c'est le contexte de toutes
  /// les actions du menu, il ne doit pas falloir l'ouvrir pour le connaitre.
  Widget _stateBadge(AppLocalizations l) {
    final (label, color) = switch (true) {
      _ when _status == 'cancelled' => (l.stateCancelled, AppColors.pink),
      _ when isEventPast(widget.event) =>
        (l.stateFinished, AppColors.textFaint),
      _ when _status == 'draft' => (l.stateDraft, AppColors.textLow),
      _ => (l.statePublished, AppColors.success),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(label, style: AppText.microBold.copyWith(color: color)),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    ref.invalidate(organizerStatsProvider(_eventId));
    ref.invalidate(organizerAttendeesProvider(_eventId));
    await ref.read(organizerStatsProvider(_eventId).future);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final statsAsync = ref.watch(organizerStatsProvider(_eventId));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: statsAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.primary)),
        // On distingue l'echec du vide : les erreurs avalees de ce projet se
        // sont toutes deguisees en liste vide.
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36),
            child: Text('$e',
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: AppColors.textLow)),
          ),
        ),
        data: (tiers) {
          final totals = EventTotals.from(tiers);
          // Le net et l'état du versement viennent du tableau de bord
          // organisateur (même source que l'écran Mes revenus), pour cet
          // événement précis.
          final dash =
              ref.watch(organizerDashboardProvider(DashboardRange.all)).asData?.value;
          OrganizerEventStat? stat;
          if (dash != null) {
            for (final e in dash) {
              if (e.eventId == _eventId) {
                stat = e;
                break;
              }
            }
          }
          return RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.card,
            onRefresh: _refresh,
            child: CustomScrollView(
              slivers: [
                _appBar(l),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _imageBand(l),
                      const SizedBox(height: 16),
                      _scanButton(l),
                      const SizedBox(height: 18),
                      _statsBand(l, totals, stat),
                      const SizedBox(height: 10),
                      _progressBlock(l, totals),
                      if (stat != null && stat.hasPayout) ...[
                        const SizedBox(height: 10),
                        _payoutCard(l, stat),
                      ],
                      const SizedBox(height: 28),
                      _sectionLabel(l.byTierSection),
                      const SizedBox(height: 12),
                      _tiersCard(l, tiers),
                      const SizedBox(height: 28),
                      _sectionLabel(l.attendeesSection),
                      const SizedBox(height: 12),
                      _attendeeList(l),
                      const SizedBox(height: 18),
                      // La note de confidentialite descend en bas de page : ce
                      // n'est pas une information dont on a besoin pour lire
                      // les chiffres, mais elle doit rester disponible.
                      Text(l.attendeePrivacyNote,
                          style: AppText.micro.copyWith(height: 1.45)),
                    ]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// En-tete compact : le nom de l'evenement centre, la fleche de retour et le
  /// menu de cycle de vie. L'image descend dans un bandeau bas (voir
  /// [_imageBand]) pour garder « Scan » haut dans l'ecran.
  Widget _appBar(AppLocalizations l) => SliverAppBar(
        pinned: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          (widget.event['title'] ?? '') as String,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.h3.copyWith(color: Colors.white),
        ),
        actions: [_lifecycleMenu(l)],
      );

  /// L'affiche de l'evenement, en bandeau bas : l'organisateur reconnait son
  /// image, mais « Scan » reste a portee de pouce juste en dessous. L'etat et
  /// la date s'y posent discretement.
  Widget _imageBand(AppLocalizations l) {
    final image = (widget.event['image_url'] ?? '') as String;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 150,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (image.isEmpty)
              Container(color: AppColors.imagePlaceholder)
            else
              CachedNetworkImage(
                imageUrl: image,
                fit: BoxFit.cover,
                placeholder: (_, _) =>
                    Container(color: AppColors.imagePlaceholder),
                errorWidget: (_, _, _) =>
                    Container(color: AppColors.imagePlaceholder),
              ),
            // Un degrade bas, juste assez pour que l'etat et la date restent
            // lisibles sur une photo claire.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x1A08080F), Color(0xE608080F)],
                  stops: [0.4, 1],
                ),
              ),
            ),
            Positioned(left: 12, top: 12, child: _stateBadge(l)),
            Positioned(
              left: 14,
              right: 14,
              bottom: 12,
              child: Text(
                AppDates.dowDayMonthYear(
                    context, widget.event['start_date'] as String?),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.small
                    .copyWith(color: Colors.white.withValues(alpha: 0.85)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Bande unique a trois colonnes : vendus, entrees, revenu net — separees par
  /// de fins traits. Le net vient du dashboard (apres commission et frais).
  /// « … » tant qu'il charge, « Gratuit » si l'event n'a pas de tarif payant.
  Widget _statsBand(AppLocalizations l, EventTotals t, OrganizerEventStat? stat) {
    final lang = Localizations.localeOf(context).languageCode;
    final netLabel = stat == null
        ? '…'
        : (stat.isPaid ? Pricing.money(stat.netCents / 100, lang) : l.dashFree);
    final netColor = (stat != null && stat.isPaid)
        ? AppColors.lavenderLight
        : AppColors.textSecondary;
    return _panel(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _statCol(l.dashTicketsSold, '${t.sold}', Colors.white),
          _vDivider(),
          _statCol(l.checkedInLabel, '${t.checkedIn}',
              t.checkedIn > 0 ? AppColors.success : Colors.white),
          _vDivider(),
          _statCol(l.dashNetRevenue, netLabel, netColor),
        ],
      ),
    );
  }

  Widget _statCol(String label, String value, Color color) => Expanded(
        child: Column(children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value,
                style: AppText.h1.copyWith(color: color, height: 1.0)),
          ),
          const SizedBox(height: 6),
          Text(label.toUpperCase(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.micro.copyWith(
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted)),
        ]),
      );

  Widget _vDivider() => Container(
        width: 1,
        height: 34,
        color: Colors.white.withValues(alpha: 0.08),
      );

  /// Deux jauges distinctes : la billetterie (vendus / capacité) et la présence
  /// (scannés / vendus). Sans plafond, la billetterie n'a pas de jauge.
  Widget _progressBlock(AppLocalizations l, EventTotals t) => _panel(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (t.isCapped) ...[
            _barHeader(l.dashTicketing, l.soldOfCapacity(t.sold, t.capacity)),
            const SizedBox(height: 6),
            _progress(t.capacity, t.sold),
            const SizedBox(height: 14),
          ],
          _barHeader(l.dashPresence, '${t.checkedIn} / ${t.sold}'),
          const SizedBox(height: 6),
          _progress(t.sold, t.checkedIn),
        ]),
      );

  Widget _barHeader(String left, String right) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(left,
              style: AppText.small.copyWith(color: AppColors.textSecondary)),
          Text(right,
              style: AppText.small.copyWith(color: AppColors.textMuted)),
        ],
      );

  /// La carte versement, même grammaire que le tableau de bord : anneau de
  /// compte à rebours quand rien ne bloque, raison quand c'est retenu.
  Widget _payoutCard(AppLocalizations l, OrganizerEventStat stat) {
    final (sub, subColor) = _payoutSubtitle(l, stat);
    final held = stat.payoutStatus == 'manual' ||
        stat.payoutStatus == 'no_scans' ||
        stat.payoutStatus == 'first_event';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: AppColors.card, borderRadius: BorderRadius.circular(18)),
      child: Row(children: [
        _payoutLeading(l, stat),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.dashNextPayout,
                style: AppText.small.copyWith(color: Colors.white)),
            const SizedBox(height: 2),
            Text(sub,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.small.copyWith(color: subColor)),
          ]),
        ),
        const SizedBox(width: 8),
        Text(
            Pricing.money(stat.netCents / 100,
                Localizations.localeOf(context).languageCode),
            style: AppText.h4.copyWith(
                color: held ? AppColors.textSecondary : Colors.white)),
      ]),
    );
  }

  Widget _payoutLeading(AppLocalizations l, OrganizerEventStat stat) {
    if (stat.payoutStatus == 'counting') {
      final days = stat.payoutDaysLeft ?? 0;
      final progress = ((7 - days) / 7).clamp(0.0, 1.0).toDouble();
      return SizedBox(
        width: 48,
        height: 48,
        child: Stack(alignment: Alignment.center, children: [
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
          Text(l.dashDaysShort(days),
              style: AppText.smallBold.copyWith(color: Colors.white)),
        ]),
      );
    }
    final (IconData icon, Color color) = switch (stat.payoutStatus) {
      'paid' => (Icons.check_circle, AppColors.green),
      'ready' => (Icons.check_circle_outline, AppColors.green),
      'scheduled' => (Icons.schedule, AppColors.lavender),
      _ => (Icons.pause_circle_outline, AppColors.amber),
    };
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12), shape: BoxShape.circle),
      child: Icon(icon, color: color, size: 22),
    );
  }

  (String, Color) _payoutSubtitle(AppLocalizations l, OrganizerEventStat e) =>
      switch (e.payoutStatus) {
        'counting' =>
          (l.dashPayoutInDays(e.payoutDaysLeft ?? 0), AppColors.textSecondary),
        'ready' => (l.dashPayoutReady, AppColors.green),
        'scheduled' => (l.dashPayoutScheduled, AppColors.textSecondary),
        'no_scans' => (l.dashHoldNoScans, AppColors.amber),
        'first_event' => (l.dashHoldFirstEvent, AppColors.amber),
        'manual' => (l.dashHoldManual, AppColors.amber),
        'paid' => (
            l.dashPaidOn(
                AppDates.dayMonthYear(context, e.paidAt?.toIso8601String())),
            AppColors.green
          ),
        _ => ('', AppColors.textSecondary),
      };

  /// Un seul contenant pour toutes les cartes de l'ecran : meme fond, meme
  /// rayon, meme bordure. C'est ce qui fait qu'un tableau de bord se lit comme
  /// un tout et non comme une pile de blocs.
  Widget _panel({required Widget child, required EdgeInsets padding}) =>
      Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: child,
      );

  Widget _sectionLabel(String text) =>
      Text(text, style: AppText.h4.copyWith(color: Colors.white));

  /// `total == 0` signifie « sans plafond » : la jauge serait toujours pleine
  /// ou toujours vide, donc on n'en montre pas.
  Widget _progress(int total, int sold) {
    if (total <= 0) return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        children: [
          Container(height: 7, color: Colors.white.withValues(alpha: 0.07)),
          FractionallySizedBox(
            widthFactor: (sold / total).clamp(0.0, 1.0),
            child: Container(
              height: 7,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scanButton(AppLocalizations l) => GestureDetector(
        onTap: () async {
          await Navigator.of(context).push(AppPageRoute(
              builder: (_) => ScannerScreen(event: widget.event)));
          // Au retour, les entrees ont change : sans ca, l'organisateur
          // regarderait un compteur fige pendant toute la soiree.
          if (mounted) await _refresh();
        },
        child: Container(
          height: 54,
          decoration: BoxDecoration(
            // Action dominante : violet HAPPYN plein. Une ombre portée douce
            // pour l'asseoir, sans halo lumineux.
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.qr_code_scanner,
                    color: Colors.white, size: 18),
                const SizedBox(width: 9),
                // `Flexible` + clamp : en très grande police, un libellé non
                // borné débordait le bouton. On l'ellipse plutôt que de casser
                // le rendu — l'icône dit déjà de quoi il s'agit.
                Flexible(
                  child: Text(
                    l.openScanner,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    textScaler: MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.4),
                    style: AppText.h4.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  /// Les paliers regroupes dans une seule carte, en lignes separees par de fins
  /// traits \u2014 plus faciles a parcourir qu'une pile de cartes.
  Widget _tiersCard(AppLocalizations l, List<TierStats> tiers) {
    if (tiers.isEmpty) return const SizedBox.shrink();
    return _panel(
      padding: EdgeInsets.zero,
      child: Column(children: [
        for (var i = 0; i < tiers.length; i++) ...[
          if (i > 0)
            Divider(
                color: Colors.white.withValues(alpha: 0.06),
                height: 1,
                indent: 16,
                endIndent: 16),
          _tierRow(l, tiers[i]),
        ],
      ]),
    );
  }

  Widget _tierRow(AppLocalizations l, TierStats tier) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tier.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.bodySm.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('\$${tier.price.toStringAsFixed(0)}',
                          style: AppText.micro),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  tier.isCapped
                      ? l.soldOfCapacity(tier.sold, tier.total)
                      : l.noCapacity(tier.sold),
                  style: AppText.smallBold.copyWith(color: AppColors.textMed),
                ),
              ],
            ),
            if (tier.isCapped) ...[
              const SizedBox(height: 12),
              _progress(tier.total, tier.sold),
              const SizedBox(height: 7),
              Text(l.remainingLabel(tier.remaining), style: AppText.micro),
            ],
            if (tier.cancelled > 0) ...[
              const SizedBox(height: 7),
              // Une place rendue est une place revendable : l'organisateur
              // veut le savoir.
              Text('${tier.cancelled} \u2715', style: AppText.micro),
            ],
          ],
        ),
      );

  Widget _attendeeList(AppLocalizations l) {
    final async = ref.watch(organizerAttendeesProvider(_eventId));
    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
            child: CircularProgressIndicator(color: AppColors.primary)),
      ),
      error: (e, _) => Text('$e', style: AppText.small),
      data: (all) {
        if (all.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Text(l.noAttendeesYet, style: AppText.body),
          );
        }

        final list = _query.isEmpty
            ? all
            : all
                .where((a) => a.fullName.toLowerCase().contains(_query))
                .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // La recherche apparait seulement quand elle sert : sous une
            // dizaine de noms, l'oeil est plus rapide qu'un champ de saisie.
            if (all.length > 10) ...[
              TextField(
                controller: _search,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: l.attendeeSearch,
                  hintStyle: AppText.small,
                  prefixIcon:
                      Icon(Icons.search, size: 18, color: AppColors.textLow),
                  filled: true,
                  fillColor: AppColors.card,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(l.attendeeNotFound, style: AppText.small),
              )
            else
              for (final a in list) _attendeeRow(l, a),
          ],
        );
      },
    );
  }

  Widget _attendeeRow(AppLocalizations l, Attendee a) {
    final avatar = a.avatarUrl ?? '';
    final initial = a.fullName.isEmpty ? '?' : a.fullName[0].toUpperCase();
    final fallback = Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      color: AppColors.primary.withValues(alpha: 0.2),
      child: Text(initial,
          style:
              AppText.captionBold.copyWith(color: AppColors.lavenderLight)),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          ClipOval(
            child: avatar.isEmpty
                ? fallback
                : CachedNetworkImage(
                    imageUrl: avatar,
                    width: 34,
                    height: 34,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => fallback,
                  ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.fullName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.bodySm.copyWith(color: Colors.white)),
                Text(a.typeName, style: AppText.micro),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: a.checkedIn
                  ? AppColors.success.withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              a.checkedIn ? l.checkedInBadge : l.notCheckedInBadge,
              style: AppText.microBold.copyWith(
                  color: a.checkedIn ? AppColors.success : AppColors.textLow),
            ),
          ),
        ],
      ),
    );
  }
}
