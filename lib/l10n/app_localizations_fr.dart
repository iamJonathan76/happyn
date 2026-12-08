// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get sectionAccount => 'Compte';

  @override
  String get sectionSocial => 'Social';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get pushNotificationsToggle => 'Notifications poussées';

  @override
  String get sectionMyActivity => 'Mon activité';

  @override
  String get sectionOrganizerTools => 'Outils organisateur';

  @override
  String get sectionSupport => 'Assistance';

  @override
  String get sectionLegal => 'Légal';

  @override
  String get profileTabEvents => 'Événements';

  @override
  String get profileTabPosts => 'Publications';

  @override
  String get sectionAbout => 'À propos';

  @override
  String get sectionAccountActions => 'Actions du compte';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get preferences => 'Préférences';

  @override
  String get notificationPreferences => 'Préférences de notifications';

  @override
  String get language => 'Langue';

  @override
  String get friends => 'Amis';

  @override
  String get following => 'Abonnements';

  @override
  String get followers => 'Abonnés';

  @override
  String get messages => 'Messages';

  @override
  String get messageAction => 'Message';

  @override
  String get reportViewEvent => 'Voir l\'événement';

  @override
  String get noMessagesYet =>
      'Aucun message. Touche ✎ en haut pour démarrer une conversation.';

  @override
  String get messagesLoadFailed =>
      'Impossible de charger les messages. Fais glisser vers le bas pour réessayer.';

  @override
  String get messagesSearchHint => 'Rechercher une conversation';

  @override
  String get newMessage => 'Nouveau message';

  @override
  String get newMessageEmpty => 'Suis des gens pour pouvoir leur écrire.';

  @override
  String get userLabel => 'Utilisateur';

  @override
  String get startConversation => 'Dis bonjour pour démarrer la conversation.';

  @override
  String get messageHint => 'Écrire un message…';

  @override
  String get sendMessage => 'Envoyer';

  @override
  String get messageSendFailed => 'Message non envoyé. Réessaie.';

  @override
  String get messageStartFailed =>
      'Impossible de démarrer la conversation. Réessaie.';

  @override
  String get blockedUsers => 'Utilisateurs bloqués';

  @override
  String get savedEvents => 'Événements enregistrés';

  @override
  String get eventHistory => 'Historique des événements';

  @override
  String get favoriteOrganizers => 'Organisateurs favoris';

  @override
  String get myEvents => 'Mes événements';

  @override
  String get payouts => 'Versements';

  @override
  String get helpCenter => 'Centre d\'aide';

  @override
  String get contactSupport => 'Contacter le support';

  @override
  String get reportProblem => 'Signaler un problème';

  @override
  String get appVersion => 'Version de l\'app';

  @override
  String get aboutHappyn => 'À propos de HAPPYN';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get soon => 'Bientôt';

  @override
  String comingSoon(String label) {
    return '$label — bientôt disponible';
  }

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get logIn => 'Se connecter';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get welcomeBack => 'Bon retour 👋';

  @override
  String get joinExperience => 'Rejoins l\'expérience 🎉';

  @override
  String get fullName => 'Nom complet';

  @override
  String get emailAddress => 'Adresse e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get dateOfBirth => 'Date de naissance';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get orEmail => 'ou par e-mail';

  @override
  String get appleSignInSoon => 'Connexion Apple bientôt disponible';

  @override
  String get passwordResetSoon =>
      'Réinitialisation du mot de passe — bientôt disponible';

  @override
  String get bySigningUpAgree => 'En t\'inscrivant, tu acceptes nos ';

  @override
  String get termsWord => 'Conditions';

  @override
  String get andConnector => ' et notre ';

  @override
  String get privacyWord => 'Politique de confidentialité';

  @override
  String get errFillAllFields => 'Veuillez remplir tous les champs requis';

  @override
  String get errEnterName => 'Veuillez entrer votre nom';

  @override
  String get errEnterDob => 'Veuillez entrer votre date de naissance';

  @override
  String errMinAccountAge(int age) {
    return 'Vous devez avoir au moins $age ans pour utiliser HAPPYN';
  }

  @override
  String get accountCreatedCheckEmail =>
      'Compte créé. Vérifiez votre e-mail pour confirmer votre compte.';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get searchHint => 'Rechercher événements, artistes, lieux...';

  @override
  String eventsToDiscover(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements à découvrir',
      one: '1 événement à découvrir',
      zero: 'Aucun événement à découvrir',
    );
    return '$_temp0';
  }

  @override
  String get forYou => 'Pour toi';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get couldNotLoadEvents => 'Impossible de charger les événements';

  @override
  String get noEventsYet =>
      'Aucun événement pour l\'instant — crée le premier ! 🎉';

  @override
  String get categoryAll => 'Tout';

  @override
  String get free => 'Gratuit';

  @override
  String get discoverTitle => 'Découvrir';

  @override
  String get haveACode => 'Un code ?';

  @override
  String get searchHintDiscover => 'Événements, lieux, artistes...';

  @override
  String get filterTonight => 'Ce soir';

  @override
  String eventsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements trouvés',
      one: '1 événement trouvé',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get noEventsInCategory =>
      'Aucun événement dans cette catégorie pour l\'instant';

  @override
  String get tryDifferentSearch =>
      'Essayez une autre recherche ou un autre filtre';

  @override
  String get actionFailed => 'Échec de l\'action. Veuillez réessayer.';

  @override
  String get publish => 'Publier';

  @override
  String get unpublish => 'Dépublier';

  @override
  String get cancelEvent => 'Annuler l\'événement';

  @override
  String get cancelEventTitle => 'Annuler cet événement ?';

  @override
  String cancelEventBodyWithSales(int count, String amount) {
    return '$count billets vendus. L\'annulation rembourse $amount aux acheteurs et ne peut pas être annulée — un événement qui a eu des ventes ne revient jamais.';
  }

  @override
  String eventCancelledRefunded(int count) {
    return 'Événement annulé. $count billets remboursés.';
  }

  @override
  String eventCancelledPartly(int refunded, int failed) {
    return 'Événement annulé. $refunded remboursés, $failed en échec — rouvre cet écran et relance l\'annulation pour réessayer.';
  }

  @override
  String get restoreEvent => 'Remettre en brouillon';

  @override
  String get eventRestoredMsg =>
      'De retour dans les brouillons. Publie-le quand tu veux.';

  @override
  String get errAlreadyPaidOut =>
      'Cet événement a déjà été versé : il ne peut plus être annulé ici. Écris-nous, on règle ça avec toi.';

  @override
  String get errEventHadSales =>
      'Cet événement a eu des ventes : il ne peut pas revenir. Crée-en un nouveau.';

  @override
  String get cancelEventBody =>
      'Les détenteurs de billets seront notifiés et l\'événement sera marqué comme annulé. C\'est irréversible.';

  @override
  String get keep => 'Conserver';

  @override
  String get eventCancelledMsg => 'Événement annulé';

  @override
  String get eventPublishedMsg => 'Événement publié';

  @override
  String get eventUnpublishedMsg => 'Événement dépublié';

  @override
  String get tbd => 'À définir';

  @override
  String ticketRefunded(String amount) {
    return 'Remboursé $amount — compte 5 à 10 jours ouvrables avant de le voir sur ta carte.';
  }

  @override
  String get ticketRefundPending => 'Remboursement en route.';

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get statusEnded => 'Terminé';

  @override
  String get statusUnpublished => 'Dépublié';

  @override
  String get ctaUnavailable => 'Indisponible';

  @override
  String get eventEnded => 'Événement terminé';

  @override
  String get aboutThisEvent => 'À propos de l\'événement';

  @override
  String get startingFrom => 'À partir de';

  @override
  String get scanTickets => 'Scanner les billets';

  @override
  String get organizerBadge => 'Organisateur';

  @override
  String get privateEventNeedsCode =>
      'Cet événement est privé. Entre ton code d\'invitation pour l\'ouvrir.';

  @override
  String get postsVisibilityLabel => 'Photos de l\'événement';

  @override
  String get postsInviteesOnly => 'Entre invités';

  @override
  String get postsPublicOption => 'Publiques';

  @override
  String get postsVisibilityHelp =>
      'Qui peut voir les photos publiées sur cet événement. Dans les deux cas l\'événement reste invisible dans Discover — personne ne peut s\'y inviter sans ton code.';

  @override
  String get onInvitationChip => 'Sur invitation';

  @override
  String get filterMyConnections => 'Mes connexions';

  @override
  String get noConnectionEvents =>
      'Aucun événement de tes connexions pour l\'instant. Suivez-vous mutuellement, et les événements qu\'elles choisissent de partager apparaîtront ici.';

  @override
  String supportNoMailApp(String email) {
    return 'Aucune app de courriel trouvée. Écris-nous à $email';
  }

  @override
  String get resetSendTitle => 'Réinitialiser ton mot de passe';

  @override
  String get resetSendBody =>
      'On t\'envoie un lien par courriel pour choisir un nouveau mot de passe. Entre l\'adresse utilisée à l\'inscription.';

  @override
  String get resetSendAction => 'Envoyer le lien';

  @override
  String get resetSent =>
      'Si cette adresse a un compte, un lien vient de partir. Regarde ta boîte de réception et tes indésirables.';

  @override
  String get resetFailed =>
      'L\'envoi du courriel a échoué. Le problème vient de nous, pas de toi — réessaie dans quelques minutes.';

  @override
  String get resetNeedEmail => 'Entre d\'abord ton adresse courriel.';

  @override
  String get soldLabel => 'Billets vendus';

  @override
  String soldOfTotal(int sold, int total) {
    return '$sold / $total';
  }

  @override
  String get moderation => 'Modération';

  @override
  String get reportSeeDetails => 'Voir le détail';

  @override
  String get reportTargetGone =>
      'Ce contenu n\'existe plus. Il a sans doute déjà été retiré.';

  @override
  String reportTicketsSold(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count billets vendus',
      one: '1 billet vendu',
      zero: 'Aucun billet vendu',
    );
    return '$_temp0';
  }

  @override
  String reportAuthorActivity(int posts, int events) {
    return '$posts publications · $events événements';
  }

  @override
  String get reportPrivateEvent => 'Événement privé';

  @override
  String reportLikes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count j\'aime',
      one: '1 j\'aime',
      zero: 'Aucun j\'aime',
    );
    return '$_temp0';
  }

  @override
  String get moderationQueue => 'Signalements à traiter';

  @override
  String get noReports => 'Rien à traiter. La file est vide.';

  @override
  String get reportedEvent => 'Événement';

  @override
  String get reportedPost => 'Publication';

  @override
  String get reportedMessage => 'Message';

  @override
  String get reportMessage => 'Signaler ce message';

  @override
  String get reportConversationBefore => 'JUSTE AVANT';

  @override
  String get reportedUser => 'Compte';

  @override
  String get actionRemove => 'Retirer le contenu';

  @override
  String get actionSuspend => 'Suspendre le compte';

  @override
  String get actionDismiss => 'Non fondé';

  @override
  String get actionDone => 'Signalement traité';

  @override
  String reportedBy(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get moderationFailed => 'Action échouée. Rien n\'a été modifié.';

  @override
  String get adminRemoveConfirm =>
      'Retirer ce contenu en tant que modérateur ? L\'auteur n\'est pas prévenu, et l\'action est inscrite au journal de modération.';

  @override
  String get contentRemoved => 'Contenu retiré';

  @override
  String get cancelTicket => 'Annuler mon billet';

  @override
  String get cancelTicketTitle => 'Annuler ce billet ?';

  @override
  String cancelTicketBodyPaid(String amount, String fee) {
    return 'Ta place est rendue et $amount est remboursé sur la carte utilisée ($fee de frais de service ne sont pas remboursables). Un remboursement met généralement 5 à 10 jours ouvrables à apparaître.';
  }

  @override
  String get cancelTicketBodyFree =>
      'Ta place est rendue et redevient disponible pour les autres.';

  @override
  String get cancelTicketConfirm => 'Annuler mon billet';

  @override
  String get cancelTicketKeep => 'Le garder';

  @override
  String get cancelTicketDone => 'Billet annulé';

  @override
  String get cancelTicketDoneRefund =>
      'Billet annulé. Le remboursement est en route.';

  @override
  String cancelUntil(String date) {
    return 'Annulation possible jusqu\'au $date';
  }

  @override
  String buyRefundTerms(String date, String fee) {
    return 'Remboursable jusqu\'au $date, moins $fee de frais de service par billet. Remboursement intégral si l\'organisateur annule.';
  }

  @override
  String get buyNoRefund =>
      'Billets non remboursables, sauf si l\'organisateur annule l\'événement : remboursement intégral.';

  @override
  String ticketServiceFee(String fee) {
    return 'Frais de service non remboursables : $fee';
  }

  @override
  String get cancelErrDeadline =>
      'Le délai d\'annulation pour cet événement est dépassé.';

  @override
  String get cancelErrNotAllowed =>
      'L\'organisateur n\'autorise pas l\'annulation pour cet événement.';

  @override
  String get cancelErrRefund =>
      'Le remboursement n\'a pas pu être effectué, ton billet est donc resté intact. Réessaie ou écris-nous.';

  @override
  String get cancelErrGeneric =>
      'Impossible d\'annuler ce billet. Rien n\'a été modifié.';

  @override
  String get cancellationWindow => 'Délai d\'annulation';

  @override
  String get cancellationWindowHelp =>
      'Combien de temps avant l\'événement un acheteur peut annuler et être remboursé. Choisis « Aucune annulation » pour le refuser.';

  @override
  String get cancellationNone => 'Aucune annulation';

  @override
  String cancellationHours(int hours) {
    return '$hours h avant';
  }

  @override
  String get cancellation7Days => '7 jours avant';

  @override
  String get addressLabel => 'Adresse exacte';

  @override
  String get addressHint => 'Commence à taper une adresse…';

  @override
  String get addressSearching => 'Recherche…';

  @override
  String get addressNoResult =>
      'Aucune adresse trouvée. Vérifie l\'orthographe, ou essaie la rue et la ville.';

  @override
  String get addressChange => 'Modifier';

  @override
  String get addressConfirmed => 'Adresse confirmée';

  @override
  String get addressPrivateNotice =>
      'Pour un événement privé, l\'adresse exacte n\'est révélée qu\'aux personnes qui ont un billet. Le nom du lieu ci-dessous reste public.';

  @override
  String get addressRevealedWithTicket =>
      'Adresse exacte révélée une fois le billet obtenu';

  @override
  String get errEndBeforeStart => 'La fin doit venir après le début.';

  @override
  String get errPickAddress =>
      'Choisis une adresse dans les suggestions pour qu\'on puisse placer ton événement sur la carte.';

  @override
  String get nearYouTitle => 'Autour de toi';

  @override
  String get nearYouIntro => 'Découvre ce qui se passe près de toi';

  @override
  String get nearYouIntroBody =>
      'Autorise HAPPYN à utiliser ta position pour voir les événements à proximité. Tu peux aussi simplement choisir une ville.';

  @override
  String get useMyLocation => 'Utiliser ma position';

  @override
  String get chooseACity => 'Choisir une ville';

  @override
  String get chooseYourCity => 'Choisis ta ville';

  @override
  String get citySearchHint => 'Cherche une ville';

  @override
  String get citySearchEmpty =>
      'Tape le nom d\'une ville pour voir les événements autour.';

  @override
  String get citySearchNoResults => 'Aucune ville trouvée.';

  @override
  String eventsAround(String city) {
    return 'Événements autour de $city';
  }

  @override
  String eventsIn(String city) {
    return 'Événements à $city';
  }

  @override
  String kmAway(String km) {
    return 'à $km km';
  }

  @override
  String get locationRefused =>
      'Pas de souci — choisis plutôt une ville et on te montre ce qui s\'y passe.';

  @override
  String get nothingNearby => 'Rien autour de toi pour l\'instant 👀';

  @override
  String get nothingNearbyBody =>
      'La communauté HAPPYN grandit encore dans ton coin.';

  @override
  String get exploreAllEvents => 'Voir tous les événements';

  @override
  String get changeLocation => 'Changer de localisation';

  @override
  String get locationSection => 'Localisation';

  @override
  String get locationUsingGps => 'Position de l\'appareil';

  @override
  String locationUsingCity(String city) {
    return '$city';
  }

  @override
  String get locationNotSet => 'Non définie';

  @override
  String get manageEvent => 'Gérer';

  @override
  String get manageEventTitle => 'Gérer l\'événement';

  @override
  String get overviewSection => 'Vue d\'ensemble';

  @override
  String get ticketsSoldLabel => 'Billets vendus';

  @override
  String get checkedInLabel => 'Entrées';

  @override
  String get grossSalesLabel => 'Ventes brutes';

  @override
  String get byTierSection => 'Par type de billet';

  @override
  String soldOfCapacity(int sold, int total) {
    return '$sold sur $total';
  }

  @override
  String noCapacity(int sold) {
    return '$sold vendus';
  }

  @override
  String get remainingSection => 'Places restantes';

  @override
  String remainingLabel(int count) {
    return '$count restants';
  }

  @override
  String get attendeesSection => 'Participants';

  @override
  String get attendeeSearch => 'Chercher un nom…';

  @override
  String get noAttendeesYet => 'Personne n\'a encore de billet.';

  @override
  String get attendeeNotFound => 'Aucun participant ne correspond.';

  @override
  String get checkedInBadge => 'Entré';

  @override
  String get notCheckedInBadge => 'Attendu';

  @override
  String get openScanner => 'Scanner les billets';

  @override
  String get attendeePrivacyNote =>
      'Tu vois qui détient un billet pour ton événement, pour pouvoir laisser entrer quelqu\'un dont le téléphone est mort. Les adresses courriel ne sont jamais communiquées.';

  @override
  String get getTickets => 'Obtenir des billets';

  @override
  String get freeEntry => 'Entrée gratuite';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notifToday => 'Aujourd\'hui';

  @override
  String get notifYesterday => 'Hier';

  @override
  String get notifThisWeek => 'Cette semaine';

  @override
  String get notifEarlier => 'Plus tôt';

  @override
  String get rateAction => 'Noter';

  @override
  String get markAllRead => 'Tout marquer comme lu';

  @override
  String get viewEvent => 'Voir l\'événement';

  @override
  String get allCaughtUp => 'Tu es à jour';

  @override
  String get notifEmptyBody =>
      'Les annulations et changements d\'événements apparaîtront ici.';

  @override
  String get timeNow => 'à l\'instant';

  @override
  String timeMinutesShort(int m) {
    return '$m min';
  }

  @override
  String timeHoursShort(int h) {
    return '$h h';
  }

  @override
  String timeDaysShort(int d) {
    return '$d j';
  }

  @override
  String timeWeeksShort(int w) {
    return '$w sem';
  }

  @override
  String get createEventTitle => 'Créer un événement';

  @override
  String get editEventTitle => 'Modifier l\'événement';

  @override
  String get generalAdmission => 'Admission générale';

  @override
  String get tierNameHint => 'Nom du tarif (ex. VIP)';

  @override
  String get qtyHint => 'Qté ex. 100';

  @override
  String get youReceiveLabel => 'TU REÇOIS';

  @override
  String get buyerPaysLabel => 'L\'ACHETEUR PAIE';

  @override
  String feeBreakdown(String processing, String platform) {
    return 'Frais de paiement $processing · Commission HAPPYN $platform';
  }

  @override
  String youReceiveApprox(String amount) {
    return 'Tu recevras environ $amount par billet';
  }

  @override
  String priceTooLow(String amount) {
    return 'Trop bas pour couvrir les frais. Minimum $amount.';
  }

  @override
  String get roundUpTo => 'Arrondir à';

  @override
  String get createTicketsAvailable => 'Billets disponibles';

  @override
  String get createMaxPerPerson => 'Maximum par personne';

  @override
  String eventWhen(String date, String time) {
    return '$date à $time';
  }

  @override
  String get priceFreeHint => '0 = gratuit';

  @override
  String tierSoldInfo(int sold) {
    return '$sold vendus · quantité min $sold';
  }

  @override
  String get maxPerPersonHint => 'Max/pers. (0=∞)';

  @override
  String mustBeOrganizerAge(int age) {
    return 'Vous devez avoir $age ans ou plus pour organiser un événement';
  }

  @override
  String get errEnterTitle => 'Veuillez entrer un titre';

  @override
  String get errEnterCity => 'Veuillez entrer une ville';

  @override
  String errQtyBelowSold(String name, int sold) {
    return '« $name » : la quantité ne peut pas être inférieure à $sold vendus';
  }

  @override
  String get errKeepOneTier => 'Gardez au moins un tarif de billet';

  @override
  String get errAddOneTier =>
      'Ajoutez au moins un tarif de billet (nom + quantité)';

  @override
  String get eventUpdated => 'Événement mis à jour ✓';

  @override
  String get eventCreated => 'Événement créé avec succès ! 🎉';

  @override
  String errGeneric(String msg) {
    return 'Erreur : $msg';
  }

  @override
  String inviteShareText(String title, String code) {
    return 'Rejoins mon événement « $title » sur HAPPYN 🎟️\nOuvre l\'app → « Un code ? » → entre : $code';
  }

  @override
  String get privateEventCreated => 'Événement privé créé 🎉';

  @override
  String get privateEventCreatedBody =>
      'Seules les personnes ayant ce code peuvent trouver et rejoindre ton événement.';

  @override
  String get codeCopied => 'Code copié ✓';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get inviteCopied => 'Invitation copiée — colle-la où tu veux ✓';

  @override
  String get share => 'Partager';

  @override
  String get done => 'Terminé';

  @override
  String get eventTitleLabel => 'Titre de l\'événement *';

  @override
  String get categoryLabel => 'Catégorie *';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get descriptionHint => 'Parle de ton événement...';

  @override
  String get locationLabel => 'Lieu *';

  @override
  String get dateTimeLabel => 'Date et heure *';

  @override
  String get startLabel => 'Début';

  @override
  String get endLabel => 'Fin';

  @override
  String get ticketTiersLabel => 'Tarifs de billets *';

  @override
  String get createSectionDetails => 'Détails';

  @override
  String get createSectionTickets => 'Billetterie';

  @override
  String get createSectionMedia => 'Médias';

  @override
  String get createSectionSettings => 'Réglages';

  @override
  String get createVisibilityLabel => 'Visibilité';

  @override
  String get createVisibilityPublic => 'Public';

  @override
  String get createVisibilityPrivate => 'Privé';

  @override
  String get addTier => 'Ajouter un tarif';

  @override
  String get coverImageLabel => 'Image de couverture';

  @override
  String get tapToChoosePhoto => 'Touchez pour choisir une photo de couverture';

  @override
  String get postAddPhoto => 'Photo';

  @override
  String get postAddVideo => 'Vidéo';

  @override
  String get videoPreparing => 'Préparation de la vidéo…';

  @override
  String get videoTrimmedNotice =>
      'Seules les 60 premières secondes seront publiées.';

  @override
  String get videoTrimmedBadge => '60 s max';

  @override
  String get videoBadge => 'Vidéo';

  @override
  String get videoFailed => 'Vidéo impossible à préparer. Réessaie.';

  @override
  String get videoTooLong =>
      'Ta vidéo dépasse 60 s. Raccourcis-la dans ta galerie (60 s max), puis réessaie.';

  @override
  String get dashTitle => 'Mes revenus';

  @override
  String get dashSubtitle => 'Revenu, billets et versements';

  @override
  String get dashWeek => '7 jours';

  @override
  String get dashMonth => '30 jours';

  @override
  String get dashAll => 'Tout';

  @override
  String get dashNetRevenue => 'Revenu net';

  @override
  String get dashTicketsSold => 'Billets vendus';

  @override
  String get dashAttendees => 'Présents';

  @override
  String get dashAttendanceRate => 'Taux de présence';

  @override
  String dashScannedOf(int scanned, int sold) {
    return '$scanned billets scannés sur $sold vendus';
  }

  @override
  String get dashNextPayout => 'Prochain versement';

  @override
  String dashPayoutInDays(int days) {
    return 'Versement dans $days j';
  }

  @override
  String dashDaysShort(int days) {
    return '$days j';
  }

  @override
  String get dashPayoutReady => 'Prêt';

  @override
  String get dashPayoutScheduled => 'Versement 7 jours après l\'événement';

  @override
  String get dashHoldNoScans => 'Retenu · aucun billet scanné';

  @override
  String get dashHoldFirstEvent => 'Retenu · premier événement (vérif.)';

  @override
  String get dashHoldManual => 'Retenu par un administrateur';

  @override
  String dashPaidOn(String date) {
    return 'Versé le $date';
  }

  @override
  String get dashTicketing => 'Billetterie';

  @override
  String get dashPresence => 'Présence';

  @override
  String get dashByEvent => 'Par événement';

  @override
  String get dashFree => 'Gratuit';

  @override
  String get dashNoEvents => 'Aucun événement pour cette période';

  @override
  String get coverOptional =>
      'Optionnel — une image par défaut est utilisée si vous passez.';

  @override
  String get eventVideoLabel => 'Vidéo pour le fil';

  @override
  String get eventVideoHelp =>
      'Choisis une vidéo de ta galerie. Elle sera publiée dans le fil de l\'événement avec les commentaires activés. Les réglages de confidentialité de l\'événement restent appliqués.';

  @override
  String get chooseEventVideo => 'Choisir une vidéo';

  @override
  String get removeEventVideo => 'Supprimer la vidéo';

  @override
  String get ageRequirementLabel => 'Exigence d\'âge';

  @override
  String get allAges => 'Tous âges';

  @override
  String get ageRequirementHelp =>
      'Les participants en dessous de l\'âge sont bloqués au paiement. La vérification finale se fait à la porte par l\'organisateur.';

  @override
  String get privateEventLabel => 'Événement privé';

  @override
  String get privateEventOnHelp =>
      'Masqué de Découvrir. Seules les personnes ayant le code d\'invitation peuvent rejoindre.';

  @override
  String get privateEventOffHelp =>
      'Listé publiquement dans Découvrir pour tout le monde.';

  @override
  String inviteCodeLabel(String code) {
    return 'Code d\'invitation : $code';
  }

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get publishEvent => 'Publier l\'événement';

  @override
  String ageBlockedBody(int minAge) {
    return 'Cet événement est $minAge+. Ton compte ne répond pas à l\'exigence d\'âge, l\'achat de billets est donc impossible.';
  }

  @override
  String get paymentCancelled => 'Paiement annulé';

  @override
  String get errEventEndedTickets =>
      'Cet événement est terminé — les billets sont fermés.';

  @override
  String get errLimitPerPerson =>
      'Tu as atteint la limite par personne pour ce billet.';

  @override
  String get errNotEnoughTickets => 'Désolé, il ne reste pas assez de billets.';

  @override
  String get errSignInAgain => 'Veuillez vous reconnecter.';

  @override
  String get errTicketUnavailable => 'Ce billet n\'est plus disponible.';

  @override
  String get errPaymentsNotSetup =>
      'Les paiements ne sont pas encore configurés.';

  @override
  String get errSomethingWrong =>
      'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get selectTicketType => 'Choisir le type de billet';

  @override
  String onlyLeft(int n) {
    return 'Plus que $n';
  }

  @override
  String get soldOut => 'Épuisé';

  @override
  String get quantity => 'Quantité';

  @override
  String get total => 'Total à payer';

  @override
  String get checkout => 'Payer';

  @override
  String get noTicketsAvailable => 'Aucun billet disponible pour l\'instant';

  @override
  String get organizerNoTickets =>
      'L\'organisateur n\'a pas encore ajouté de billets.';

  @override
  String get qrLoadError =>
      'Impossible de charger le QR de ton billet. Touche pour réessayer.';

  @override
  String get myTicket => 'Mon billet';

  @override
  String get ticketCancelledBanner =>
      'Cet événement a été annulé par l\'organisateur. Ce billet n\'est plus valide.';

  @override
  String get scanAtEntry => 'Scanner à l\'entrée';

  @override
  String get secureCodeRefreshes =>
      'Code sécurisé · se rafraîchit automatiquement';

  @override
  String get ticketDetails => 'Détails du billet';

  @override
  String get labelDate => 'DATE';

  @override
  String get labelType => 'TYPE';

  @override
  String get labelPrice => 'PRIX';

  @override
  String get orderId => 'N° de commande';

  @override
  String get typeLabel => 'Type';

  @override
  String get statusLabel => 'Statut';

  @override
  String get statusValid => 'Valide ✓';

  @override
  String get venueLabel => 'Lieu';

  @override
  String get transferHint => 'Donne ce billet à quelqu\'un que tu suis.';

  @override
  String get transferTicket => 'Transférer le billet';

  @override
  String get transferSheetBody =>
      'Choisis quelqu\'un que tu suis. Le billet quitte ton compte et reçoit un nouveau code QR.';

  @override
  String get sendTicket => 'Envoyer le billet';

  @override
  String get transferErrSelf => 'Ce billet est déjà le tien.';

  @override
  String get transferErrNotTransferable =>
      'Ce billet ne peut plus être transféré.';

  @override
  String get transferErrEventCancelled => 'Cet événement a été annulé.';

  @override
  String get transferErrEventEnded => 'Cet événement est déjà terminé.';

  @override
  String get transferFailed => 'Échec du transfert. Veuillez réessayer.';

  @override
  String get whosGoing => 'Qui y va';

  @override
  String connectionsGoing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes que tu connais y vont',
      one: '1 personne que tu connais y va',
    );
    return '$_temp0';
  }

  @override
  String get attendedLabel => 'Y était';

  @override
  String get showImGoing => 'Montrer à mes connexions que j\'y vais';

  @override
  String get showImGoingHelp =>
      'Les personnes que tu suis mutuellement te verront sur cet événement. Rien n\'est publié et personne n\'est notifié.';

  @override
  String get visibilityUpdated => 'Visibilité mise à jour';

  @override
  String get visibilityFailed => 'Impossible de mettre à jour la visibilité.';

  @override
  String get myEventsTitle => 'Mes événements';

  @override
  String get myEventsEmpty => 'Tu n\'as pas encore créé d\'événement.';

  @override
  String get myEventsEmptyBody =>
      'Quand ce sera fait, tu suivras tes ventes et ton entrée depuis ici.';

  @override
  String get stateDraft => 'Brouillon';

  @override
  String get statePublished => 'Publié';

  @override
  String get stateCancelled => 'Annulé';

  @override
  String get stateFinished => 'Terminé';

  @override
  String get myTicketsTitle => 'Mes billets';

  @override
  String get tabUpcoming => 'À venir';

  @override
  String get tabPast => 'Passés';

  @override
  String get noUpcomingTickets => 'Aucun billet à venir';

  @override
  String get noPastTickets => 'Aucun billet passé';

  @override
  String get discoverAndBuy =>
      'Découvre des événements et achète ton premier billet !';

  @override
  String get viewQR => 'Voir le QR';

  @override
  String get welcomeIn => 'Bienvenue !';

  @override
  String get scanAlreadyScanned => 'Ce billet a déjà été scanné.';

  @override
  String get scanExpired =>
      'Le QR code a expiré. Demande à l\'invité de le rafraîchir.';

  @override
  String get scanNotOrganizer =>
      'Tu n\'es pas l\'organisateur de cet événement.';

  @override
  String get scanInvalid => 'Ce QR code n\'est pas un billet HAPPYN valide.';

  @override
  String get scanNetworkError => 'Erreur réseau. Réessaie.';

  @override
  String get scanNext => 'Scanner le suivant';

  @override
  String get scanTicketsTitle => 'Scanner les billets';

  @override
  String get scanResultAdmitted => 'Admis';

  @override
  String get scanResultAlreadyUsed => 'Déjà utilisé';

  @override
  String get scanResultExpired => 'Expiré';

  @override
  String get scanResultNotAuthorized => 'Non autorisé';

  @override
  String get scanResultInvalid => 'Invalide';

  @override
  String get paymentReceived => 'Paiement reçu ✓';

  @override
  String get issuingTicket => 'Émission de ton billet…';

  @override
  String get almostThere => 'Presque terminé';

  @override
  String get paymentDelayBody =>
      'Ton paiement a été accepté. Ton billet prend un peu plus de temps que d\'habitude. Il apparaîtra bientôt dans Mes billets.';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get statEvents => 'Événements';

  @override
  String get favorites => 'Favoris';

  @override
  String get noFavoritesYet => 'Aucun favori pour l\'instant';

  @override
  String get tapHeartToSave =>
      'Touche le ♥ d\'un événement pour l\'enregistrer ici.';

  @override
  String get noEventsCreated => 'Tu n\'as pas encore créé d\'événement.';

  @override
  String get tapPlusToCreate =>
      'Touche le bouton + pour créer ton premier événement !';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get aboutLocation => 'Emplacement';

  @override
  String get memberSince => 'Membre depuis';

  @override
  String get eventDeleted => 'Événement supprimé';

  @override
  String get couldNotDeleteEvent => 'Impossible de supprimer cet événement.';

  @override
  String get cantDeleteHasTickets =>
      'Suppression impossible : cet événement a des billets vendus. Annule-le plutôt.';

  @override
  String get deleteEventTitle => 'Supprimer l\'événement ?';

  @override
  String get deleteEventBody =>
      'C\'est définitif. Si des billets ont été vendus, annule plutôt l\'événement : les acheteurs seront remboursés.';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get completeYourProfile => 'Complète ton profil';

  @override
  String get skip => 'Passer';

  @override
  String get optionalDoLater =>
      'Optionnel — tu peux le faire plus tard dans les réglages.';

  @override
  String get interestsLabel => 'Centres d\'intérêt';

  @override
  String get cityLabel => 'Ville';

  @override
  String get bioLabel => 'Bio';

  @override
  String get saveAndContinue => 'Enregistrer et continuer';

  @override
  String get couldNotSaveLater =>
      'Impossible d\'enregistrer. Tu pourras le faire plus tard dans les réglages.';

  @override
  String get cityHintShort => 'ex. Montréal, QC';

  @override
  String get bioHint => 'Quelques mots sur toi...';

  @override
  String get yourNameHint => 'Ton nom';

  @override
  String get tapToChangePhoto => 'Touche pour changer la photo';

  @override
  String get fullNameLabel => 'Nom complet';

  @override
  String get emailChangesSoon => 'La modification de l\'e-mail arrive bientôt.';

  @override
  String get profileUpdated => 'Profil mis à jour ✓';

  @override
  String get couldNotSaveRetry =>
      'Impossible d\'enregistrer. Veuillez réessayer.';

  @override
  String get joinPrivateEvent => 'Rejoindre un événement privé';

  @override
  String get gotInviteCode => 'Tu as un code d\'invitation ?';

  @override
  String get joinPrivateBody =>
      'Les événements privés n\'apparaissent pas dans Découvrir. Entre le code que l\'organisateur t\'a partagé pour l\'ouvrir.';

  @override
  String get inviteCodePlaceholder => 'HPN-XXXXX';

  @override
  String get openEvent => 'Ouvrir l\'événement';

  @override
  String get errEnterInviteCode => 'Entre le code d\'invitation.';

  @override
  String get errNoPrivateEvent => 'Aucun événement privé trouvé pour ce code.';

  @override
  String get errSomethingWrongRetry =>
      'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get navHome => 'Accueil';

  @override
  String get navDiscover => 'Découvrir';

  @override
  String get navTickets => 'Billets';

  @override
  String get navProfile => 'Profil';

  @override
  String get navCreate => 'Créer';

  @override
  String get onbTitle1 => 'Trouve ton prochain moment.';

  @override
  String get onbSub1 =>
      'Sport, musique live ou rencontres autour d’un café. Découvre des événements qui te ressemblent.';

  @override
  String get onbTitle2 => 'Faites des plans ensemble.';

  @override
  String get onbSub2 =>
      'Partage un événement, discute avec tes amis et envoie-leur un billet.';

  @override
  String get onbTitle3 => 'Ton billet.\nPrêt à partir.';

  @override
  String get onbSub3 =>
      'Ouvre l’app. Fais scanner ton billet. Profite du moment.';

  @override
  String get onbContinue => 'Continuer';

  @override
  String get getStarted => 'Commencer';

  @override
  String get splashTagline => 'TROUVE LES BONS. VIS L\'INSTANT.';

  @override
  String get welcomeLine1 => 'Trouve les bons.';

  @override
  String get welcomeLine2 => 'Vis l\'instant.';

  @override
  String get welcomeHaveAccount => 'J\'ai déjà un compte';

  @override
  String get authSignUpTitle => 'Crée ton compte';

  @override
  String get authLoginTitle => 'Bon retour';

  @override
  String get authSignUpSub =>
      'Toutes les sorties près de toi, au même endroit.';

  @override
  String get authLoginSub => 'Connecte-toi pour retrouver tes sorties.';

  @override
  String get continueWithApple => 'Continuer avec Apple';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithEmail => 'Continuer par e-mail';

  @override
  String get authHaveAccount => 'Déjà un compte ?';

  @override
  String get authNoAccount => 'Pas encore de compte ?';

  @override
  String get authContinueAgree => 'En continuant, tu acceptes nos ';

  @override
  String get dobTitle => 'Ta date de naissance';

  @override
  String get dobWhy =>
      'HAPPYN est réservé aux 18 ans et plus, et certains événements ont un âge minimum. Ta date de naissance n\'est jamais visible des autres, et elle ne peut plus être modifiée ensuite.';

  @override
  String get dobTooYoungTitle => 'HAPPYN est réservé aux 18 ans et plus';

  @override
  String get dobTooYoungBody =>
      'On ne peut pas ouvrir de compte avant 18 ans. Celui-ci va être supprimé, avec les informations reçues lors de l\'inscription.';

  @override
  String get dobTooYoungOk => 'Compris';

  @override
  String get consentTitle => 'Conditions et confidentialité';

  @override
  String get consentTitleUpdate => 'Nos conditions ont changé';

  @override
  String get consentIntro =>
      'Pour utiliser HAPPYN, tu dois accepter les documents ci-dessous. Voici leurs points clés ; le texte complet de chacun est à un clic.';

  @override
  String get consentIntroUpdate =>
      'Une nouvelle version est en vigueur. Voici les points clés des documents mis à jour ; accepte-les pour continuer à utiliser HAPPYN.';

  @override
  String get consentAccept => 'J\'accepte';

  @override
  String get consentVersionChanged =>
      'Un document vient d\'être mis à jour. Relis-le avant d\'accepter.';

  @override
  String get consentUpdated => 'Mis à jour';

  @override
  String consentStatement(String documents) {
    return 'En appuyant sur « J\'accepte », tu acceptes : $documents.';
  }

  @override
  String get consentReadFull => 'Lire le document complet';

  @override
  String get consentMore => 'Lire la suite';

  @override
  String get consentCheckbox => 'J\'ai lu et j\'accepte ces documents.';

  @override
  String get consentNeedCheck => 'Coche la case pour accepter.';

  @override
  String messageFollowTitle(String name) {
    return 'Écrire à $name';
  }

  @override
  String messageFollowBody(String name) {
    return 'Sur HAPPYN, on écrit aux personnes qu\'on suit. Suis $name pour lui envoyer un message.';
  }

  @override
  String get messageFollowAndWrite => 'Suivre et écrire';

  @override
  String get clearAllNotifications => 'Tout effacer';

  @override
  String get clearAllNotificationsTitle => 'Effacer toutes les notifications ?';

  @override
  String get clearAllNotificationsBody =>
      'Elles disparaîtront de la liste, définitivement. Tes messages ne sont pas touchés.';

  @override
  String ticketMsgReceived(String name) {
    return '$name t\'a transféré un billet';
  }

  @override
  String ticketMsgSent(String name) {
    return 'Tu as transféré un billet à $name';
  }

  @override
  String get ticketMsgOpen => 'Voir mon billet';

  @override
  String get transferNoteHint => 'Ajouter un mot (facultatif)';

  @override
  String get transferErrNoteTooLong =>
      'Ton mot est trop long (500 caractères au plus).';

  @override
  String get legalTerms => 'Conditions d\'utilisation';

  @override
  String get legalPrivacy => 'Politique de confidentialité';

  @override
  String get legalCommunity => 'Règles de la communauté';

  @override
  String get getDirections => 'Itinéraire';

  @override
  String get couldNotOpenMaps => 'Impossible d\'ouvrir une app de cartes.';

  @override
  String get documentNotFound => 'Document introuvable';

  @override
  String aboutHappynBody(String version) {
    return 'Trouve les bons. Vis l\'instant.\n\nDécouvre, crée et participe à des événements. Version $version.';
  }

  @override
  String get selectDateOfBirth => 'Sélectionne ta date de naissance';

  @override
  String get deleteAccountWarning =>
      'C\'est définitif et irréversible. Ton profil, ta photo, tes publications, tes commentaires, tes favoris et tes notifications seront supprimés.';

  @override
  String get deleteAccountRetention =>
      'Les billets et événements passés sont conservés pour des raisons légales et comptables, mais détachés de ton profil. Tes événements passés afficheront « Organisateur supprimé ». Les messages que tu as envoyés restent chez les personnes qui les ont reçus, signés « Compte supprimé ».';

  @override
  String get deleteAccountWhatHappens => 'Ce qui va se passer';

  @override
  String deleteAccountTicketsCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count billets à venir seront annulés',
      one: '1 billet à venir sera annulé',
    );
    return '$_temp0';
  }

  @override
  String deleteAccountEventsCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count événements à venir seront annulés et leurs participants notifiés',
      one: '1 événement à venir sera annulé et ses participants notifiés',
    );
    return '$_temp0';
  }

  @override
  String deleteAccountEventsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements à venir sans participant seront supprimés',
      one: '1 événement à venir sans participant sera supprimé',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccountNothingPending =>
      'Tu n\'as rien en cours — ton compte peut être supprimé immédiatement.';

  @override
  String deleteAccountBlocked(String email) {
    return 'Tu as vendu des billets payants pour un événement à venir. Annule d\'abord l\'événement — tes acheteurs seront remboursés. Une question : $email';
  }

  @override
  String get deleteAccountConfirmEmail =>
      'Saisis ton adresse e-mail pour confirmer';

  @override
  String get deleteAccountEmailMismatch =>
      'Cela ne correspond pas à ton adresse e-mail.';

  @override
  String get deleteMyAccount => 'Supprimer mon compte';

  @override
  String get accountDeleted => 'Ton compte a été supprimé.';

  @override
  String deletionFailed(String email) {
    return 'La suppression a échoué. Réessaie ou écris à $email.';
  }

  @override
  String get moments => 'Moments';

  @override
  String get feedDiscover => 'Découvrir';

  @override
  String get feedFollowing => 'Abonnements';

  @override
  String get feedEmpty => 'Rien ici pour l\'instant';

  @override
  String get feedEmptyBody => 'Sois le premier à partager un moment.';

  @override
  String get feedFollowingEmpty => 'Ton fil est calme';

  @override
  String get feedFollowingEmptyBody =>
      'Abonne-toi à des comptes pour voir leurs publications ici.';

  @override
  String get onNow => 'Bientôt';

  @override
  String get newPost => 'Nouvelle publication';

  @override
  String get postCaptionHint => 'Dis-en un mot...';

  @override
  String get attachEvent => 'Rattacher un événement';

  @override
  String get noEventAttached => 'Aucun événement';

  @override
  String get postShare => 'Partager';

  @override
  String get postCreated => 'Publié';

  @override
  String get postFailed => 'Impossible de publier. Réessaie.';

  @override
  String get postNeedsContent => 'Ajoute une photo ou quelques mots.';

  @override
  String get postNeedsEvent => 'Choisis l\'événement dont il s\'agit.';

  @override
  String get attachEventRequired => 'Événement *';

  @override
  String get chooseEvent => 'Choisir un événement';

  @override
  String get noAttachableEvents =>
      'Tu n\'as encore aucun événement à raconter. Prends un billet ou crée un événement.';

  @override
  String get shareMoment => 'Partager un moment';

  @override
  String get reportPost => 'Signaler cette publication';

  @override
  String get editPost => 'Modifier la publication';

  @override
  String get postUpdated => 'Publication modifiée';

  @override
  String get postEdited => 'modifié';

  @override
  String get postNeedsText =>
      'Une publication sans média a besoin d\'un texte.';

  @override
  String get deletePost => 'Supprimer la publication';

  @override
  String get deletePostConfirm =>
      'Supprimer cette publication ? C\'est irréversible.';

  @override
  String get postDeleted => 'Publication supprimée';

  @override
  String get usernameLabel => 'Identifiant';

  @override
  String get usernameHint => 'ton.identifiant';

  @override
  String get usernameAvailable => 'Disponible';

  @override
  String get usernameTaken => 'Déjà pris';

  @override
  String get usernameReserved => 'Ce nom est réservé';

  @override
  String get usernameRules =>
      '3 à 20 caractères : lettres, chiffres, point, tiret bas';

  @override
  String get usernameUnchecked =>
      'Vérification impossible pour l\'instant — on vérifiera à l\'enregistrement';

  @override
  String get usernameFixFirst => 'Choisis d\'abord un identifiant disponible.';

  @override
  String get findPeople => 'Trouver des gens';

  @override
  String get peopleSearchHint => 'Nom ou @identifiant';

  @override
  String get peopleSearchIntro =>
      'Cherche quelqu\'un par son nom ou son @identifiant.';

  @override
  String get peopleSearchFailed =>
      'La recherche n\'a pas abouti. Vérifie ta connexion.';

  @override
  String get peopleNoMatch => 'Personne ne correspond à cette recherche.';

  @override
  String get followListFailed => 'Impossible de charger cette liste.';

  @override
  String get noFollowersYet => 'Pas encore d\'abonnés.';

  @override
  String get noFollowingYet => 'Ne suit encore personne.';

  @override
  String get follow => 'Suivre';

  @override
  String get unfollow => 'Abonné';

  @override
  String get postsCount => 'Publications';

  @override
  String get createEventChoice => 'Événement';

  @override
  String get createPostChoice => 'Publication';

  @override
  String get createWhat => 'Que veux-tu créer ?';

  @override
  String get report => 'Signaler';

  @override
  String get reportEvent => 'Signaler cet événement';

  @override
  String get reportReason => 'Pourquoi le signales-tu ?';

  @override
  String get reportReasonSpam => 'Spam ou répétitif';

  @override
  String get reportReasonInappropriate => 'Inapproprié ou offensant';

  @override
  String get reportReasonScam => 'Arnaque ou fraude';

  @override
  String get reportReasonMisleading => 'Information trompeuse';

  @override
  String get reportReasonOther => 'Autre chose';

  @override
  String get reportDetailsHint => 'Ajouter des précisions (optionnel)';

  @override
  String get reportSubmit => 'Envoyer le signalement';

  @override
  String get reportThanks => 'Merci — notre équipe va examiner ça.';

  @override
  String get reportFailed => 'Impossible d\'envoyer le signalement. Réessaie.';

  @override
  String get organizedBy => 'ORGANISÉ PAR';

  @override
  String get blockOrganizer => 'Bloquer l\'organisateur';

  @override
  String get blockConfirmTitle => 'Bloquer cet organisateur ?';

  @override
  String get blockConfirmBody =>
      'Tu ne verras plus ses événements. Tu peux le débloquer à tout moment depuis les Paramètres.';

  @override
  String get block => 'Bloquer';

  @override
  String get unblock => 'Débloquer';

  @override
  String get userBlocked => 'Compte bloqué.';

  @override
  String get userUnblocked => 'Compte débloqué.';

  @override
  String get blockedAccount => 'Compte bloqué';

  @override
  String get blockedUsersEmpty => 'Tu n\'as bloqué personne';

  @override
  String get blockedUsersEmptyBody =>
      'Les comptes bloqués et leurs événements n\'apparaîtront pas dans tes fils.';

  @override
  String get payoutsTitle => 'Recevoir mes paiements';

  @override
  String get payoutsHistory => 'Par événement';

  @override
  String get payoutsEmpty => 'Aucune vente pour l\'instant';

  @override
  String get payoutsEmptyBody =>
      'Dès qu\'un billet payant sera vendu, tu verras ici ce qu\'il te rapporte, événement par événement.';

  @override
  String get payoutStatusUnknown => 'Impossible de vérifier';

  @override
  String get payoutStatusUnknownBody =>
      'On n\'a pas pu joindre le serveur. Tire vers le bas pour réessayer.';

  @override
  String get payoutReady => 'Tu peux recevoir tes paiements';

  @override
  String get payoutReadyBody =>
      'Ton compte est vérifié. Pour chaque événement, ton argent est viré 7 jours après la fin — le temps de traiter les remboursements et de vérifier que tout s\'est bien passé. Ton premier versement passe par une vérification de notre part.';

  @override
  String get payoutManageAccount => 'Gérer mon compte bancaire';

  @override
  String get payoutPending => 'Vérification en cours';

  @override
  String get payoutPendingBody =>
      'Notre partenaire de paiement examine tes informations. Ça prend généralement quelques minutes, parfois un jour ouvrable. Tu n\'as rien à faire — on t\'affichera ici quand ce sera bon.';

  @override
  String get payoutBlocked => 'Ton compte est bloqué';

  @override
  String get payoutBlockedBody =>
      'Notre partenaire de paiement a besoin d\'une information ou d\'une pièce supplémentaire avant de pouvoir t\'envoyer de l\'argent. Tant que ce n\'est pas réglé, tes événements payants ne peuvent pas vendre.';

  @override
  String get payoutFixAccount => 'Régler le problème';

  @override
  String get payoutIncomplete => 'Inscription à terminer';

  @override
  String get payoutIncompleteBody =>
      'Tu as commencé mais le formulaire n\'a pas été envoyé. Tes événements payants ne pourront pas vendre avant.';

  @override
  String get payoutNotStarted => 'Pas encore configuré';

  @override
  String get payoutNotStartedBody =>
      'Pour vendre des billets payants, il faut d\'abord indiquer où envoyer ton argent. Notre partenaire de paiement te demandera ton identité et un compte bancaire. Ça prend environ 5 minutes.';

  @override
  String get payoutResume => 'Reprendre où j\'en étais';

  @override
  String get payoutStart => 'Configurer mes paiements';

  @override
  String get payoutLinkFailed =>
      'Impossible d\'ouvrir le formulaire. Réessaie dans un moment.';

  @override
  String get payoutAccountSuspended =>
      'Ton compte HAPPYN est suspendu : tu ne peux pas configurer de paiements pour l\'instant.';

  @override
  String get payoutNoAccountYet => 'Commence par configurer tes paiements.';

  @override
  String get payoutStatusPaid => 'Versé';

  @override
  String get payoutStatusFailed => 'Échoué';

  @override
  String get payoutStatusNothing => 'Rien à verser';

  @override
  String get payoutStatusScheduled => 'À venir';

  @override
  String get payoutNetLabel => 'Ce que tu reçois';

  @override
  String get payoutGross => 'Billets vendus';

  @override
  String get payoutRefunded => 'Remboursements et contestations';

  @override
  String get payoutProcessingFees => 'Frais de paiement';

  @override
  String get payoutCommission => 'Commission HAPPYN';

  @override
  String payoutPaidOn(String date) {
    return 'Versé le $date';
  }

  @override
  String get payoutFailedBody =>
      'Le virement n\'est pas passé. On s\'en occupe — écris-nous si rien ne bouge d\'ici 2 jours ouvrables.';

  @override
  String get payoutNothingBody =>
      'Il ne reste rien à verser pour cet événement.';

  @override
  String get payoutAfterEvent => 'Versé après la fin de l\'événement.';

  @override
  String payoutScheduledFor(String date) {
    return 'Versement prévu vers le $date';
  }

  @override
  String get payoutUntitledEvent => 'Événement sans titre';

  @override
  String get errSalesNotOpen =>
      'Les ventes ne sont pas encore ouvertes pour cet événement. Réessaie plus tard.';

  @override
  String get couldNotLoadProfile =>
      'Impossible de charger les détails de ton profil. Reviens en arrière et réessaie.';

  @override
  String get couldNotOpenEvent => 'Impossible d\'ouvrir cet événement.';

  @override
  String deleteAccountBlockedEarnings(String email) {
    return 'Tu as des gains qui ne t\'ont pas encore été versés. Supprimer maintenant couperait le lien avec ton compte de versement et tu les perdrais. Attends le versement, ou écris à $email.';
  }

  @override
  String deleteAccountBlockedTickets(String email) {
    return 'Tu as un billet payé pour un événement à venir. Annule-le pour être remboursé, ou transfère-le à quelqu\'un — tu pourras ensuite supprimer ton compte. Passé le délai d\'annulation, tu pourras le supprimer une fois l\'événement terminé. Une question : $email';
  }

  @override
  String get deletedAccount => 'Compte supprimé';

  @override
  String get conversationClosed =>
      'Ce compte n\'existe plus. Tu peux encore lire cette conversation, mais plus y répondre.';

  @override
  String get shareSearch => 'Rechercher';

  @override
  String get shareNoFollowing =>
      'Suis des gens pour leur envoyer des publications et des événements.';

  @override
  String get shareNoMatch => 'Personne parmi tes abonnements.';

  @override
  String get shareNoteHint => 'Ajouter un mot…';

  @override
  String shareSendCount(int count) {
    return 'Envoyer ($count)';
  }

  @override
  String shareMaxPeople(int count) {
    return '$count personnes maximum à la fois.';
  }

  @override
  String shareSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyé à $count personnes',
      one: 'Envoyé à 1 personne',
    );
    return '$_temp0';
  }

  @override
  String shareSentPartly(int sent, int total) {
    return 'Envoyé à $sent sur $total. Réessaie pour les autres.';
  }

  @override
  String get shareFailed => 'Impossible d\'envoyer. Réessaie.';

  @override
  String get shareCopy => 'Copier';

  @override
  String get shareCopied => 'Copié';

  @override
  String get shareMore => 'Plus';

  @override
  String get shareInAppOnly =>
      'Partageable seulement dans HAPPYN : c\'est privé ou réservé aux participants.';

  @override
  String shareEventText(String title, String date) {
    return '$title — $date. À découvrir sur HAPPYN :';
  }

  @override
  String sharePostText(String author, String event) {
    return '$author a publié depuis $event sur HAPPYN :';
  }

  @override
  String get sharedPost => 'A partagé une publication';

  @override
  String get sharedEvent => 'A partagé un événement';

  @override
  String get sharedContentUnavailable =>
      'Ce contenu n\'est pas disponible pour toi.';

  @override
  String get sharedContentDeleted => 'Ce contenu a été supprimé.';

  @override
  String get post => 'Publication';

  @override
  String get sharedSomething => 'A partagé un contenu';

  @override
  String get viewProfile => 'Voir le profil';

  @override
  String get conversationOptions => 'Options';

  @override
  String transferConfirmTitle(String name) {
    return 'Envoyer ton billet à $name ?';
  }

  @override
  String get transferConfirmBody =>
      'Il passe sur son compte et son code QR change. C\'est définitif.';

  @override
  String get transferNotRefundable => 'Ce billet ne sera plus remboursable.';

  @override
  String get transferConfirm => 'Transférer';

  @override
  String ticketSentToPerson(String name) {
    return 'Billet envoyé à $name 🎟️';
  }

  @override
  String get transferErrNotFollowing =>
      'Tu ne peux transférer qu\'aux gens que tu suis.';

  @override
  String get transferErrNotAllowed =>
      'Tu ne peux pas transférer de billet à ce compte.';

  @override
  String get transferErrAge =>
      'Cette personne ne remplit pas la condition d\'âge de l\'événement.';

  @override
  String get cancelErrTransferred =>
      'Un billet reçu par transfert n\'est pas remboursable.';

  @override
  String get comments => 'Commentaires';

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires',
      one: '1 commentaire',
      zero: 'Aucun commentaire',
    );
    return '$_temp0';
  }

  @override
  String get commentHint => 'Ajouter un commentaire…';

  @override
  String get commentsEmpty => 'Sois le premier à commenter.';

  @override
  String get commentsClosed =>
      'Les commentaires sont désactivés pour cette publication.';

  @override
  String get commentsLoadFailed => 'Impossible de charger les commentaires.';

  @override
  String get commentSendFailed =>
      'Impossible de publier ton commentaire. Réessaie.';

  @override
  String get commentDeleted => 'Commentaire supprimé.';

  @override
  String get commentDeleteFailed => 'Impossible de supprimer ce commentaire.';

  @override
  String get deleteComment => 'Supprimer le commentaire';

  @override
  String get reportComment => 'Signaler le commentaire';

  @override
  String get turnOffComments => 'Désactiver les commentaires';

  @override
  String get turnOnComments => 'Activer les commentaires';

  @override
  String get commentsTurnedOff => 'Commentaires désactivés.';

  @override
  String get commentsTurnedOn => 'Commentaires activés.';

  @override
  String get reportedComment => 'Commentaire signalé';

  @override
  String get reportCommentOn => 'Sous la publication';

  @override
  String get couldNotOpenPost => 'Impossible d\'ouvrir cette publication.';

  @override
  String get cropTitle => 'Ajuster la photo';

  @override
  String get cropAction => 'Recadrer';

  @override
  String get viewAction => 'Voir';

  @override
  String get directionsShort => 'Itinéraire';

  @override
  String eventUntilTime(String time) {
    return 'jusqu\'à $time';
  }

  @override
  String eventUntilDate(String date, String time) {
    return 'jusqu\'au $date · $time';
  }

  @override
  String get payoutStatusCancelled => 'Annulé';

  @override
  String get payoutCancelledRefunded =>
      'Événement annulé — les acheteurs ont été remboursés. Rien ne sera versé.';

  @override
  String get payoutCancelledRefundsPending =>
      'Événement annulé — des acheteurs n\'ont pas encore été remboursés. Rien ne sera versé.';

  @override
  String get venueNameLabel => 'Nom du lieu (facultatif)';

  @override
  String get venueNameHint => 'ex. Le Petit Chicago';

  @override
  String get payoutsNeededTitle =>
      'Configure tes versements pour vendre des billets payants';

  @override
  String get payoutsNeededCreateBody =>
      'Les billets payants sont mis en vente dès que ton compte de versement est actif. Ton événement sera enregistré en brouillon ; publie-le dès que c\'est prêt. Pour y revenir plus tard : Paramètres › Versements.';

  @override
  String get payoutsNeededPublishBody =>
      'Cet événement a des billets payants. Configure d\'abord tes versements, dans Paramètres › Versements.';

  @override
  String get payoutsSaveDraftAndSetUp =>
      'Enregistrer en brouillon et configurer';

  @override
  String get payoutsSetUp => 'Configurer mes versements';

  @override
  String get eventSavedAsDraft =>
      'Enregistré en brouillon. Publie-le dès que tes versements sont actifs.';

  @override
  String get ticketsOnSaleSoon => 'Billets bientôt en vente';

  @override
  String get profileNoEventsOther => 'Aucun événement pour l\'instant';

  @override
  String get profileNoEventsOtherBody => 'Ses événements apparaîtront ici.';

  @override
  String get profileNoMomentsMine => 'Tu n\'as pas encore partagé de moment.';

  @override
  String get profileNoMomentsMineBody =>
      'Touche le bouton + pour partager ton premier moment.';

  @override
  String get profileNoMomentsOther => 'Aucun moment pour l\'instant';

  @override
  String get profileNoMomentsOtherBody => 'Ses moments apparaîtront ici.';

  @override
  String get directionsTo => 'Itinéraire vers';

  @override
  String get appleMaps => 'Plans';

  @override
  String get copyAddress => 'Copier l\'adresse';

  @override
  String get addressCopied => 'Adresse copiée';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get removePhoto => 'Supprimer la photo';

  @override
  String get maintenanceTitle => 'On revient très vite';

  @override
  String get maintenanceBody =>
      'HAPPYN fait une petite mise à jour. L\'app sera de retour dans quelques instants.';

  @override
  String get updateRequiredTitle => 'Mets à jour HAPPYN';

  @override
  String get updateRequiredBody =>
      'Cette version de l\'app n\'est plus prise en charge. Installe la dernière version depuis l\'App Store pour continuer.';

  @override
  String get updateRequiredButton => 'Mettre à jour';

  @override
  String get appStatusTitle => 'Maintenance et version';

  @override
  String get appStatusMaintenance => 'Mode maintenance';

  @override
  String get appStatusMaintenanceHint =>
      'Bloque l\'app pour tout le monde, sauf les admins.';

  @override
  String get appStatusMessageFr => 'Message en français (facultatif)';

  @override
  String get appStatusMessageEn => 'Message en anglais (facultatif)';

  @override
  String get appStatusMinVersion => 'Version minimale (facultatif)';

  @override
  String appStatusMinVersionHint(String version) {
    return 'Les versions plus anciennes devront se mettre à jour. Cette app : $version.';
  }

  @override
  String get appStatusBadVersion => 'Version attendue au format 1.2.0.';

  @override
  String get appStatusSaved =>
      'Enregistré. Les apps ouvertes basculent tout de suite.';

  @override
  String get appStatusConfirmTitle => 'Activer la maintenance ?';

  @override
  String get appStatusConfirmBody =>
      'Toute l\'app sera bloquée pour tout le monde, sauf les admins, jusqu\'à ce que tu la désactives.';

  @override
  String get appStatusConfirmAction => 'Activer';

  @override
  String get rateTitle => 'Noter la soirée';

  @override
  String get rateTapStars => 'Touche les étoiles pour noter';

  @override
  String get rateStars1 => 'Décevant';

  @override
  String get rateStars2 => 'Bof';

  @override
  String get rateStars3 => 'Correct';

  @override
  String get rateStars4 => 'Très bien';

  @override
  String get rateStars5 => 'Génial';

  @override
  String get rateTagsTitle => 'Ce qui t\'a plu (facultatif)';

  @override
  String get rateCommentHint => 'Un mot pour l\'organisateur…';

  @override
  String get rateCommentPrivacy =>
      'Seul l\'organisateur lira ton commentaire, sans savoir qui l\'a écrit.';

  @override
  String get rateSubmit => 'Envoyer ma note';

  @override
  String get rateUpdate => 'Mettre à jour ma note';

  @override
  String rateEditableUntil(String date) {
    return 'Modifiable jusqu\'au $date';
  }

  @override
  String get rateThanks => 'Merci, ta note est enregistrée !';

  @override
  String get rateClosed => 'Les notes pour cet événement sont fermées.';

  @override
  String get rateCta => 'Tu y étais ? Note la soirée';

  @override
  String rateYourRating(int stars) {
    return 'Ta note : $stars/5 · Modifier';
  }

  @override
  String get rateTagAmbiance => 'Ambiance';

  @override
  String get rateTagOrganization => 'Organisation';

  @override
  String get rateTagVenue => 'Lieu';

  @override
  String get rateTagValue => 'Qualité-prix';

  @override
  String get rateTagMusic => 'Musique';

  @override
  String get rateTagSoundLight => 'Son et lumière';

  @override
  String get rateTagSpeakers => 'Intervenants';

  @override
  String get rateTagContent => 'Contenu';

  @override
  String get rateTagNetworking => 'Réseautage';

  @override
  String get rateTagLevel => 'Niveau du jeu';

  @override
  String get rateTagFacilities => 'Installations';

  @override
  String get rateTagFood => 'Nourriture';

  @override
  String get rateTagDrinks => 'Boissons';

  @override
  String get rateTagArtworks => 'Œuvres';

  @override
  String get rateTagStaging => 'Mise en scène';

  @override
  String get rateTagMessage => 'Message';

  @override
  String get rateTagWorship => 'Louange';

  @override
  String get payoutsAdminTitle => 'Versements';

  @override
  String get payoutsAdminEmpty =>
      'Rien en attente. Tous les versements sont partis ou à venir sans retenue.';

  @override
  String get payoutStateHeld => 'Retenu';

  @override
  String get payoutStateFailed => 'Échec du versement';

  @override
  String get payoutStateWaiting => 'En attente';

  @override
  String get payoutStateNoAccount => 'Compte non prêt';

  @override
  String get payoutStateReady => 'Prêt';

  @override
  String get payoutReasonNoScans => 'Aucun billet scanné';

  @override
  String get payoutReasonFirstEvent => 'Premier événement payant';

  @override
  String get payoutReasonManual => 'Bloqué par un admin';

  @override
  String payoutScanned(int scanned, int sold) {
    return '$scanned/$sold billets scannés';
  }

  @override
  String payoutDue(String date) {
    return 'Prévu le $date';
  }

  @override
  String get payoutRelease => 'Libérer';

  @override
  String get payoutHold => 'Bloquer';

  @override
  String get payoutHoldTitle => 'Bloquer ce versement ?';

  @override
  String get payoutHoldReasonHint => 'Pourquoi ? (gardé dans l\'historique)';

  @override
  String get payoutReleasedDone =>
      'Libéré : il partira au prochain passage, demain matin.';

  @override
  String get payoutHeldDone => 'Versement bloqué.';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Retours des participants';

  @override
  String feedbackEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count retours des participants',
      one: '1 retour des participants',
    );
    return '$_temp0';
  }

  @override
  String get feedbackEntryEmpty => 'Retours des participants';

  @override
  String get feedbackNone =>
      'Pas encore de note. Les participants scannés à l\'entrée reçoivent une demande 24 h après la fin.';

  @override
  String get feedbackMostCited => 'Le plus cité';

  @override
  String get feedbackComments => 'Commentaires';

  @override
  String get feedbackNoComments => 'Aucun commentaire pour l\'instant.';

  @override
  String get feedbackAnonymous =>
      'Les retours sont anonymes : tu vois ce qui a été dit, jamais qui l\'a dit.';

  @override
  String get introBasketball => 'Basketball';

  @override
  String get introMusic => 'Musique live';

  @override
  String get introMeetup => 'Rencontres & café';

  @override
  String get introTicketDemo => 'Exemple de billet';

  @override
  String get introTicketDate => 'Vendredi · 19 h';

  @override
  String get introTicketVenue => 'Terrain communautaire';

  @override
  String get introMessage => 'Qui vient avec moi ?';

  @override
  String get introReply => 'Je suis partant !';

  @override
  String get authShowPassword => 'Afficher le mot de passe';

  @override
  String get authHidePassword => 'Masquer le mot de passe';

  @override
  String get financeVerified => 'Compte vérifié';

  @override
  String get financeReady => 'Prêt à recevoir tes versements.';

  @override
  String get financeHow => 'Comment fonctionnent les versements';

  @override
  String get financeHistory => 'Historique des versements';

  @override
  String get financePayouts => 'Versements';

  @override
  String get financeEmpty => 'Aucun versement pour le moment';

  @override
  String get financeEmptyBody =>
      'Tes ventes de billets payants apparaîtront ici.';

  @override
  String get financeFreeNote =>
      'Les événements gratuits ne génèrent aucun versement.';

  @override
  String get financeFreeRevenue =>
      'Les réservations gratuites ne génèrent aucun revenu.';

  @override
  String get financeReserved => 'Billets réservés';

  @override
  String get financeEvents => 'Tes événements';

  @override
  String get financeNoPayout => 'Aucun montant à verser';

  @override
  String get financeNoHistory => 'Aucun historique de versement';

  @override
  String get financeHistoryEmptyBody =>
      'Les versements terminés et annulés apparaîtront ici.';

  @override
  String get financeSchedule =>
      'Le détail des versements apparaîtra après tes premières ventes payantes.';

  @override
  String financeEventStats(int tickets, int scanned) {
    String _temp0 = intl.Intl.pluralLogic(
      tickets,
      locale: localeName,
      other: '$tickets billets',
      one: '1 billet',
    );
    String _temp1 = intl.Intl.pluralLogic(
      scanned,
      locale: localeName,
      other: '$scanned entrées',
      one: '1 entrée',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get financeNoUpcoming => 'Aucun versement à venir';

  @override
  String get financeNoUpcomingBody =>
      'Ton historique de versements reste disponible ci-dessus.';
}
