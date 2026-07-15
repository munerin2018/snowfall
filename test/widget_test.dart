// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:snowfall/main.dart';

void main() {
  testWidgets('タイトルと停止ボタンが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const SnowApp());
    await tester.pump();

    expect(find.text('雪'), findsOneWidget);
    expect(find.text('停止'), findsOneWidget); // 初期は再生中

    // タイマーが残らないように最後に空フレームを流す
    await tester.pumpWidget(const SizedBox());
  });
}
