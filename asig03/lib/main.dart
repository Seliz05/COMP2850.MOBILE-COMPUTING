import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scaffold Activity - COMP2850',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _currentScreen = 'Inicio';

  // Contenido para diferentes pantallas
  final List<Widget> _screens = [
    ScreenContent(
      title: 'Pantalla de Inicio',
      content: 'Bienvenido a la aplicación Flutter.\n\n'
          'Esta es la pantalla principal donde puedes ver el contenido '
          'principal de la aplicación.',
      color: Colors.blue[50]!,
    ),
    ScreenContent(
      title: 'Perfil de Usuario',
      content: 'Aquí puedes gestionar tu perfil de usuario.\n\n'
          'Configura tus preferencias, actualiza tu información personal '
          'y revisa tu actividad reciente.',
      color: Colors.green[50]!,
    ),
    ScreenContent(
      title: 'Configuración',
      content: 'Configura los ajustes de la aplicación.\n\n'
          'Personaliza notificaciones, temas, privacidad y otras '
          'configuraciones importantes.',
      color: Colors.orange[50]!,
    ),
  ];

  final List<String> _screenTitles = ['Inicio', 'Perfil', 'Configuración'];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _currentScreen = _screenTitles[index];
    });
    // Cerrar el drawer después de seleccionar una opción
    Navigator.pop(context);
  }

  void _showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('¡Acción realizada! - $_currentScreen'),
        duration: Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Deshacer',
          textColor: Colors.white,
          onPressed: () {
            // Acción de deshacer
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. APP BAR PERSONALIZADA
      appBar: AppBar(
        title: Text('Mi App - $_currentScreen'),
        backgroundColor: Colors.deepPurple, // Color personalizado
        elevation: 4,
        shadowColor: Colors.deepPurple.withOpacity(0.5),
        actions: [
          // Menú de acciones en AppBar
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              _showSnackBar(context);
              // En una app real aquí iría la funcionalidad de búsqueda
            },
            tooltip: 'Buscar',
          ),
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              _showSnackBar(context);
              // En una app real aquí irían las notificaciones
            },
            tooltip: 'Notificaciones',
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert),
            onSelected: (value) {
              _showSnackBar(context);
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'compartir',
                child: Row(
                  children: [
                    Icon(Icons.share, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Text('Compartir'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'favoritos',
                child: Row(
                  children: [
                    Icon(Icons.favorite, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Favoritos'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'configuracion',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Configuración'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      // 2. DRAWER CON OPCIONES DE NAVEGACIÓN
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header del Drawer
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.deepPurple, Colors.purple],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 30,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Usuario App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'usuario@app.com',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Opciones del Drawer
            _buildDrawerItem(
              icon: Icons.home,
              title: 'Inicio',
              index: 0,
            ),
            _buildDrawerItem(
              icon: Icons.person,
              title: 'Perfil',
              index: 1,
            ),
            _buildDrawerItem(
              icon: Icons.settings,
              title: 'Configuración',
              index: 2,
            ),

            Divider(),

            // Opciones adicionales
            ListTile(
              leading: Icon(Icons.help, color: Colors.blue),
              title: Text('Ayuda y Soporte'),
              onTap: () {
                _showSnackBar(context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.info, color: Colors.green),
              title: Text('Acerca de'),
              onTap: () {
                _showSnackBar(context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app, color: Colors.red),
              title: Text('Cerrar Sesión'),
              onTap: () {
                _showSnackBar(context);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // 3. CUERPO PRINCIPAL
      body: _screens[_selectedIndex],

      // 4. FLOATING ACTION BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showSnackBar(context),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
        tooltip: 'Agregar nuevo elemento',
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // 5. BOTTOM NAVIGATION BAR (OPCIONAL - PARA MEJOR UX)
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configuración',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: _selectedIndex == index ? Colors.deepPurple : Colors.grey[700],
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: _selectedIndex == index ? FontWeight.bold : FontWeight.normal,
          color: _selectedIndex == index ? Colors.deepPurple : Colors.black87,
        ),
      ),
      selected: _selectedIndex == index,
      selectedTileColor: Colors.deepPurple.withOpacity(0.1),
      onTap: () => _onItemTapped(index),
    );
  }
}

// Widget para el contenido de las pantallas
class ScreenContent extends StatelessWidget {
  final String title;
  final String content;
  final Color color;

  const ScreenContent({
    Key? key,
    required this.title,
    required this.content,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 20),
          Text(
            content,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 30),
          // Ejemplos de elementos interactivos
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Botón primario presionado'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Text('Botón Primario'),
              ),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Botón secundario presionado'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Text('Botón Secundario'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}