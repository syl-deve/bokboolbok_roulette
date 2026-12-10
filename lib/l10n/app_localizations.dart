import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Random Roulette'**
  String get appTitle;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @roulette.
  ///
  /// In en, this message translates to:
  /// **'Roulette'**
  String get roulette;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @enterParticipantName.
  ///
  /// In en, this message translates to:
  /// **'Name (use commas to add several)'**
  String get enterParticipantName;

  /// No description provided for @exampleName.
  ///
  /// In en, this message translates to:
  /// **'Ex: John Doe'**
  String get exampleName;

  /// No description provided for @noParticipants.
  ///
  /// In en, this message translates to:
  /// **'Please add participants!'**
  String get noParticipants;

  /// No description provided for @winner.
  ///
  /// In en, this message translates to:
  /// **'No. of Winners'**
  String get winner;

  /// No description provided for @spinRoulette.
  ///
  /// In en, this message translates to:
  /// **'Spin!'**
  String get spinRoulette;

  /// No description provided for @finalWinner.
  ///
  /// In en, this message translates to:
  /// **'Final Winner'**
  String get finalWinner;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'📭 No winning history yet.'**
  String get noHistory;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **' times'**
  String get times;

  /// No description provided for @resetHistory.
  ///
  /// In en, this message translates to:
  /// **'Reset History'**
  String get resetHistory;

  /// No description provided for @confirmResetHistory.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset the entire history?'**
  String get confirmResetHistory;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @personUnit.
  ///
  /// In en, this message translates to:
  /// **'person'**
  String get personUnit;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @findingWinner.
  ///
  /// In en, this message translates to:
  /// **'Finding winner {current} of {total}...'**
  String findingWinner(int current, int total);

  /// No description provided for @selectingWinners.
  ///
  /// In en, this message translates to:
  /// **'Selecting {count} winner(s) sequentially'**
  String selectingWinners(int count);

  /// No description provided for @winnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Winner!'**
  String get winnerTitle;

  /// No description provided for @winnersTitle.
  ///
  /// In en, this message translates to:
  /// **'Winners!'**
  String get winnersTitle;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @spinAgain.
  ///
  /// In en, this message translates to:
  /// **'Spin Again'**
  String get spinAgain;

  /// No description provided for @presets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get presets;

  /// No description provided for @savePreset.
  ///
  /// In en, this message translates to:
  /// **'Save Current List'**
  String get savePreset;

  /// No description provided for @noPresets.
  ///
  /// In en, this message translates to:
  /// **'No saved presets.'**
  String get noPresets;

  /// No description provided for @presetNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter preset name'**
  String get presetNameHint;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @loadPreset.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get loadPreset;

  /// No description provided for @deletePreset.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deletePreset;

  /// No description provided for @confirmDeletePreset.
  ///
  /// In en, this message translates to:
  /// **'Delete this preset?'**
  String get confirmDeletePreset;

  /// No description provided for @presetLoaded.
  ///
  /// In en, this message translates to:
  /// **'Preset loaded.'**
  String get presetLoaded;

  /// No description provided for @presetSaved.
  ///
  /// In en, this message translates to:
  /// **'Preset saved.'**
  String get presetSaved;

  /// No description provided for @presetNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name.'**
  String get presetNameEmpty;

  /// No description provided for @presetPersonCount.
  ///
  /// In en, this message translates to:
  /// **'{count} person(s)'**
  String presetPersonCount(int count);

  /// No description provided for @removeAds.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get removeAds;

  /// No description provided for @restorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restorePurchase;

  /// No description provided for @proVersion.
  ///
  /// In en, this message translates to:
  /// **'PRO Version'**
  String get proVersion;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get shareResult;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Roulette result (picked from {total})'**
  String shareMessage(int total);

  /// No description provided for @shareInvite.
  ///
  /// In en, this message translates to:
  /// **'Try it yourself:'**
  String get shareInvite;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share. Please try again in a moment.'**
  String get shareFailed;

  /// No description provided for @modeRoulette.
  ///
  /// In en, this message translates to:
  /// **'Roulette'**
  String get modeRoulette;

  /// No description provided for @modeLadder.
  ///
  /// In en, this message translates to:
  /// **'Ladder'**
  String get modeLadder;

  /// No description provided for @modeTeams.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get modeTeams;

  /// No description provided for @ladderStart.
  ///
  /// In en, this message translates to:
  /// **'Start ladder'**
  String get ladderStart;

  /// No description provided for @ladderWin.
  ///
  /// In en, this message translates to:
  /// **'Win'**
  String get ladderWin;

  /// No description provided for @ladderLose.
  ///
  /// In en, this message translates to:
  /// **'Blank'**
  String get ladderLose;

  /// No description provided for @ladderEditHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a result below to change it'**
  String get ladderEditHint;

  /// No description provided for @ladderEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit result'**
  String get ladderEditTitle;

  /// No description provided for @ladderResetResults.
  ///
  /// In en, this message translates to:
  /// **'Reset results'**
  String get ladderResetResults;

  /// No description provided for @ladderResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Ladder results'**
  String get ladderResultTitle;

  /// No description provided for @ladderAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get ladderAgain;

  /// No description provided for @teamCount.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teamCount;

  /// No description provided for @teamSplitButton.
  ///
  /// In en, this message translates to:
  /// **'Split into teams'**
  String get teamSplitButton;

  /// No description provided for @teamName.
  ///
  /// In en, this message translates to:
  /// **'Team {n}'**
  String teamName(int n);

  /// No description provided for @teamResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Team results'**
  String get teamResultTitle;

  /// No description provided for @teamAgain.
  ///
  /// In en, this message translates to:
  /// **'Split again'**
  String get teamAgain;

  /// No description provided for @shareLadderMessage.
  ///
  /// In en, this message translates to:
  /// **'Ladder result ({total} people)'**
  String shareLadderMessage(int total);

  /// No description provided for @shareTeamMessage.
  ///
  /// In en, this message translates to:
  /// **'Team split ({total} people, {teams} teams)'**
  String shareTeamMessage(int total, int teams);

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editName;

  /// No description provided for @nameTaken.
  ///
  /// In en, this message translates to:
  /// **'That name is already in the list.'**
  String get nameTaken;

  /// No description provided for @proActivated.
  ///
  /// In en, this message translates to:
  /// **'PRO is active. Ads are gone.'**
  String get proActivated;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the purchase. Please try again in a moment.'**
  String get purchaseFailed;

  /// No description provided for @storeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach Google Play. Check your internet connection.'**
  String get storeUnavailable;

  /// No description provided for @restoreChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking your purchases.'**
  String get restoreChecking;

  /// No description provided for @addParticipant.
  ///
  /// In en, this message translates to:
  /// **'Add participant'**
  String get addParticipant;

  /// No description provided for @removeParticipant.
  ///
  /// In en, this message translates to:
  /// **'Remove participant'**
  String get removeParticipant;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @confirmClearAll.
  ///
  /// In en, this message translates to:
  /// **'Remove all {count} participants?'**
  String confirmClearAll(int count);

  /// No description provided for @editParticipant.
  ///
  /// In en, this message translates to:
  /// **'Edit participant'**
  String get editParticipant;

  /// No description provided for @participantName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get participantName;

  /// No description provided for @winChance.
  ///
  /// In en, this message translates to:
  /// **'Win chance (roulette)'**
  String get winChance;

  /// No description provided for @chanceAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Auto ({percent}%)'**
  String chanceAutoHint(String percent);

  /// No description provided for @chanceHelper.
  ///
  /// In en, this message translates to:
  /// **'1–99%. Leave empty to share what\'s left equally.'**
  String get chanceHelper;

  /// No description provided for @chanceRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to 99.'**
  String get chanceRange;

  /// No description provided for @chanceOverTotal.
  ///
  /// In en, this message translates to:
  /// **'The chances you set add up to {total}%. Bring them down to 100% or less.'**
  String chanceOverTotal(int total);

  /// No description provided for @chanceNotTotal.
  ///
  /// In en, this message translates to:
  /// **'Everyone has a chance set, so they must add up to 100%. Now {total}%.'**
  String chanceNotTotal(int total);

  /// No description provided for @chanceNoneLeft.
  ///
  /// In en, this message translates to:
  /// **'Nothing is left for participants on auto. Lower the chances you set.'**
  String get chanceNoneLeft;

  /// No description provided for @chanceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Win chance {percent}%, {kind, select, custom{set by hand} other{auto}}'**
  String chanceSemantics(String percent, String kind);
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
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
