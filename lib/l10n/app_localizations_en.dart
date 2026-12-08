// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionAccount => 'Account';

  @override
  String get sectionSocial => 'Social';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get pushNotificationsToggle => 'Push notifications';

  @override
  String get sectionMyActivity => 'My Activity';

  @override
  String get sectionOrganizerTools => 'Organizer Tools';

  @override
  String get sectionSupport => 'Support';

  @override
  String get sectionLegal => 'Legal';

  @override
  String get profileTabEvents => 'Events';

  @override
  String get profileTabPosts => 'Posts';

  @override
  String get sectionAbout => 'About';

  @override
  String get sectionAccountActions => 'Account Actions';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get preferences => 'Preferences';

  @override
  String get notificationPreferences => 'Notification Preferences';

  @override
  String get language => 'Language';

  @override
  String get friends => 'Friends';

  @override
  String get following => 'Following';

  @override
  String get followers => 'Followers';

  @override
  String get messages => 'Messages';

  @override
  String get messageAction => 'Message';

  @override
  String get reportViewEvent => 'View event';

  @override
  String get noMessagesYet =>
      'No messages yet. Tap ✎ at the top to start a conversation.';

  @override
  String get messagesLoadFailed =>
      'Couldn\'t load messages. Pull down to try again.';

  @override
  String get messagesSearchHint => 'Search a conversation';

  @override
  String get newMessage => 'New message';

  @override
  String get newMessageEmpty => 'Follow people to be able to message them.';

  @override
  String get userLabel => 'User';

  @override
  String get startConversation => 'Say hello to start the conversation.';

  @override
  String get messageHint => 'Write a message…';

  @override
  String get sendMessage => 'Send message';

  @override
  String get messageSendFailed =>
      'Message couldn\'t be sent. Please try again.';

  @override
  String get messageStartFailed =>
      'Couldn\'t start a conversation. Please try again.';

  @override
  String get blockedUsers => 'Blocked Users';

  @override
  String get savedEvents => 'Saved Events';

  @override
  String get eventHistory => 'Event History';

  @override
  String get favoriteOrganizers => 'Favorite Organizers';

  @override
  String get myEvents => 'My Events';

  @override
  String get payouts => 'Payouts';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String get reportProblem => 'Report a Problem';

  @override
  String get appVersion => 'App Version';

  @override
  String get aboutHappyn => 'About HAPPYN';

  @override
  String get signOut => 'Sign Out';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get soon => 'Soon';

  @override
  String comingSoon(String label) {
    return '$label — coming soon';
  }

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get logIn => 'Log In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get welcomeBack => 'Welcome back 👋';

  @override
  String get joinExperience => 'Join the experience 🎉';

  @override
  String get fullName => 'Full name';

  @override
  String get emailAddress => 'Email address';

  @override
  String get password => 'Password';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get signUp => 'Sign Up';

  @override
  String get orEmail => 'or email';

  @override
  String get appleSignInSoon => 'Apple sign-in coming soon';

  @override
  String get passwordResetSoon => 'Password reset — coming soon';

  @override
  String get bySigningUpAgree => 'By signing up, you agree to our ';

  @override
  String get termsWord => 'Terms';

  @override
  String get andConnector => ' and ';

  @override
  String get privacyWord => 'Privacy Policy';

  @override
  String get errFillAllFields => 'Please fill all required fields';

  @override
  String get errEnterName => 'Please enter your name';

  @override
  String get errEnterDob => 'Please enter your date of birth';

  @override
  String errMinAccountAge(int age) {
    return 'You must be at least $age to use HAPPYN';
  }

  @override
  String get accountCreatedCheckEmail =>
      'Account created. Check your email to confirm your account.';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get searchHint => 'Search events, artists, venues...';

  @override
  String eventsToDiscover(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events to discover',
      one: '1 event to discover',
      zero: 'No events to discover',
    );
    return '$_temp0';
  }

  @override
  String get forYou => 'For you';

  @override
  String get seeAll => 'See all';

  @override
  String get couldNotLoadEvents => 'Could not load events';

  @override
  String get noEventsYet => 'No events yet — create the first one! 🎉';

  @override
  String get categoryAll => 'All';

  @override
  String get free => 'Free';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get haveACode => 'Have a code?';

  @override
  String get searchHintDiscover => 'Events, venues, artists...';

  @override
  String get filterTonight => 'Tonight';

  @override
  String eventsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events found',
      one: '1 event found',
    );
    return '$_temp0';
  }

  @override
  String noResultsFor(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get noEventsInCategory => 'No events in this category yet';

  @override
  String get tryDifferentSearch => 'Try a different search or filter';

  @override
  String get actionFailed => 'Action failed. Please try again.';

  @override
  String get publish => 'Publish';

  @override
  String get unpublish => 'Unpublish';

  @override
  String get cancelEvent => 'Cancel event';

  @override
  String get cancelEventTitle => 'Cancel this event?';

  @override
  String cancelEventBodyWithSales(int count, String amount) {
    return '$count tickets sold. Cancelling refunds $amount to the buyers and cannot be undone — an event that had sales never comes back.';
  }

  @override
  String eventCancelledRefunded(int count) {
    return 'Event cancelled. $count tickets refunded.';
  }

  @override
  String eventCancelledPartly(int refunded, int failed) {
    return 'Event cancelled. $refunded refunded, $failed failed — reopen this screen and cancel again to retry.';
  }

  @override
  String get restoreEvent => 'Put back as draft';

  @override
  String get eventRestoredMsg =>
      'Back in drafts. Publish it when you\'re ready.';

  @override
  String get errAlreadyPaidOut =>
      'This event has already been paid out, so it can no longer be cancelled here. Write to us and we\'ll sort it out.';

  @override
  String get errEventHadSales =>
      'This event had sales, so it can\'t come back. Create a new one.';

  @override
  String get cancelEventBody =>
      'Ticket holders will be notified and this event will be marked as cancelled. This can\'t be undone.';

  @override
  String get keep => 'Keep';

  @override
  String get eventCancelledMsg => 'Event cancelled';

  @override
  String get eventPublishedMsg => 'Event published';

  @override
  String get eventUnpublishedMsg => 'Event unpublished';

  @override
  String get tbd => 'TBD';

  @override
  String ticketRefunded(String amount) {
    return 'Refunded $amount — allow 5 to 10 business days to see it on your card.';
  }

  @override
  String get ticketRefundPending => 'Refund on its way.';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusEnded => 'Ended';

  @override
  String get statusUnpublished => 'Unpublished';

  @override
  String get ctaUnavailable => 'Unavailable';

  @override
  String get eventEnded => 'Event ended';

  @override
  String get aboutThisEvent => 'About this event';

  @override
  String get startingFrom => 'Starting from';

  @override
  String get scanTickets => 'Scan tickets';

  @override
  String get organizerBadge => 'Organizer';

  @override
  String get privateEventNeedsCode =>
      'This event is private. Enter your invite code to open it.';

  @override
  String get postsVisibilityLabel => 'Event photos';

  @override
  String get postsInviteesOnly => 'Invitees only';

  @override
  String get postsPublicOption => 'Public';

  @override
  String get postsVisibilityHelp =>
      'Who can see the photos posted about this event. The event itself stays hidden from Discover either way — no one can join without your code.';

  @override
  String get onInvitationChip => 'On invitation';

  @override
  String get filterMyConnections => 'My connections';

  @override
  String get noConnectionEvents =>
      'No event from your connections yet. Follow each other, and events they choose to share will show up here.';

  @override
  String supportNoMailApp(String email) {
    return 'No email app found. Write to us at $email';
  }

  @override
  String get resetSendTitle => 'Reset your password';

  @override
  String get resetSendBody =>
      'We\'ll email you a link to choose a new password. Enter the address you signed up with.';

  @override
  String get resetSendAction => 'Send link';

  @override
  String get resetSent =>
      'If that address has an account, a reset link is on its way. Check your inbox and your spam folder.';

  @override
  String get resetFailed =>
      'We couldn\'t send the email right now. This is on our side, not yours — please try again in a few minutes.';

  @override
  String get resetNeedEmail => 'Enter your email address first.';

  @override
  String get soldLabel => 'Tickets sold';

  @override
  String soldOfTotal(int sold, int total) {
    return '$sold / $total';
  }

  @override
  String get moderation => 'Moderation';

  @override
  String get reportSeeDetails => 'See details';

  @override
  String get reportTargetGone =>
      'This content no longer exists. It was probably already removed.';

  @override
  String reportTicketsSold(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets sold',
      one: '1 ticket sold',
      zero: 'No tickets sold',
    );
    return '$_temp0';
  }

  @override
  String reportAuthorActivity(int posts, int events) {
    return '$posts posts · $events events';
  }

  @override
  String get reportPrivateEvent => 'Private event';

  @override
  String reportLikes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count likes',
      one: '1 like',
      zero: 'No likes',
    );
    return '$_temp0';
  }

  @override
  String get moderationQueue => 'Reports to review';

  @override
  String get noReports => 'Nothing to review. The queue is empty.';

  @override
  String get reportedEvent => 'Event';

  @override
  String get reportedPost => 'Post';

  @override
  String get reportedMessage => 'Message';

  @override
  String get reportMessage => 'Report this message';

  @override
  String get reportConversationBefore => 'SENT JUST BEFORE';

  @override
  String get reportedUser => 'Account';

  @override
  String get actionRemove => 'Remove content';

  @override
  String get actionSuspend => 'Suspend account';

  @override
  String get actionDismiss => 'Not a violation';

  @override
  String get actionDone => 'Report resolved';

  @override
  String reportedBy(String reason) {
    return 'Reported for: $reason';
  }

  @override
  String get moderationFailed => 'Action failed. Nothing was changed.';

  @override
  String get adminRemoveConfirm =>
      'Remove this content as a moderator? The author is not notified, and the action is recorded in the moderation log.';

  @override
  String get contentRemoved => 'Content removed';

  @override
  String get cancelTicket => 'Cancel my ticket';

  @override
  String get cancelTicketTitle => 'Cancel this ticket?';

  @override
  String cancelTicketBodyPaid(String amount, String fee) {
    return 'Your place is released and $amount is refunded to the card you paid with ($fee service fee is non-refundable). Refunds usually take 5 to 10 business days to appear.';
  }

  @override
  String get cancelTicketBodyFree =>
      'Your place is released and given back to other people.';

  @override
  String get cancelTicketConfirm => 'Cancel my ticket';

  @override
  String get cancelTicketKeep => 'Keep it';

  @override
  String get cancelTicketDone => 'Ticket cancelled';

  @override
  String get cancelTicketDoneRefund =>
      'Ticket cancelled. The refund is on its way.';

  @override
  String cancelUntil(String date) {
    return 'You can cancel until $date';
  }

  @override
  String buyRefundTerms(String date, String fee) {
    return 'Refundable until $date, minus a $fee service fee per ticket. Full refund if the organizer cancels.';
  }

  @override
  String get buyNoRefund =>
      'Tickets are non-refundable, unless the organizer cancels the event: full refund.';

  @override
  String ticketServiceFee(String fee) {
    return 'Non-refundable service fee: $fee';
  }

  @override
  String get cancelErrDeadline =>
      'The cancellation window for this event has closed.';

  @override
  String get cancelErrNotAllowed =>
      'The organizer does not allow cancellations for this event.';

  @override
  String get cancelErrRefund =>
      'The refund could not be processed, so your ticket was left untouched. Please try again or write to us.';

  @override
  String get cancelErrGeneric =>
      'Could not cancel this ticket. Nothing was changed.';

  @override
  String get cancellationWindow => 'Cancellation window';

  @override
  String get cancellationWindowHelp =>
      'How long before the event a buyer can cancel and be refunded. Choose « No cancellation » to refuse them.';

  @override
  String get cancellationNone => 'No cancellation';

  @override
  String cancellationHours(int hours) {
    return '$hours h before';
  }

  @override
  String get cancellation7Days => '7 days before';

  @override
  String get addressLabel => 'Exact address';

  @override
  String get addressHint => 'Start typing an address…';

  @override
  String get addressSearching => 'Searching…';

  @override
  String get addressNoResult =>
      'No address found. Check the spelling, or try the street and city.';

  @override
  String get addressChange => 'Change';

  @override
  String get addressConfirmed => 'Address confirmed';

  @override
  String get addressPrivateNotice =>
      'For a private event, the exact address is only revealed to people who hold a ticket. The venue name below stays public.';

  @override
  String get addressRevealedWithTicket =>
      'Exact address revealed once you have a ticket';

  @override
  String get errEndBeforeStart => 'The end must come after the start.';

  @override
  String get errPickAddress =>
      'Pick an address from the suggestions so we can place your event on the map.';

  @override
  String get nearYouTitle => 'Near You';

  @override
  String get nearYouIntro => 'Discover events near you';

  @override
  String get nearYouIntroBody =>
      'Allow HAPPYN to use your location to show what\'s happening nearby. You can also just pick a city.';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get chooseACity => 'Choose a city';

  @override
  String get chooseYourCity => 'Choose your city';

  @override
  String get citySearchHint => 'Search for a city';

  @override
  String get citySearchEmpty => 'Type a city name to see events around it.';

  @override
  String get citySearchNoResults => 'No city found.';

  @override
  String eventsAround(String city) {
    return 'Events around $city';
  }

  @override
  String eventsIn(String city) {
    return 'Events in $city';
  }

  @override
  String kmAway(String km) {
    return '$km km away';
  }

  @override
  String get locationRefused =>
      'No problem — pick a city instead and we\'ll show what\'s happening there.';

  @override
  String get nothingNearby => 'Nothing nearby yet 👀';

  @override
  String get nothingNearbyBody =>
      'We\'re still growing the HAPPYN community in your area.';

  @override
  String get exploreAllEvents => 'Explore all events';

  @override
  String get changeLocation => 'Change location';

  @override
  String get locationSection => 'Location';

  @override
  String get locationUsingGps => 'Using your device location';

  @override
  String locationUsingCity(String city) {
    return 'Using $city';
  }

  @override
  String get locationNotSet => 'Not set';

  @override
  String get manageEvent => 'Manage';

  @override
  String get manageEventTitle => 'Manage event';

  @override
  String get overviewSection => 'Overview';

  @override
  String get ticketsSoldLabel => 'Tickets sold';

  @override
  String get checkedInLabel => 'Checked in';

  @override
  String get grossSalesLabel => 'Gross sales';

  @override
  String get byTierSection => 'By ticket type';

  @override
  String soldOfCapacity(int sold, int total) {
    return '$sold of $total';
  }

  @override
  String noCapacity(int sold) {
    return '$sold sold';
  }

  @override
  String get remainingSection => 'Seats left';

  @override
  String remainingLabel(int count) {
    return '$count left';
  }

  @override
  String get attendeesSection => 'Attendees';

  @override
  String get attendeeSearch => 'Search a name…';

  @override
  String get noAttendeesYet => 'No one has a ticket yet.';

  @override
  String get attendeeNotFound => 'No attendee matches that name.';

  @override
  String get checkedInBadge => 'Checked in';

  @override
  String get notCheckedInBadge => 'Expected';

  @override
  String get openScanner => 'Scan tickets';

  @override
  String get attendeePrivacyNote =>
      'You see who holds a ticket for your event, so you can let someone in when their phone is dead. Email addresses are never shared.';

  @override
  String get getTickets => 'Get Tickets';

  @override
  String get freeEntry => 'Free Entry';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notifToday => 'Today';

  @override
  String get notifYesterday => 'Yesterday';

  @override
  String get notifThisWeek => 'This week';

  @override
  String get notifEarlier => 'Earlier';

  @override
  String get rateAction => 'Rate';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get viewEvent => 'View event';

  @override
  String get allCaughtUp => 'You\'re all caught up';

  @override
  String get notifEmptyBody =>
      'Cancellations and event changes will show up here.';

  @override
  String get timeNow => 'now';

  @override
  String timeMinutesShort(int m) {
    return '${m}m';
  }

  @override
  String timeHoursShort(int h) {
    return '${h}h';
  }

  @override
  String timeDaysShort(int d) {
    return '${d}d';
  }

  @override
  String timeWeeksShort(int w) {
    return '${w}w';
  }

  @override
  String get createEventTitle => 'Create Event';

  @override
  String get editEventTitle => 'Edit Event';

  @override
  String get generalAdmission => 'General Admission';

  @override
  String get tierNameHint => 'Tier name (e.g. VIP)';

  @override
  String get qtyHint => 'Qty e.g. 100';

  @override
  String get youReceiveLabel => 'YOU RECEIVE';

  @override
  String get buyerPaysLabel => 'BUYER PAYS';

  @override
  String feeBreakdown(String processing, String platform) {
    return 'Payment processing $processing · HAPPYN commission $platform';
  }

  @override
  String youReceiveApprox(String amount) {
    return 'You receive about $amount per ticket';
  }

  @override
  String priceTooLow(String amount) {
    return 'Too low to cover the fees. Minimum $amount.';
  }

  @override
  String get roundUpTo => 'Round up to';

  @override
  String get createTicketsAvailable => 'Tickets available';

  @override
  String get createMaxPerPerson => 'Maximum per person';

  @override
  String eventWhen(String date, String time) {
    return '$date at $time';
  }

  @override
  String get priceFreeHint => '0 = free';

  @override
  String tierSoldInfo(int sold) {
    return '$sold sold · min quantity $sold';
  }

  @override
  String get maxPerPersonHint => 'Max/person (0=∞)';

  @override
  String mustBeOrganizerAge(int age) {
    return 'You must be $age+ to organize an event';
  }

  @override
  String get errEnterTitle => 'Please enter a title';

  @override
  String get errEnterCity => 'Please enter a city';

  @override
  String errQtyBelowSold(String name, int sold) {
    return '\"$name\": quantity can\'t be below $sold sold';
  }

  @override
  String get errKeepOneTier => 'Keep at least one ticket tier';

  @override
  String get errAddOneTier => 'Add at least one ticket tier (name + quantity)';

  @override
  String get eventUpdated => 'Event updated ✓';

  @override
  String get eventCreated => 'Event created successfully! 🎉';

  @override
  String errGeneric(String msg) {
    return 'Error: $msg';
  }

  @override
  String inviteShareText(String title, String code) {
    return 'Join my event “$title” on HAPPYN 🎟️\nOpen the app → “Have an invite code?” → enter: $code';
  }

  @override
  String get privateEventCreated => 'Private event created 🎉';

  @override
  String get privateEventCreatedBody =>
      'Only people with this code can find and join your event.';

  @override
  String get codeCopied => 'Code copied ✓';

  @override
  String get copyCode => 'Copy code';

  @override
  String get inviteCopied => 'Invite copied — paste it anywhere ✓';

  @override
  String get share => 'Share';

  @override
  String get done => 'Done';

  @override
  String get eventTitleLabel => 'Event Title *';

  @override
  String get categoryLabel => 'Category *';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get descriptionHint => 'Tell people about your event...';

  @override
  String get locationLabel => 'Location *';

  @override
  String get dateTimeLabel => 'Date & Time *';

  @override
  String get startLabel => 'Start';

  @override
  String get endLabel => 'End';

  @override
  String get ticketTiersLabel => 'Ticket Tiers *';

  @override
  String get createSectionDetails => 'Details';

  @override
  String get createSectionTickets => 'Tickets';

  @override
  String get createSectionMedia => 'Media';

  @override
  String get createSectionSettings => 'Settings';

  @override
  String get createVisibilityLabel => 'Visibility';

  @override
  String get createVisibilityPublic => 'Public';

  @override
  String get createVisibilityPrivate => 'Private';

  @override
  String get addTier => 'Add tier';

  @override
  String get coverImageLabel => 'Cover Image';

  @override
  String get tapToChoosePhoto => 'Tap to choose a cover photo';

  @override
  String get postAddPhoto => 'Photo';

  @override
  String get postAddVideo => 'Video';

  @override
  String get videoPreparing => 'Preparing video…';

  @override
  String get videoTrimmedNotice => 'Only the first 60 seconds will be posted.';

  @override
  String get videoTrimmedBadge => '60s max';

  @override
  String get videoBadge => 'Video';

  @override
  String get videoFailed => 'Couldn\'t prepare the video. Try again.';

  @override
  String get videoTooLong =>
      'Your video is longer than 60s. Trim it in your gallery (60s max), then try again.';

  @override
  String get dashTitle => 'My revenue';

  @override
  String get dashSubtitle => 'Revenue, tickets and payouts';

  @override
  String get dashWeek => '7 days';

  @override
  String get dashMonth => '30 days';

  @override
  String get dashAll => 'All';

  @override
  String get dashNetRevenue => 'Net revenue';

  @override
  String get dashTicketsSold => 'Tickets sold';

  @override
  String get dashAttendees => 'Attendees';

  @override
  String get dashAttendanceRate => 'Attendance rate';

  @override
  String dashScannedOf(int scanned, int sold) {
    return '$scanned of $sold tickets scanned';
  }

  @override
  String get dashNextPayout => 'Next payout';

  @override
  String dashPayoutInDays(int days) {
    return 'Payout in $days d';
  }

  @override
  String dashDaysShort(int days) {
    return '$days d';
  }

  @override
  String get dashPayoutReady => 'Ready';

  @override
  String get dashPayoutScheduled => 'Payout 7 days after the event';

  @override
  String get dashHoldNoScans => 'On hold · no ticket scanned';

  @override
  String get dashHoldFirstEvent => 'On hold · first event (review)';

  @override
  String get dashHoldManual => 'On hold by an admin';

  @override
  String dashPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get dashTicketing => 'Ticketing';

  @override
  String get dashPresence => 'Attendance';

  @override
  String get dashByEvent => 'By event';

  @override
  String get dashFree => 'Free';

  @override
  String get dashNoEvents => 'No events for this period';

  @override
  String get coverOptional =>
      'Optional — a default image is used if you skip this.';

  @override
  String get eventVideoLabel => 'Video for the feed';

  @override
  String get eventVideoHelp =>
      'Choose a video from your camera roll. It will be posted to the event feed with comments enabled. Event privacy settings still apply.';

  @override
  String get chooseEventVideo => 'Choose a video';

  @override
  String get removeEventVideo => 'Remove video';

  @override
  String get ageRequirementLabel => 'Age requirement';

  @override
  String get allAges => 'All Ages';

  @override
  String get ageRequirementHelp =>
      'Attendees below the age are blocked at checkout. Final age check is done at the door by the organizer.';

  @override
  String get privateEventLabel => 'Private event';

  @override
  String get privateEventOnHelp =>
      'Hidden from Discover. Only people with the invite code can join.';

  @override
  String get privateEventOffHelp => 'Listed publicly in Discover for everyone.';

  @override
  String inviteCodeLabel(String code) {
    return 'Invite code: $code';
  }

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get publishEvent => 'Publish Event';

  @override
  String ageBlockedBody(int minAge) {
    return 'This event is $minAge+. Your account doesn\'t meet the age requirement, so tickets can\'t be purchased.';
  }

  @override
  String get paymentCancelled => 'Payment cancelled';

  @override
  String get errEventEndedTickets =>
      'This event has ended — tickets are closed.';

  @override
  String get errLimitPerPerson =>
      'You reached the limit per person for this ticket.';

  @override
  String get errNotEnoughTickets => 'Sorry, not enough tickets left.';

  @override
  String get errSignInAgain => 'Please sign in again.';

  @override
  String get errTicketUnavailable => 'This ticket is no longer available.';

  @override
  String get errPaymentsNotSetup => 'Payments are not set up yet.';

  @override
  String get errSomethingWrong => 'Something went wrong. Please try again.';

  @override
  String get selectTicketType => 'Select Ticket Type';

  @override
  String onlyLeft(int n) {
    return 'Only $n left';
  }

  @override
  String get soldOut => 'Sold Out';

  @override
  String get quantity => 'Quantity';

  @override
  String get total => 'Total to pay';

  @override
  String get checkout => 'Checkout';

  @override
  String get noTicketsAvailable => 'No tickets available yet';

  @override
  String get organizerNoTickets => 'The organizer hasn\'t added tickets yet.';

  @override
  String get qrLoadError => 'Could not load your ticket QR. Tap to retry.';

  @override
  String get myTicket => 'My Ticket';

  @override
  String get ticketCancelledBanner =>
      'This event was cancelled by the organizer. This ticket is no longer valid.';

  @override
  String get scanAtEntry => 'Scan at entry';

  @override
  String get secureCodeRefreshes => 'Secure code · refreshes automatically';

  @override
  String get ticketDetails => 'Ticket Details';

  @override
  String get labelDate => 'DATE';

  @override
  String get labelType => 'TYPE';

  @override
  String get labelPrice => 'PRICE';

  @override
  String get orderId => 'Order ID';

  @override
  String get typeLabel => 'Type';

  @override
  String get statusLabel => 'Status';

  @override
  String get statusValid => 'Valid ✓';

  @override
  String get venueLabel => 'Venue';

  @override
  String get transferHint => 'Give this ticket to someone you follow.';

  @override
  String get transferTicket => 'Transfer ticket';

  @override
  String get transferSheetBody =>
      'Choose someone you follow. The ticket leaves your account and gets a new QR code.';

  @override
  String get sendTicket => 'Send ticket';

  @override
  String get transferErrSelf => 'That ticket is already yours.';

  @override
  String get transferErrNotTransferable =>
      'This ticket can no longer be transferred.';

  @override
  String get transferErrEventCancelled => 'This event was cancelled.';

  @override
  String get transferErrEventEnded => 'This event has already ended.';

  @override
  String get transferFailed => 'Transfer failed. Please try again.';

  @override
  String get whosGoing => 'Who\'s going';

  @override
  String connectionsGoing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people you know are going',
      one: '1 person you know is going',
    );
    return '$_temp0';
  }

  @override
  String get attendedLabel => 'Was there';

  @override
  String get showImGoing => 'Show connections I am going';

  @override
  String get showImGoingHelp =>
      'People you follow each other with will see you on this event. Nothing is posted and nobody is notified.';

  @override
  String get visibilityUpdated => 'Visibility updated';

  @override
  String get visibilityFailed => 'Could not update visibility.';

  @override
  String get myEventsTitle => 'My events';

  @override
  String get myEventsEmpty => 'You haven\'t created an event yet.';

  @override
  String get myEventsEmptyBody =>
      'Once you do, you\'ll follow your sales and your door from here.';

  @override
  String get stateDraft => 'Draft';

  @override
  String get statePublished => 'Published';

  @override
  String get stateCancelled => 'Cancelled';

  @override
  String get stateFinished => 'Finished';

  @override
  String get myTicketsTitle => 'My Tickets';

  @override
  String get tabUpcoming => 'Upcoming';

  @override
  String get tabPast => 'Past';

  @override
  String get noUpcomingTickets => 'No upcoming tickets';

  @override
  String get noPastTickets => 'No past tickets';

  @override
  String get discoverAndBuy => 'Discover events and buy your first ticket!';

  @override
  String get viewQR => 'View QR';

  @override
  String get welcomeIn => 'Welcome in!';

  @override
  String get scanAlreadyScanned => 'This ticket has already been scanned.';

  @override
  String get scanExpired => 'The QR code expired. Ask the guest to refresh it.';

  @override
  String get scanNotOrganizer => 'You are not the organizer of this event.';

  @override
  String get scanInvalid => 'This QR code is not a valid HAPPYN ticket.';

  @override
  String get scanNetworkError => 'Network error. Try again.';

  @override
  String get scanNext => 'Scan next';

  @override
  String get scanTicketsTitle => 'Scan tickets';

  @override
  String get scanResultAdmitted => 'Admitted';

  @override
  String get scanResultAlreadyUsed => 'Already used';

  @override
  String get scanResultExpired => 'Expired';

  @override
  String get scanResultNotAuthorized => 'Not authorized';

  @override
  String get scanResultInvalid => 'Invalid';

  @override
  String get paymentReceived => 'Payment received ✓';

  @override
  String get issuingTicket => 'Issuing your ticket…';

  @override
  String get almostThere => 'Almost there';

  @override
  String get paymentDelayBody =>
      'Your payment went through. Your ticket is taking a little longer than usual. It will appear in My Tickets shortly.';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get statEvents => 'Events';

  @override
  String get favorites => 'Favorites';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get tapHeartToSave => 'Tap the ♥ on an event to save it here.';

  @override
  String get noEventsCreated => 'You haven\'t created any events yet.';

  @override
  String get tapPlusToCreate => 'Tap the + button to create your first event!';

  @override
  String get emailLabel => 'Email';

  @override
  String get aboutLocation => 'Location';

  @override
  String get memberSince => 'Member since';

  @override
  String get eventDeleted => 'Event deleted';

  @override
  String get couldNotDeleteEvent => 'Could not delete this event.';

  @override
  String get cantDeleteHasTickets =>
      'Can\'t delete: this event has sold tickets. Cancel it instead.';

  @override
  String get deleteEventTitle => 'Delete event?';

  @override
  String get deleteEventBody =>
      'This cannot be undone. If tickets have been sold, cancel the event instead so buyers are refunded.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get completeYourProfile => 'Complete your profile';

  @override
  String get skip => 'Skip';

  @override
  String get optionalDoLater => 'Optional — you can do this later in settings.';

  @override
  String get interestsLabel => 'Interests';

  @override
  String get cityLabel => 'City';

  @override
  String get bioLabel => 'Bio';

  @override
  String get saveAndContinue => 'Save & Continue';

  @override
  String get couldNotSaveLater =>
      'Could not save. You can do it later in settings.';

  @override
  String get cityHintShort => 'e.g. Toronto, ON';

  @override
  String get bioHint => 'A few words about you...';

  @override
  String get yourNameHint => 'Your name';

  @override
  String get tapToChangePhoto => 'Tap to change photo';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get emailChangesSoon => 'Email changes are coming soon.';

  @override
  String get profileUpdated => 'Profile updated ✓';

  @override
  String get couldNotSaveRetry => 'Could not save. Please try again.';

  @override
  String get joinPrivateEvent => 'Join private event';

  @override
  String get gotInviteCode => 'Got an invite code?';

  @override
  String get joinPrivateBody =>
      'Private events don\'t show up in Discover. Enter the code the organizer shared with you to open it.';

  @override
  String get inviteCodePlaceholder => 'HPN-XXXXX';

  @override
  String get openEvent => 'Open event';

  @override
  String get errEnterInviteCode => 'Enter the invite code.';

  @override
  String get errNoPrivateEvent => 'No private event found for that code.';

  @override
  String get errSomethingWrongRetry =>
      'Something went wrong. Please try again.';

  @override
  String get navHome => 'Home';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navTickets => 'Tickets';

  @override
  String get navProfile => 'Profile';

  @override
  String get navCreate => 'Create';

  @override
  String get onbTitle1 => 'Find your next moment.';

  @override
  String get onbSub1 =>
      'Sport, live music or a coffee meetup. Discover events that feel like you.';

  @override
  String get onbTitle2 => 'Make plans together.';

  @override
  String get onbSub2 =>
      'Share an event, message your friends and send them a ticket.';

  @override
  String get onbTitle3 => 'Your ticket.\nReady to go.';

  @override
  String get onbSub3 => 'Open the app. Scan at entry. Enjoy the moment.';

  @override
  String get onbContinue => 'Continue';

  @override
  String get getStarted => 'Get Started';

  @override
  String get splashTagline => 'FIND THE ONES. BE THE MOMENT.';

  @override
  String get welcomeLine1 => 'Find the ones.';

  @override
  String get welcomeLine2 => 'Be the moment.';

  @override
  String get welcomeHaveAccount => 'I already have an account';

  @override
  String get authSignUpTitle => 'Create your account';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authSignUpSub => 'Every event near you, in one place.';

  @override
  String get authLoginSub => 'Log in to get back to your events.';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithEmail => 'Continue with email';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authNoAccount => 'Don\'t have an account?';

  @override
  String get authContinueAgree => 'By continuing, you agree to our ';

  @override
  String get dobTitle => 'Your date of birth';

  @override
  String get dobWhy =>
      'HAPPYN is for people 18 and older, and some events have a minimum age. Your date of birth is never shown to anyone, and can\'t be changed afterwards.';

  @override
  String get dobTooYoungTitle => 'HAPPYN is for people 18 and older';

  @override
  String get dobTooYoungBody =>
      'Accounts can\'t be opened before age 18. This one will be deleted, along with the information received at sign-up.';

  @override
  String get dobTooYoungOk => 'Got it';

  @override
  String get consentTitle => 'Terms and privacy';

  @override
  String get consentTitleUpdate => 'Our terms have changed';

  @override
  String get consentIntro =>
      'To use HAPPYN, you need to accept the documents below. Here are their key points; the full text of each is one tap away.';

  @override
  String get consentIntroUpdate =>
      'A new version is in effect. Here are the key points of the updated documents; accept them to keep using HAPPYN.';

  @override
  String get consentAccept => 'I agree';

  @override
  String get consentVersionChanged =>
      'A document was just updated. Read it again before accepting.';

  @override
  String get consentUpdated => 'Updated';

  @override
  String consentStatement(String documents) {
    return 'By tapping “I agree”, you accept: $documents.';
  }

  @override
  String get consentReadFull => 'Read the full document';

  @override
  String get consentMore => 'Keep reading';

  @override
  String get consentCheckbox => 'I have read and accept these documents.';

  @override
  String get consentNeedCheck => 'Tick the box to accept.';

  @override
  String messageFollowTitle(String name) {
    return 'Message $name';
  }

  @override
  String messageFollowBody(String name) {
    return 'On HAPPYN, you message people you follow. Follow $name to send them a message.';
  }

  @override
  String get messageFollowAndWrite => 'Follow and message';

  @override
  String get clearAllNotifications => 'Clear all';

  @override
  String get clearAllNotificationsTitle => 'Clear all notifications?';

  @override
  String get clearAllNotificationsBody =>
      'They will be removed from the list for good. Your messages aren\'t affected.';

  @override
  String ticketMsgReceived(String name) {
    return '$name sent you a ticket';
  }

  @override
  String ticketMsgSent(String name) {
    return 'You sent a ticket to $name';
  }

  @override
  String get ticketMsgOpen => 'View my ticket';

  @override
  String get transferNoteHint => 'Add a note (optional)';

  @override
  String get transferErrNoteTooLong =>
      'Your note is too long (500 characters max).';

  @override
  String get legalTerms => 'Terms of Service';

  @override
  String get legalPrivacy => 'Privacy Policy';

  @override
  String get legalCommunity => 'Community Guidelines';

  @override
  String get getDirections => 'Get directions';

  @override
  String get couldNotOpenMaps => 'Could not open a maps app.';

  @override
  String get documentNotFound => 'Document not found';

  @override
  String aboutHappynBody(String version) {
    return 'Find the ones. Be the moment.\n\nDiscover, create, and attend events. Version $version.';
  }

  @override
  String get selectDateOfBirth => 'Select your date of birth';

  @override
  String get deleteAccountWarning =>
      'This is permanent and cannot be undone. Your profile, photo, posts, comments, favourites and notifications will be deleted.';

  @override
  String get deleteAccountRetention =>
      'Past tickets and past events are kept for legal and accounting reasons, but are detached from your profile. Your past events will show “Organizer deleted”. Messages you sent stay with the people who received them, shown as from “Deleted account”.';

  @override
  String get deleteAccountWhatHappens => 'What will happen';

  @override
  String deleteAccountTicketsCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upcoming tickets will be cancelled',
      one: '1 upcoming ticket will be cancelled',
    );
    return '$_temp0';
  }

  @override
  String deleteAccountEventsCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count upcoming events will be cancelled and their attendees notified',
      one: '1 upcoming event will be cancelled and its attendees notified',
    );
    return '$_temp0';
  }

  @override
  String deleteAccountEventsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upcoming events with no attendee will be deleted',
      one: '1 upcoming event with no attendee will be deleted',
    );
    return '$_temp0';
  }

  @override
  String get deleteAccountNothingPending =>
      'You have nothing pending — your account can be deleted right away.';

  @override
  String deleteAccountBlocked(String email) {
    return 'You\'ve sold paid tickets for an upcoming event. Cancel the event first — your buyers will be refunded. Questions: $email';
  }

  @override
  String get deleteAccountConfirmEmail => 'Type your email address to confirm';

  @override
  String get deleteAccountEmailMismatch =>
      'That doesn\'t match your email address.';

  @override
  String get deleteMyAccount => 'Delete my account';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String deletionFailed(String email) {
    return 'Deletion failed. Please try again or write to $email.';
  }

  @override
  String get moments => 'Moments';

  @override
  String get feedDiscover => 'Discover';

  @override
  String get feedFollowing => 'Following';

  @override
  String get feedEmpty => 'Nothing here yet';

  @override
  String get feedEmptyBody => 'Be the first to share a moment.';

  @override
  String get feedFollowingEmpty => 'Your feed is quiet';

  @override
  String get feedFollowingEmptyBody => 'Follow people to see their posts here.';

  @override
  String get onNow => 'Happening soon';

  @override
  String get newPost => 'New post';

  @override
  String get postCaptionHint => 'Say something about it...';

  @override
  String get attachEvent => 'Attach an event';

  @override
  String get noEventAttached => 'No event';

  @override
  String get postShare => 'Share';

  @override
  String get postCreated => 'Posted';

  @override
  String get postFailed => 'Could not publish. Please try again.';

  @override
  String get postNeedsContent => 'Add a photo or a few words.';

  @override
  String get postNeedsEvent => 'Choose the event this is about.';

  @override
  String get attachEventRequired => 'Event *';

  @override
  String get chooseEvent => 'Choose an event';

  @override
  String get noAttachableEvents =>
      'You have no event to post about yet. Get a ticket or create an event first.';

  @override
  String get shareMoment => 'Share a moment';

  @override
  String get reportPost => 'Report this post';

  @override
  String get editPost => 'Edit post';

  @override
  String get postUpdated => 'Post updated';

  @override
  String get postEdited => 'edited';

  @override
  String get postNeedsText => 'A post without media needs some text.';

  @override
  String get deletePost => 'Delete post';

  @override
  String get deletePostConfirm => 'Delete this post? This cannot be undone.';

  @override
  String get postDeleted => 'Post deleted';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameHint => 'your.username';

  @override
  String get usernameAvailable => 'Available';

  @override
  String get usernameTaken => 'Already taken';

  @override
  String get usernameReserved => 'This name is reserved';

  @override
  String get usernameRules =>
      '3 to 20 characters: letters, numbers, dot, underscore';

  @override
  String get usernameUnchecked =>
      'Couldn\'t check right now — we\'ll check when you save';

  @override
  String get usernameFixFirst => 'Pick an available username first.';

  @override
  String get findPeople => 'Find people';

  @override
  String get peopleSearchHint => 'Name or @username';

  @override
  String get peopleSearchIntro =>
      'Search for someone by their name or @username.';

  @override
  String get peopleSearchFailed =>
      'The search didn\'t go through. Check your connection.';

  @override
  String get peopleNoMatch => 'No one matches that search.';

  @override
  String get followListFailed => 'Couldn\'t load this list.';

  @override
  String get noFollowersYet => 'No followers yet.';

  @override
  String get noFollowingYet => 'Not following anyone yet.';

  @override
  String get follow => 'Follow';

  @override
  String get unfollow => 'Following';

  @override
  String get postsCount => 'Posts';

  @override
  String get createEventChoice => 'Event';

  @override
  String get createPostChoice => 'Post';

  @override
  String get createWhat => 'What do you want to create?';

  @override
  String get report => 'Report';

  @override
  String get reportEvent => 'Report this event';

  @override
  String get reportReason => 'Why are you reporting this?';

  @override
  String get reportReasonSpam => 'Spam or repetitive';

  @override
  String get reportReasonInappropriate => 'Inappropriate or offensive';

  @override
  String get reportReasonScam => 'Scam or fraud';

  @override
  String get reportReasonMisleading => 'Misleading information';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportDetailsHint => 'Add details (optional)';

  @override
  String get reportSubmit => 'Send report';

  @override
  String get reportThanks => 'Thanks — our team will review this.';

  @override
  String get reportFailed => 'Could not send the report. Please try again.';

  @override
  String get organizedBy => 'ORGANIZED BY';

  @override
  String get blockOrganizer => 'Block organizer';

  @override
  String get blockConfirmTitle => 'Block this organizer?';

  @override
  String get blockConfirmBody =>
      'You will no longer see their events. You can unblock them at any time from Settings.';

  @override
  String get block => 'Block';

  @override
  String get unblock => 'Unblock';

  @override
  String get userBlocked => 'Account blocked.';

  @override
  String get userUnblocked => 'Account unblocked.';

  @override
  String get blockedAccount => 'Blocked account';

  @override
  String get blockedUsersEmpty => 'You haven\'t blocked anyone';

  @override
  String get blockedUsersEmptyBody =>
      'Blocked accounts and their events won\'t appear in your feeds.';

  @override
  String get payoutsTitle => 'Get paid';

  @override
  String get payoutsHistory => 'By event';

  @override
  String get payoutsEmpty => 'No sales yet';

  @override
  String get payoutsEmptyBody =>
      'As soon as a paid ticket sells, you\'ll see what it earns you here, event by event.';

  @override
  String get payoutStatusUnknown => 'Couldn\'t check';

  @override
  String get payoutStatusUnknownBody =>
      'We couldn\'t reach the server. Pull down to try again.';

  @override
  String get payoutReady => 'You\'re set up to get paid';

  @override
  String get payoutReadyBody =>
      'Your account is verified. For each event, your money is transferred 7 days after it ends — time to process refunds and make sure everything went well. Your first payout goes through a check on our side.';

  @override
  String get payoutManageAccount => 'Manage my bank account';

  @override
  String get payoutPending => 'Verification in progress';

  @override
  String get payoutPendingBody =>
      'Our payment partner is reviewing your information. This usually takes a few minutes, sometimes one business day. Nothing to do on your side — we\'ll show it here when it\'s done.';

  @override
  String get payoutBlocked => 'Your account is on hold';

  @override
  String get payoutBlockedBody =>
      'Our payment partner needs one more piece of information or a document before it can send you money. Until that\'s resolved, your paid events can\'t sell.';

  @override
  String get payoutFixAccount => 'Fix this';

  @override
  String get payoutIncomplete => 'Setup unfinished';

  @override
  String get payoutIncompleteBody =>
      'You started but the form wasn\'t submitted. Your paid events can\'t sell until it is.';

  @override
  String get payoutNotStarted => 'Not set up yet';

  @override
  String get payoutNotStartedBody =>
      'To sell paid tickets, you first need to tell us where to send your money. Our payment partner will ask for your identity and a bank account. It takes about 5 minutes.';

  @override
  String get payoutResume => 'Pick up where I left off';

  @override
  String get payoutStart => 'Set up payments';

  @override
  String get payoutLinkFailed =>
      'Couldn\'t open the form. Try again in a moment.';

  @override
  String get payoutAccountSuspended =>
      'Your HAPPYN account is suspended: you can\'t set up payments right now.';

  @override
  String get payoutNoAccountYet => 'Set up your payments first.';

  @override
  String get payoutStatusPaid => 'Paid';

  @override
  String get payoutStatusFailed => 'Failed';

  @override
  String get payoutStatusNothing => 'Nothing owed';

  @override
  String get payoutStatusScheduled => 'Upcoming';

  @override
  String get payoutNetLabel => 'What you receive';

  @override
  String get payoutGross => 'Tickets sold';

  @override
  String get payoutRefunded => 'Refunds and disputes';

  @override
  String get payoutProcessingFees => 'Processing fees';

  @override
  String get payoutCommission => 'HAPPYN commission';

  @override
  String payoutPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get payoutFailedBody =>
      'The transfer didn\'t go through. We\'re on it — write to us if nothing moves within 2 business days.';

  @override
  String get payoutNothingBody => 'Nothing left to pay out for this event.';

  @override
  String get payoutAfterEvent => 'Paid out after the event ends.';

  @override
  String payoutScheduledFor(String date) {
    return 'Payout expected around $date';
  }

  @override
  String get payoutUntitledEvent => 'Untitled event';

  @override
  String get errSalesNotOpen =>
      'Sales aren\'t open for this event yet. Try again later.';

  @override
  String get couldNotLoadProfile =>
      'Could not load your profile details. Pull back and try again.';

  @override
  String get couldNotOpenEvent => 'Could not open this event.';

  @override
  String deleteAccountBlockedEarnings(String email) {
    return 'You have earnings that haven\'t been paid out yet. Deleting now would cut the link to your payout account and you\'d lose them. Wait for the payout, or write to $email.';
  }

  @override
  String deleteAccountBlockedTickets(String email) {
    return 'You hold a paid ticket for an upcoming event. Cancel it to get refunded, or transfer it to someone — then you can delete your account. Past the cancellation deadline, you can delete it once the event is over. Questions: $email';
  }

  @override
  String get deletedAccount => 'Deleted account';

  @override
  String get conversationClosed =>
      'This account no longer exists. You can still read this conversation, but not reply.';

  @override
  String get shareSearch => 'Search';

  @override
  String get shareNoFollowing => 'Follow people to send them posts and events.';

  @override
  String get shareNoMatch => 'No one you follow matches.';

  @override
  String get shareNoteHint => 'Add a message…';

  @override
  String shareSendCount(int count) {
    return 'Send ($count)';
  }

  @override
  String shareMaxPeople(int count) {
    return 'Up to $count people at a time.';
  }

  @override
  String shareSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent to $count people',
      one: 'Sent to 1 person',
    );
    return '$_temp0';
  }

  @override
  String shareSentPartly(int sent, int total) {
    return 'Sent to $sent of $total. Try again for the others.';
  }

  @override
  String get shareFailed => 'Couldn\'t send. Please try again.';

  @override
  String get shareCopy => 'Copy';

  @override
  String get shareCopied => 'Copied';

  @override
  String get shareMore => 'More';

  @override
  String get shareInAppOnly =>
      'Only shareable inside HAPPYN — this is private or limited to attendees.';

  @override
  String shareEventText(String title, String date) {
    return '$title — $date. Find it on HAPPYN:';
  }

  @override
  String sharePostText(String author, String event) {
    return '$author posted from $event on HAPPYN:';
  }

  @override
  String get sharedPost => 'Shared a post';

  @override
  String get sharedEvent => 'Shared an event';

  @override
  String get sharedContentUnavailable => 'This isn\'t available to you.';

  @override
  String get sharedContentDeleted => 'This was deleted.';

  @override
  String get post => 'Post';

  @override
  String get sharedSomething => 'Shared something';

  @override
  String get viewProfile => 'View profile';

  @override
  String get conversationOptions => 'Options';

  @override
  String transferConfirmTitle(String name) {
    return 'Send your ticket to $name?';
  }

  @override
  String get transferConfirmBody =>
      'It moves to their account and its QR code changes. This can\'t be undone.';

  @override
  String get transferNotRefundable =>
      'This ticket won\'t be refundable anymore.';

  @override
  String get transferConfirm => 'Transfer';

  @override
  String ticketSentToPerson(String name) {
    return 'Ticket sent to $name 🎟️';
  }

  @override
  String get transferErrNotFollowing =>
      'You can only transfer to people you follow.';

  @override
  String get transferErrNotAllowed =>
      'You can\'t transfer a ticket to this account.';

  @override
  String get transferErrAge =>
      'This person doesn\'t meet the event\'s age requirement.';

  @override
  String get cancelErrTransferred => 'Transferred tickets can\'t be refunded.';

  @override
  String get comments => 'Comments';

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
      zero: 'No comments yet',
    );
    return '$_temp0';
  }

  @override
  String get commentHint => 'Add a comment…';

  @override
  String get commentsEmpty => 'Be the first to comment.';

  @override
  String get commentsClosed => 'Comments are turned off for this post.';

  @override
  String get commentsLoadFailed => 'Couldn\'t load comments.';

  @override
  String get commentSendFailed =>
      'Couldn\'t post your comment. Please try again.';

  @override
  String get commentDeleted => 'Comment deleted.';

  @override
  String get commentDeleteFailed => 'Couldn\'t delete this comment.';

  @override
  String get deleteComment => 'Delete comment';

  @override
  String get reportComment => 'Report comment';

  @override
  String get turnOffComments => 'Turn off comments';

  @override
  String get turnOnComments => 'Turn on comments';

  @override
  String get commentsTurnedOff => 'Comments turned off.';

  @override
  String get commentsTurnedOn => 'Comments turned on.';

  @override
  String get reportedComment => 'Reported comment';

  @override
  String get reportCommentOn => 'Under the post';

  @override
  String get couldNotOpenPost => 'Couldn\'t open this post.';

  @override
  String get cropTitle => 'Adjust photo';

  @override
  String get cropAction => 'Crop';

  @override
  String get viewAction => 'View';

  @override
  String get directionsShort => 'Directions';

  @override
  String eventUntilTime(String time) {
    return 'until $time';
  }

  @override
  String eventUntilDate(String date, String time) {
    return 'until $date · $time';
  }

  @override
  String get payoutStatusCancelled => 'Cancelled';

  @override
  String get payoutCancelledRefunded =>
      'Event cancelled — buyers were refunded. Nothing will be paid out.';

  @override
  String get payoutCancelledRefundsPending =>
      'Event cancelled — some buyers haven\'t been refunded yet. Nothing will be paid out.';

  @override
  String get venueNameLabel => 'Venue name (optional)';

  @override
  String get venueNameHint => 'e.g. Le Petit Chicago';

  @override
  String get payoutsNeededTitle => 'Set up payouts to sell paid tickets';

  @override
  String get payoutsNeededCreateBody =>
      'Paid tickets go on sale once your payout account is active. Your event will be saved as a draft; publish it as soon as you\'re set up. To come back to it later: Settings › Payouts.';

  @override
  String get payoutsNeededPublishBody =>
      'This event has paid tickets. Set up your payouts first, in Settings › Payouts.';

  @override
  String get payoutsSaveDraftAndSetUp => 'Save as draft and set up';

  @override
  String get payoutsSetUp => 'Set up payouts';

  @override
  String get eventSavedAsDraft =>
      'Saved as a draft. Publish it once your payouts are active.';

  @override
  String get ticketsOnSaleSoon => 'Tickets on sale soon';

  @override
  String get profileNoEventsOther => 'No events yet';

  @override
  String get profileNoEventsOtherBody => 'Their events will show up here.';

  @override
  String get profileNoMomentsMine => 'You haven\'t shared any moments yet.';

  @override
  String get profileNoMomentsMineBody =>
      'Tap the + button to share your first moment.';

  @override
  String get profileNoMomentsOther => 'No moments yet';

  @override
  String get profileNoMomentsOtherBody => 'Their moments will show up here.';

  @override
  String get directionsTo => 'Directions to';

  @override
  String get appleMaps => 'Apple Maps';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get addressCopied => 'Address copied';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get maintenanceTitle => 'Back very soon';

  @override
  String get maintenanceBody =>
      'HAPPYN is making a quick update. The app will be back in a few moments.';

  @override
  String get updateRequiredTitle => 'Update HAPPYN';

  @override
  String get updateRequiredBody =>
      'This version of the app is no longer supported. Install the latest version from the App Store to continue.';

  @override
  String get updateRequiredButton => 'Update';

  @override
  String get appStatusTitle => 'Maintenance and version';

  @override
  String get appStatusMaintenance => 'Maintenance mode';

  @override
  String get appStatusMaintenanceHint =>
      'Blocks the app for everyone except admins.';

  @override
  String get appStatusMessageFr => 'French message (optional)';

  @override
  String get appStatusMessageEn => 'English message (optional)';

  @override
  String get appStatusMinVersion => 'Minimum version (optional)';

  @override
  String appStatusMinVersionHint(String version) {
    return 'Older versions will have to update. This app: $version.';
  }

  @override
  String get appStatusBadVersion => 'Expected version format: 1.2.0.';

  @override
  String get appStatusSaved => 'Saved. Open apps switch over right away.';

  @override
  String get appStatusConfirmTitle => 'Turn on maintenance?';

  @override
  String get appStatusConfirmBody =>
      'The whole app will be blocked for everyone except admins until you turn it off.';

  @override
  String get appStatusConfirmAction => 'Turn on';

  @override
  String get rateTitle => 'Rate the event';

  @override
  String get rateTapStars => 'Tap the stars to rate';

  @override
  String get rateStars1 => 'Disappointing';

  @override
  String get rateStars2 => 'Meh';

  @override
  String get rateStars3 => 'Okay';

  @override
  String get rateStars4 => 'Very good';

  @override
  String get rateStars5 => 'Amazing';

  @override
  String get rateTagsTitle => 'What you liked (optional)';

  @override
  String get rateCommentHint => 'A word for the organizer…';

  @override
  String get rateCommentPrivacy =>
      'Only the organizer will read your comment, without knowing who wrote it.';

  @override
  String get rateSubmit => 'Send my rating';

  @override
  String get rateUpdate => 'Update my rating';

  @override
  String rateEditableUntil(String date) {
    return 'You can change it until $date';
  }

  @override
  String get rateThanks => 'Thanks, your rating is saved!';

  @override
  String get rateClosed => 'Ratings for this event are closed.';

  @override
  String get rateCta => 'Were you there? Rate the event';

  @override
  String rateYourRating(int stars) {
    return 'Your rating: $stars/5 · Edit';
  }

  @override
  String get rateTagAmbiance => 'Atmosphere';

  @override
  String get rateTagOrganization => 'Organization';

  @override
  String get rateTagVenue => 'Venue';

  @override
  String get rateTagValue => 'Value for money';

  @override
  String get rateTagMusic => 'Music';

  @override
  String get rateTagSoundLight => 'Sound and lights';

  @override
  String get rateTagSpeakers => 'Speakers';

  @override
  String get rateTagContent => 'Content';

  @override
  String get rateTagNetworking => 'Networking';

  @override
  String get rateTagLevel => 'Level of play';

  @override
  String get rateTagFacilities => 'Facilities';

  @override
  String get rateTagFood => 'Food';

  @override
  String get rateTagDrinks => 'Drinks';

  @override
  String get rateTagArtworks => 'Artworks';

  @override
  String get rateTagStaging => 'Staging';

  @override
  String get rateTagMessage => 'Message';

  @override
  String get rateTagWorship => 'Worship';

  @override
  String get payoutsAdminTitle => 'Payouts';

  @override
  String get payoutsAdminEmpty =>
      'Nothing pending. Every payout has gone out or is on its way without a hold.';

  @override
  String get payoutStateHeld => 'Held';

  @override
  String get payoutStateFailed => 'Payout failed';

  @override
  String get payoutStateWaiting => 'Waiting';

  @override
  String get payoutStateNoAccount => 'Account not ready';

  @override
  String get payoutStateReady => 'Ready';

  @override
  String get payoutReasonNoScans => 'No ticket scanned';

  @override
  String get payoutReasonFirstEvent => 'First paid event';

  @override
  String get payoutReasonManual => 'Held by an admin';

  @override
  String payoutScanned(int scanned, int sold) {
    return '$scanned/$sold tickets scanned';
  }

  @override
  String payoutDue(String date) {
    return 'Due $date';
  }

  @override
  String get payoutRelease => 'Release';

  @override
  String get payoutHold => 'Hold';

  @override
  String get payoutHoldTitle => 'Hold this payout?';

  @override
  String get payoutHoldReasonHint => 'Why? (kept in the history)';

  @override
  String get payoutReleasedDone =>
      'Released: it goes out with the next run, tomorrow morning.';

  @override
  String get payoutHeldDone => 'Payout held.';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ratings',
      one: '1 rating',
    );
    return '$_temp0';
  }

  @override
  String get feedbackTitle => 'Attendee feedback';

  @override
  String feedbackEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pieces of attendee feedback',
      one: '1 piece of attendee feedback',
    );
    return '$_temp0';
  }

  @override
  String get feedbackEntryEmpty => 'Attendee feedback';

  @override
  String get feedbackNone =>
      'No ratings yet. Attendees scanned at the door get a request 24 hours after the end.';

  @override
  String get feedbackMostCited => 'Most mentioned';

  @override
  String get feedbackComments => 'Comments';

  @override
  String get feedbackNoComments => 'No comments yet.';

  @override
  String get feedbackAnonymous =>
      'Feedback is anonymous: you see what was said, never who said it.';

  @override
  String get introBasketball => 'Basketball';

  @override
  String get introMusic => 'Live Soul Music';

  @override
  String get introMeetup => 'Meet & Connect';

  @override
  String get introTicketDemo => 'Sample ticket';

  @override
  String get introTicketDate => 'Friday · 7:00 PM';

  @override
  String get introTicketVenue => 'Community court';

  @override
  String get introMessage => 'Who’s coming with me?';

  @override
  String get introReply => 'Count me in!';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get financeVerified => 'Account verified';

  @override
  String get financeReady => 'Ready to receive payouts.';

  @override
  String get financeHow => 'How payouts work';

  @override
  String get financeHistory => 'Payout history';

  @override
  String get financePayouts => 'Payouts';

  @override
  String get financeEmpty => 'No payouts yet';

  @override
  String get financeEmptyBody => 'Your paid ticket sales will appear here.';

  @override
  String get financeFreeNote => 'Free events do not generate payouts.';

  @override
  String get financeFreeRevenue => 'Free reservations generate no revenue.';

  @override
  String get financeReserved => 'Tickets reserved';

  @override
  String get financeEvents => 'Your events';

  @override
  String get financeNoPayout => 'No payout due';

  @override
  String get financeNoHistory => 'No payout history yet';

  @override
  String get financeHistoryEmptyBody =>
      'Completed and cancelled payouts will appear here.';

  @override
  String get financeSchedule =>
      'Payout details will appear once paid tickets sell.';

  @override
  String financeEventStats(int tickets, int scanned) {
    String _temp0 = intl.Intl.pluralLogic(
      tickets,
      locale: localeName,
      other: '$tickets tickets',
      one: '1 ticket',
    );
    return '$_temp0 · $scanned checked in';
  }

  @override
  String get financeNoUpcoming => 'No upcoming payouts';

  @override
  String get financeNoUpcomingBody =>
      'Your payout history remains available above.';
}
