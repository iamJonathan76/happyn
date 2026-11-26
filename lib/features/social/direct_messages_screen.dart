import 'package:cached_network_image/cached_network_image.dart';
import 'package:happyn/core/navigation/app_page_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:happyn/core/providers/auth_provider.dart';
import 'package:happyn/core/providers/direct_messages_provider.dart';
import 'package:happyn/core/providers/notifications_provider.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/core/utils/dates.dart';
import 'package:happyn/core/widgets/app_form.dart';
import 'package:happyn/core/widgets/moderation_sheet.dart';
import 'package:happyn/features/profile/profile_screen.dart';
import 'package:happyn/features/social/new_message_screen.dart';
import 'package:happyn/features/social/widgets/shared_content_card.dart';
import 'package:happyn/features/social/widgets/ticket_message_card.dart';
import 'package:happyn/l10n/app_localizations.dart';

class DirectMessagesScreen extends ConsumerStatefulWidget {
  /// Fourni quand l'ecran vit en PANNEAU (glisse depuis le bord droit de
  /// l'accueil) plutot qu'en route poussee : il n'y a alors rien a `pop`, donc
  /// la fleche retour et le bouton retour systeme passent par ce rappel pour
  /// refermer le panneau. Null => usage classique en route (retour par defaut).
  final VoidCallback? onClose;

  const DirectMessagesScreen({super.key, this.onClose});

  @override
  ConsumerState<DirectMessagesScreen> createState() =>
      _DirectMessagesScreenState();
}

class _DirectMessagesScreenState extends ConsumerState<DirectMessagesScreen> {
  // Filtre LOCAL : les conversations sont deja toutes chargees, donc chercher
  // c'est filtrer en memoire — instantane, aucun aller-retour, meme a 100.
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// « Nouveau message » : choisir qui, parmi les gens qu'on suit (la seule
  /// porte que la base ouvre). Au retour, on rafraichit la liste.
  void _newMessage() {
    Navigator.of(context)
        .push(AppPageRoute(builder: (_) => const NewMessageScreen()))
        .then((_) {
      ref.invalidate(directConversationsProvider);
      ref.invalidate(unreadConversationIdsProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final conversations = ref.watch(directConversationsProvider);
    final unreadIds =
        ref.watch(unreadConversationIdsProvider).asData?.value ??
            const <String>{};
    final query = _search.text.trim().toLowerCase();

    return PopScope(
      // En panneau, le retour systeme ne doit pas sortir de l'accueil : on
      // l'intercepte pour refermer le panneau. En route, comportement normal.
      canPop: widget.onClose == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) widget.onClose?.call();
      },
      child: Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        // En panneau, pas de route a depiler : la fleche referme le panneau.
        leading: widget.onClose == null
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    color: Colors.white, size: 20),
                onPressed: widget.onClose,
              ),
        title: Text(l.messages, style: AppText.h3),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square, color: Colors.white, size: 22),
            onPressed: _newMessage,
            tooltip: l.newMessage,
          ),
        ],
      ),
      body: conversations.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (_, _) => _refreshable(_empty(context, l.messagesLoadFailed)),
        data: (items) {
          if (items.isEmpty) {
            return _refreshable(_empty(context, l.noMessagesYet));
          }
          // Filtre sur le nom et le pseudo de l'autre membre.
          final shown = query.isEmpty
              ? items
              : items.where((c) {
                  final n = (c['other_name'] as String? ?? '').toLowerCase();
                  final u =
                      (c['other_username'] as String? ?? '').toLowerCase();
                  return n.contains(query) || u.contains(query);
                }).toList();
          return Column(children: [
            _searchField(l),
            Expanded(
              child: _refreshable(
                shown.isEmpty
                    ? _empty(context, l.shareNoMatch)
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                        itemCount: shown.length,
                        separatorBuilder: (_, _) => Divider(
                          height: 1,
                          color: Colors.white.withValues(alpha: 0.07),
                        ),
                        itemBuilder: (context, index) {
                    final item = shown[index];
                    // Pas d'autre membre : il a supprime son compte. La
                    // conversation reste, son identite non.
                    final deleted = item['other_user_id'] == null;
                    final name = (item['other_name'] as String?)?.trim() ?? '';
                    final username = item['other_username'] as String? ?? '';
                    final title = deleted
                        ? l.deletedAccount
                        : name.isNotEmpty
                            ? name
                            : (username.isNotEmpty ? '@$username' : l.userLabel);
                    final avatar =
                        deleted ? '' : item['other_avatar'] as String? ?? '';
                    final convId = item['conversation_id'] as String;
                    final unread = unreadIds.contains(convId);
                    // Un partage sans mot n'a pas de texte a montrer.
                    final preview =
                        (item['last_message'] as String? ?? '').trim().isEmpty
                            ? l.sharedSomething
                            : item['last_message'] as String;
                    return InkWell(
                      onTap: () async {
                        await Navigator.of(context).push(
                          AppPageRoute(
                            builder: (_) => DirectMessageThreadScreen(
                              conversationId: convId,
                              recipientName: title,
                              recipientAvatar: avatar,
                            ),
                          ),
                        );
                        ref.invalidate(directConversationsProvider);
                        ref.invalidate(unreadConversationIdsProvider);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            _Avatar(url: avatar, name: title),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppText.bodySm.copyWith(
                                            color: Colors.white,
                                            fontWeight: unread
                                                ? FontWeight.w800
                                                : FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Pastille d'etat non lu — affichee
                                      // seulement si la conversation en porte un
                                      // (notification `direct_message` non lue).
                                      if (unread) ...[
                                        Container(
                                          width: 7,
                                          height: 7,
                                          decoration: const BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                      ],
                                      Text(
                                        AppDates.messageListTime(
                                          context,
                                          item['last_message_at'] as String?,
                                        ),
                                        style: AppText.micro.copyWith(
                                          color: unread
                                              ? AppColors.lavenderLight
                                              : AppColors.textLow,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    preview,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.caption.copyWith(
                                      color: unread
                                          ? AppColors.textMed
                                          : AppColors.textLow,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                        },
                      ),
              ),
            ),
          ]);
        },
      ),
      ),
    );
  }

  /// Enveloppe la liste (ou un etat vide) dans un « tirer pour rafraichir ».
  Widget _refreshable(Widget child) => RefreshIndicator(
        color: AppColors.primary,
        backgroundColor: AppColors.card,
        onRefresh: () async {
          ref.invalidate(directConversationsProvider);
          await ref.read(directConversationsProvider.future);
        },
        child: child,
      );

  Widget _searchField(AppLocalizations l) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
        child: TextField(
          controller: _search,
          onChanged: (_) => setState(() {}),
          style: AppText.bodySm.copyWith(color: Colors.white),
          decoration: InputDecoration(
            hintText: l.messagesSearchHint,
            prefixIcon: Icon(Icons.search, color: AppColors.textLow),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );

  Widget _empty(BuildContext context, String text) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 140),
    children: [
      Icon(FontAwesomeIcons.comments.data, size: 40, color: AppColors.textFaint),
      const SizedBox(height: 12),
      Text(
        text,
        textAlign: TextAlign.center,
        style: AppText.bodySm.copyWith(color: AppColors.textLow),
      ),
    ],
  );
}

