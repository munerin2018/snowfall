// =============================================================
// models.dart
// 雪のデータ定義。
//   ・落下・揺れの計算は logic.dart
//   ・画面・描画は snow_screen.dart / snow_painter.dart
// 座標はワールド座標（World.width × World.height）で扱います。
// =============================================================

class World {
  static const double width = 360;
  static const double height = 540;
}

// 雪の粒。
//   x,y    … 位置
//   radius … 大きさ
//   speed  … 落ちる速さ
//   sway   … 横揺れの大きさ
//   phase  … 横揺れの位相（粒ごとにずらして自然に）
class Flake {
  double x;
  double y;
  final double radius;
  final double speed;
  final double sway;
  final double phase;

  Flake({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.sway,
    required this.phase,
  });
}
