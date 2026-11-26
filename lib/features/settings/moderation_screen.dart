import 'package:cached_network_image/cached_network_image.dart';
import 'package:happyn/core/navigation/app_page_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:happyn/core/providers/admin_provider.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/utils/dates.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:happyn/core/providers/direct_messages_provider.dart';
import 'package:happyn/features/social/direct_messages_screen.dart';
import 'package:happyn/features/events/event_detail_screen.dart';
import 'package:happyn/l10n/app_localizations.dart';

/// File de modération, réservée aux administrateurs.
///
/// Elle vit dans l'app plutôt que dans un outil séparé : on est déjà connecté,
/// et un signalement se traite en regardant le contenu — ce que l'app sait
/// déjà afficher. Un back-office web aurait demandé de tout reconstruire.
///
/// L'écran n'est qu'une commodité : chaque action est revérifiée en base
/// (`i_am_admin`). Forcer son ouverture ne donnerait qu'une file vide.
class ModerationScreen extends ConsumerWidget {
  const ModerationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final reports = ref.watch(adminReportsProvider('pending'));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(l.moderationQueue, style: AppText.h3),
      ),
      body: reports.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.primary)),
        // On distingue « échec » de « vide » : les trois fois où une erreur a
        // ete avalee dans ce projet, elle s'est deguisee en liste vide.
        error: (e, _) => _message(Icons.error_outline, '$e'),
        data: (list) => list.isEmpty
            ? _message(Icons.inbox_outlined, l.noReports)
            : RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: AppColors.card,
                onRefresh: () async =>
                    ref.invalidate(adminReportsProvider('pending')),
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  itemCount: list.length,
                  itemBuilder: (_, i) => _ReportCard(report: list[i]),
                ),
              ),
      ),
    );
  }

  Widget _message(IconData icon, String text) => Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48, color: AppColors.textFaint),
              const SizedBox(height: 14),
              Text(text,
                  textAlign: TextAlign.center,
                  style: AppText.body.copyWith(color: AppColors.textLow)),
            ],
          ),
        ),
      );
}

class _ReportCard extends ConsumerStatefulWidget {
  final Map<String, dynamic> report;
  const _ReportCard({required this.report});

  @override
  ConsumerState<_ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends ConsumerState<_ReportCard> {
  bool _busy = false;

  Map<String, dynamic> get _r => widget.report;
  String get _type => _r['target_type'] as String;

  /// Exécute une action puis marque le signalement traité, et ne rafraîchit la
  /// file qu'en cas de succès : sinon la carte disparaîtrait alors que rien
  /// n'a été fait, et le signalement serait perdu de vue.
  Future<void> _run(Future<void> Function() action, String status) async {
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await action();
      await resolveReport(_r['id'] as String, status);
      if (!mounted) return;
      showAppSnack(context, l.actionDone);
      ref.invalidate(adminReportsProvider('pending'));
    } catch (e) {
      debugPrint('moderation action failed: $e');
      if (!mounted) return;
      setState(() => _busy = false);
      showAppSnack(context, l.moderationFailed);
    }
  }

  String _typeLabel(AppLocalizations l) => switch (_type) {
        'event' => l.reportedEvent,
        'post' => l.reportedPost,
        'message' => l.reportedMessage,
        'comment' => l.reportedComment,
        _ => l.reportedUser,
      };

  IconData get _fallbackIcon => switch (_type) {
        'event' => Icons.event_outlined,
        'post' => Icons.image_outlined,
        'message' => FontAwesomeIcons.comments.data,
        'comment' => FontAwesomeIcons.comment.data,
        _ => Icons.person_outline,
      };

  /// La vignette du contenu visé.
  ///
  /// Une vignette de 58 px suffit pour reconnaître une affiche, pas pour juger
  /// une image litigieuse : un appui l'ouvre en grand. Sans image (contenu déjà
  /// retiré, publication de texte seul, compte sans avatar) on montre une
  /// pastille, jamais un trou — un vide se lit comme un bug.
  Widget _thumbnail(String? url) {
    final placeholder = Container(
      color: AppColors.card,
      child: Icon(_fallbackIcon, color: AppColors.textFaint, size: 22),
    );

    final thumb = ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 58,
        height: 58,
        child: url == null || url.isEmpty
            ? placeholder
            : CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (_, _) => Container(color: AppColors.card),
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );

