import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text y RichText - COMP2850',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: TextStylingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TextStylingScreen extends StatelessWidget {
  // Colores fijos para evitar problemas con Color?
  final Color red50 = const Color(0xFFFFEBEE);
  final Color green50 = const Color(0xFFE8F5E8);
  final Color blue50 = const Color(0xFFE3F2FD);
  final Color purple50 = const Color(0xFFF3E5F5);
  final Color orange50 = const Color(0xFFFFF3E0);
  final Color teal50 = const Color(0xFFE0F2F1);
  final Color yellow200 = const Color(0xFFFFEB3B);
  final Color grey100 = const Color(0xFFF5F5F5);
  final Color grey300 = const Color(0xFFE0E0E0);
  final Color grey400 = const Color(0xFFBDBDBD);
  final Color grey700 = const Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Actividad: Text y RichText'),
        backgroundColor: Colors.blueAccent,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título de la sección
            Text(
              '1. Tres Líneas de Texto Estilizado',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Cada línea tiene tamaño, color y alineación diferentes:',
              style: TextStyle(
                fontSize: 16,
                color: grey700,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 30),

            // PRIMERA LÍNEA - Tamaño grande, color rojo, centrado
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: red50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red, width: 1),
              ),
              child: Text(
                'Texto Grande Centrado en Rojo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.red[700],
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            SizedBox(height: 25),

            // SEGUNDA LÍNEA - Tamaño mediano, color verde, alineado a la derecha
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: green50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green, width: 1),
              ),
              child: Text(
                'Texto Mediano Alineado a la Derecha en Verde',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.green[700],
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            SizedBox(height: 25),

            // TERCERA LÍNEA - Tamaño pequeño, color azul, alineado a la izquierda
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: blue50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue, width: 1),
              ),
              child: Text(
                'Texto Pequeño Alineado a la Izquierda en Azul',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue[700],
                  fontWeight: FontWeight.normal,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.blue[700],
                  decorationThickness: 2,
                ),
              ),
            ),
            SizedBox(height: 40),

            // Separador
            Divider(thickness: 2, color: grey400),
            SizedBox(height: 30),

            // Título de la sección RichText
            Text(
              '2. Ejemplo de RichText',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.purple[800],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Combinando diferentes estilos en una sola línea:',
              style: TextStyle(
                fontSize: 16,
                color: grey700,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 20),

            // EJEMPLO 1: RichText Básico
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: purple50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.purple, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ejemplo 1: Texto Combinado',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[800],
                    ),
                  ),
                  SizedBox(height: 15),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                      children: <TextSpan>[
                        TextSpan(text: 'Este es un texto '),
                        TextSpan(
                          text: 'en negrita',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red[700],
                          ),
                        ),
                        TextSpan(text: ', este está en '),
                        TextSpan(
                          text: 'cursiva',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.green[700],
                          ),
                        ),
                        TextSpan(text: ' y este está '),
                        TextSpan(
                          text: 'subrayado',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.blue[700],
                            decorationThickness: 2,
                            color: Colors.blue[700],
                          ),
                        ),
                        TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),

            // EJEMPLO 2: RichText Avanzado
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: orange50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ejemplo 2: Texto con Múltiples Estilos',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[800],
                    ),
                  ),
                  SizedBox(height: 15),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                      children: <TextSpan>[
                        TextSpan(text: 'En Flutter podemos crear '),
                        TextSpan(
                          text: 'textos ricos',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.deepPurple,
                            backgroundColor: yellow200,
                          ),
                        ),
                        TextSpan(text: ' que combinan '),
                        TextSpan(
                          text: 'diferentes',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.teal[700],
                          ),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(
                          text: 'estilos',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: Colors.pink[700],
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.wavy,
                          ),
                        ),
                        TextSpan(text: ' en '),
                        TextSpan(
                          text: 'una sola',
                          style: TextStyle(
                            color: Colors.red[700],
                            fontWeight: FontWeight.w900,
                            fontSize: 17,
                          ),
                        ),
                        TextSpan(text: ' línea de texto. '),
                        TextSpan(
                          text: '¡Es muy poderoso!',
                          style: TextStyle(
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            decoration: TextDecoration.overline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),

            // EJEMPLO 3: RichText con Iconos Simulados
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: teal50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ejemplo 3: Texto con Énfasis Especial',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal[800],
                    ),
                  ),
                  SizedBox(height: 15),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                      children: <TextSpan>[
                        TextSpan(text: 'Conceptos importantes: '),
                        TextSpan(
                          text: 'Widget',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ', '),
                        TextSpan(
                          text: 'State',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green[800],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        TextSpan(text: ', '),
                        TextSpan(
                          text: 'BuildContext',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red[800],
                            backgroundColor: yellow200,
                          ),
                        ),
                        TextSpan(text: ' y '),
                        TextSpan(
                          text: 'setState',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.purple[800],
                            decoration: TextDecoration.underline,
                            decorationStyle: TextDecorationStyle.double,
                          ),
                        ),
                        TextSpan(text: ' son fundamentales en Flutter.'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Información adicional
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: grey100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: grey300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📝 Características Implementadas:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '• 3 líneas de texto con diferentes tamaños, colores y alineaciones\n'
                        '• RichText combinando negrita, cursiva y subrayado\n'
                        '• Múltiples ejemplos de estilos de texto\n'
                        '• Diseño responsive con SingleChildScrollView\n'
                        '• Contenedores decorados para mejor visualización',
                    style: TextStyle(
                      height: 1.6,
                      color: grey700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}