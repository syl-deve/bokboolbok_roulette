// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '幸运轮盘';

  @override
  String get participants => '参与者';

  @override
  String get roulette => '轮盘';

  @override
  String get history => '历史记录';

  @override
  String get enterParticipantName => '名字（用逗号可添加多人）';

  @override
  String get exampleName => '例：张三';

  @override
  String get noParticipants => '请添加参与者！';

  @override
  String get winner => '中奖人数';

  @override
  String get spinRoulette => '开始旋转';

  @override
  String get finalWinner => '最终中奖者';

  @override
  String get noHistory => '📭 暂无中奖记录。';

  @override
  String get times => ' 次';

  @override
  String get resetHistory => '重置历史';

  @override
  String get confirmResetHistory => '确定要重置所有历史记录吗？';

  @override
  String get cancel => '取消';

  @override
  String get reset => '重置';

  @override
  String get personUnit => '人';

  @override
  String get clearAll => '全部清除';

  @override
  String findingWinner(int current, int total) {
    return '正在从 $total 人中选取第 $current 位中奖者...';
  }

  @override
  String selectingWinners(int count) {
    return '按顺序选取 $count 位中奖者';
  }

  @override
  String get winnerTitle => '中奖！';

  @override
  String get winnersTitle => '中奖名单！';

  @override
  String get close => '关闭';

  @override
  String get spinAgain => '再次旋转';

  @override
  String get presets => '预设';

  @override
  String get savePreset => '保存当前列表';

  @override
  String get noPresets => '没有已保存的预设。';

  @override
  String get presetNameHint => '输入预设名称';

  @override
  String get save => '保存';

  @override
  String get loadPreset => '加载';

  @override
  String get deletePreset => '删除';

  @override
  String get confirmDeletePreset => '确定要删除此预设吗？';

  @override
  String get presetLoaded => '预设已加载。';

  @override
  String get presetSaved => '预设已保存。';

  @override
  String get presetNameEmpty => '请输入名称。';

  @override
  String presetPersonCount(int count) {
    return '$count人';
  }

  @override
  String get removeAds => '移除广告';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get proVersion => 'PRO版本';

  @override
  String get shareResult => '分享结果';

  @override
  String shareMessage(int total) {
    return '轮盘抽签结果（共$total人）';
  }

  @override
  String get shareInvite => '自己也来转一转：';

  @override
  String get shareFailed => '分享失败，请稍后再试。';

  @override
  String get modeRoulette => '轮盘';

  @override
  String get modeLadder => '爬梯子';

  @override
  String get modeTeams => '分组';

  @override
  String get ladderStart => '开始爬梯子';

  @override
  String get ladderWin => '中奖';

  @override
  String get ladderLose => '未中';

  @override
  String get ladderEditHint => '点击下方结果即可修改内容';

  @override
  String get ladderEditTitle => '编辑结果';

  @override
  String get ladderResetResults => '重置结果';

  @override
  String get ladderResultTitle => '爬梯子结果';

  @override
  String get ladderAgain => '再来一次';

  @override
  String get teamCount => '组数';

  @override
  String get teamSplitButton => '开始分组';

  @override
  String teamName(int n) {
    return '第$n组';
  }

  @override
  String get teamResultTitle => '分组结果';

  @override
  String get teamAgain => '重新分组';

  @override
  String shareLadderMessage(int total) {
    return '爬梯子结果（共$total人）';
  }

  @override
  String shareTeamMessage(int total, int teams) {
    return '分组结果（共$total人，$teams组）';
  }

  @override
  String get editName => '编辑名字';

  @override
  String get nameTaken => '列表中已有这个名字。';

  @override
  String get proActivated => 'PRO 已启用，广告已移除。';

  @override
  String get purchaseFailed => '未能完成购买，请稍后再试。';

  @override
  String get storeUnavailable => '无法连接 Google Play，请检查网络连接。';

  @override
  String get restoreChecking => '正在查询购买记录。';

  @override
  String get addParticipant => '添加参与者';

  @override
  String get removeParticipant => '删除参与者';

  @override
  String get decrease => '减少';

  @override
  String get increase => '增加';

  @override
  String confirmClearAll(int count) {
    return '要删除全部 $count 名参与者吗？';
  }

  @override
  String get editParticipant => '编辑参与者';

  @override
  String get participantName => '名字';

  @override
  String get winChance => '中奖概率（轮盘）';

  @override
  String chanceAutoHint(String percent) {
    return '自动（$percent%）';
  }

  @override
  String get chanceHelper => '1–99%。留空则平分剩余概率。';

  @override
  String get chanceRange => '请输入 1 到 99 之间的数字。';

  @override
  String chanceOverTotal(int total) {
    return '已设定的概率合计为 $total%，请调整到 100% 以内。';
  }

  @override
  String chanceNotTotal(int total) {
    return '所有人都设定了概率时，合计需为 100%。目前为 $total%。';
  }

  @override
  String get chanceNoneLeft => '自动的参与者没有剩余概率，请降低已设定的概率。';

  @override
  String chanceSemantics(String percent, String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'custom': '手动设定',
      'other': '自动',
    });
    return '中奖概率 $percent%，$_temp0';
  }
}