    if (url == null || url.isEmpty) return thumb;
    return GestureDetector(
      onTap: () => _openFullSize(url),
      child: thumb,
    );
  }

  /// Le dossier complet du signalement, avant de trancher.
  ///
  /// Retirer un événement prive des gens de ce qu'ils ont payé ; suspendre un
  /// compte fait taire quelqu'un. Ces deux gestes ne se décident pas sur un
  /// titre et une vignette de 58 px — il faut la description, les dates, le
  /// lieu, et surtout combien de personnes sont concernées.
  ///
  /// Les actions restent sur la carte, pas ici : on lit, on referme, on
  /// décide. Un bouton « Suspendre » au bas d'un écran de lecture s'appuie
  /// trop facilement.
  void _openDossier(AppLocalizations l) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.sheet,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, scrollController) => Consumer(
          builder: (ctx, ref, _) {
            final target =
                ref.watch(adminReportTargetProvider(_r['id'] as String));
            return target.when(
              loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('$e',
                      textAlign: TextAlign.center,
                      style: AppText.small.copyWith(color: AppColors.textLow)),
                ),
              ),
              data: (t) => t == null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(l.reportTargetGone,
                            textAlign: TextAlign.center,
                            style: AppText.body
                                .copyWith(color: AppColors.textLow)),
                      ),
                    )
                  : ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                      children: _dossierLines(l, t),
                    ),
            );
          },
        ),
      ),
    );
  }

  /// Ce qu'on affiche dépend du type : un événement se juge sur ses dates et
  /// ses billets, une publication sur son texte et son audience, un compte sur
  /// ce qu'il a produit.
  List<Widget> _dossierLines(AppLocalizations l, Map<String, dynamic> t) {
    final image = (t['image_url'] ?? t['avatar_url']) as String?;
    final lines = <Widget>[];

    if (image != null && image.isNotEmpty) {
      lines.add(ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(
          imageUrl: image,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
          placeholder: (_, _) => Container(
              height: 200, color: AppColors.card),
          errorWidget: (_, _, _) => Container(
              height: 200, color: AppColors.card),
        ),
      ));
      lines.add(const SizedBox(height: 18));
    }

    void title(String? value) {
      if (value == null || value.trim().isEmpty) return;
      lines.add(Text(value,
          style: AppText.h3.copyWith(color: Colors.white)));
      lines.add(const SizedBox(height: 10));
    }

    void row(IconData icon, String? value) {
      if (value == null || value.trim().isEmpty) return;
      lines.add(Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: AppColors.textFaint),
            const SizedBox(width: 10),
            Expanded(child: Text(value, style: AppText.small)),
          ],
        ),
      ));
    }

    int count(String key) => (t[key] as num?)?.toInt() ?? 0;

    switch (t['type'] as String?) {
      case 'event':
        title(t['title'] as String?);
        row(Icons.person_outline, t['author_name'] as String?);
        row(Icons.calendar_today_outlined,
            AppDates.dayMonthYear(context, t['start_date'] as String?));
        row(Icons.place_outlined,
            [t['location'], t['city']]
                .where((v) => v != null && '$v'.trim().isNotEmpty)
                .join(' · '));
        row(Icons.sell_outlined, t['category'] as String?);
        row(Icons.info_outline, t['status'] as String?);
        if (t['visibility'] == 'private') {
          row(Icons.lock_outline, l.reportPrivateEvent);
        }
        // Le chiffre qui pèse le plus dans la décision.
        row(Icons.confirmation_number_outlined,
            l.reportTicketsSold(count('tickets_sold')));
        final desc = (t['description'] as String?)?.trim();
        if (desc != null && desc.isNotEmpty) {
          lines.add(const SizedBox(height: 10));
          lines.add(Text(desc, style: AppText.body.copyWith(height: 1.5)));
        }
        break;

      case 'post':
        title((t['caption'] as String?)?.trim().isEmpty ?? true
            ? null
            : t['caption'] as String?);
        row(Icons.person_outline, t['author_name'] as String?);
        row(Icons.event_outlined, t['event_title'] as String?);
        row(Icons.schedule,
            AppDates.dayMonthYear(context, t['created_at'] as String?));
        row(Icons.favorite_border, l.reportLikes(count('like_count')));
        break;

      case 'message':
        title((t['body'] as String?)?.trim());
        row(Icons.person_outline, t['author_name'] as String?);
        row(Icons.schedule,
            AppDates.dayMonthYear(context, t['created_at'] as String?));

        // Le contexte, car un message isole est souvent illisible :
        // « ferme-la » apres une menace et « ferme-la » sans raison ne se
        // jugent pas pareil. Trois messages, pas la conversation entiere.
        final context_ = (t['context'] as List?) ?? const [];
        if (context_.isNotEmpty) {
          lines.add(const SizedBox(height: 12));
          lines.add(Text(l.reportConversationBefore,
              style: AppText.micro.copyWith(
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted)));
          for (final raw in context_) {
            final m = Map<String, dynamic>.from(raw as Map);
            final mine = m['mine'] == true;
            lines.add(Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Align(
                // Aligne comme dans la discussion : savoir QUI a dit quoi
                // est la moitie du jugement.
                alignment:
                    mine ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 260),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 11, vertical: 7),
                  decoration: BoxDecoration(
                    color: mine
                        ? AppColors.primary.withValues(alpha: 0.18)
                        : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('${m['body'] ?? ''}',
                      style: AppText.small.copyWith(height: 1.35)),
                ),
              ),
            ));
          }
        }
        break;

      case 'comment':
        title((t['body'] as String?)?.trim());
        row(Icons.person_outline, t['author_name'] as String?);
        row(Icons.schedule,
            AppDates.dayMonthYear(context, t['created_at'] as String?));
        // Ou il a ete ecrit : « bravo » sous une photo de soiree et sous la
        // photo d'une personne ne se jugent pas pareil.
        final caption = (t['post_caption'] as String?)?.trim();
        final postAuthor = t['post_author'] as String?;
        if ((caption != null && caption.isNotEmpty) || postAuthor != null) {
          lines.add(const SizedBox(height: 12));
          lines.add(Text(l.reportCommentOn,
              style: AppText.micro.copyWith(
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted)));
          row(Icons.person_outline, postAuthor);
          if (caption != null && caption.isNotEmpty) {
            lines.add(Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(caption, style: AppText.small.copyWith(height: 1.4)),
            ));
          }
        }
        break;

      case 'user':
        title(t['full_name'] as String?);
        final username = (t['username'] as String?)?.trim();
        row(Icons.alternate_email,
            username == null || username.isEmpty ? null : '@$username');
        row(Icons.article_outlined,
            l.reportAuthorActivity(count('post_count'), count('event_count')));
        if (t['is_suspended'] == true) {
          row(Icons.block, l.actionSuspend);
        }
        break;
    }

    return lines;
  }

  void _openFullSize(String url) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (dialogContext) => GestureDetector(
        // N'importe où en dehors de l'image referme : à ce moment-là on regarde,
        // on ne manipule pas, et chercher une croix fait perdre du temps.
        onTap: () => Navigator.of(dialogContext).pop(),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: InteractiveViewer(
            minScale: 1,
            maxScale: 4,
            child: CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.contain,
              placeholder: (_, _) => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
              errorWidget: (_, _, _) => Icon(Icons.broken_image_outlined,
                  color: AppColors.textFaint, size: 48),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final label = (_r['target_label'] as String?)?.trim();
    final author = _r['target_author'] as String?;
    final authorName = (_r['author_name'] as String?)?.trim();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(_typeLabel(l),
                    style: AppText.microBold
                        .copyWith(color: AppColors.lavenderLight)),
              ),
              const Spacer(),
              Text(AppDates.dayMonthYear(context, _r['created_at'] as String?),
                  style: AppText.micro),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _thumbnail(_r['target_image'] as String?),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label == null || label.isEmpty ? '—' : label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bodySm.copyWith(color: Colors.white),
                    ),
                    if (authorName != null && authorName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(authorName, style: AppText.micro),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(l.reportedBy(_r['reason'] as String), style: AppText.small),
          if ((_r['details'] as String?)?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 4),
            Text(_r['details'] as String,
                style: AppText.small.copyWith(height: 1.4)),
          ],
          const SizedBox(height: 14),
          if (_busy)
            const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.primary),
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // En premier, et dans une couleur qui n'alarme pas : c'est
                // l'action a faire AVANT les deux autres, pas une de plus.
                _action(l.reportSeeDetails, AppColors.lavenderLight,
                    () => _openDossier(l)),
                // Ouvrir la vraie page de l'événement signalé pour l'analyser.
                if (_type == 'event')
                  _action(l.reportViewEvent, AppColors.lavenderLight, _openEvent),
                // Écrire à l'auteur (organisateur, auteur d'une publication, ou
                // le compte signalé lui-même). L'admin n'a pas à le suivre.
                if ((_r['target_author'] as String?) != null || _type == 'user')
                  _action(l.messageAction, AppColors.lavenderLight,
                      _messageAuthor),
                // Un signalement visant un compte n'a pas de contenu a retirer.
                if (_type != 'user')
                  _action(l.actionRemove, AppColors.error,
                      () => _run(
                            () => removeContent(_type, _r['target_id'] as String,
                                reportId: _r['id'] as String),
                            'actioned',
                          )),
                if (author != null)
                  _action(l.actionSuspend, AppColors.error,
                      () => _run(
                            () => setUserSuspended(author, true,
                                reportId: _r['id'] as String),
                            'actioned',
                          )),
                _action(l.actionDismiss, AppColors.textLow,
                    () => _run(() async {}, 'dismissed')),
              ],
            ),
        ],
      ),
    );
  }

  /// Ouvre la page de l'événement signalé. Passe par admin_event (vérifiée
  /// i_am_admin en base) pour y accéder même s'il est privé, brouillon ou
  /// annulé — ce que la RLS normale cacherait.
  Future<void> _openEvent() async {
    final l = AppLocalizations.of(context);
    final id = _r['target_id'] as String?;
    if (id == null) return;
    setState(() => _busy = true);
    try {
      final data = await Supabase.instance.client
          .rpc('admin_event', params: {'p_event': id});
      if (!mounted) return;
      setState(() => _busy = false);
      if (data is Map) {
        await Navigator.of(context).push(AppPageRoute(
          builder: (_) =>
              EventDetailScreen(event: Map<String, dynamic>.from(data)),
        ));
      } else {
        showAppSnack(context, l.reportTargetGone);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAppSnack(context, l.actionFailed);
    }
  }

  /// Démarre (ou retrouve) un fil avec l'auteur du contenu signalé — ou, pour un
  /// signalement de compte, la personne elle-même. En tant qu'admin, pas besoin
  /// de la suivre (start_direct_conversation l'autorise).
  Future<void> _messageAuthor() async {
    final l = AppLocalizations.of(context);
    final recipient = (_r['target_author'] as String?) ??
        (_type == 'user' ? _r['target_id'] as String? : null);
    if (recipient == null) return;
    setState(() => _busy = true);
    try {
      final conversationId = await startDirectConversation(recipient);
      if (!mounted) return;
      setState(() => _busy = false);
      await Navigator.of(context).push(AppPageRoute(
        builder: (_) => DirectMessageThreadScreen(
          conversationId: conversationId,
          recipientName: (_r['author_name'] as String?)?.trim() ?? '',
          // target_image est l'avatar seulement pour un signalement de compte ;
          // pour un event/une publication, c'est l'image du contenu — pas la
          // personne. Mieux vaut pas d'avatar qu'un mauvais.
          recipientAvatar:
              _type == 'user' ? (_r['target_image'] as String?) ?? '' : '',
        ),
      ));
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      showAppSnack(context, l.messageStartFailed);
    }
  }

  Widget _action(String label, Color color, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: Text(label,
              style: AppText.smallBold.copyWith(color: color)),
        ),
      );
}
