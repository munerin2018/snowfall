// ロジック（logic.dart）の自動テストです。

import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:snowfall/app/logic.dart';
import 'package:snowfall/app/models.dart';

void main() {
  group('落下', () {
    test('yがspeed×dtだけ増える', () {
      final f = Flake(x: 100, y: 0, radius: 2, speed: 100, sway: 0, phase: 0);
      advanceFlake(f, 0.5, 0, Random(1));
      expect(f.y, closeTo(50, 1e-6));
    });

    test('下まで落ちたら上に戻る', () {
      final f = Flake(
          x: 100, y: World.height + 100, radius: 2, speed: 0, sway: 0, phase: 0);
      advanceFlake(f, 0.016, 0, Random(1));
      expect(f.y < 0, isTrue); // 上端より上へ
    });
  });

  group('生成', () {
    test('粒は画面内に作られる', () {
      final r = Random(1);
      for (int i = 0; i < 20; i++) {
        final f = makeFlake(r);
        expect(f.x >= 0 && f.x <= World.width, isTrue);
        expect(f.y >= 0 && f.y <= World.height, isTrue);
        expect(f.speed > 0, isTrue);
      }
    });
  });
}
