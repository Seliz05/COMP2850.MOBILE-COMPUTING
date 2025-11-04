import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Mi Aplicación en Flutter'),
        ),
        body: Center(
          child: MyColumn(),
        ),
      ),
    );
  }
}

class MyColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          'Mi nombre es Krystal S. Pérez Rosado',
          style: TextStyle(
            fontSize: 24.0,
            color: Colors.blue,
          ),
        ),
        SizedBox(height: 20),
        Text(
          'COMP2850 Computación Móvil',
          style: TextStyle(
            fontSize: 20.0,
            color: Colors.green,
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Hola desde Flutter',
          style: TextStyle(
            fontSize: 18.0,
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}