import 'dart:math';

import 'package:bokboolbok_roulette/main.dart';
import 'package:bokboolbok_roulette/roulette_weights.dart';
import 'package:bokboolbok_roulette/weighted_wheel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('resolveWinChances', () {
    const names = ['A', 'B', 'C', 'D'];

    test('no chances set: everyone equal', () {
      final c = resolveWinChances(names, {});
      expect(c.percents, [25, 25, 25, 25]);
      expect(c.problem, isNull);
      expect(c.hasCustom, isFalse);
    });

    test('auto participants share what is left', () {
      final c = resolveWinChances(names, {'A': 10});
      expect(c.percents, [10, 30, 30, 30]);
      expect(c.custom, [true, false, false, false]);
      expect(c.customTotal, 10);
      expect(c.problem, isNull);
    });

    test('everyone set and adding up to 100 is fine', () {
      final c = resolveWinChances(names, {'A': 40, 'B': 30, 'C': 20, 'D': 10});
      expect(c.percents, [40, 30, 20, 10]);
      expect(c.problem, isNull);
    });

    test('set chances over 100%', () {
      final c = resolveWinChances(names, {'A': 60, 'B': 50});
      expect(c.problem, WeightProblem.overTotal);
      expect(c.customTotal, 110);
    });

    test('everyone set but not 100%', () {
      final c = resolveWinChances(names, {'A': 20, 'B': 20, 'C': 20, 'D': 20});
      expect(c.problem, WeightProblem.notTotal);
      expect(c.customTotal, 80);
    });

    test('auto participants left with nothing', () {
      final c = resolveWinChances(names, {'A': 50, 'B': 50});
      expect(c.problem, WeightProblem.noneLeft);
    });
  });

  group('pickWeighted', () {
    test('wins follow the chances (200k draws)', () {
      final random = Random(42);
      const weights = [10.0, 30.0, 30.0, 30.0];
      final wins = List.filled(4, 0);
      const draws = 200000;
      for (var i = 0; i < draws; i++) {
        wins[pickWeighted(weights, [0, 1, 2, 3], random)]++;
      }
      for (var i = 0; i < 4; i++) {
        expect(wins[i] / draws * 100, closeTo(weights[i], 0.6));
      }
    });

    test('winners left out; the rest keep their relative chances', () {
      final random = Random(7);
      const weights = [50.0, 30.0, 20.0];
      final wins = List.filled(3, 0);
      const draws = 100000;
      for (var i = 0; i < draws; i++) {
        wins[pickWeighted(weights, [1, 2], random)]++;
      }
      expect(wins[0], 0);
      expect(wins[1] / draws, closeTo(0.6, 0.01));
      expect(wins[2] / draws, closeTo(0.4, 0.01));
    });

    test('zero weights fall back to a uniform pick', () {
      final random = Random(1);
      final seen = <int>{};
      for (var i = 0; i < 200; i++) {
        seen.add(pickWeighted([0, 0, 0], [0, 1, 2], random));
      }
      expect(seen, {0, 1, 2});
    });
  });

  test('formatPercent drops a trailing .0', () {
    expect(formatPercent(25), '25');
    expect(formatPercent(100 / 3), '33.3');
    expect(formatPercent(12.5), '12.5');
  });

  test('slice sizes follow the weights', () {
    WheelSlice s(double w) => WheelSlice(
      label: 'x',
      weight: w,
      color: Colors.red,
      textColor: Colors.white,
    );
    expect(sliceFractions([s(10), s(30), s(60)]), [0.1, 0.3, 0.6]);
    expect(sliceFractions([s(0), s(0)]), [0.5, 0.5]);
  });

  group('PlayerProvider chances', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('rename keeps the chance; remove drops it', () {
      final p = PlayerProvider()..addPlayers('A, B, C');
      p.setChance('A', 20);
      expect(p.renamePlayer(0, 'Z'), isTrue);
      expect(p.chances, {'Z': 20});
      p.removePlayer(0);
      expect(p.chances, isEmpty);
    });

    test('loading a preset resets everyone to auto', () async {
      final p = PlayerProvider()..addPlayers('A, B');
      await p.savePreset('team');
      p.setChance('A', 70);
      p.loadPreset(0);
      expect(p.chances, isEmpty);
      expect(p.winChances.percents, [50, 50]);
    });

    test('chances survive a restart', () async {
      final p = PlayerProvider()..addPlayers('A, B, C');
      p.setChance('B', 60);
      await Future<void>.delayed(Duration.zero);
      final q = PlayerProvider();
      await q.loadFromPrefs();
      expect(q.chances, {'B': 60});
      expect(q.winChances.percents, [20, 60, 20]);
    });
  });
}
