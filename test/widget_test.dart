// This is a basic Flutter widget test for BangTyGiaE360 app.
//
// Tests verify that the gold price table app loads correctly
// and displays the expected UI components.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bangtygia/main.dart';

void main() {
  testWidgets('App loads and displays main components', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed
    expect(find.text('BẢNG TỶ GIÁ VÀNG'), findsOneWidget);

    // Verify that connection status is displayed (initially not connected)
    expect(find.text('Chưa kết nối'), findsOneWidget);

    // Verify that the gold price table header is displayed
    expect(find.text('Bảng tỷ giá'), findsOneWidget);
    expect(find.text('Vàng'), findsOneWidget);
    expect(find.text('Mua vào'), findsOneWidget);
    expect(find.text('Bán ra'), findsOneWidget);

    // Verify that function buttons are displayed
    expect(find.text('Chức năng'), findsOneWidget);
    expect(find.text('Kiểm tra'), findsOneWidget);
    expect(find.text('Quét'), findsOneWidget);
    expect(find.text('Lưu'), findsOneWidget);
  });

  testWidgets('Floating action buttons are present', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that floating action buttons exist
    expect(find.byType(FloatingActionButton), findsWidgets);
  });

  testWidgets('Page navigation works', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find the settings/config floating action button and tap it
    final configButton = find.byIcon(Icons.settings);
    if (await tester.any(configButton)) {
      await tester.tap(configButton);
      await tester.pump();

      // Verify that config page is displayed
      expect(find.text('CÀI ĐẶT'), findsOneWidget);
    }
  });
}
