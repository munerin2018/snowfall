// =============================================================
// snow_painter.dart
// 雪の描画担当（CustomPainter）。
//   ・夜空の背景
//   ・雪の粒（白い丸。大きさで透明度を少し変える）
// ワールド座標を画面サイズへ拡大して描きます。
// =============================================================

import 'package:flutter/material.dart';

import 'models.dart';

class SnowPainter extends CustomPainter {
  final List<Flake> flakes;

  SnowPainter({required this.flakes});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / World.width;

    // 夜空のグラデーション
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A2238), Color(0xFF3A4A6B)],
        ).createShader(rect),
    );

    // 雪
    for (final f in flakes) {
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: 0.6 + f.radius / 10);
      canvas.drawCircle(Offset(f.x * scale, f.y * scale), f.radius * scale, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SnowPainter oldDelegate) => true;
}
