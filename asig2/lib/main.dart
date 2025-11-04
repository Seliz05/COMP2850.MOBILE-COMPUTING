import 'package:flutter/material.dart';

// Función para obtener la fecha y hora actual (para final)
DateTime obtenerFechaHoraActual() {
  return DateTime.now();
}

// Constante matemática pi
const double pi = 3.1416;

// Función para calcular área del círculo
double calcularAreaCirculo(double radio) {
  return pi * radio * radio;
}

void ejecutarEjemplosVarFinalConst() {
  print('=== ACTIVIDAD: var, final y const ===');

  // 1. Variable con var - puede cambiar su valor PERO NO SU TIPO
  print('\n1. VARIABLE CON var:');
  var variableFlexible = 'Valor inicial';
  print('Valor inicial: $variableFlexible');

  variableFlexible = 'Valor modificado'; // Cambiamos el valor (mismo tipo)
  print('Valor modificado: $variableFlexible');

  variableFlexible = 'Tercer valor'; // Cambiamos nuevamente (mismo tipo)
  print('Tercer valor: $variableFlexible');

  // Para cambiar tipos, usamos dynamic
  print('\n1b. VARIABLE CON dynamic (puede cambiar tipo):');
  dynamic variableDinamica = 'Soy un String';
  print('Dynamic inicial: $variableDinamica');
  variableDinamica = 100; // Cambiamos a int
  print('Dynamic cambiado a número: $variableDinamica');
  variableDinamica = 99.99; // Cambiamos a double
  print('Dynamic cambiado a decimal: $variableDinamica');

  // 2. Variable final - se inicializa una vez y no puede cambiar
  print('\n2. VARIABLE CON final:');
  final fechaActual = obtenerFechaHoraActual();
  print('Fecha y hora actual: $fechaActual');

  // Esto generaría error (descomenta para probar):
  // fechaActual = DateTime.now(); // Error: Final variable can only be set once

  final nombre = 'John Doe';
  print('Nombre (final): $nombre');

  // 3. Constante const - valor conocido en tiempo de compilación
  print('\n3. CONSTANTE CON const:');
  print('Valor de pi: $pi');

  // Cálculo del área de un círculo usando la constante pi
  double radio = 5.0;
  double area = calcularAreaCirculo(radio);
  print('Radio del círculo: $radio');
  print('Área del círculo: pi × radio² = $pi × ${radio * radio} = $area');

  // Más ejemplos con const
  const int diasSemana = 7;
  const String lenguaje = 'Dart';
  const List<String> coloresPrimarios = ['Rojo', 'Azul', 'Amarillo'];

  print('\nMás constantes:');
  print('Días de la semana: $diasSemana');
  print('Lenguaje: $lenguaje');
  print('Colores primarios: $coloresPrimarios');

  // Diferencias entre final y const
  print('\n4. DIFERENCIAS ENTRE final Y const:');

  // final puede asignarse con valores en tiempo de ejecución
  final horaActual = DateTime.now().hour;
  print('Hora actual (final): $horaActual');

  // const debe tener valores conocidos en tiempo de compilación
  const segundosPorMinuto = 60;
  print('Segundos por minuto (const): $segundosPorMinuto');

  // Ejemplos adicionales para mostrar usos prácticos
  print('\n5. EJEMPLOS PRÁCTICOS:');

  // var para contadores o valores que cambian
  var contador = 0;
  contador = 1;
  contador = 2;
  print('Contador (var): $contador');

  // final para configuraciones que se calculan una vez
  final usuarioId = 'user_${DateTime.now().millisecondsSinceEpoch}';
  print('ID de usuario (final): $usuarioId');

  // const para valores fijos que nunca cambian
  const maxIntentos = 3;
  const tiempoExpiracion = 3600; // segundos
  print('Máximo intentos (const): $maxIntentos');
  print('Tiempo expiración (const): $tiempoExpiracion segundos');

  print('============================');
}

void main() {
  // Ejecutar ejemplos de var, final y const
  ejecutarEjemplosVarFinalConst();

  // Lanzar la app Flutter
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Práctica var, final, const',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Práctica: var, final, const'),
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
  // Ejemplo de final en clase
  final String fechaCreacion = '${DateTime.now()}';

  // Ejemplo de const en clase (debe ser static)
  static const String versionApp = '1.0.0';

  // Ejemplo de var en clase (puede cambiar)
  var contadorClics = 0;

  void _ejecutarEjemplos() {
    ejecutarEjemplosVarFinalConst();
  }

  void _incrementarContador() {
    setState(() {
      contadorClics++; // var puede cambiar
    });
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
              'Práctica: var, final y const',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Text(
                    'Conceptos practicados:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text('• var: Mismo tipo, puede cambiar valor'),
                  Text('• dynamic: Puede cambiar tipo y valor'),
                  Text('• final: Asignación única (runtime)'),
                  Text('• const: Constante (compile-time)'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Text(
                    'Ejemplos en esta app:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text('Versión app (const): $versionApp'),
                  Text('Fecha creación (final): $fechaCreacion'),
                  Text('Contador clics (var): $contadorClics'),
                  const SizedBox(height: 10),
                  Text(
                    'Área círculo radio 5: ${calcularAreaCirculo(5.0)}',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _ejecutarEjemplos,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Ejecutar Ejemplos en Consola'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _incrementarContador,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text('Incrementar Contador (var)'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Abre la consola para ver los resultados detallados',
              textAlign: TextAlign.center,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}