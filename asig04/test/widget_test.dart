import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:asig04/main.dart';

void main() {
  testWidgets('Widget Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our app starts correctly
    expect(find.text('Actividad: Text y RichText'), findsOneWidget);
  });
}