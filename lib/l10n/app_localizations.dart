import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @sectionSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get sectionSocial;

  /// No description provided for @sectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get sectionNotifications;

  /// No description provided for @pushNotificationsToggle.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotificationsToggle;

  /// No description provided for @sectionMyActivity.
  ///
  /// In en, this message translates to:
  /// **'My Activity'**
  String get sectionMyActivity;

  /// No description provided for @sectionOrganizerTools.
  ///
  /// In en, this message translates to:
  /// **'Organizer Tools'**
  String get sectionOrganizerTools;

  /// No description provided for @sectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// No description provided for @sectionLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get sectionLegal;

  /// No description provided for @profileTabEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get profileTabEvents;

  /// No description provided for @profileTabPosts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get profileTabPosts;

  /// No description provided for @sectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get sectionAbout;

  /// No description provided for @sectionAccountActions.
  ///
  /// In en, this message translates to:
  /// **'Account Actions'**
  String get sectionAccountActions;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @notificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get notificationPreferences;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @messageAction.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageAction;

  /// No description provided for @reportViewEvent.
  ///
  /// In en, this message translates to:
  /// **'View event'**
  String get reportViewEvent;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet. Tap ✎ at the top to start a conversation.'**
  String get noMessagesYet;

  /// No description provided for @messagesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load messages. Pull down to try again.'**
  String get messagesLoadFailed;

  /// No description provided for @messagesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a conversation'**
  String get messagesSearchHint;

  /// No description provided for @newMessage.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get newMessage;

  /// No description provided for @newMessageEmpty.
  ///
  /// In en, this message translates to:
  /// **'Follow people to be able to message them.'**
  String get newMessageEmpty;

  /// No description provided for @userLabel.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userLabel;

  /// No description provided for @startConversation.
  ///
  /// In en, this message translates to:
  /// **'Say hello to start the conversation.'**
  String get startConversation;

  /// No description provided for @messageHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get messageHint;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessage;

  /// No description provided for @messageSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Message couldn\'t be sent. Please try again.'**
  String get messageSendFailed;

  /// No description provided for @messageStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start a conversation. Please try again.'**
  String get messageStartFailed;

  /// No description provided for @blockedUsers.
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blockedUsers;

  /// No description provided for @savedEvents.
  ///
  /// In en, this message translates to:
  /// **'Saved Events'**
  String get savedEvents;

  /// No description provided for @eventHistory.
  ///
  /// In en, this message translates to:
  /// **'Event History'**
  String get eventHistory;

  /// No description provided for @favoriteOrganizers.
  ///
  /// In en, this message translates to:
  /// **'Favorite Organizers'**
  String get favoriteOrganizers;

  /// No description provided for @myEvents.
  ///
  /// In en, this message translates to:
  /// **'My Events'**
  String get myEvents;

  /// No description provided for @payouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get payouts;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenter;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @reportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a Problem'**
  String get reportProblem;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get appVersion;

  /// No description provided for @aboutHappyn.
  ///
  /// In en, this message translates to:
  /// **'About HAPPYN'**
  String get aboutHappyn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @soon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get soon;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'{label} — coming soon'**
  String comingSoon(String label);

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back 👋'**
  String get welcomeBack;

  /// No description provided for @joinExperience.
  ///
  /// In en, this message translates to:
  /// **'Join the experience 🎉'**
  String get joinExperience;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @orEmail.
  ///
  /// In en, this message translates to:
  /// **'or email'**
  String get orEmail;

  /// No description provided for @appleSignInSoon.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in coming soon'**
  String get appleSignInSoon;

  /// No description provided for @passwordResetSoon.
  ///
  /// In en, this message translates to:
  /// **'Password reset — coming soon'**
  String get passwordResetSoon;

  /// No description provided for @bySigningUpAgree.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you agree to our '**
  String get bySigningUpAgree;

  /// No description provided for @termsWord.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get termsWord;

  /// No description provided for @andConnector.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get andConnector;

  /// No description provided for @privacyWord.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyWord;

  /// No description provided for @errFillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill all required fields'**
  String get errFillAllFields;

  /// No description provided for @errEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get errEnterName;

  /// No description provided for @errEnterDob.
  ///
  /// In en, this message translates to:
  /// **'Please enter your date of birth'**
  String get errEnterDob;

  /// No description provided for @errMinAccountAge.
  ///
  /// In en, this message translates to:
  /// **'You must be at least {age} to use HAPPYN'**
  String errMinAccountAge(int age);

  /// No description provided for @accountCreatedCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Account created. Check your email to confirm your account.'**
  String get accountCreatedCheckEmail;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search events, artists, venues...'**
  String get searchHint;

  /// No description provided for @eventsToDiscover.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No events to discover} =1{1 event to discover} other{{count} events to discover}}'**
  String eventsToDiscover(int count);

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @couldNotLoadEvents.
  ///
  /// In en, this message translates to:
  /// **'Could not load events'**
  String get couldNotLoadEvents;

  /// No description provided for @noEventsYet.
  ///
  /// In en, this message translates to:
  /// **'No events yet — create the first one! 🎉'**
  String get noEventsYet;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @discoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discoverTitle;

  /// No description provided for @haveACode.
  ///
  /// In en, this message translates to:
  /// **'Have a code?'**
  String get haveACode;

  /// No description provided for @searchHintDiscover.
  ///
  /// In en, this message translates to:
  /// **'Events, venues, artists...'**
  String get searchHintDiscover;

  /// No description provided for @filterTonight.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get filterTonight;

  /// No description provided for @eventsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 event found} other{{count} events found}}'**
  String eventsFound(int count);

  /// No description provided for @noResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String noResultsFor(String query);

  /// No description provided for @noEventsInCategory.
  ///
  /// In en, this message translates to:
  /// **'No events in this category yet'**
  String get noEventsInCategory;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or filter'**
  String get tryDifferentSearch;

  /// No description provided for @actionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Please try again.'**
  String get actionFailed;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @unpublish.
  ///
  /// In en, this message translates to:
  /// **'Unpublish'**
  String get unpublish;

  /// No description provided for @cancelEvent.
  ///
  /// In en, this message translates to:
  /// **'Cancel event'**
  String get cancelEvent;

  /// No description provided for @cancelEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this event?'**
  String get cancelEventTitle;

  /// No description provided for @cancelEventBodyWithSales.
  ///
  /// In en, this message translates to:
  /// **'{count} tickets sold. Cancelling refunds {amount} to the buyers and cannot be undone — an event that had sales never comes back.'**
  String cancelEventBodyWithSales(int count, String amount);

  /// No description provided for @eventCancelledRefunded.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled. {count} tickets refunded.'**
  String eventCancelledRefunded(int count);

  /// No description provided for @eventCancelledPartly.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled. {refunded} refunded, {failed} failed — reopen this screen and cancel again to retry.'**
  String eventCancelledPartly(int refunded, int failed);

  /// No description provided for @restoreEvent.
  ///
  /// In en, this message translates to:
  /// **'Put back as draft'**
  String get restoreEvent;

  /// No description provided for @eventRestoredMsg.
  ///
  /// In en, this message translates to:
  /// **'Back in drafts. Publish it when you\'re ready.'**
  String get eventRestoredMsg;

  /// No description provided for @errAlreadyPaidOut.
  ///
  /// In en, this message translates to:
  /// **'This event has already been paid out, so it can no longer be cancelled here. Write to us and we\'ll sort it out.'**
  String get errAlreadyPaidOut;

  /// No description provided for @errEventHadSales.
  ///
  /// In en, this message translates to:
  /// **'This event had sales, so it can\'t come back. Create a new one.'**
  String get errEventHadSales;

  /// No description provided for @cancelEventBody.
  ///
  /// In en, this message translates to:
  /// **'Ticket holders will be notified and this event will be marked as cancelled. This can\'t be undone.'**
  String get cancelEventBody;

  /// No description provided for @keep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// No description provided for @eventCancelledMsg.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled'**
  String get eventCancelledMsg;

  /// No description provided for @eventPublishedMsg.
  ///
  /// In en, this message translates to:
  /// **'Event published'**
  String get eventPublishedMsg;

  /// No description provided for @eventUnpublishedMsg.
  ///
  /// In en, this message translates to:
  /// **'Event unpublished'**
  String get eventUnpublishedMsg;

  /// No description provided for @tbd.
  ///
  /// In en, this message translates to:
  /// **'TBD'**
  String get tbd;

  /// No description provided for @ticketRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded {amount} — allow 5 to 10 business days to see it on your card.'**
  String ticketRefunded(String amount);

  /// No description provided for @ticketRefundPending.
  ///
  /// In en, this message translates to:
  /// **'Refund on its way.'**
  String get ticketRefundPending;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get statusEnded;

  /// No description provided for @statusUnpublished.
  ///
  /// In en, this message translates to:
  /// **'Unpublished'**
  String get statusUnpublished;

  /// No description provided for @ctaUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get ctaUnavailable;

  /// No description provided for @eventEnded.
  ///
  /// In en, this message translates to:
  /// **'Event ended'**
  String get eventEnded;

  /// No description provided for @aboutThisEvent.
  ///
  /// In en, this message translates to:
  /// **'About this event'**
  String get aboutThisEvent;

  /// No description provided for @startingFrom.
  ///
  /// In en, this message translates to:
  /// **'Starting from'**
  String get startingFrom;

  /// No description provided for @scanTickets.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets'**
  String get scanTickets;

  /// No description provided for @organizerBadge.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get organizerBadge;

  /// No description provided for @privateEventNeedsCode.
  ///
  /// In en, this message translates to:
  /// **'This event is private. Enter your invite code to open it.'**
  String get privateEventNeedsCode;

  /// No description provided for @postsVisibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Event photos'**
  String get postsVisibilityLabel;

  /// No description provided for @postsInviteesOnly.
  ///
  /// In en, this message translates to:
  /// **'Invitees only'**
  String get postsInviteesOnly;

  /// No description provided for @postsPublicOption.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get postsPublicOption;

  /// No description provided for @postsVisibilityHelp.
  ///
  /// In en, this message translates to:
  /// **'Who can see the photos posted about this event. The event itself stays hidden from Discover either way — no one can join without your code.'**
  String get postsVisibilityHelp;

  /// No description provided for @onInvitationChip.
  ///
  /// In en, this message translates to:
  /// **'On invitation'**
  String get onInvitationChip;

  /// No description provided for @filterMyConnections.
  ///
  /// In en, this message translates to:
  /// **'My connections'**
  String get filterMyConnections;

  /// No description provided for @noConnectionEvents.
  ///
  /// In en, this message translates to:
  /// **'No event from your connections yet. Follow each other, and events they choose to share will show up here.'**
  String get noConnectionEvents;

  /// No description provided for @supportNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No email app found. Write to us at {email}'**
  String supportNoMailApp(String email);

  /// No description provided for @resetSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetSendTitle;

  /// No description provided for @resetSendBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll email you a link to choose a new password. Enter the address you signed up with.'**
  String get resetSendBody;

  /// No description provided for @resetSendAction.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get resetSendAction;

  /// No description provided for @resetSent.
  ///
  /// In en, this message translates to:
  /// **'If that address has an account, a reset link is on its way. Check your inbox and your spam folder.'**
  String get resetSent;

  /// No description provided for @resetFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send the email right now. This is on our side, not yours — please try again in a few minutes.'**
  String get resetFailed;

  /// No description provided for @resetNeedEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address first.'**
  String get resetNeedEmail;

  /// No description provided for @soldLabel.
  ///
  /// In en, this message translates to:
  /// **'Tickets sold'**
  String get soldLabel;

  /// No description provided for @soldOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{sold} / {total}'**
  String soldOfTotal(int sold, int total);

  /// No description provided for @moderation.
  ///
  /// In en, this message translates to:
  /// **'Moderation'**
  String get moderation;

  /// No description provided for @reportSeeDetails.
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get reportSeeDetails;

  /// No description provided for @reportTargetGone.
  ///
  /// In en, this message translates to:
  /// **'This content no longer exists. It was probably already removed.'**
  String get reportTargetGone;

  /// No description provided for @reportTicketsSold.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No tickets sold} =1{1 ticket sold} other{{count} tickets sold}}'**
  String reportTicketsSold(int count);

  /// No description provided for @reportAuthorActivity.
  ///
  /// In en, this message translates to:
  /// **'{posts} posts · {events} events'**
  String reportAuthorActivity(int posts, int events);

  /// No description provided for @reportPrivateEvent.
  ///
  /// In en, this message translates to:
  /// **'Private event'**
  String get reportPrivateEvent;

  /// No description provided for @reportLikes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No likes} =1{1 like} other{{count} likes}}'**
  String reportLikes(int count);

  /// No description provided for @moderationQueue.
  ///
  /// In en, this message translates to:
  /// **'Reports to review'**
  String get moderationQueue;

  /// No description provided for @noReports.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review. The queue is empty.'**
  String get noReports;

  /// No description provided for @reportedEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get reportedEvent;

  /// No description provided for @reportedPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get reportedPost;

  /// No description provided for @reportedMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get reportedMessage;

  /// No description provided for @reportMessage.
  ///
  /// In en, this message translates to:
  /// **'Report this message'**
  String get reportMessage;

  /// No description provided for @reportConversationBefore.
  ///
  /// In en, this message translates to:
  /// **'SENT JUST BEFORE'**
  String get reportConversationBefore;

  /// No description provided for @reportedUser.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get reportedUser;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove content'**
  String get actionRemove;

  /// No description provided for @actionSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend account'**
  String get actionSuspend;

  /// No description provided for @actionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Not a violation'**
  String get actionDismiss;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Report resolved'**
  String get actionDone;

  /// No description provided for @reportedBy.
  ///
  /// In en, this message translates to:
  /// **'Reported for: {reason}'**
  String reportedBy(String reason);

  /// No description provided for @moderationFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Nothing was changed.'**
  String get moderationFailed;

  /// No description provided for @adminRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this content as a moderator? The author is not notified, and the action is recorded in the moderation log.'**
  String get adminRemoveConfirm;

  /// No description provided for @contentRemoved.
  ///
  /// In en, this message translates to:
  /// **'Content removed'**
  String get contentRemoved;

  /// No description provided for @cancelTicket.
  ///
  /// In en, this message translates to:
  /// **'Cancel my ticket'**
  String get cancelTicket;

  /// No description provided for @cancelTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this ticket?'**
  String get cancelTicketTitle;

  /// No description provided for @cancelTicketBodyPaid.
  ///
  /// In en, this message translates to:
  /// **'Your place is released and {amount} is refunded to the card you paid with ({fee} service fee is non-refundable). Refunds usually take 5 to 10 business days to appear.'**
  String cancelTicketBodyPaid(String amount, String fee);

  /// No description provided for @cancelTicketBodyFree.
  ///
  /// In en, this message translates to:
  /// **'Your place is released and given back to other people.'**
  String get cancelTicketBodyFree;

  /// No description provided for @cancelTicketConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel my ticket'**
  String get cancelTicketConfirm;

  /// No description provided for @cancelTicketKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get cancelTicketKeep;

  /// No description provided for @cancelTicketDone.
  ///
  /// In en, this message translates to:
  /// **'Ticket cancelled'**
  String get cancelTicketDone;

  /// No description provided for @cancelTicketDoneRefund.
  ///
  /// In en, this message translates to:
  /// **'Ticket cancelled. The refund is on its way.'**
  String get cancelTicketDoneRefund;

  /// No description provided for @cancelUntil.
  ///
  /// In en, this message translates to:
  /// **'You can cancel until {date}'**
  String cancelUntil(String date);

  /// No description provided for @buyRefundTerms.
  ///
  /// In en, this message translates to:
  /// **'Refundable until {date}, minus a {fee} service fee per ticket. Full refund if the organizer cancels.'**
  String buyRefundTerms(String date, String fee);

  /// No description provided for @buyNoRefund.
  ///
  /// In en, this message translates to:
  /// **'Tickets are non-refundable, unless the organizer cancels the event: full refund.'**
  String get buyNoRefund;

  /// No description provided for @ticketServiceFee.
  ///
  /// In en, this message translates to:
  /// **'Non-refundable service fee: {fee}'**
  String ticketServiceFee(String fee);

  /// No description provided for @cancelErrDeadline.
  ///
  /// In en, this message translates to:
  /// **'The cancellation window for this event has closed.'**
  String get cancelErrDeadline;

  /// No description provided for @cancelErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The organizer does not allow cancellations for this event.'**
  String get cancelErrNotAllowed;

  /// No description provided for @cancelErrRefund.
  ///
  /// In en, this message translates to:
  /// **'The refund could not be processed, so your ticket was left untouched. Please try again or write to us.'**
  String get cancelErrRefund;

  /// No description provided for @cancelErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel this ticket. Nothing was changed.'**
  String get cancelErrGeneric;

  /// No description provided for @cancellationWindow.
  ///
  /// In en, this message translates to:
  /// **'Cancellation window'**
  String get cancellationWindow;

  /// No description provided for @cancellationWindowHelp.
  ///
  /// In en, this message translates to:
  /// **'How long before the event a buyer can cancel and be refunded. Choose « No cancellation » to refuse them.'**
  String get cancellationWindowHelp;

  /// No description provided for @cancellationNone.
  ///
  /// In en, this message translates to:
  /// **'No cancellation'**
  String get cancellationNone;

  /// No description provided for @cancellationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h before'**
  String cancellationHours(int hours);

  /// No description provided for @cancellation7Days.
  ///
  /// In en, this message translates to:
  /// **'7 days before'**
  String get cancellation7Days;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Exact address'**
  String get addressLabel;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'Start typing an address…'**
  String get addressHint;

  /// No description provided for @addressSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get addressSearching;

  /// No description provided for @addressNoResult.
  ///
  /// In en, this message translates to:
  /// **'No address found. Check the spelling, or try the street and city.'**
  String get addressNoResult;

  /// No description provided for @addressChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get addressChange;

  /// No description provided for @addressConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Address confirmed'**
  String get addressConfirmed;

  /// No description provided for @addressPrivateNotice.
  ///
  /// In en, this message translates to:
  /// **'For a private event, the exact address is only revealed to people who hold a ticket. The venue name below stays public.'**
  String get addressPrivateNotice;

  /// No description provided for @addressRevealedWithTicket.
  ///
  /// In en, this message translates to:
  /// **'Exact address revealed once you have a ticket'**
  String get addressRevealedWithTicket;

  /// No description provided for @errEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'The end must come after the start.'**
  String get errEndBeforeStart;

  /// No description provided for @errPickAddress.
  ///
  /// In en, this message translates to:
  /// **'Pick an address from the suggestions so we can place your event on the map.'**
  String get errPickAddress;

  /// No description provided for @nearYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Near You'**
  String get nearYouTitle;

  /// No description provided for @nearYouIntro.
  ///
  /// In en, this message translates to:
  /// **'Discover events near you'**
  String get nearYouIntro;

  /// No description provided for @nearYouIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Allow HAPPYN to use your location to show what\'s happening nearby. You can also just pick a city.'**
  String get nearYouIntroBody;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @chooseACity.
  ///
  /// In en, this message translates to:
  /// **'Choose a city'**
  String get chooseACity;

  /// No description provided for @chooseYourCity.
  ///
  /// In en, this message translates to:
  /// **'Choose your city'**
  String get chooseYourCity;

  /// No description provided for @citySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a city'**
  String get citySearchHint;

  /// No description provided for @citySearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type a city name to see events around it.'**
  String get citySearchEmpty;

  /// No description provided for @citySearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No city found.'**
  String get citySearchNoResults;

  /// No description provided for @eventsAround.
  ///
  /// In en, this message translates to:
  /// **'Events around {city}'**
  String eventsAround(String city);

  /// No description provided for @eventsIn.
  ///
  /// In en, this message translates to:
  /// **'Events in {city}'**
  String eventsIn(String city);

  /// No description provided for @kmAway.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String kmAway(String km);

  /// No description provided for @locationRefused.
  ///
  /// In en, this message translates to:
  /// **'No problem — pick a city instead and we\'ll show what\'s happening there.'**
  String get locationRefused;

  /// No description provided for @nothingNearby.
  ///
  /// In en, this message translates to:
  /// **'Nothing nearby yet 👀'**
  String get nothingNearby;

  /// No description provided for @nothingNearbyBody.
  ///
  /// In en, this message translates to:
  /// **'We\'re still growing the HAPPYN community in your area.'**
  String get nothingNearbyBody;

  /// No description provided for @exploreAllEvents.
  ///
  /// In en, this message translates to:
  /// **'Explore all events'**
  String get exploreAllEvents;

  /// No description provided for @changeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change location'**
  String get changeLocation;

  /// No description provided for @locationSection.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationSection;

  /// No description provided for @locationUsingGps.
  ///
  /// In en, this message translates to:
  /// **'Using your device location'**
  String get locationUsingGps;

  /// No description provided for @locationUsingCity.
  ///
  /// In en, this message translates to:
  /// **'Using {city}'**
  String locationUsingCity(String city);

  /// No description provided for @locationNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get locationNotSet;

  /// No description provided for @manageEvent.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manageEvent;

  /// No description provided for @manageEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage event'**
  String get manageEventTitle;

  /// No description provided for @overviewSection.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewSection;

  /// No description provided for @ticketsSoldLabel.
  ///
  /// In en, this message translates to:
  /// **'Tickets sold'**
  String get ticketsSoldLabel;

  /// No description provided for @checkedInLabel.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkedInLabel;

  /// No description provided for @grossSalesLabel.
  ///
  /// In en, this message translates to:
  /// **'Gross sales'**
  String get grossSalesLabel;

  /// No description provided for @byTierSection.
  ///
  /// In en, this message translates to:
  /// **'By ticket type'**
  String get byTierSection;

  /// No description provided for @soldOfCapacity.
  ///
  /// In en, this message translates to:
  /// **'{sold} of {total}'**
  String soldOfCapacity(int sold, int total);

  /// No description provided for @noCapacity.
  ///
  /// In en, this message translates to:
  /// **'{sold} sold'**
  String noCapacity(int sold);

  /// No description provided for @remainingSection.
  ///
  /// In en, this message translates to:
  /// **'Seats left'**
  String get remainingSection;

  /// No description provided for @remainingLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String remainingLabel(int count);

  /// No description provided for @attendeesSection.
  ///
  /// In en, this message translates to:
  /// **'Attendees'**
  String get attendeesSection;

  /// No description provided for @attendeeSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a name…'**
  String get attendeeSearch;

  /// No description provided for @noAttendeesYet.
  ///
  /// In en, this message translates to:
  /// **'No one has a ticket yet.'**
  String get noAttendeesYet;

  /// No description provided for @attendeeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No attendee matches that name.'**
  String get attendeeNotFound;

  /// No description provided for @checkedInBadge.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkedInBadge;

  /// No description provided for @notCheckedInBadge.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get notCheckedInBadge;

  /// No description provided for @openScanner.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets'**
  String get openScanner;

  /// No description provided for @attendeePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'You see who holds a ticket for your event, so you can let someone in when their phone is dead. Email addresses are never shared.'**
  String get attendeePrivacyNote;

  /// No description provided for @getTickets.
  ///
  /// In en, this message translates to:
  /// **'Get Tickets'**
  String get getTickets;

  /// No description provided for @freeEntry.
  ///
  /// In en, this message translates to:
  /// **'Free Entry'**
  String get freeEntry;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notifToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notifToday;

  /// No description provided for @notifYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notifYesterday;

  /// No description provided for @notifThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get notifThisWeek;

  /// No description provided for @notifEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notifEarlier;

  /// No description provided for @rateAction.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rateAction;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @viewEvent.
  ///
  /// In en, this message translates to:
  /// **'View event'**
  String get viewEvent;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get allCaughtUp;

  /// No description provided for @notifEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Cancellations and event changes will show up here.'**
  String get notifEmptyBody;

  /// No description provided for @timeNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get timeNow;

  /// No description provided for @timeMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String timeMinutesShort(int m);

  /// No description provided for @timeHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String timeHoursShort(int h);

  /// No description provided for @timeDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{d}d'**
  String timeDaysShort(int d);

  /// No description provided for @timeWeeksShort.
  ///
  /// In en, this message translates to:
  /// **'{w}w'**
  String timeWeeksShort(int w);

  /// No description provided for @createEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Event'**
  String get createEventTitle;

  /// No description provided for @editEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Event'**
  String get editEventTitle;

  /// No description provided for @generalAdmission.
  ///
  /// In en, this message translates to:
  /// **'General Admission'**
  String get generalAdmission;

  /// No description provided for @tierNameHint.
  ///
  /// In en, this message translates to:
  /// **'Tier name (e.g. VIP)'**
  String get tierNameHint;

  /// No description provided for @qtyHint.
  ///
  /// In en, this message translates to:
  /// **'Qty e.g. 100'**
  String get qtyHint;

  /// No description provided for @youReceiveLabel.
  ///
  /// In en, this message translates to:
  /// **'YOU RECEIVE'**
  String get youReceiveLabel;

  /// No description provided for @buyerPaysLabel.
  ///
  /// In en, this message translates to:
  /// **'BUYER PAYS'**
  String get buyerPaysLabel;

  /// No description provided for @feeBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Payment processing {processing} · HAPPYN commission {platform}'**
  String feeBreakdown(String processing, String platform);

  /// No description provided for @youReceiveApprox.
  ///
  /// In en, this message translates to:
  /// **'You receive about {amount} per ticket'**
  String youReceiveApprox(String amount);

  /// No description provided for @priceTooLow.
  ///
  /// In en, this message translates to:
  /// **'Too low to cover the fees. Minimum {amount}.'**
  String priceTooLow(String amount);

  /// No description provided for @roundUpTo.
  ///
  /// In en, this message translates to:
  /// **'Round up to'**
  String get roundUpTo;

  /// No description provided for @createTicketsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Tickets available'**
  String get createTicketsAvailable;

  /// No description provided for @createMaxPerPerson.
  ///
  /// In en, this message translates to:
  /// **'Maximum per person'**
  String get createMaxPerPerson;

  /// No description provided for @eventWhen.
  ///
  /// In en, this message translates to:
  /// **'{date} at {time}'**
  String eventWhen(String date, String time);

  /// No description provided for @priceFreeHint.
  ///
  /// In en, this message translates to:
  /// **'0 = free'**
  String get priceFreeHint;

  /// No description provided for @tierSoldInfo.
  ///
  /// In en, this message translates to:
  /// **'{sold} sold · min quantity {sold}'**
  String tierSoldInfo(int sold);

  /// No description provided for @maxPerPersonHint.
  ///
  /// In en, this message translates to:
  /// **'Max/person (0=∞)'**
  String get maxPerPersonHint;

  /// No description provided for @mustBeOrganizerAge.
  ///
  /// In en, this message translates to:
  /// **'You must be {age}+ to organize an event'**
  String mustBeOrganizerAge(int age);

  /// No description provided for @errEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get errEnterTitle;

  /// No description provided for @errEnterCity.
  ///
  /// In en, this message translates to:
  /// **'Please enter a city'**
  String get errEnterCity;

  /// No description provided for @errQtyBelowSold.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\": quantity can\'t be below {sold} sold'**
  String errQtyBelowSold(String name, int sold);

  /// No description provided for @errKeepOneTier.
  ///
  /// In en, this message translates to:
  /// **'Keep at least one ticket tier'**
  String get errKeepOneTier;

  /// No description provided for @errAddOneTier.
  ///
  /// In en, this message translates to:
  /// **'Add at least one ticket tier (name + quantity)'**
  String get errAddOneTier;

  /// No description provided for @eventUpdated.
  ///
  /// In en, this message translates to:
  /// **'Event updated ✓'**
  String get eventUpdated;

  /// No description provided for @eventCreated.
  ///
  /// In en, this message translates to:
  /// **'Event created successfully! 🎉'**
  String get eventCreated;

  /// No description provided for @errGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error: {msg}'**
  String errGeneric(String msg);

  /// No description provided for @inviteShareText.
  ///
  /// In en, this message translates to:
  /// **'Join my event “{title}” on HAPPYN 🎟️\nOpen the app → “Have an invite code?” → enter: {code}'**
  String inviteShareText(String title, String code);

  /// No description provided for @privateEventCreated.
  ///
  /// In en, this message translates to:
  /// **'Private event created 🎉'**
  String get privateEventCreated;

  /// No description provided for @privateEventCreatedBody.
  ///
  /// In en, this message translates to:
  /// **'Only people with this code can find and join your event.'**
  String get privateEventCreatedBody;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied ✓'**
  String get codeCopied;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @inviteCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite copied — paste it anywhere ✓'**
  String get inviteCopied;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @eventTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Event Title *'**
  String get eventTitleLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category *'**
  String get categoryLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Tell people about your event...'**
  String get descriptionHint;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location *'**
  String get locationLabel;

  /// No description provided for @dateTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date & Time *'**
  String get dateTimeLabel;

  /// No description provided for @startLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startLabel;

  /// No description provided for @endLabel.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get endLabel;

  /// No description provided for @ticketTiersLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticket Tiers *'**
  String get ticketTiersLabel;

  /// No description provided for @createSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get createSectionDetails;

  /// No description provided for @createSectionTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get createSectionTickets;

  /// No description provided for @createSectionMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get createSectionMedia;

  /// No description provided for @createSectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get createSectionSettings;

  /// No description provided for @createVisibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get createVisibilityLabel;

  /// No description provided for @createVisibilityPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get createVisibilityPublic;

  /// No description provided for @createVisibilityPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get createVisibilityPrivate;

  /// No description provided for @addTier.
  ///
  /// In en, this message translates to:
  /// **'Add tier'**
  String get addTier;

  /// No description provided for @coverImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover Image'**
  String get coverImageLabel;

  /// No description provided for @tapToChoosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose a cover photo'**
  String get tapToChoosePhoto;

  /// No description provided for @postAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get postAddPhoto;

  /// No description provided for @postAddVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get postAddVideo;

  /// No description provided for @videoPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing video…'**
  String get videoPreparing;

  /// No description provided for @videoTrimmedNotice.
  ///
  /// In en, this message translates to:
  /// **'Only the first 60 seconds will be posted.'**
  String get videoTrimmedNotice;

  /// No description provided for @videoTrimmedBadge.
  ///
  /// In en, this message translates to:
  /// **'60s max'**
  String get videoTrimmedBadge;

  /// No description provided for @videoBadge.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get videoBadge;

  /// No description provided for @videoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t prepare the video. Try again.'**
  String get videoFailed;

  /// No description provided for @videoTooLong.
  ///
  /// In en, this message translates to:
  /// **'Your video is longer than 60s. Trim it in your gallery (60s max), then try again.'**
  String get videoTooLong;

  /// No description provided for @dashTitle.
  ///
  /// In en, this message translates to:
  /// **'My revenue'**
  String get dashTitle;

  /// No description provided for @dashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Revenue, tickets and payouts'**
  String get dashSubtitle;

  /// No description provided for @dashWeek.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get dashWeek;

  /// No description provided for @dashMonth.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get dashMonth;

  /// No description provided for @dashAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get dashAll;

  /// No description provided for @dashNetRevenue.
  ///
  /// In en, this message translates to:
  /// **'Net revenue'**
  String get dashNetRevenue;

  /// No description provided for @dashTicketsSold.
  ///
  /// In en, this message translates to:
  /// **'Tickets sold'**
  String get dashTicketsSold;

  /// No description provided for @dashAttendees.
  ///
  /// In en, this message translates to:
  /// **'Attendees'**
  String get dashAttendees;

  /// No description provided for @dashAttendanceRate.
  ///
  /// In en, this message translates to:
  /// **'Attendance rate'**
  String get dashAttendanceRate;

  /// No description provided for @dashScannedOf.
  ///
  /// In en, this message translates to:
  /// **'{scanned} of {sold} tickets scanned'**
  String dashScannedOf(int scanned, int sold);

  /// No description provided for @dashNextPayout.
  ///
  /// In en, this message translates to:
  /// **'Next payout'**
  String get dashNextPayout;

  /// No description provided for @dashPayoutInDays.
  ///
  /// In en, this message translates to:
  /// **'Payout in {days} d'**
  String dashPayoutInDays(int days);

  /// No description provided for @dashDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String dashDaysShort(int days);

  /// No description provided for @dashPayoutReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get dashPayoutReady;

  /// No description provided for @dashPayoutScheduled.
  ///
  /// In en, this message translates to:
  /// **'Payout 7 days after the event'**
  String get dashPayoutScheduled;

  /// No description provided for @dashHoldNoScans.
  ///
  /// In en, this message translates to:
  /// **'On hold · no ticket scanned'**
  String get dashHoldNoScans;

  /// No description provided for @dashHoldFirstEvent.
  ///
  /// In en, this message translates to:
  /// **'On hold · first event (review)'**
  String get dashHoldFirstEvent;

  /// No description provided for @dashHoldManual.
  ///
  /// In en, this message translates to:
  /// **'On hold by an admin'**
  String get dashHoldManual;

  /// No description provided for @dashPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String dashPaidOn(String date);

  /// No description provided for @dashTicketing.
  ///
  /// In en, this message translates to:
  /// **'Ticketing'**
  String get dashTicketing;

  /// No description provided for @dashPresence.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get dashPresence;

  /// No description provided for @dashByEvent.
  ///
  /// In en, this message translates to:
  /// **'By event'**
  String get dashByEvent;

  /// No description provided for @dashFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get dashFree;

  /// No description provided for @dashNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events for this period'**
  String get dashNoEvents;

  /// No description provided for @coverOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — a default image is used if you skip this.'**
  String get coverOptional;

  /// No description provided for @eventVideoLabel.
  ///
  /// In en, this message translates to:
  /// **'Video for the feed'**
  String get eventVideoLabel;

  /// No description provided for @eventVideoHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a video from your camera roll. It will be posted to the event feed with comments enabled. Event privacy settings still apply.'**
  String get eventVideoHelp;

  /// No description provided for @chooseEventVideo.
  ///
  /// In en, this message translates to:
  /// **'Choose a video'**
  String get chooseEventVideo;

  /// No description provided for @removeEventVideo.
  ///
  /// In en, this message translates to:
  /// **'Remove video'**
  String get removeEventVideo;

  /// No description provided for @ageRequirementLabel.
  ///
  /// In en, this message translates to:
  /// **'Age requirement'**
  String get ageRequirementLabel;

  /// No description provided for @allAges.
  ///
  /// In en, this message translates to:
  /// **'All Ages'**
  String get allAges;

  /// No description provided for @ageRequirementHelp.
  ///
  /// In en, this message translates to:
  /// **'Attendees below the age are blocked at checkout. Final age check is done at the door by the organizer.'**
  String get ageRequirementHelp;

  /// No description provided for @privateEventLabel.
  ///
  /// In en, this message translates to:
  /// **'Private event'**
  String get privateEventLabel;

  /// No description provided for @privateEventOnHelp.
  ///
  /// In en, this message translates to:
  /// **'Hidden from Discover. Only people with the invite code can join.'**
  String get privateEventOnHelp;

  /// No description provided for @privateEventOffHelp.
  ///
  /// In en, this message translates to:
  /// **'Listed publicly in Discover for everyone.'**
  String get privateEventOffHelp;

  /// No description provided for @inviteCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Invite code: {code}'**
  String inviteCodeLabel(String code);

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @publishEvent.
  ///
  /// In en, this message translates to:
  /// **'Publish Event'**
  String get publishEvent;

  /// No description provided for @ageBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'This event is {minAge}+. Your account doesn\'t meet the age requirement, so tickets can\'t be purchased.'**
  String ageBlockedBody(int minAge);

  /// No description provided for @paymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get paymentCancelled;

  /// No description provided for @errEventEndedTickets.
  ///
  /// In en, this message translates to:
  /// **'This event has ended — tickets are closed.'**
  String get errEventEndedTickets;

  /// No description provided for @errLimitPerPerson.
  ///
  /// In en, this message translates to:
  /// **'You reached the limit per person for this ticket.'**
  String get errLimitPerPerson;

  /// No description provided for @errNotEnoughTickets.
  ///
  /// In en, this message translates to:
  /// **'Sorry, not enough tickets left.'**
  String get errNotEnoughTickets;

  /// No description provided for @errSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again.'**
  String get errSignInAgain;

  /// No description provided for @errTicketUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This ticket is no longer available.'**
  String get errTicketUnavailable;

  /// No description provided for @errPaymentsNotSetup.
  ///
  /// In en, this message translates to:
  /// **'Payments are not set up yet.'**
  String get errPaymentsNotSetup;

  /// No description provided for @errSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errSomethingWrong;

  /// No description provided for @selectTicketType.
  ///
  /// In en, this message translates to:
  /// **'Select Ticket Type'**
  String get selectTicketType;

  /// No description provided for @onlyLeft.
  ///
  /// In en, this message translates to:
  /// **'Only {n} left'**
  String onlyLeft(int n);

  /// No description provided for @soldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold Out'**
  String get soldOut;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get total;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @noTicketsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tickets available yet'**
  String get noTicketsAvailable;

  /// No description provided for @organizerNoTickets.
  ///
  /// In en, this message translates to:
  /// **'The organizer hasn\'t added tickets yet.'**
  String get organizerNoTickets;

  /// No description provided for @qrLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your ticket QR. Tap to retry.'**
  String get qrLoadError;

  /// No description provided for @myTicket.
  ///
  /// In en, this message translates to:
  /// **'My Ticket'**
  String get myTicket;

  /// No description provided for @ticketCancelledBanner.
  ///
  /// In en, this message translates to:
  /// **'This event was cancelled by the organizer. This ticket is no longer valid.'**
  String get ticketCancelledBanner;

  /// No description provided for @scanAtEntry.
  ///
  /// In en, this message translates to:
  /// **'Scan at entry'**
  String get scanAtEntry;

  /// No description provided for @secureCodeRefreshes.
  ///
  /// In en, this message translates to:
  /// **'Secure code · refreshes automatically'**
  String get secureCodeRefreshes;

  /// No description provided for @ticketDetails.
  ///
  /// In en, this message translates to:
  /// **'Ticket Details'**
  String get ticketDetails;

  /// No description provided for @labelDate.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get labelDate;

  /// No description provided for @labelType.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get labelType;

  /// No description provided for @labelPrice.
  ///
  /// In en, this message translates to:
  /// **'PRICE'**
  String get labelPrice;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderId;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @statusValid.
  ///
  /// In en, this message translates to:
  /// **'Valid ✓'**
  String get statusValid;

  /// No description provided for @venueLabel.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get venueLabel;

  /// No description provided for @transferHint.
  ///
  /// In en, this message translates to:
  /// **'Give this ticket to someone you follow.'**
  String get transferHint;

  /// No description provided for @transferTicket.
  ///
  /// In en, this message translates to:
  /// **'Transfer ticket'**
  String get transferTicket;

  /// No description provided for @transferSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Choose someone you follow. The ticket leaves your account and gets a new QR code.'**
  String get transferSheetBody;

  /// No description provided for @sendTicket.
  ///
  /// In en, this message translates to:
  /// **'Send ticket'**
  String get sendTicket;

  /// No description provided for @transferErrSelf.
  ///
  /// In en, this message translates to:
  /// **'That ticket is already yours.'**
  String get transferErrSelf;

  /// No description provided for @transferErrNotTransferable.
  ///
  /// In en, this message translates to:
  /// **'This ticket can no longer be transferred.'**
  String get transferErrNotTransferable;

  /// No description provided for @transferErrEventCancelled.
  ///
  /// In en, this message translates to:
  /// **'This event was cancelled.'**
  String get transferErrEventCancelled;

  /// No description provided for @transferErrEventEnded.
  ///
  /// In en, this message translates to:
  /// **'This event has already ended.'**
  String get transferErrEventEnded;

  /// No description provided for @transferFailed.
  ///
  /// In en, this message translates to:
  /// **'Transfer failed. Please try again.'**
  String get transferFailed;

  /// No description provided for @whosGoing.
  ///
  /// In en, this message translates to:
  /// **'Who\'s going'**
  String get whosGoing;

  /// No description provided for @connectionsGoing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person you know is going} other{{count} people you know are going}}'**
  String connectionsGoing(int count);

  /// No description provided for @attendedLabel.
  ///
  /// In en, this message translates to:
  /// **'Was there'**
  String get attendedLabel;

  /// No description provided for @showImGoing.
  ///
  /// In en, this message translates to:
  /// **'Show connections I am going'**
  String get showImGoing;

  /// No description provided for @showImGoingHelp.
  ///
  /// In en, this message translates to:
  /// **'People you follow each other with will see you on this event. Nothing is posted and nobody is notified.'**
  String get showImGoingHelp;

  /// No description provided for @visibilityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Visibility updated'**
  String get visibilityUpdated;

  /// No description provided for @visibilityFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update visibility.'**
  String get visibilityFailed;

  /// No description provided for @myEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'My events'**
  String get myEventsTitle;

  /// No description provided for @myEventsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created an event yet.'**
  String get myEventsEmpty;

  /// No description provided for @myEventsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Once you do, you\'ll follow your sales and your door from here.'**
  String get myEventsEmptyBody;

  /// No description provided for @stateDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get stateDraft;

  /// No description provided for @statePublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get statePublished;

  /// No description provided for @stateCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get stateCancelled;

  /// No description provided for @stateFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get stateFinished;

  /// No description provided for @myTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Tickets'**
  String get myTicketsTitle;

  /// No description provided for @tabUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tabUpcoming;

  /// No description provided for @tabPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get tabPast;

  /// No description provided for @noUpcomingTickets.
  ///
  /// In en, this message translates to:
  /// **'No upcoming tickets'**
  String get noUpcomingTickets;

  /// No description provided for @noPastTickets.
  ///
  /// In en, this message translates to:
  /// **'No past tickets'**
  String get noPastTickets;

  /// No description provided for @discoverAndBuy.
  ///
  /// In en, this message translates to:
  /// **'Discover events and buy your first ticket!'**
  String get discoverAndBuy;

  /// No description provided for @viewQR.
  ///
  /// In en, this message translates to:
  /// **'View QR'**
  String get viewQR;

  /// No description provided for @welcomeIn.
  ///
  /// In en, this message translates to:
  /// **'Welcome in!'**
  String get welcomeIn;

  /// No description provided for @scanAlreadyScanned.
  ///
  /// In en, this message translates to:
  /// **'This ticket has already been scanned.'**
  String get scanAlreadyScanned;

  /// No description provided for @scanExpired.
  ///
  /// In en, this message translates to:
  /// **'The QR code expired. Ask the guest to refresh it.'**
  String get scanExpired;

  /// No description provided for @scanNotOrganizer.
  ///
  /// In en, this message translates to:
  /// **'You are not the organizer of this event.'**
  String get scanNotOrganizer;

  /// No description provided for @scanInvalid.
  ///
  /// In en, this message translates to:
  /// **'This QR code is not a valid HAPPYN ticket.'**
  String get scanInvalid;

  /// No description provided for @scanNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Network error. Try again.'**
  String get scanNetworkError;

  /// No description provided for @scanNext.
  ///
  /// In en, this message translates to:
  /// **'Scan next'**
  String get scanNext;

  /// No description provided for @scanTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets'**
  String get scanTicketsTitle;

  /// No description provided for @scanResultAdmitted.
  ///
  /// In en, this message translates to:
  /// **'Admitted'**
  String get scanResultAdmitted;

  /// No description provided for @scanResultAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'Already used'**
  String get scanResultAlreadyUsed;

  /// No description provided for @scanResultExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get scanResultExpired;

  /// No description provided for @scanResultNotAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Not authorized'**
  String get scanResultNotAuthorized;

  /// No description provided for @scanResultInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get scanResultInvalid;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received ✓'**
  String get paymentReceived;

  /// No description provided for @issuingTicket.
  ///
  /// In en, this message translates to:
  /// **'Issuing your ticket…'**
  String get issuingTicket;

  /// No description provided for @almostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get almostThere;

  /// No description provided for @paymentDelayBody.
  ///
  /// In en, this message translates to:
  /// **'Your payment went through. Your ticket is taking a little longer than usual. It will appear in My Tickets shortly.'**
  String get paymentDelayBody;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @statEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get statEvents;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesYet;

  /// No description provided for @tapHeartToSave.
  ///
  /// In en, this message translates to:
  /// **'Tap the ♥ on an event to save it here.'**
  String get tapHeartToSave;

  /// No description provided for @noEventsCreated.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any events yet.'**
  String get noEventsCreated;

  /// No description provided for @tapPlusToCreate.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to create your first event!'**
  String get tapPlusToCreate;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @aboutLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get aboutLocation;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @eventDeleted.
  ///
  /// In en, this message translates to:
  /// **'Event deleted'**
  String get eventDeleted;

  /// No description provided for @couldNotDeleteEvent.
  ///
  /// In en, this message translates to:
  /// **'Could not delete this event.'**
  String get couldNotDeleteEvent;

  /// No description provided for @cantDeleteHasTickets.
  ///
  /// In en, this message translates to:
  /// **'Can\'t delete: this event has sold tickets. Cancel it instead.'**
  String get cantDeleteHasTickets;

  /// No description provided for @deleteEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete event?'**
  String get deleteEventTitle;

  /// No description provided for @deleteEventBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. If tickets have been sold, cancel the event instead so buyers are refunded.'**
  String get deleteEventBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @completeYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get completeYourProfile;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @optionalDoLater.
  ///
  /// In en, this message translates to:
  /// **'Optional — you can do this later in settings.'**
  String get optionalDoLater;

  /// No description provided for @interestsLabel.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get interestsLabel;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @bioLabel.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bioLabel;

  /// No description provided for @saveAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue'**
  String get saveAndContinue;

  /// No description provided for @couldNotSaveLater.
  ///
  /// In en, this message translates to:
  /// **'Could not save. You can do it later in settings.'**
  String get couldNotSaveLater;

  /// No description provided for @cityHintShort.
  ///
  /// In en, this message translates to:
  /// **'e.g. Toronto, ON'**
  String get cityHintShort;

  /// No description provided for @bioHint.
  ///
  /// In en, this message translates to:
  /// **'A few words about you...'**
  String get bioHint;

  /// No description provided for @yourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourNameHint;

  /// No description provided for @tapToChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get tapToChangePhoto;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// No description provided for @emailChangesSoon.
  ///
  /// In en, this message translates to:
  /// **'Email changes are coming soon.'**
  String get emailChangesSoon;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated ✓'**
  String get profileUpdated;

  /// No description provided for @couldNotSaveRetry.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get couldNotSaveRetry;

  /// No description provided for @joinPrivateEvent.
  ///
  /// In en, this message translates to:
  /// **'Join private event'**
  String get joinPrivateEvent;

  /// No description provided for @gotInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Got an invite code?'**
  String get gotInviteCode;

  /// No description provided for @joinPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Private events don\'t show up in Discover. Enter the code the organizer shared with you to open it.'**
  String get joinPrivateBody;

  /// No description provided for @inviteCodePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'HPN-XXXXX'**
  String get inviteCodePlaceholder;

  /// No description provided for @openEvent.
  ///
  /// In en, this message translates to:
  /// **'Open event'**
  String get openEvent;

  /// No description provided for @errEnterInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the invite code.'**
  String get errEnterInviteCode;

  /// No description provided for @errNoPrivateEvent.
  ///
  /// In en, this message translates to:
  /// **'No private event found for that code.'**
  String get errNoPrivateEvent;

  /// No description provided for @errSomethingWrongRetry.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errSomethingWrongRetry;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navDiscover;

  /// No description provided for @navTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get navTickets;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get navCreate;

  /// No description provided for @onbTitle1.
  ///
  /// In en, this message translates to:
  /// **'Find your next moment.'**
  String get onbTitle1;

  /// No description provided for @onbSub1.
  ///
  /// In en, this message translates to:
  /// **'Sport, live music or a coffee meetup. Discover events that feel like you.'**
  String get onbSub1;

  /// No description provided for @onbTitle2.
  ///
  /// In en, this message translates to:
  /// **'Make plans together.'**
  String get onbTitle2;

  /// No description provided for @onbSub2.
  ///
  /// In en, this message translates to:
  /// **'Share an event, message your friends and send them a ticket.'**
  String get onbSub2;

  /// No description provided for @onbTitle3.
  ///
  /// In en, this message translates to:
  /// **'Your ticket.\nReady to go.'**
  String get onbTitle3;

  /// No description provided for @onbSub3.
  ///
  /// In en, this message translates to:
  /// **'Open the app. Scan at entry. Enjoy the moment.'**
  String get onbSub3;

  /// No description provided for @onbContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onbContinue;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'FIND THE ONES. BE THE MOMENT.'**
  String get splashTagline;

  /// No description provided for @welcomeLine1.
  ///
  /// In en, this message translates to:
  /// **'Find the ones.'**
  String get welcomeLine1;

  /// No description provided for @welcomeLine2.
  ///
  /// In en, this message translates to:
  /// **'Be the moment.'**
  String get welcomeLine2;

  /// No description provided for @welcomeHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get welcomeHaveAccount;

  /// No description provided for @authSignUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authSignUpTitle;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authLoginTitle;

  /// No description provided for @authSignUpSub.
  ///
  /// In en, this message translates to:
  /// **'Every event near you, in one place.'**
  String get authSignUpSub;

  /// No description provided for @authLoginSub.
  ///
  /// In en, this message translates to:
  /// **'Log in to get back to your events.'**
  String get authLoginSub;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get continueWithEmail;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccount;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccount;

  /// No description provided for @authContinueAgree.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our '**
  String get authContinueAgree;

  /// No description provided for @dobTitle.
  ///
  /// In en, this message translates to:
  /// **'Your date of birth'**
  String get dobTitle;

  /// No description provided for @dobWhy.
  ///
  /// In en, this message translates to:
  /// **'HAPPYN is for people 18 and older, and some events have a minimum age. Your date of birth is never shown to anyone, and can\'t be changed afterwards.'**
  String get dobWhy;

  /// No description provided for @dobTooYoungTitle.
  ///
  /// In en, this message translates to:
  /// **'HAPPYN is for people 18 and older'**
  String get dobTooYoungTitle;

  /// No description provided for @dobTooYoungBody.
  ///
  /// In en, this message translates to:
  /// **'Accounts can\'t be opened before age 18. This one will be deleted, along with the information received at sign-up.'**
  String get dobTooYoungBody;

  /// No description provided for @dobTooYoungOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get dobTooYoungOk;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms and privacy'**
  String get consentTitle;

  /// No description provided for @consentTitleUpdate.
  ///
  /// In en, this message translates to:
  /// **'Our terms have changed'**
  String get consentTitleUpdate;

  /// No description provided for @consentIntro.
  ///
  /// In en, this message translates to:
  /// **'To use HAPPYN, you need to accept the documents below. Here are their key points; the full text of each is one tap away.'**
  String get consentIntro;

  /// No description provided for @consentIntroUpdate.
  ///
  /// In en, this message translates to:
  /// **'A new version is in effect. Here are the key points of the updated documents; accept them to keep using HAPPYN.'**
  String get consentIntroUpdate;

  /// No description provided for @consentAccept.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get consentAccept;

  /// No description provided for @consentVersionChanged.
  ///
  /// In en, this message translates to:
  /// **'A document was just updated. Read it again before accepting.'**
  String get consentVersionChanged;

  /// No description provided for @consentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get consentUpdated;

  /// No description provided for @consentStatement.
  ///
  /// In en, this message translates to:
  /// **'By tapping “I agree”, you accept: {documents}.'**
  String consentStatement(String documents);

  /// No description provided for @consentReadFull.
  ///
  /// In en, this message translates to:
  /// **'Read the full document'**
  String get consentReadFull;

  /// No description provided for @consentMore.
  ///
  /// In en, this message translates to:
  /// **'Keep reading'**
  String get consentMore;

  /// No description provided for @consentCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept these documents.'**
  String get consentCheckbox;

  /// No description provided for @consentNeedCheck.
  ///
  /// In en, this message translates to:
  /// **'Tick the box to accept.'**
  String get consentNeedCheck;

  /// No description provided for @messageFollowTitle.
  ///
  /// In en, this message translates to:
  /// **'Message {name}'**
  String messageFollowTitle(String name);

  /// No description provided for @messageFollowBody.
  ///
  /// In en, this message translates to:
  /// **'On HAPPYN, you message people you follow. Follow {name} to send them a message.'**
  String messageFollowBody(String name);

  /// No description provided for @messageFollowAndWrite.
  ///
  /// In en, this message translates to:
  /// **'Follow and message'**
  String get messageFollowAndWrite;

  /// No description provided for @clearAllNotifications.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAllNotifications;

  /// No description provided for @clearAllNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all notifications?'**
  String get clearAllNotificationsTitle;

  /// No description provided for @clearAllNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'They will be removed from the list for good. Your messages aren\'t affected.'**
  String get clearAllNotificationsBody;

  /// No description provided for @ticketMsgReceived.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a ticket'**
  String ticketMsgReceived(String name);

  /// No description provided for @ticketMsgSent.
  ///
  /// In en, this message translates to:
  /// **'You sent a ticket to {name}'**
  String ticketMsgSent(String name);

  /// No description provided for @ticketMsgOpen.
  ///
  /// In en, this message translates to:
  /// **'View my ticket'**
  String get ticketMsgOpen;

  /// No description provided for @transferNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get transferNoteHint;

  /// No description provided for @transferErrNoteTooLong.
  ///
  /// In en, this message translates to:
  /// **'Your note is too long (500 characters max).'**
  String get transferErrNoteTooLong;

  /// No description provided for @legalTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get legalTerms;

  /// No description provided for @legalPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get legalPrivacy;

  /// No description provided for @legalCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community Guidelines'**
  String get legalCommunity;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Get directions'**
  String get getDirections;

  /// No description provided for @couldNotOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Could not open a maps app.'**
  String get couldNotOpenMaps;

  /// No description provided for @documentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Document not found'**
  String get documentNotFound;

  /// No description provided for @aboutHappynBody.
  ///
  /// In en, this message translates to:
  /// **'Find the ones. Be the moment.\n\nDiscover, create, and attend events. Version {version}.'**
  String aboutHappynBody(String version);

  /// No description provided for @selectDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Select your date of birth'**
  String get selectDateOfBirth;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This is permanent and cannot be undone. Your profile, photo, posts, comments, favourites and notifications will be deleted.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountRetention.
  ///
  /// In en, this message translates to:
  /// **'Past tickets and past events are kept for legal and accounting reasons, but are detached from your profile. Your past events will show “Organizer deleted”. Messages you sent stay with the people who received them, shown as from “Deleted account”.'**
  String get deleteAccountRetention;

  /// No description provided for @deleteAccountWhatHappens.
  ///
  /// In en, this message translates to:
  /// **'What will happen'**
  String get deleteAccountWhatHappens;

  /// No description provided for @deleteAccountTicketsCancelled.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 upcoming ticket will be cancelled} other{{count} upcoming tickets will be cancelled}}'**
  String deleteAccountTicketsCancelled(int count);

  /// No description provided for @deleteAccountEventsCancelled.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 upcoming event will be cancelled and its attendees notified} other{{count} upcoming events will be cancelled and their attendees notified}}'**
  String deleteAccountEventsCancelled(int count);

  /// No description provided for @deleteAccountEventsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 upcoming event with no attendee will be deleted} other{{count} upcoming events with no attendee will be deleted}}'**
  String deleteAccountEventsDeleted(int count);

  /// No description provided for @deleteAccountNothingPending.
  ///
  /// In en, this message translates to:
  /// **'You have nothing pending — your account can be deleted right away.'**
  String get deleteAccountNothingPending;

  /// No description provided for @deleteAccountBlocked.
  ///
  /// In en, this message translates to:
  /// **'You\'ve sold paid tickets for an upcoming event. Cancel the event first — your buyers will be refunded. Questions: {email}'**
  String deleteAccountBlocked(String email);

  /// No description provided for @deleteAccountConfirmEmail.
  ///
  /// In en, this message translates to:
  /// **'Type your email address to confirm'**
  String get deleteAccountConfirmEmail;

  /// No description provided for @deleteAccountEmailMismatch.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t match your email address.'**
  String get deleteAccountEmailMismatch;

  /// No description provided for @deleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteMyAccount;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get accountDeleted;

  /// No description provided for @deletionFailed.
  ///
  /// In en, this message translates to:
  /// **'Deletion failed. Please try again or write to {email}.'**
  String deletionFailed(String email);

  /// No description provided for @moments.
  ///
  /// In en, this message translates to:
  /// **'Moments'**
  String get moments;

  /// No description provided for @feedDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get feedDiscover;

  /// No description provided for @feedFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get feedFollowing;

  /// No description provided for @feedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get feedEmpty;

  /// No description provided for @feedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Be the first to share a moment.'**
  String get feedEmptyBody;

  /// No description provided for @feedFollowingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your feed is quiet'**
  String get feedFollowingEmpty;

  /// No description provided for @feedFollowingEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Follow people to see their posts here.'**
  String get feedFollowingEmptyBody;

  /// No description provided for @onNow.
  ///
  /// In en, this message translates to:
  /// **'Happening soon'**
  String get onNow;

  /// No description provided for @newPost.
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// No description provided for @postCaptionHint.
  ///
  /// In en, this message translates to:
  /// **'Say something about it...'**
  String get postCaptionHint;

  /// No description provided for @attachEvent.
  ///
  /// In en, this message translates to:
  /// **'Attach an event'**
  String get attachEvent;

  /// No description provided for @noEventAttached.
  ///
  /// In en, this message translates to:
  /// **'No event'**
  String get noEventAttached;

  /// No description provided for @postShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get postShare;

  /// No description provided for @postCreated.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get postCreated;

  /// No description provided for @postFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not publish. Please try again.'**
  String get postFailed;

  /// No description provided for @postNeedsContent.
  ///
  /// In en, this message translates to:
  /// **'Add a photo or a few words.'**
  String get postNeedsContent;

  /// No description provided for @postNeedsEvent.
  ///
  /// In en, this message translates to:
  /// **'Choose the event this is about.'**
  String get postNeedsEvent;

  /// No description provided for @attachEventRequired.
  ///
  /// In en, this message translates to:
  /// **'Event *'**
  String get attachEventRequired;

  /// No description provided for @chooseEvent.
  ///
  /// In en, this message translates to:
  /// **'Choose an event'**
  String get chooseEvent;

  /// No description provided for @noAttachableEvents.
  ///
  /// In en, this message translates to:
  /// **'You have no event to post about yet. Get a ticket or create an event first.'**
  String get noAttachableEvents;

  /// No description provided for @shareMoment.
  ///
  /// In en, this message translates to:
  /// **'Share a moment'**
  String get shareMoment;

  /// No description provided for @reportPost.
  ///
  /// In en, this message translates to:
  /// **'Report this post'**
  String get reportPost;

  /// No description provided for @editPost.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPost;

  /// No description provided for @postUpdated.
  ///
  /// In en, this message translates to:
  /// **'Post updated'**
  String get postUpdated;

  /// No description provided for @postEdited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get postEdited;

  /// No description provided for @postNeedsText.
  ///
  /// In en, this message translates to:
  /// **'A post without media needs some text.'**
  String get postNeedsText;

  /// No description provided for @deletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePost;

  /// No description provided for @deletePostConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this post? This cannot be undone.'**
  String get deletePostConfirm;

  /// No description provided for @postDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get postDeleted;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'your.username'**
  String get usernameHint;

  /// No description provided for @usernameAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get usernameAvailable;

  /// No description provided for @usernameTaken.
  ///
  /// In en, this message translates to:
  /// **'Already taken'**
  String get usernameTaken;

  /// No description provided for @usernameReserved.
  ///
  /// In en, this message translates to:
  /// **'This name is reserved'**
  String get usernameReserved;

  /// No description provided for @usernameRules.
  ///
  /// In en, this message translates to:
  /// **'3 to 20 characters: letters, numbers, dot, underscore'**
  String get usernameRules;

  /// No description provided for @usernameUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check right now — we\'ll check when you save'**
  String get usernameUnchecked;

  /// No description provided for @usernameFixFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick an available username first.'**
  String get usernameFixFirst;

  /// No description provided for @findPeople.
  ///
  /// In en, this message translates to:
  /// **'Find people'**
  String get findPeople;

  /// No description provided for @peopleSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Name or @username'**
  String get peopleSearchHint;

  /// No description provided for @peopleSearchIntro.
  ///
  /// In en, this message translates to:
  /// **'Search for someone by their name or @username.'**
  String get peopleSearchIntro;

  /// No description provided for @peopleSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'The search didn\'t go through. Check your connection.'**
  String get peopleSearchFailed;

  /// No description provided for @peopleNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No one matches that search.'**
  String get peopleNoMatch;

  /// No description provided for @followListFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this list.'**
  String get followListFailed;

  /// No description provided for @noFollowersYet.
  ///
  /// In en, this message translates to:
  /// **'No followers yet.'**
  String get noFollowersYet;

  /// No description provided for @noFollowingYet.
  ///
  /// In en, this message translates to:
  /// **'Not following anyone yet.'**
  String get noFollowingYet;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @unfollow.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get unfollow;

  /// No description provided for @postsCount.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get postsCount;

  /// No description provided for @createEventChoice.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get createEventChoice;

  /// No description provided for @createPostChoice.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get createPostChoice;

  /// No description provided for @createWhat.
  ///
  /// In en, this message translates to:
  /// **'What do you want to create?'**
  String get createWhat;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reportEvent.
  ///
  /// In en, this message translates to:
  /// **'Report this event'**
  String get reportEvent;

  /// No description provided for @reportReason.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get reportReason;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or repetitive'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonInappropriate.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate or offensive'**
  String get reportReasonInappropriate;

  /// No description provided for @reportReasonScam.
  ///
  /// In en, this message translates to:
  /// **'Scam or fraud'**
  String get reportReasonScam;

  /// No description provided for @reportReasonMisleading.
  ///
  /// In en, this message translates to:
  /// **'Misleading information'**
  String get reportReasonMisleading;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportReasonOther;

  /// No description provided for @reportDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Add details (optional)'**
  String get reportDetailsHint;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get reportSubmit;

  /// No description provided for @reportThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks — our team will review this.'**
  String get reportThanks;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report. Please try again.'**
  String get reportFailed;

  /// No description provided for @organizedBy.
  ///
  /// In en, this message translates to:
  /// **'ORGANIZED BY'**
  String get organizedBy;

  /// No description provided for @blockOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Block organizer'**
  String get blockOrganizer;

  /// No description provided for @blockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this organizer?'**
  String get blockConfirmTitle;

  /// No description provided for @blockConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will no longer see their events. You can unblock them at any time from Settings.'**
  String get blockConfirmBody;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @userBlocked.
  ///
  /// In en, this message translates to:
  /// **'Account blocked.'**
  String get userBlocked;

  /// No description provided for @userUnblocked.
  ///
  /// In en, this message translates to:
  /// **'Account unblocked.'**
  String get userUnblocked;

  /// No description provided for @blockedAccount.
  ///
  /// In en, this message translates to:
  /// **'Blocked account'**
  String get blockedAccount;

  /// No description provided for @blockedUsersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked anyone'**
  String get blockedUsersEmpty;

  /// No description provided for @blockedUsersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Blocked accounts and their events won\'t appear in your feeds.'**
  String get blockedUsersEmptyBody;

  /// No description provided for @payoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Get paid'**
  String get payoutsTitle;

  /// No description provided for @payoutsHistory.
  ///
  /// In en, this message translates to:
  /// **'By event'**
  String get payoutsHistory;

  /// No description provided for @payoutsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sales yet'**
  String get payoutsEmpty;

  /// No description provided for @payoutsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'As soon as a paid ticket sells, you\'ll see what it earns you here, event by event.'**
  String get payoutsEmptyBody;

  /// No description provided for @payoutStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check'**
  String get payoutStatusUnknown;

  /// No description provided for @payoutStatusUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the server. Pull down to try again.'**
  String get payoutStatusUnknownBody;

  /// No description provided for @payoutReady.
  ///
  /// In en, this message translates to:
  /// **'You\'re set up to get paid'**
  String get payoutReady;

  /// No description provided for @payoutReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Your account is verified. For each event, your money is transferred 7 days after it ends — time to process refunds and make sure everything went well. Your first payout goes through a check on our side.'**
  String get payoutReadyBody;

  /// No description provided for @payoutManageAccount.
  ///
  /// In en, this message translates to:
  /// **'Manage my bank account'**
  String get payoutManageAccount;

  /// No description provided for @payoutPending.
  ///
  /// In en, this message translates to:
  /// **'Verification in progress'**
  String get payoutPending;

  /// No description provided for @payoutPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Our payment partner is reviewing your information. This usually takes a few minutes, sometimes one business day. Nothing to do on your side — we\'ll show it here when it\'s done.'**
  String get payoutPendingBody;

  /// No description provided for @payoutBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your account is on hold'**
  String get payoutBlocked;

  /// No description provided for @payoutBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Our payment partner needs one more piece of information or a document before it can send you money. Until that\'s resolved, your paid events can\'t sell.'**
  String get payoutBlockedBody;

  /// No description provided for @payoutFixAccount.
  ///
  /// In en, this message translates to:
  /// **'Fix this'**
  String get payoutFixAccount;

  /// No description provided for @payoutIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Setup unfinished'**
  String get payoutIncomplete;

  /// No description provided for @payoutIncompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You started but the form wasn\'t submitted. Your paid events can\'t sell until it is.'**
  String get payoutIncompleteBody;

  /// No description provided for @payoutNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not set up yet'**
  String get payoutNotStarted;

  /// No description provided for @payoutNotStartedBody.
  ///
  /// In en, this message translates to:
  /// **'To sell paid tickets, you first need to tell us where to send your money. Our payment partner will ask for your identity and a bank account. It takes about 5 minutes.'**
  String get payoutNotStartedBody;

  /// No description provided for @payoutResume.
  ///
  /// In en, this message translates to:
  /// **'Pick up where I left off'**
  String get payoutResume;

  /// No description provided for @payoutStart.
  ///
  /// In en, this message translates to:
  /// **'Set up payments'**
  String get payoutStart;

  /// No description provided for @payoutLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the form. Try again in a moment.'**
  String get payoutLinkFailed;

  /// No description provided for @payoutAccountSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your HAPPYN account is suspended: you can\'t set up payments right now.'**
  String get payoutAccountSuspended;

  /// No description provided for @payoutNoAccountYet.
  ///
  /// In en, this message translates to:
  /// **'Set up your payments first.'**
  String get payoutNoAccountYet;

  /// No description provided for @payoutStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get payoutStatusPaid;

  /// No description provided for @payoutStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get payoutStatusFailed;

  /// No description provided for @payoutStatusNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing owed'**
  String get payoutStatusNothing;

  /// No description provided for @payoutStatusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get payoutStatusScheduled;

  /// No description provided for @payoutNetLabel.
  ///
  /// In en, this message translates to:
  /// **'What you receive'**
  String get payoutNetLabel;

  /// No description provided for @payoutGross.
  ///
  /// In en, this message translates to:
  /// **'Tickets sold'**
  String get payoutGross;

  /// No description provided for @payoutRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunds and disputes'**
  String get payoutRefunded;

  /// No description provided for @payoutProcessingFees.
  ///
  /// In en, this message translates to:
  /// **'Processing fees'**
  String get payoutProcessingFees;

  /// No description provided for @payoutCommission.
  ///
  /// In en, this message translates to:
  /// **'HAPPYN commission'**
  String get payoutCommission;

  /// No description provided for @payoutPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String payoutPaidOn(String date);

  /// No description provided for @payoutFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The transfer didn\'t go through. We\'re on it — write to us if nothing moves within 2 business days.'**
  String get payoutFailedBody;

  /// No description provided for @payoutNothingBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to pay out for this event.'**
  String get payoutNothingBody;

  /// No description provided for @payoutAfterEvent.
  ///
  /// In en, this message translates to:
  /// **'Paid out after the event ends.'**
  String get payoutAfterEvent;

  /// No description provided for @payoutScheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Payout expected around {date}'**
  String payoutScheduledFor(String date);

  /// No description provided for @payoutUntitledEvent.
  ///
  /// In en, this message translates to:
  /// **'Untitled event'**
  String get payoutUntitledEvent;

  /// No description provided for @errSalesNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Sales aren\'t open for this event yet. Try again later.'**
  String get errSalesNotOpen;

  /// No description provided for @couldNotLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile details. Pull back and try again.'**
  String get couldNotLoadProfile;

  /// No description provided for @couldNotOpenEvent.
  ///
  /// In en, this message translates to:
  /// **'Could not open this event.'**
  String get couldNotOpenEvent;

  /// No description provided for @deleteAccountBlockedEarnings.
  ///
  /// In en, this message translates to:
  /// **'You have earnings that haven\'t been paid out yet. Deleting now would cut the link to your payout account and you\'d lose them. Wait for the payout, or write to {email}.'**
  String deleteAccountBlockedEarnings(String email);

  /// No description provided for @deleteAccountBlockedTickets.
  ///
  /// In en, this message translates to:
  /// **'You hold a paid ticket for an upcoming event. Cancel it to get refunded, or transfer it to someone — then you can delete your account. Past the cancellation deadline, you can delete it once the event is over. Questions: {email}'**
  String deleteAccountBlockedTickets(String email);

  /// No description provided for @deletedAccount.
  ///
  /// In en, this message translates to:
  /// **'Deleted account'**
  String get deletedAccount;

  /// No description provided for @conversationClosed.
  ///
  /// In en, this message translates to:
  /// **'This account no longer exists. You can still read this conversation, but not reply.'**
  String get conversationClosed;

  /// No description provided for @shareSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get shareSearch;

  /// No description provided for @shareNoFollowing.
  ///
  /// In en, this message translates to:
  /// **'Follow people to send them posts and events.'**
  String get shareNoFollowing;

  /// No description provided for @shareNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No one you follow matches.'**
  String get shareNoMatch;

  /// No description provided for @shareNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a message…'**
  String get shareNoteHint;

  /// No description provided for @shareSendCount.
  ///
  /// In en, this message translates to:
  /// **'Send ({count})'**
  String shareSendCount(int count);

  /// No description provided for @shareMaxPeople.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} people at a time.'**
  String shareMaxPeople(int count);

  /// No description provided for @shareSent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Sent to 1 person} other{Sent to {count} people}}'**
  String shareSent(int count);

  /// No description provided for @shareSentPartly.
  ///
  /// In en, this message translates to:
  /// **'Sent to {sent} of {total}. Try again for the others.'**
  String shareSentPartly(int sent, int total);

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Please try again.'**
  String get shareFailed;

  /// No description provided for @shareCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get shareCopy;

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get shareCopied;

  /// No description provided for @shareMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get shareMore;

  /// No description provided for @shareInAppOnly.
  ///
  /// In en, this message translates to:
  /// **'Only shareable inside HAPPYN — this is private or limited to attendees.'**
  String get shareInAppOnly;

  /// No description provided for @shareEventText.
  ///
  /// In en, this message translates to:
  /// **'{title} — {date}. Find it on HAPPYN:'**
  String shareEventText(String title, String date);

  /// No description provided for @sharePostText.
  ///
  /// In en, this message translates to:
  /// **'{author} posted from {event} on HAPPYN:'**
  String sharePostText(String author, String event);

  /// No description provided for @sharedPost.
  ///
  /// In en, this message translates to:
  /// **'Shared a post'**
  String get sharedPost;

  /// No description provided for @sharedEvent.
  ///
  /// In en, this message translates to:
  /// **'Shared an event'**
  String get sharedEvent;

  /// No description provided for @sharedContentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t available to you.'**
  String get sharedContentUnavailable;

  /// No description provided for @sharedContentDeleted.
  ///
  /// In en, this message translates to:
  /// **'This was deleted.'**
  String get sharedContentDeleted;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @sharedSomething.
  ///
  /// In en, this message translates to:
  /// **'Shared something'**
  String get sharedSomething;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get viewProfile;

  /// No description provided for @conversationOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get conversationOptions;

  /// No description provided for @transferConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Send your ticket to {name}?'**
  String transferConfirmTitle(String name);

  /// No description provided for @transferConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'It moves to their account and its QR code changes. This can\'t be undone.'**
  String get transferConfirmBody;

  /// No description provided for @transferNotRefundable.
  ///
  /// In en, this message translates to:
  /// **'This ticket won\'t be refundable anymore.'**
  String get transferNotRefundable;

  /// No description provided for @transferConfirm.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferConfirm;

  /// No description provided for @ticketSentToPerson.
  ///
  /// In en, this message translates to:
  /// **'Ticket sent to {name} 🎟️'**
  String ticketSentToPerson(String name);

  /// No description provided for @transferErrNotFollowing.
  ///
  /// In en, this message translates to:
  /// **'You can only transfer to people you follow.'**
  String get transferErrNotFollowing;

  /// No description provided for @transferErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You can\'t transfer a ticket to this account.'**
  String get transferErrNotAllowed;

  /// No description provided for @transferErrAge.
  ///
  /// In en, this message translates to:
  /// **'This person doesn\'t meet the event\'s age requirement.'**
  String get transferErrAge;

  /// No description provided for @cancelErrTransferred.
  ///
  /// In en, this message translates to:
  /// **'Transferred tickets can\'t be refunded.'**
  String get cancelErrTransferred;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @commentsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No comments yet} =1{1 comment} other{{count} comments}}'**
  String commentsCount(int count);

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'Add a comment…'**
  String get commentHint;

  /// No description provided for @commentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Be the first to comment.'**
  String get commentsEmpty;

  /// No description provided for @commentsClosed.
  ///
  /// In en, this message translates to:
  /// **'Comments are turned off for this post.'**
  String get commentsClosed;

  /// No description provided for @commentsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load comments.'**
  String get commentsLoadFailed;

  /// No description provided for @commentSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t post your comment. Please try again.'**
  String get commentSendFailed;

  /// No description provided for @commentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted.'**
  String get commentDeleted;

  /// No description provided for @commentDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete this comment.'**
  String get commentDeleteFailed;

  /// No description provided for @deleteComment.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get deleteComment;

  /// No description provided for @reportComment.
  ///
  /// In en, this message translates to:
  /// **'Report comment'**
  String get reportComment;

  /// No description provided for @turnOffComments.
  ///
  /// In en, this message translates to:
  /// **'Turn off comments'**
  String get turnOffComments;

  /// No description provided for @turnOnComments.
  ///
  /// In en, this message translates to:
  /// **'Turn on comments'**
  String get turnOnComments;

  /// No description provided for @commentsTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Comments turned off.'**
  String get commentsTurnedOff;

  /// No description provided for @commentsTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Comments turned on.'**
  String get commentsTurnedOn;

  /// No description provided for @reportedComment.
  ///
  /// In en, this message translates to:
  /// **'Reported comment'**
  String get reportedComment;

  /// No description provided for @reportCommentOn.
  ///
  /// In en, this message translates to:
  /// **'Under the post'**
  String get reportCommentOn;

  /// No description provided for @couldNotOpenPost.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this post.'**
  String get couldNotOpenPost;

  /// No description provided for @cropTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust photo'**
  String get cropTitle;

  /// No description provided for @cropAction.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get cropAction;

  /// No description provided for @viewAction.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewAction;

  /// No description provided for @directionsShort.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directionsShort;

  /// No description provided for @eventUntilTime.
  ///
  /// In en, this message translates to:
  /// **'until {time}'**
  String eventUntilTime(String time);

  /// No description provided for @eventUntilDate.
  ///
  /// In en, this message translates to:
  /// **'until {date} · {time}'**
  String eventUntilDate(String date, String time);

  /// No description provided for @payoutStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get payoutStatusCancelled;

  /// No description provided for @payoutCancelledRefunded.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled — buyers were refunded. Nothing will be paid out.'**
  String get payoutCancelledRefunded;

  /// No description provided for @payoutCancelledRefundsPending.
  ///
  /// In en, this message translates to:
  /// **'Event cancelled — some buyers haven\'t been refunded yet. Nothing will be paid out.'**
  String get payoutCancelledRefundsPending;

  /// No description provided for @venueNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Venue name (optional)'**
  String get venueNameLabel;

  /// No description provided for @venueNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Le Petit Chicago'**
  String get venueNameHint;

  /// No description provided for @payoutsNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up payouts to sell paid tickets'**
  String get payoutsNeededTitle;

  /// No description provided for @payoutsNeededCreateBody.
  ///
  /// In en, this message translates to:
  /// **'Paid tickets go on sale once your payout account is active. Your event will be saved as a draft; publish it as soon as you\'re set up. To come back to it later: Settings › Payouts.'**
  String get payoutsNeededCreateBody;

  /// No description provided for @payoutsNeededPublishBody.
  ///
  /// In en, this message translates to:
  /// **'This event has paid tickets. Set up your payouts first, in Settings › Payouts.'**
  String get payoutsNeededPublishBody;

  /// No description provided for @payoutsSaveDraftAndSetUp.
  ///
  /// In en, this message translates to:
  /// **'Save as draft and set up'**
  String get payoutsSaveDraftAndSetUp;

  /// No description provided for @payoutsSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set up payouts'**
  String get payoutsSetUp;

  /// No description provided for @eventSavedAsDraft.
  ///
  /// In en, this message translates to:
  /// **'Saved as a draft. Publish it once your payouts are active.'**
  String get eventSavedAsDraft;

  /// No description provided for @ticketsOnSaleSoon.
  ///
  /// In en, this message translates to:
  /// **'Tickets on sale soon'**
  String get ticketsOnSaleSoon;

  /// No description provided for @profileNoEventsOther.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get profileNoEventsOther;

  /// No description provided for @profileNoEventsOtherBody.
  ///
  /// In en, this message translates to:
  /// **'Their events will show up here.'**
  String get profileNoEventsOtherBody;

  /// No description provided for @profileNoMomentsMine.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t shared any moments yet.'**
  String get profileNoMomentsMine;

  /// No description provided for @profileNoMomentsMineBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to share your first moment.'**
  String get profileNoMomentsMineBody;

  /// No description provided for @profileNoMomentsOther.
  ///
  /// In en, this message translates to:
  /// **'No moments yet'**
  String get profileNoMomentsOther;

  /// No description provided for @profileNoMomentsOtherBody.
  ///
  /// In en, this message translates to:
  /// **'Their moments will show up here.'**
  String get profileNoMomentsOtherBody;

  /// No description provided for @directionsTo.
  ///
  /// In en, this message translates to:
  /// **'Directions to'**
  String get directionsTo;

  /// No description provided for @appleMaps.
  ///
  /// In en, this message translates to:
  /// **'Apple Maps'**
  String get appleMaps;

  /// No description provided for @copyAddress.
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get copyAddress;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get addressCopied;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Back very soon'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceBody.
  ///
  /// In en, this message translates to:
  /// **'HAPPYN is making a quick update. The app will be back in a few moments.'**
  String get maintenanceBody;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update HAPPYN'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is no longer supported. Install the latest version from the App Store to continue.'**
  String get updateRequiredBody;

  /// No description provided for @updateRequiredButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateRequiredButton;

  /// No description provided for @appStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance and version'**
  String get appStatusTitle;

  /// No description provided for @appStatusMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance mode'**
  String get appStatusMaintenance;

  /// No description provided for @appStatusMaintenanceHint.
  ///
  /// In en, this message translates to:
  /// **'Blocks the app for everyone except admins.'**
  String get appStatusMaintenanceHint;

  /// No description provided for @appStatusMessageFr.
  ///
  /// In en, this message translates to:
  /// **'French message (optional)'**
  String get appStatusMessageFr;

  /// No description provided for @appStatusMessageEn.
  ///
  /// In en, this message translates to:
  /// **'English message (optional)'**
  String get appStatusMessageEn;

  /// No description provided for @appStatusMinVersion.
  ///
  /// In en, this message translates to:
  /// **'Minimum version (optional)'**
  String get appStatusMinVersion;

  /// No description provided for @appStatusMinVersionHint.
  ///
  /// In en, this message translates to:
  /// **'Older versions will have to update. This app: {version}.'**
  String appStatusMinVersionHint(String version);

  /// No description provided for @appStatusBadVersion.
  ///
  /// In en, this message translates to:
  /// **'Expected version format: 1.2.0.'**
  String get appStatusBadVersion;

  /// No description provided for @appStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. Open apps switch over right away.'**
  String get appStatusSaved;

  /// No description provided for @appStatusConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on maintenance?'**
  String get appStatusConfirmTitle;

  /// No description provided for @appStatusConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The whole app will be blocked for everyone except admins until you turn it off.'**
  String get appStatusConfirmBody;

  /// No description provided for @appStatusConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get appStatusConfirmAction;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate the event'**
  String get rateTitle;

  /// No description provided for @rateTapStars.
  ///
  /// In en, this message translates to:
  /// **'Tap the stars to rate'**
  String get rateTapStars;

  /// No description provided for @rateStars1.
  ///
  /// In en, this message translates to:
  /// **'Disappointing'**
  String get rateStars1;

  /// No description provided for @rateStars2.
  ///
  /// In en, this message translates to:
  /// **'Meh'**
  String get rateStars2;

  /// No description provided for @rateStars3.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get rateStars3;

  /// No description provided for @rateStars4.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get rateStars4;

  /// No description provided for @rateStars5.
  ///
  /// In en, this message translates to:
  /// **'Amazing'**
  String get rateStars5;

  /// No description provided for @rateTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'What you liked (optional)'**
  String get rateTagsTitle;

  /// No description provided for @rateCommentHint.
  ///
  /// In en, this message translates to:
  /// **'A word for the organizer…'**
  String get rateCommentHint;

  /// No description provided for @rateCommentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only the organizer will read your comment, without knowing who wrote it.'**
  String get rateCommentPrivacy;

  /// No description provided for @rateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send my rating'**
  String get rateSubmit;

  /// No description provided for @rateUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update my rating'**
  String get rateUpdate;

  /// No description provided for @rateEditableUntil.
  ///
  /// In en, this message translates to:
  /// **'You can change it until {date}'**
  String rateEditableUntil(String date);

  /// No description provided for @rateThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks, your rating is saved!'**
  String get rateThanks;

  /// No description provided for @rateClosed.
  ///
  /// In en, this message translates to:
  /// **'Ratings for this event are closed.'**
  String get rateClosed;

  /// No description provided for @rateCta.
  ///
  /// In en, this message translates to:
  /// **'Were you there? Rate the event'**
  String get rateCta;

  /// No description provided for @rateYourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating: {stars}/5 · Edit'**
  String rateYourRating(int stars);

  /// No description provided for @rateTagAmbiance.
  ///
  /// In en, this message translates to:
  /// **'Atmosphere'**
  String get rateTagAmbiance;

  /// No description provided for @rateTagOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get rateTagOrganization;

  /// No description provided for @rateTagVenue.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get rateTagVenue;

  /// No description provided for @rateTagValue.
  ///
  /// In en, this message translates to:
  /// **'Value for money'**
  String get rateTagValue;

  /// No description provided for @rateTagMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get rateTagMusic;

  /// No description provided for @rateTagSoundLight.
  ///
  /// In en, this message translates to:
  /// **'Sound and lights'**
  String get rateTagSoundLight;

  /// No description provided for @rateTagSpeakers.
  ///
  /// In en, this message translates to:
  /// **'Speakers'**
  String get rateTagSpeakers;

  /// No description provided for @rateTagContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get rateTagContent;

  /// No description provided for @rateTagNetworking.
  ///
  /// In en, this message translates to:
  /// **'Networking'**
  String get rateTagNetworking;

  /// No description provided for @rateTagLevel.
  ///
  /// In en, this message translates to:
  /// **'Level of play'**
  String get rateTagLevel;

  /// No description provided for @rateTagFacilities.
  ///
  /// In en, this message translates to:
  /// **'Facilities'**
  String get rateTagFacilities;

  /// No description provided for @rateTagFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get rateTagFood;

  /// No description provided for @rateTagDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get rateTagDrinks;

  /// No description provided for @rateTagArtworks.
  ///
  /// In en, this message translates to:
  /// **'Artworks'**
  String get rateTagArtworks;

  /// No description provided for @rateTagStaging.
  ///
  /// In en, this message translates to:
  /// **'Staging'**
  String get rateTagStaging;

  /// No description provided for @rateTagMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get rateTagMessage;

  /// No description provided for @rateTagWorship.
  ///
  /// In en, this message translates to:
  /// **'Worship'**
  String get rateTagWorship;

  /// No description provided for @payoutsAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get payoutsAdminTitle;

  /// No description provided for @payoutsAdminEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing pending. Every payout has gone out or is on its way without a hold.'**
  String get payoutsAdminEmpty;

  /// No description provided for @payoutStateHeld.
  ///
  /// In en, this message translates to:
  /// **'Held'**
  String get payoutStateHeld;

  /// No description provided for @payoutStateFailed.
  ///
  /// In en, this message translates to:
  /// **'Payout failed'**
  String get payoutStateFailed;

  /// No description provided for @payoutStateWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get payoutStateWaiting;

  /// No description provided for @payoutStateNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Account not ready'**
  String get payoutStateNoAccount;

  /// No description provided for @payoutStateReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get payoutStateReady;

  /// No description provided for @payoutReasonNoScans.
  ///
  /// In en, this message translates to:
  /// **'No ticket scanned'**
  String get payoutReasonNoScans;

  /// No description provided for @payoutReasonFirstEvent.
  ///
  /// In en, this message translates to:
  /// **'First paid event'**
  String get payoutReasonFirstEvent;

  /// No description provided for @payoutReasonManual.
  ///
  /// In en, this message translates to:
  /// **'Held by an admin'**
  String get payoutReasonManual;

  /// No description provided for @payoutScanned.
  ///
  /// In en, this message translates to:
  /// **'{scanned}/{sold} tickets scanned'**
  String payoutScanned(int scanned, int sold);

  /// No description provided for @payoutDue.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String payoutDue(String date);

  /// No description provided for @payoutRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get payoutRelease;

  /// No description provided for @payoutHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get payoutHold;

  /// No description provided for @payoutHoldTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold this payout?'**
  String get payoutHoldTitle;

  /// No description provided for @payoutHoldReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Why? (kept in the history)'**
  String get payoutHoldReasonHint;

  /// No description provided for @payoutReleasedDone.
  ///
  /// In en, this message translates to:
  /// **'Released: it goes out with the next run, tomorrow morning.'**
  String get payoutReleasedDone;

  /// No description provided for @payoutHeldDone.
  ///
  /// In en, this message translates to:
  /// **'Payout held.'**
  String get payoutHeldDone;

  /// No description provided for @ratingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rating} other{{count} ratings}}'**
  String ratingsCount(int count);

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendee feedback'**
  String get feedbackTitle;

  /// No description provided for @feedbackEntry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 piece of attendee feedback} other{{count} pieces of attendee feedback}}'**
  String feedbackEntry(int count);

  /// No description provided for @feedbackEntryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Attendee feedback'**
  String get feedbackEntryEmpty;

  /// No description provided for @feedbackNone.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet. Attendees scanned at the door get a request 24 hours after the end.'**
  String get feedbackNone;

  /// No description provided for @feedbackMostCited.
  ///
  /// In en, this message translates to:
  /// **'Most mentioned'**
  String get feedbackMostCited;

  /// No description provided for @feedbackComments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get feedbackComments;

  /// No description provided for @feedbackNoComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get feedbackNoComments;

  /// No description provided for @feedbackAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Feedback is anonymous: you see what was said, never who said it.'**
  String get feedbackAnonymous;

  /// No description provided for @introBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get introBasketball;

  /// No description provided for @introMusic.
  ///
  /// In en, this message translates to:
  /// **'Live Soul Music'**
  String get introMusic;

  /// No description provided for @introMeetup.
  ///
  /// In en, this message translates to:
  /// **'Meet & Connect'**
  String get introMeetup;

  /// No description provided for @introTicketDemo.
  ///
  /// In en, this message translates to:
  /// **'Sample ticket'**
  String get introTicketDemo;

  /// No description provided for @introTicketDate.
  ///
  /// In en, this message translates to:
  /// **'Friday · 7:00 PM'**
  String get introTicketDate;

  /// No description provided for @introTicketVenue.
  ///
  /// In en, this message translates to:
  /// **'Community court'**
  String get introTicketVenue;

  /// No description provided for @introMessage.
  ///
  /// In en, this message translates to:
  /// **'Who’s coming with me?'**
  String get introMessage;

  /// No description provided for @introReply.
  ///
  /// In en, this message translates to:
  /// **'Count me in!'**
  String get introReply;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @financeVerified.
  ///
  /// In en, this message translates to:
  /// **'Account verified'**
  String get financeVerified;

  /// No description provided for @financeReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to receive payouts.'**
  String get financeReady;

  /// No description provided for @financeHow.
  ///
  /// In en, this message translates to:
  /// **'How payouts work'**
  String get financeHow;

  /// No description provided for @financeHistory.
  ///
  /// In en, this message translates to:
  /// **'Payout history'**
  String get financeHistory;

  /// No description provided for @financePayouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get financePayouts;

  /// No description provided for @financeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet'**
  String get financeEmpty;

  /// No description provided for @financeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your paid ticket sales will appear here.'**
  String get financeEmptyBody;

  /// No description provided for @financeFreeNote.
  ///
  /// In en, this message translates to:
  /// **'Free events do not generate payouts.'**
  String get financeFreeNote;

  /// No description provided for @financeFreeRevenue.
  ///
  /// In en, this message translates to:
  /// **'Free reservations generate no revenue.'**
  String get financeFreeRevenue;

  /// No description provided for @financeReserved.
  ///
  /// In en, this message translates to:
  /// **'Tickets reserved'**
  String get financeReserved;

  /// No description provided for @financeEvents.
  ///
  /// In en, this message translates to:
  /// **'Your events'**
  String get financeEvents;

  /// No description provided for @financeNoPayout.
  ///
  /// In en, this message translates to:
  /// **'No payout due'**
  String get financeNoPayout;

  /// No description provided for @financeNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No payout history yet'**
  String get financeNoHistory;

  /// No description provided for @financeHistoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Completed and cancelled payouts will appear here.'**
  String get financeHistoryEmptyBody;

  /// No description provided for @financeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Payout details will appear once paid tickets sell.'**
  String get financeSchedule;

  /// No description provided for @financeEventStats.
  ///
  /// In en, this message translates to:
  /// **'{tickets, plural, =1{1 ticket} other{{tickets} tickets}} · {scanned} checked in'**
  String financeEventStats(int tickets, int scanned);

  /// No description provided for @financeNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming payouts'**
  String get financeNoUpcoming;

  /// No description provided for @financeNoUpcomingBody.
  ///
  /// In en, this message translates to:
  /// **'Your payout history remains available above.'**
  String get financeNoUpcomingBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
