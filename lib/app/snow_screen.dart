// =============================================================
// snow_screen.dart
// 雪 本体（画面・ループ・パラメータUI）。
//   ・再生/停止、雪の量の調整
//   ・粒を毎フレーム落として揺らす
// 計算は logic.dart、描画は snow_painter.dart に分けています。
// =============================================================

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';
import 'snow_painter.dart';

class SnowScreen extends StatefulWidget {
  const SnowScreen({super.key});

  @override
  State<SnowScreen> createState() => _SnowScreenState();
}

class _SnowScreenState extends State<SnowScreen> {
  final Random _random = Random();
  List<Flake> _flakes = [];
  int _count = 120; // 雪の量
  bool _running = true;
  double _t = 0;

  Timer? _timer;
  static const double _dt = 0.016;

  @override
  void initState() {
    super.initState();
    _rebuild();
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // 量を変えたときに粒を作り直す
  void _rebuild() {
    _flakes = List.generate(_count, (_) => makeFlake(_random));
    setState(() {});
  }

  void _tick() {
    if (!_running) return;
    _t += _dt;
    for (final f in _flakes) {
      advanceFlake(f, _dt, _t, _random);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2238),
      appBar: AppBar(
        title: const Text('雪'),
        backgroundColor: const Color(0xFF1A2238),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: World.width / World.height,
                  child: CustomPaint(
                    painter: SnowPainter(flakes: _flakes),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
            _buildControls(),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          ElevatedButton.icon(
            onPressed: () => setState(() => _running = !_running),
            icon: Icon(_running ? Icons.pause : Icons.play_arrow),
            label: Text(_running ? '停止' : '再生'),
          ),
          const SizedBox(width: 12),
          const Text('量', style: TextStyle(color: Colors.white)),
          Expanded(
            child: Slider(
              value: _count.toDouble(),
              min: 10,
              max: 300,
              divisions: 29,
              label: '$_count',
              onChanged: (v) {
                _count = v.round();
                _rebuild();
              },
            ),
          ),
          Text('$_count', style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
