// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'ルーレット・あみだくじ';

  @override
  String get participants => '参加者';

  @override
  String get roulette => 'ルーレット';

  @override
  String get history => '履歴';

  @override
  String get enterParticipantName => '名前（カンマで複数追加）';

  @override
  String get exampleName => '例：田中太郎';

  @override
  String get noParticipants => '参加者を追加してください！';

  @override
  String get winner => '当選者数';

  @override
  String get spinRoulette => '回す';

  @override
  String get finalWinner => '最終当選者';

  @override
  String get noHistory => '📭 まだ当選履歴がありません。';

  @override
  String get times => '回';

  @override
  String get resetHistory => '履歴をリセット';

  @override
  String get confirmResetHistory => '本当にすべての履歴を削除しますか？';

  @override
  String get cancel => 'キャンセル';

  @override
  String get reset => 'リセット';

  @override
  String get personUnit => '人';

  @override
  String get clearAll => 'すべて削除';

  @override
  String findingWinner(int current, int total) {
    return '$total人の中から$current番目の当選者を選んでいます...';
  }

  @override
  String selectingWinners(int count) {
    return '順次$count人の当選者を選定します';
  }

  @override
  String get winnerTitle => '当選！';

  @override
  String get winnersTitle => '当選者発表！';

  @override
  String get close => '閉じる';

  @override
  String get spinAgain => 'もう一度回す';

  @override
  String get presets => 'プリセット';

  @override
  String get savePreset => '現在のリストを保存';

  @override
  String get noPresets => '保存されたプリセットがありません。';

  @override
  String get presetNameHint => 'プリセット名を入力';

  @override
  String get save => '保存';

  @override
  String get loadPreset => '読み込む';

  @override
  String get deletePreset => '削除';

  @override
  String get confirmDeletePreset => 'プリセットを削除しますか？';

  @override
  String get presetLoaded => 'プリセットを読み込みました。';

  @override
  String get presetSaved => 'プリセットを保存しました。';

  @override
  String get presetNameEmpty => '名前を入力してください。';

  @override
  String presetPersonCount(int count) {
    return '$count人';
  }

  @override
  String get removeAds => '広告を削除';

  @override
  String get restorePurchase => '購入を復원';

  @override
  String get proVersion => 'PROバージョン';

  @override
  String get shareResult => '結果をシェア';

  @override
  String shareMessage(int total) {
    return 'ルーレット抽選結果（$total人中）';
  }

  @override
  String get shareInvite => '自分でも回してみる:';

  @override
  String get shareFailed => 'シェアできませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get modeRoulette => 'ルーレット';

  @override
  String get modeLadder => 'あみだくじ';

  @override
  String get modeTeams => 'チーム分け';

  @override
  String get ladderStart => 'あみだくじを引く';

  @override
  String get ladderWin => '当たり';

  @override
  String get ladderLose => 'はずれ';

  @override
  String get ladderEditHint => '下の結果をタップすると内容を変えられます';

  @override
  String get ladderEditTitle => '結果を入力';

  @override
  String get ladderResetResults => '結果をリセット';

  @override
  String get ladderResultTitle => 'あみだくじの結果';

  @override
  String get ladderAgain => 'もう一度';

  @override
  String get teamCount => 'チーム数';

  @override
  String get teamSplitButton => 'チームに分ける';

  @override
  String teamName(int n) {
    return 'チーム$n';
  }

  @override
  String get teamResultTitle => 'チーム分けの結果';

  @override
  String get teamAgain => 'もう一度分ける';

  @override
  String shareLadderMessage(int total) {
    return 'あみだくじの結果（$total人）';
  }

  @override
  String shareTeamMessage(int total, int teams) {
    return 'チーム分けの結果（$total人・$teamsチーム）';
  }

  @override
  String get editName => '名前を編集';

  @override
  String get nameTaken => 'その名前はすでにリストにあります。';

  @override
  String get proActivated => 'PROが有効になりました。広告は表示されません。';

  @override
  String get purchaseFailed => '購入を完了できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get storeUnavailable => 'Google Playに接続できません。インターネット接続を確認してください。';

  @override
  String get restoreChecking => '購入履歴を確認しています。';

  @override
  String get addParticipant => '参加者を追加';

  @override
  String get removeParticipant => '参加者を削除';

  @override
  String get decrease => '減らす';

  @override
  String get increase => '増やす';

  @override
  String confirmClearAll(int count) {
    return '参加者$count人を全員削除しますか？';
  }

  @override
  String get editParticipant => '参加者を編集';

  @override
  String get participantName => '名前';

  @override
  String get winChance => '当選確率（ルーレット）';

  @override
  String chanceAutoHint(String percent) {
    return '自動（$percent%）';
  }

  @override
  String get chanceHelper => '1〜99%。空欄にすると残りの確率を均等に分けます。';

  @override
  String get chanceRange => '1〜99の数字を入力してください。';

  @override
  String chanceOverTotal(int total) {
    return '設定した確率の合計が$total%です。100%以下にしてください。';
  }

  @override
  String chanceNotTotal(int total) {
    return '全員の確率を設定した場合は合計を100%にしてください。現在は$total%です。';
  }

  @override
  String get chanceNoneLeft => '自動の参加者に残る確率がありません。設定した確率を下げてください。';

  @override
  String chanceSemantics(String percent, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'custom': '手動設定',
      'other': '自動',
    });
    return '当選確率 $percent%、$_temp0';
  }
}
