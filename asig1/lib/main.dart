import 'package:flutter/material.dart';

// 1. Clase Producto
class Producto {
  String nombre;
  double precio;

  Producto(this.nombre, this.precio);

  void mostrarDetalles() {
    print('Producto: $nombre');
    print('Precio: \$$precio');
  }
}

// 2. Función para multiplicar
int multiplicar(int a, int b) {
  return a * b;
}

void ejecutarEjemplosDart() {
  print('=== CLASE PRODUCTO ===');

  Producto producto1 = Producto('Laptop', 1200.99);
  Producto producto2 = Producto('Mouse', 25.50);

  producto1.mostrarDetalles();
  producto2.mostrarDetalles();

  print('=== FUNCIÓN MULTIPLICAR ===');
  print('5 × 8 = ${multiplicar(5, 8)}');
  print('12 × 3 = ${multiplicar(12, 3)}');

  print('=== NÚMEROS PARES ===');
  List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  for (int numero in numeros) {
    if (numero % 2 == 0) {
      print('Número par: $numero');
    }
  }
  print('============================');
}

void main() {
  // Ejecutar tus ejemplos Dart en consola
  ejecutarEjemplosDart();

  // Lanzar la app Flutter normal
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Práctica Dart',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Práctica Dart - Flutter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _ejecutarCodigoDart() {
    ejecutarEjemplosDart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              '¡Práctica Dart Completada!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Revisa la consola para ver los resultados:',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              '• Clase Producto\n• Función Multiplicar\n• Números Pares',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Text(
                    'Ejemplos ejecutados:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('Producto: Laptop - \$1200.99'),
                  Text('Producto: Mouse - \$25.50'),
                  Text('Multiplicación: 5 × 8 = ${multiplicar(5, 8)}'),
                  Text('Multiplicación: 12 × 3 = ${multiplicar(12, 3)}'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Contador de clics:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _ejecutarCodigoDart,
              child: const Text('Ejecutar Código Dart Otra Vez'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}