class DirectMessageThreadScreen extends ConsumerStatefulWidget {
  final String conversationId;
  final String recipientName;
  final String recipientAvatar;

  const DirectMessageThreadScreen({
    super.key,
    required this.conversationId,
    required this.recipientName,
    required this.recipientAvatar,
  });

  @override
  ConsumerState<DirectMessageThreadScreen> createState() =>
      _DirectMessageThreadScreenState();
}

class _DirectMessageThreadScreenState
    extends ConsumerState<DirectMessageThreadScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  bool _sending = false;
  bool _didInitialScroll = false;

  /// Nombre de messages au dernier rendu, pour reperer l'arrivee d'un message
  /// de l'autre personne. L'envoi, lui, descend deja de son cote.
  int _lastCount = 0;

  @override
  void initState() {
    super.initState();
    // Ouvrir la conversation, c'est la lire : sa pastille disparaît.
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => markConversationRead(ref, widget.conversationId));
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Une publication, un événement ou un billet transféré : la carte seule,
  /// alignée du côté de qui l'a envoyée, puis le commentaire éventuel dans
  /// une bulle ordinaire (pour un billet, le mot est dans la carte), puis
  /// l'heure.
  Widget _sharedMessage(Map<String, dynamic> message, bool isMine,
      String sharedKind, String body) {
    final card = sharedKind == 'ticket'
        ? TicketMessageCard(
            isMine: isMine,
            otherName: widget.recipientName,
            eventId: message['event_id'] as String?,
            ticketId: message['ticket_id'] as String?,
            note: body,
          )
        : SharedContentCard(
            kind: sharedKind,
            contentId: (sharedKind == 'post'
                ? message['post_id']
                : message['event_id']) as String?,
          );
    final showBody = body.isNotEmpty && sharedKind != 'ticket';
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: isMine
            ? null
            : () => showReportSheet(
                  context,
                  targetType: 'message',
                  targetId: message['id'] as String,
                ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment:
                isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              card,
              if (showBody) ...[
                const SizedBox(height: 6),
                Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.sizeOf(context).width * 0.78,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isMine ? AppColors.messageMine : AppColors.card,
                    border: isMine ? null : Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(body,
                      style: AppText.bodySm.copyWith(color: Colors.white)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Une bulle de message ordinaire : les siens en violet adouci à droite,
  /// ceux de l'autre sur une surface mate à gauche. L'appui long signale (pas
  /// de bouton visible : une messagerie couverte d'icônes de dénonciation
  /// prend un ton de surveillance, alors que le cas courant est banal ; le
  /// geste reste découvrable, et le blocage existe déjà sur le profil).
  Widget _bubbleFor(Map<String, dynamic> message, String currentUserId) {
    final isMine = message['sender_id'] == currentUserId;
    final sharedKind = message['shared_kind'] as String?;
    final body = (message['body'] as String? ?? '').trim();
    // Un contenu partagé (publication, événement, billet) s'affiche seul, hors
    // de la bulle, comme sur Instagram : dans une bulle, la photo était réduite
    // à une vignette.
    if (sharedKind != null) {
      return _sharedMessage(message, isMine, sharedKind, body);
    }
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: isMine
            ? null
            : () => showReportSheet(
                  context,
                  targetType: 'message',
                  targetId: message['id'] as String,
                ),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.78,
          ),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isMine ? AppColors.messageMine : AppColors.card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            body,
            style: AppText.bodySm.copyWith(color: Colors.white, height: 1.35),
          ),
        ),
      ),
    );
  }

  /// Le trait avec la date au centre, posé entre deux journées.
  Widget _daySeparator(String? iso) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(children: [
          Expanded(
              child: Divider(
                  color: Colors.white.withValues(alpha: 0.08), height: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              AppDates.daySeparator(context, iso),
              style: AppText.micro.copyWith(
                  color: AppColors.textLow, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
              child: Divider(
                  color: Colors.white.withValues(alpha: 0.08), height: 1)),
        ]),
      );

  Future<void> _send() async {
    final body = _controller.text.trim();
    if (body.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await sendDirectMessage(widget.conversationId, body);
      _controller.clear();
      ref.invalidate(directConversationsProvider);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        }
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).messageSendFailed),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  /// Voir le profil, signaler, bloquer. Le signalement d'un message précis
  /// reste à l'appui long sur la bulle ; ici, c'est la personne.
  Widget _peerMenu(AppLocalizations l, String peerId) {
    PopupMenuItem<String> item(String v, IconData icon, String label,
            {bool danger = false}) =>
        PopupMenuItem(
          value: v,
          child: Row(
            children: [
              Icon(icon,
                  size: 18,
                  color: danger ? AppColors.error : AppColors.textMed),
              const SizedBox(width: 12),
              Text(label,
                  style: AppText.bodySm.copyWith(
                      color: danger ? AppColors.error : Colors.white)),
            ],
          ),
        );
    return PopupMenuButton<String>(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      position: PopupMenuPosition.under,
      icon: Icon(Icons.more_horiz, color: AppColors.textMed),
      tooltip: l.conversationOptions,
      onSelected: (v) async {
        if (v == 'profile') {
          await Navigator.of(context).push(AppPageRoute(
              builder: (_) => ProfileScreen(userId: peerId)));
        } else if (v == 'report') {
          await showReportSheet(context, targetType: 'user', targetId: peerId);
        } else if (v == 'block') {
          final blocked = await confirmBlockUser(context, ref, userId: peerId);
          if (blocked && mounted) {
            // Un blocage ferme la conversation des deux cotes : on la quitte.
            ref.invalidate(directConversationsProvider);
            showAppSnack(context, l.userBlocked);
            Navigator.of(context).pop();
          }
        }
      },
      itemBuilder: (_) => [
        item('profile', Icons.person_outline, l.viewProfile),
        item('report', Icons.flag_outlined, l.report),
        item('block', Icons.block, l.block, danger: true),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final messages = ref.watch(directMessagesProvider(widget.conversationId));
    ref.listen(directMessagesProvider(widget.conversationId), (_, next) {
      if (!next.hasValue) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        }
      });
    });
    final currentUserId = ref.watch(currentUserIdProvider) ?? '';
    // En cas de doute (chargement, erreur reseau), on laisse ecrire : la base
    // refusera de toute facon un envoi vers un compte supprime.
    final info =
        ref.watch(directConversationProvider(widget.conversationId)).value;
    final open = info?.open ?? true;
    final peerId = info?.peerId;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        titleSpacing: 0,
        // Un filet sous l'en-tete, comme dans la maquette : il detache le nom
        // du fil sans peser.
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
              height: 1, color: Colors.white.withValues(alpha: 0.08)),
        ),
        actions: [
          // Rien a proposer quand l'autre a supprime son compte.
          if (peerId != null) _peerMenu(l, peerId),
        ],
        title: Row(
          children: [
            _Avatar(
              url: widget.recipientAvatar,
              name: widget.recipientName,
              size: 34,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                widget.recipientName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.h4.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, _) => Center(
                child: Text(
                  l.messagesLoadFailed,
                  style: AppText.bodySm.copyWith(color: AppColors.textLow),
                ),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      l.startConversation,
                      style: AppText.bodySm.copyWith(color: AppColors.textLow),
                    ),
                  );
                }
                if (!_didInitialScroll) {
                  _didInitialScroll = true;
                  _lastCount = items.length;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (_scrollController.hasClients) {
                      _scrollController.jumpTo(
                        _scrollController.position.maxScrollExtent,
                      );
                    }
                  });
                } else if (items.length > _lastCount) {
                  _lastCount = items.length;
                  // Un message arrivé pendant qu'on lit est déjà lu : sans
                  // ça, la pastille reviendrait sur une conversation ouverte.
                  WidgetsBinding.instance.addPostFrameCallback(
                      (_) => markConversationRead(ref, widget.conversationId));
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!_scrollController.hasClients) return;
                    final pos = _scrollController.position;
                    // Seulement si la personne lisait deja le bas. La ramener
                    // de force pendant qu'elle remonte l'historique serait
                    // pire que de ne rien faire. Le seuil se mesure APRES
                    // l'ajout : s'il ne reste qu'une bulle sous elle, c'est
                    // qu'elle y etait.
                    if (pos.maxScrollExtent - pos.pixels < 160) {
                      _scrollController.animateTo(
                        pos.maxScrollExtent,
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOut,
                      );
                    }
                  });
                }
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final message = items[index];
                    // Un separateur de date uniquement au changement de jour.
                    final showDate = index == 0 ||
                        AppDates.differentDay(
                          items[index - 1]['created_at'] as String?,
                          message['created_at'] as String?,
                        );
                    final bubble = _bubbleFor(message, currentUserId);
                    if (!showDate) return bubble;
                    return Column(
                      children: [
                        _daySeparator(message['created_at'] as String?),
                        bubble,
                      ],
                    );
                  },
                );
              },
            ),
          ),
          if (!open)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
                child: Text(
                  l.conversationClosed,
                  textAlign: TextAlign.center,
                  style: AppText.caption.copyWith(color: AppColors.textLow),
                ),
              ),
            )
          else
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(26),
                ),
                padding: const EdgeInsets.fromLTRB(18, 2, 6, 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        minLines: 1,
                        maxLines: 5,
                        maxLength: 2000,
                        textCapitalization: TextCapitalization.sentences,
                        style: AppText.bodySm.copyWith(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: l.messageHint,
                          hintStyle: AppText.bodySm
                              .copyWith(color: AppColors.textFaint),
                          counterText: '',
                          isCollapsed: true,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton.filled(
                      onPressed: _sending ? null : _send,
                      visualDensity: VisualDensity.compact,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      icon: _sending
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.send_rounded, size: 20),
                      tooltip: l.sendMessage,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String url;
  final String name;
  final double size;

  const _Avatar({required this.url, required this.name, this.size = 48});

  @override
  Widget build(BuildContext context) {
    final initial = name.isEmpty ? '?' : name[0].toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: AppColors.primary.withValues(alpha: 0.2),
      child: Text(
        initial,
        style: AppText.bodySm.copyWith(color: AppColors.lavenderLight),
      ),
    );
    return ClipOval(
      child: url.isEmpty
          ? fallback
          : CachedNetworkImage(
              imageUrl: url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              placeholder: (_, _) => fallback,
              errorWidget: (_, _, _) => fallback,
            ),
    );
  }
}
