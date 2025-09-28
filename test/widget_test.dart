// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smarthub_app/main.dart';

void main() {
  testWidgets('SmartHub app starts correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartHubApp());

    // Verify that the app title is present.
    expect(find.text('Intranet AutoAtendimento'), findsOneWidget);

    // Verify that stats cards are present.
    expect(find.text('Negócios'), findsOneWidget);
    expect(find.text('Canais'), findsOneWidget);
    expect(find.text('Canais Ativos'), findsOneWidget);
    expect(find.text('Status GPT'), findsOneWidget);
  });
}
