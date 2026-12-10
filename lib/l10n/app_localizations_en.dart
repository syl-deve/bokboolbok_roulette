// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Random Roulette';

  @override
  String get participants => 'Participants';

  @override
  String get roulette => 'Roulette';

  @override
  String get history => 'History';

  @override
  String get enterParticipantName => 'Name (use commas to add several)';

  @override
  String get exampleName => 'Ex: John Doe';

  @override
  String get noParticipants => 'Please add participants!';

  @override
  String get winner => 'No. of Winners';

  @override
  String get spinRoulette => 'Spin!';

  @override
  String get finalWinner => 'Final Winner';

  @override
  String get noHistory => '📭 No winning history yet.';

  @override
  String get times => ' times';

  @override
  String get resetHistory => 'Reset History';

  @override
  String get confirmResetHistory =>
      'Are you sure you want to reset the entire history?';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get personUnit => 'person';

  @override
  String get clearAll => 'Clear All';

  @override
  String findingWinner(int current, int total) {
    return 'Finding winner $current of $total...';
  }

  @override
  String selectingWinners(int count) {
    return 'Selecting $count winner(s) sequentially';
  }

  @override
  String get winnerTitle => 'Winner!';

  @override
  String get winnersTitle => 'Winners!';

  @override
  String get close => 'Close';

  @override
  String get spinAgain => 'Spin Again';

  @override
  String get presets => 'Presets';

  @override
  String get savePreset => 'Save Current List';

  @override
  String get noPresets => 'No saved presets.';

  @override
  String get presetNameHint => 'Enter preset name';

  @override
  String get save => 'Save';

  @override
  String get loadPreset => 'Load';

  @override
  String get deletePreset => 'Delete';

  @override
  String get confirmDeletePreset => 'Delete this preset?';

  @override
  String get presetLoaded => 'Preset loaded.';

  @override
  String get presetSaved => 'Preset saved.';

  @override
  String get presetNameEmpty => 'Please enter a name.';

  @override
  String presetPersonCount(int count) {
    return '$count person(s)';
  }

  @override
  String get removeAds => 'Remove Ads';

  @override
  String get restorePurchase => 'Restore';

  @override
  String get proVersion => 'PRO Version';

  @override
  String get shareResult => 'Share result';

  @override
  String shareMessage(int total) {
    return 'Roulette result (picked from $total)';
  }

  @override
  String get shareInvite => 'Try it yourself:';

  @override
  String get shareFailed => 'Couldn\'t share. Please try again in a moment.';

  @override
  String get modeRoulette => 'Roulette';

  @override
  String get modeLadder => 'Ladder';

  @override
  String get modeTeams => 'Teams';

  @override
  String get ladderStart => 'Start ladder';

  @override
  String get ladderWin => 'Win';

  @override
  String get ladderLose => 'Blank';

  @override
  String get ladderEditHint => 'Tap a result below to change it';

  @override
  String get ladderEditTitle => 'Edit result';

  @override
  String get ladderResetResults => 'Reset results';

  @override
  String get ladderResultTitle => 'Ladder results';

  @override
  String get ladderAgain => 'Play again';

  @override
  String get teamCount => 'Teams';

  @override
  String get teamSplitButton => 'Split into teams';

  @override
  String teamName(int n) {
    return 'Team $n';
  }

  @override
  String get teamResultTitle => 'Team results';

  @override
  String get teamAgain => 'Split again';

  @override
  String shareLadderMessage(int total) {
    return 'Ladder result ($total people)';
  }

  @override
  String shareTeamMessage(int total, int teams) {
    return 'Team split ($total people, $teams teams)';
  }

  @override
  String get editName => 'Edit name';

  @override
  String get nameTaken => 'That name is already in the list.';

  @override
  String get proActivated => 'PRO is active. Ads are gone.';

  @override
  String get purchaseFailed =>
      'Couldn\'t complete the purchase. Please try again in a moment.';

  @override
  String get storeUnavailable =>
      'Can\'t reach Google Play. Check your internet connection.';

  @override
  String get restoreChecking => 'Checking your purchases.';

  @override
  String get addParticipant => 'Add participant';

  @override
  String get removeParticipant => 'Remove participant';

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Increase';

  @override
  String confirmClearAll(int count) {
    return 'Remove all $count participants?';
  }

  @override
  String get editParticipant => 'Edit participant';

  @override
  String get participantName => 'Name';

  @override
  String get winChance => 'Win chance (roulette)';

  @override
  String chanceAutoHint(String percent) {
    return 'Auto ($percent%)';
  }

  @override
  String get chanceHelper =>
      '1–99%. Leave empty to share what\'s left equally.';

  @override
  String get chanceRange => 'Enter a number from 1 to 99.';

  @override
  String chanceOverTotal(int total) {
    return 'The chances you set add up to $total%. Bring them down to 100% or less.';
  }

  @override
  String chanceNotTotal(int total) {
    return 'Everyone has a chance set, so they must add up to 100%. Now $total%.';
  }

  @override
  String get chanceNoneLeft =>
      'Nothing is left for participants on auto. Lower the chances you set.';

  @override
  String chanceSemantics(String percent, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'custom': 'set by hand',
      'other': 'auto',
    });
    return 'Win chance $percent%, $_temp0';
  }
}
