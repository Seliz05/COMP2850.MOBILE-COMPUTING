import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:asig03/main.dart';

void main() {
  testWidgets('Scaffold App Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our app starts with the correct title
    expect(find.text('Mi App - Inicio'), findsOneWidget);

    // Verify that AppBar, FAB and Drawer are present
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    // Open drawer and verify options
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('Configuración'), findsOneWidget);
  });
}