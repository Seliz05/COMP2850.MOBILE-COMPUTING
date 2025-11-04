import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:asig05/main.dart';

void main() {
  testWidgets('Text Styles App Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our app starts with the correct title
    expect(find.text('Estilos de Texto Personalizados'), findsOneWidget);

    // Verify that the three main text containers are present
    expect(find.text('Texto 1: Negrita y Tamaño 28'), findsOneWidget);
    expect(find.text('Texto 2: Cursiva y Tamaño 20'), findsOneWidget);
    expect(find.text('Texto 3: Fuente Personalizada y Rojo Oscuro'), findsOneWidget);

    // Verify the main title is present
    expect(find.text('Actividad: Estilos de Texto en Flutter'), findsOneWidget);
  });
}