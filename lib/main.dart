// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、雪の画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/snow_screen.dart';

void main() {
  runApp(const SnowApp());
}

class SnowApp extends StatelessWidget {
  const SnowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '雪',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueGrey,
          brightness: Brightness.dark,
        ),
      ),
      home: const SnowScreen(),
    );
  }
}
