// =============================================================
// logic.dart
// 雪の計算部分（純粋なロジック）。
//   ・1粒を1フレーム分落とす（下へ＋横揺れ）
//   ・下まで落ちたら上へ戻す
// 横揺れは sin を使い、時間 t と粒ごとの位相 phase でゆらす。
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'dart:math';

import 'models.dart';

// 1粒を dt 秒ぶん進める（flake を直接書き換える）。
//   t … 全体の経過時間（横揺れの計算に使う）
// 下端を越えたら上端へ戻し、x を再抽選用に random で散らす。
void advanceFlake(Flake flake, double dt, double t, Random random) {
  // 落下
  flake.y += flake.speed * dt;
  // 横揺れ（中心位置からの揺れを加える）
  flake.x += sin(t * 2 + flake.phase) * flake.sway * dt;

  // 下まで落ちたら上に戻す
  if (flake.y > World.height + flake.radius) {
    flake.y = -flake.radius;
    flake.x = random.nextDouble() * World.width;
  }
  // 左右にはみ出したら反対側へ
  if (flake.x < -flake.radius) flake.x = World.width + flake.radius;
  if (flake.x > World.width + flake.radius) flake.x = -flake.radius;
}

// 雪の粒を1つランダムに作る。
Flake makeFlake(Random random) {
  return Flake(
    x: random.nextDouble() * World.width,
    y: random.nextDouble() * World.height,
    radius: 1.5 + random.nextDouble() * 3.5,
    speed: 30 + random.nextDouble() * 60,
    sway: 10 + random.nextDouble() * 30,
    phase: random.nextDouble() * 6.28,
  );
}
