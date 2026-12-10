import 'dart:math';

/// Why a set of win chances cannot be used for a spin.
enum WeightProblem {
  /// The chances set by hand add up to more than 100%.
  overTotal,

  /// Everyone has a chance set by hand, but they don't add up to 100%.
  notTotal,

  /// Some participants are on "auto", but nothing is left for them.
  noneLeft,
}

/// Lowest and highest chance a participant can be given by hand.
const int kMinWinChance = 1;
const int kMaxWinChance = 99;

/// The resolved win chance of every participant, in list order.
class WinChances {
  /// Effective chance of each participant in percent. Adds up to 100 when
  /// [problem] is null.
  final List<double> percents;

  /// Whether each participant's chance was set by hand (`false` = auto).
  final List<bool> custom;

  /// Sum of the chances set by hand.
  final int customTotal;

  /// Set when the chances can't be used; the spin must not start.
  final WeightProblem? problem;

  const WinChances({
    required this.percents,
    required this.custom,
    required this.customTotal,
    required this.problem,
  });

  bool get hasCustom => custom.contains(true);
}

/// Works out each participant's chance. Participants with a chance in
/// [chances] (keyed by name) keep it; the rest ("auto") share what is left of
/// 100% equally.
WinChances resolveWinChances(List<String> names, Map<String, int> chances) {
  var customTotal = 0;
  var autoCount = 0;
  final custom = <bool>[];
  for (final name in names) {
    final c = chances[name];
    custom.add(c != null);
    if (c != null) {
      customTotal += c;
    } else {
      autoCount++;
    }
  }

  WeightProblem? problem;
  if (customTotal > 100) {
    problem = WeightProblem.overTotal;
  } else if (autoCount == 0 && names.isNotEmpty && customTotal != 100) {
    problem = WeightProblem.notTotal;
  } else if (autoCount > 0 && customTotal >= 100) {
    problem = WeightProblem.noneLeft;
  }

  final autoShare =
      autoCount == 0 ? 0.0 : max(0, 100 - customTotal) / autoCount;
  final percents = [
    for (final name in names) chances[name]?.toDouble() ?? autoShare,
  ];
  return WinChances(
    percents: percents,
    custom: custom,
    customTotal: customTotal,
    problem: problem,
  );
}

/// Picks one index from [candidates] with probability proportional to its
/// entry in [weights]. Falls back to a uniform pick when the candidates'
/// weights add up to zero.
int pickWeighted(List<double> weights, List<int> candidates, Random random) {
  assert(candidates.isNotEmpty);
  var total = 0.0;
  for (final i in candidates) {
    total += weights[i];
  }
  if (total <= 0) return candidates[random.nextInt(candidates.length)];
  var x = random.nextDouble() * total;
  for (final i in candidates) {
    x -= weights[i];
    if (x < 0) return i;
  }
  return candidates.last; // floating-point leftovers
}

/// Formats a chance for display: `25`, `33.3`, `12.5` (no trailing `.0`).
String formatPercent(double percent) {
  final s = percent.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}
