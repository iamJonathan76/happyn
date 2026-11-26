import 'package:flutter/material.dart';
import 'package:happyn/core/navigation/app_page_route.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:happyn/core/providers/favorites_provider.dart';
import 'package:happyn/core/providers/events_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:happyn/core/categories/category_visuals.dart';
import 'package:happyn/core/events/event_utils.dart';
import 'package:happyn/features/events/create_event_screen.dart';
import 'package:happyn/features/ticketing/ticket_selection_screen.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'package:happyn/core/utils/places.dart';
import 'package:happyn/features/events/rate_event_screen.dart';
import 'package:happyn/features/events/event_feedback_screen.dart';
import 'package:happyn/core/payments/pricing.dart';
import 'package:happyn/core/utils/dates.dart';
import 'package:happyn/core/utils/maps.dart';
import 'package:happyn/features/events/organizer_event_screen.dart';
import 'package:happyn/features/events/widgets/event_moments.dart';
import 'package:happyn/features/events/widgets/whos_going.dart';
import 'package:happyn/features/social/create_post_screen.dart';
import 'package:happyn/core/providers/address_provider.dart';
import 'package:happyn/core/providers/admin_provider.dart';
import 'package:happyn/core/providers/social_provider.dart';
import 'package:happyn/features/profile/profile_screen.dart';
import 'package:happyn/core/widgets/moderation_sheet.dart';
import 'package:happyn/features/social/widgets/share_sheet.dart';
import 'package:happyn/core/providers/payout_provider.dart';
import 'package:happyn/features/ticketing/scanner_screen.dart';

class EventDetailScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> event;
  const EventDetailScreen({super.key, required this.event});

  @override
  ConsumerState<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends ConsumerState<EventDetailScreen> {
  late String _status;

  @override
  void initState() {
    super.initState();
    _status = (widget.event['status'] ?? 'published') as String;
  }

  Widget _organizerMenu() {
    final l = AppLocalizations.of(context);
    return PopupMenuButton<String>(
      color: AppColors.card,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      position: PopupMenuPosition.under,
      onSelected: (v) {
        if (v == 'manage') {
          Navigator.of(context).push(AppPageRoute(
              builder: (_) => OrganizerEventScreen(event: widget.event)));
        }
        if (v == 'moment') {
          _shareMoment(widget.event['id'] as String);
        }
      },
      // Publier, annuler, supprimer ne sont plus ici : ce sont des decisions
      // qu'on ne devrait pas prendre depuis l'ecran que voient les acheteurs,
      // sans avoir les ventes sous les yeux. Elles vivent dans « Gerer ».
      itemBuilder: (context) => [
        _menuItem('manage', Icons.insights_outlined, l.manageEvent),
        _menuItem('moment', Icons.add_a_photo_outlined, l.shareMoment),
      ],
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        child: const Icon(Icons.more_horiz, color: Colors.white, size: 18),
      ),
    );
  }

  /// Peut-on documenter cet événement ? (organisateur ou détenteur de billet)
  /// Même règle que `can_attach_event` côté base — ici c'est du confort d'UI.
  bool _canPost(String eventId) {
    final list = ref.watch(attachableEventsProvider).asData?.value ?? const [];
    return list.any((e) => e['id'] == eventId);
  }

  Future<void> _shareMoment(String eventId) async {
    await Navigator.of(context).push(AppPageRoute(
        builder: (_) => CreatePostScreen(initialEventId: eventId)));
    if (!mounted) return;
    ref.invalidate(discoverFeedProvider);
    // Sans ca la section « Moments » de cette fiche resterait vide juste apres
    // qu'on vient d'y publier.
    ref.invalidate(eventPostsProvider(eventId));
  }

  /// Menu du visiteur : partager un moment, signaler, bloquer.
  Widget _visitorMenu(Map<String, dynamic> ev) {
    final l = AppLocalizations.of(context);
    final organizerId = ev['created_by'] as String?;
    return PopupMenuButton<String>(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      position: PopupMenuPosition.under,
      onSelected: (v) async {
        if (v == 'moment') {
          await _shareMoment(ev['id'] as String);
        } else if (v == 'admin_remove') {
          await _adminRemove(l, ev['id'] as String);
        } else if (v == 'report') {
          await showReportSheet(context,
              targetType: 'event', targetId: ev['id'] as String);
        } else if (v == 'block' && organizerId != null) {
          final blocked =
              await confirmBlockUser(context, ref, userId: organizerId);
          if (blocked && mounted) {
            ref.invalidate(eventsProvider);
            showAppSnack(context, l.userBlocked);
            Navigator.of(context).pop(); // on quitte la fiche masquée
          }
        }
      },
      itemBuilder: (context) => [
        if (_canPost(ev['id'] as String))
          _menuItem('moment', Icons.add_a_photo_outlined, l.shareMoment),
        // Visible des seuls moderateurs. Ce n'est pas ce qui protege :
        // removeContent revérifie le droit en base.
        if (ref.watch(isAdminProvider).asData?.value == true)
          _menuItem('admin_remove', Icons.shield_outlined, l.actionRemove,
              danger: true),
        _menuItem('report', Icons.flag_outlined, l.reportEvent),
        if (organizerId != null)
          _menuItem('block', Icons.block, l.blockOrganizer, danger: true),
      ],
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        child: const Icon(Icons.more_horiz, color: Colors.white, size: 18),
      ),
    );
  }

  /// Compteur de ventes, visible du seul organisateur.
  ///
  /// Sans plafond de quantite (`total == 0`), on affiche le nombre vendu seul :
  /// « 12 / 0 » n'aurait aucun sens.
  Widget _salesCounter(String eventId, AppLocalizations l) {
    final sales = ref.watch(eventSalesProvider(eventId)).asData?.value;
    if (sales == null) return const SizedBox(width: 16);

    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.soldLabel, style: AppText.small),
          Text(
            sales.total > 0
                ? l.soldOfTotal(sales.sold, sales.total)
                : '${sales.sold}',
            style: AppText.display.copyWith(fontSize: 26, color: Colors.white),
          ),
        ],
      ),
    );
  }

  /// Retrait par un moderateur, depuis la fiche elle-meme.
  ///
  /// Un evenement est DEPUBLIE, pas supprime : des gens ont peut-etre achete
  /// des billets, et effacer la ligne les priverait de la trace de ce qu'ils
  /// ont paye. C'est la fonction admin_remove_content qui applique cette
  /// nuance, pas l'app.
  Future<void> _adminRemove(AppLocalizations l, String eventId) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l.actionRemove,
            style: AppText.h4.copyWith(color: Colors.white)),
        content: Text(l.adminRemoveConfirm, style: AppText.body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(l.keep, style: AppText.body),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: Text(l.actionRemove,
                style: AppText.smallBold.copyWith(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await removeContent('event', eventId);
      if (!mounted) return;
      ref.invalidate(eventsProvider);
      showAppSnack(context, l.contentRemoved);
      Navigator.of(context).pop();
    } catch (e) {
      debugPrint('adminRemove failed: $e');
      if (mounted) showAppSnack(context, l.moderationFailed);
    }
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label,
      {bool danger = false}) {
    final c = danger ? AppColors.error : Colors.white;
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 18, color: c),
          const SizedBox(width: 10),
          Text(label,
              style: AppText.body.copyWith(fontWeight: FontWeight.w600, color: c)),
        ],
      ),
    );
  }

  /// Ouvre l'app Maps sur l'adresse de l'event (lieu + ville).
  /// L'adresse complète et le point GPS quand on y a droit ; sinon la ville
  /// seule. Un itinéraire vers « Ottawa » est inutile, mais c'est moins grave
  /// que de révéler une adresse qu'on n'est pas censé connaître — et la base
  /// ne nous la donne de toute façon pas.
  Future<void> _openDirections({
    required String title,
    required String address,
    EventAddress? point,
  }) =>
      openDirections(context,
          title: title,
          address: address,
          latitude: point?.latitude,
          longitude: point?.longitude);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ev = widget.event;
    // Adresse precise, ou null si la base refuse de la donner.
    final address =
        ref.watch(eventAddressProvider(ev['id'] as String)).asData?.value;
    final exactAddress = address?.addressLine;
    // Dernière ligne au format canadien : « Gatineau, QC  J8X 2K1 ». Le code
    // postal n'arrive qu'avec l'adresse, donc seulement à qui a le droit de la voir.
    final locality = cityLine(
        city: ev['city'] as String?,
        province: ev['province'] as String?,
        postal: address?.postalCode);
    final townOnly = cityLine(
        city: ev['city'] as String?, province: ev['province'] as String?);

    final imageUrl = (ev['image_url'] ?? '') as String;
    // Un nom de lieu distinct de la ville. Jamais pour un evenement prive :
    // le formulaire ne le propose pas, et on ne l'afficherait pas s'il avait
    // ete ecrit autrement.
    final rawLocation = ((ev['location'] ?? '') as String).trim();
    final venue = !isEventPrivate(ev) &&
            rawLocation.isNotEmpty &&
            rawLocation.toLowerCase() !=
                ((ev['city'] ?? '') as String).trim().toLowerCase() &&
            rawLocation != exactAddress
        ? rawLocation
        : null;
    final price = ev['price'];
    final priceText = (price == null || price == 0)
        ? l.free
        : Pricing.ticketPrice(
            price as num, Localizations.localeOf(context).languageCode);
    final cat = (ev['category'] ?? '') as String;
    final catColor = categoryColor(cat);
    final past = isEventPast(ev);
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    final isOrganizer =
        currentUserId != null && ev['created_by'] == currentUserId;
    final cancelled = _status == 'cancelled';
    // Tout payant, et l'organisateur ne peut pas encore encaisser : le
    // serveur refuserait le paiement. On le dit sur le bouton plutot que de
    // laisser l'acheteur le decouvrir apres avoir tout rempli.
    final organizerId = ev['created_by'] as String?;
    final notSellableYet = !isOrganizer &&
        ((price as num?) ?? 0) > 0 &&
        organizerId != null &&
        ref.watch(organizerPayableProvider(organizerId)).value == false;
    // Un visiteur ne peut pas acheter un event terminé, annulé ou dépublié.
    final blocked =
        !isOrganizer && (past || _status != 'published' || notSellableYet);
    final ctaLabel = cancelled
        ? l.eventCancelledMsg
        : past
            ? l.eventEnded
            : notSellableYet
                ? l.ticketsOnSaleSoon
                : l.ctaUnavailable;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Scrollable Content ───────────────────────────────────
          CustomScrollView(
            slivers: [
              // Hero Image
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.44,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Image
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, _) =>
                            Container(color: AppColors.imagePlaceholder),
                        errorWidget: (_, _, _) => Container(
                          color: AppColors.imagePlaceholder,
                          child: const Center(
                            child: Icon(
                              Icons.event,
                              color: AppColors.primary,
                              size: 48,
                            ),
                          ),
                        ),
                      ),

                      // Gradient overlay
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x66080F0F),
                              Colors.transparent,
                              Color(0xCC08080F),
                              AppColors.background,
                            ],
                            stops: [0.0, 0.35, 0.78, 1.0],
                          ),
                        ),
                      ),

                      // Top bar
                      Positioned(
                        top: MediaQuery.of(context).padding.top + 8,
                        left: 0,
                        right: 0,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Back
                              GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.45),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.12),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_back_ios_new,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),

                              // Edit (organizer) + Share + Like
                              Row(
                                children: [
                                  if (isOrganizer) ...[
                                    GestureDetector(
                                      onTap: () async {
                                        final result =
                                            await Navigator.of(context).push(
                                          AppPageRoute(
                                            builder: (_) =>
                                                CreateEventScreen(event: ev),
                                          ),
                                        );
                                        // Event modifié → on revient à la liste
                                        // (déjà rafraîchie via le provider).
                                        if (result == true && context.mounted) {
                                          Navigator.of(context).pop();
                                        }
                                      },
                                      child: Container(
                                        width: 38,
                                        height: 38,
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.45),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: Colors.white
                                                  .withValues(alpha: 0.12)),
                                        ),
                                        child: const Icon(Icons.edit_outlined,
                                            color: Colors.white, size: 16),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                  GestureDetector(
                                    onTap: () => showShareSheet(context,
                                        ShareTarget.event(widget.event)),
                                    child: Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: 0.45),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.white.withValues(alpha: 0.12),
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.share_outlined,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (isOrganizer)
                                    _organizerMenu()
                                  else
                                  Consumer(
                                    builder: (context, ref, _) {
                                      final favIds = ref
                                              .watch(favoritesProvider)
                                              .asData
                                              ?.value ??
                                          <String>{};
                                      final isFav =
                                          favIds.contains(ev['id']);
                                      return GestureDetector(
                                        onTap: () async {
                                          await toggleFavorite(
                                              ev['id'] as String, isFav);
                                          ref.invalidate(favoritesProvider);
                                        },
                                        child: Container(
                                          width: 38,
                                          height: 38,
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.black.withValues(alpha: 0.45),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color:
                                                  Colors.white.withValues(alpha: 0.12),
                                            ),
                                          ),
                                          child: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: isFav
                                                ? AppColors.pink
                                                : Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  // Modération : signaler / bloquer.
                                  // Exigé par Apple (règle 1.2) dès lors que
                                  // les utilisateurs publient du contenu.
                                  if (!isOrganizer) ...[
                                    const SizedBox(width: 8),
                                    _visitorMenu(ev),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Le titre pose sur l'affiche : l'image et le nom de
                      // l'evenement se lisent d'un seul bloc, comme une vraie
                      // affiche. La categorie n'apparait qu'ici — elle etait
                      // affichee deux fois.
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 14,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                if (cat.isNotEmpty)
                                  _heroBadge(
                                    icon: categoryIcon(cat),
                                    label: cat,
                                    color: catColor,
                                  ),
                                // L'age minimum vivait dans les hashtags :
                                // c'est une condition d'entree, pas un mot-cle.
                                if (((ev['min_age'] ?? 0) as int) > 0)
                                  _heroBadge(label: '${ev['min_age']}+'),
                                if (cancelled || past)
                                  _heroBadge(
                                    icon: cancelled
                                        ? Icons.cancel
                                        : Icons.event_busy,
                                    label: cancelled
                                        ? l.statusCancelled
                                        : l.statusEnded,
                                    color: cancelled ? AppColors.error : null,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              (ev['title'] ?? '') as String,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.display
                                  .copyWith(color: Colors.white, height: 1.1),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  // Assez de marge pour que la barre d'achat, opaque, ne
                  // recouvre jamais le dernier element de la page.
                  padding: EdgeInsets.fromLTRB(
                      20, 16, 20, 130 + MediaQuery.of(context).padding.bottom),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date et lieu dans une seule carte. La date montre la
                      // fin avec son jour quand il differe : « 18 h 30 -
                      // 18 h 09 » faisait croire a un evenement fini avant
                      // d'avoir commence.
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardDark,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            _infoRow(
                              Icons.calendar_today_outlined,
                              _startLine(ev['start_date'] as String?),
                              _endLine(ev['start_date'] as String?,
                                  ev['end_date'] as String?, l),
                            ),
                            const Divider(
                                height: 1,
                                indent: 14,
                                endIndent: 14,
                                color: AppColors.border),
                            // Cliquable : ouvre l'app Maps (itineraire).
                            //
                            // `address` est null quand la base refuse de la
                            // donner : evenement prive, et ni organisateur ni
                            // detenteur de billet. Le filtrage est en base, pas
                            // ici — l'app ne recoit tout simplement pas ce
                            // qu'elle n'a pas le droit d'afficher.
                            _infoRow(
                              Icons.location_on_outlined,
                              // Format d'adresse canadien, le même dans tous
                              // les cas : le nom du lieu en tête s'il y en a un
                              // (public seulement), puis la rue, puis
                              // « Ville, PROV  code postal ». Sans nom de lieu,
                              // la rue prend la tête.
                              venue ?? exactAddress ?? townOnly,
                              [
                                if (venue != null && exactAddress != null) exactAddress,
                                if (exactAddress != null)
                                  locality
                                else if (isEventPrivate(ev))
                                  l.addressRevealedWithTicket
                                else if (venue != null)
                                  townOnly,
                              ].join('\n'),
                              bottomMaxLines: 2,
                              onTap: () => _openDirections(
                                title: venue ?? exactAddress ?? townOnly,
                                address: [
                                  ?venue,
                                  if (exactAddress != null) ...[exactAddress, locality]
                                  else townOnly,
                                ].join(', '),
                                point: address,
                              ),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 7),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: AppColors.action),
                                ),
                                child: Text(
                                  l.directionsShort,
                                  style: AppText.smallBold
                                      .copyWith(color: AppColors.lavenderLight),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Preuve sociale, placee au moment de la decision :
                      // juste sous la date, avant meme l'organisateur.
                      WhosGoing(eventId: ev['id'] as String),

                      // Qui organise. Absent jusqu'ici : son identifiant ne
                      // servait qu'au bouton « bloquer ». Sur une app ou l'on
                      // paie un inconnu pour entrer quelque part, savoir QUI
                      // organise fait partie de la confiance — et c'est le
                      // chemin pour lui ecrire.
                      _organizerRow(ev, l),

                      const SizedBox(height: 10),

                      // Description
                      if (ev['description'] != null &&
                          (ev['description'] as String).isNotEmpty) ...[
                        Text(
                          l.aboutThisEvent,
                          style: AppText.h2.copyWith(fontSize: 16, color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          ev['description'] as String,
                          style: AppText.body.copyWith(height: 1.6),
                        ),
                        const SizedBox(height: 20),
                      ],

                      // Tu y étais : noter la soirée. Ne s'affiche que si le
                      // serveur dit qu'on peut (billet scanné, fenêtre ouverte).
                      if (past) RateEventPrompt(event: ev),
                      // L'organisateur : les retours des participants.
                      if (past && isOrganizer) EventFeedbackEntry(event: ev),

                      // Preuve visuelle : ce que l'evenement a donne.
                      EventMoments(eventId: ev['id'] as String),

                      const SizedBox(height: 24),

                    ],
                  ),
                ),
              ),
            ],
          ),

          // ── Sticky Bottom CTA ────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).padding.bottom + 16,
              ),
              // Opaque : le degrade partait du transparent, et ce qui
              // defilait dessous (les Moments) se lisait a travers.
              decoration: const BoxDecoration(
                color: AppColors.backgroundSecondary,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      // L'organisateur voit ses ventes la ou le visiteur voit
                      // le prix : meme emplacement, information adaptee au role.
                      if (isOrganizer)
                        _salesCounter(ev['id'] as String, l)
                      else ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l.startingFrom,
                          style: AppText.small,
                        ),
                        Text(
                          priceText,
                          style: AppText.h2.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                  ],

                  // CTA Button : Scan (organisateur) ou Get Tickets (visiteur)
                  Expanded(
                    child: GestureDetector(
                      onTap: blocked
                          ? null
                          : () {
                              Navigator.of(context).push(
                                AppPageRoute(
                                  builder: (_) => isOrganizer
                                      ? ScannerScreen(event: ev)
                                      : TicketSelectionScreen(event: ev),
                                ),
                              );
                            },
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: blocked
                              ? null
                              : AppColors.primaryGradient,
                          color: blocked ? Colors.white.withValues(alpha: 0.08) : null,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              blocked
                                  ? Icons.event_busy
                                  : isOrganizer
                                      ? Icons.qr_code_scanner
                                      : Icons.confirmation_number_outlined,
                              color: blocked
                                  ? AppColors.textMed
                                  : Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  blocked
                                      ? ctaLabel
                                      : isOrganizer
                                          ? l.scanTickets
                                          : l.getTickets,
                                  maxLines: 1,
                                  style: AppText.h3.copyWith(color: blocked
                                        ? AppColors.textMed
                                        : Colors.white),
                                ),
                              ),
                            ),
                            if (!blocked) ...[
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 16,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  ],
                ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// La ligne « organise par ». Muette tant que le profil n'est pas charge :
  /// un emplacement vide vaut mieux qu'un nom qui apparait en sautant.
  Widget _organizerRow(Map<String, dynamic> ev, AppLocalizations l) {
    final organizerId = ev['created_by'] as String?;
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    if (organizerId == null) return const SizedBox.shrink();

    final profile = ref.watch(publicProfileProvider(organizerId)).asData?.value;
    if (profile == null) return const SizedBox.shrink();

    final name = ((profile['full_name'] as String?) ?? '').trim();
    final username = (profile['username'] as String?) ?? '';
    final avatar = (profile['avatar_url'] as String?) ?? '';
    if (name.isEmpty && username.isEmpty) return const SizedBox.shrink();

    final initial = name.isNotEmpty
        ? name[0].toUpperCase()
        : (username.isNotEmpty ? username[0].toUpperCase() : '?');
    final fallback = Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      color: AppColors.primary.withValues(alpha: 0.22),
      child: Text(initial,
          style: AppText.bodySm.copyWith(
              color: AppColors.lavenderLight, fontWeight: FontWeight.w700)),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.of(context).push(AppPageRoute(
            builder: (_) => ProfileScreen(userId: organizerId))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              ClipOval(
                child: avatar.isEmpty
                    ? fallback
                    : CachedNetworkImage(
                        imageUrl: avatar,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => fallback,
                        errorWidget: (_, _, _) => fallback,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.organizedBy,
                        style: AppText.micro.copyWith(
                            letterSpacing: 0.8,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textMuted)),
                    const SizedBox(height: 2),
                    Text(
                      name.isNotEmpty ? name : '@$username',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bodySm.copyWith(
                          color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                    if (name.isNotEmpty && username.isNotEmpty)
                      Text('@$username',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.micro),
                  ],
                ),
              ),
              // Suivre depuis la fiche : c'est ici qu'on decouvre un
              // organisateur. Pas de bouton sur soi-meme.
              if (organizerId != currentUserId)
                _followButton(organizerId, l),
            ],
          ),
        ),
      ),
    );
  }

  Widget _followButton(String userId, AppLocalizations l) {
    final following =
        ref.watch(followingProvider).asData?.value.contains(userId) ?? false;
    return GestureDetector(
      onTap: () async {
        try {
          if (following) {
            await unfollowUser(userId);
          } else {
            await followUser(userId);
          }
          ref.invalidate(followingProvider);
        } catch (e) {
          debugPrint('follow toggle failed: $e');
          if (mounted) showAppSnack(context, l.moderationFailed);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: following ? Colors.transparent : AppColors.action,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
              color: following ? AppColors.border : AppColors.action),
        ),
        child: Text(following ? l.unfollow : l.follow,
            style: AppText.smallBold.copyWith(color: Colors.white)),
      ),
    );
  }

  /// « mer. 7 oct. 2026 · 18 h 30 ».
  String _startLine(String? start) {
    if (start == null) return AppLocalizations.of(context).tbd;
    return '${AppDates.dowDayMonthYear(context, start)} · ${AppDates.time(context, start)}';
  }

  /// La fin : l'heure seule le meme jour, le jour ET l'heure sinon.
  String _endLine(String? start, String? end, AppLocalizations l) {
    if (end == null) return '';
    final s = start == null ? null : DateTime.tryParse(start);
    final e = DateTime.tryParse(end);
    if (e == null) return '';
    // Une fin « avant » le début sur la même date est en réalité le
    // lendemain (ou une saisie à corriger) : on écrit alors la date en
    // entier plutôt que « jusqu'à 9 h 30 », qui ferait croire à une fin
    // avant le début.
    final sameDay = s != null &&
        s.year == e.year &&
        s.month == e.month &&
        s.day == e.day &&
        !e.isBefore(s);
    return sameDay
        ? l.eventUntilTime(AppDates.time(context, end))
        : l.eventUntilDate(
            AppDates.dowDayMonthYear(context, end), AppDates.time(context, end));
  }

  /// Pastille posee sur l'affiche, lisible sur n'importe quelle image.
  Widget _heroBadge({IconData? icon, required String label, Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
            color: (color ?? Colors.white).withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color ?? Colors.white),
            const SizedBox(width: 5),
          ],
          Text(label,
              style: AppText.micro.copyWith(
                  fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String top, String bottom,
      {VoidCallback? onTap, Widget? trailing, int bottomMaxLines = 1}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.lavenderLight, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  top,
                  style: AppText.bodySm.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (bottom.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    bottom,
                    style: AppText.caption.copyWith(fontSize: 11.5, height: 1.4),
                    maxLines: bottomMaxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing,
          ],
        ],
      ),
      ),
    );
  }
}
