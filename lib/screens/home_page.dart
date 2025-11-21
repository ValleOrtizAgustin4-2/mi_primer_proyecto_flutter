import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cafeteria Come-Churro App"),
        backgroundColor: Colors.brown,
      ),
      // agregar un drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.brown,
                image: DecorationImage(
                  image: AssetImage(
                    'assets/cafe_header.jpg',
                  ), // Asegúrate de tener esta imagen
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.brown.withOpacity(0.6),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Cafeteria Come-Churro',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Menú Principal',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.brown),
              title: Text('Inicio'),
              trailing: Icon(Icons.arrow_forward_rounded),
              onTap: () {
                Navigator.pushNamed(context, '/inicio');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.blueGrey),
              title: Text('Configuración'),
              trailing: Icon(Icons.arrow_forward_rounded),
              onTap: () {
                Navigator.pushNamed(context, '/configuracion');
              },
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text('Perfil'),
              trailing: Icon(Icons.arrow_forward_rounded),
              onTap: () {
                // Acción para la opción Perfil
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.contacts, color: Colors.orange),
              title: Text('Contactos'),
              trailing: Icon(Icons.arrow_forward_rounded),
              onTap: () {
                Navigator.pushNamed(context, '/contactos');
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.exit_to_app, color: Colors.red),
              title: Text('Salir'),
              onTap: () {
                _mostrarDialogoSalir(context);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: Card(
            elevation: 8,
            margin: const EdgeInsets.all(16.0),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // Logo o imagen de la cafetería
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.brown[100],
                    child: Icon(Icons.coffee, size: 50, color: Colors.brown),
                  ),
                  SizedBox(height: 16.0),

                  const Text(
                    'Cafeteria Come-Churro',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  const Text(
                    'Desayunos, Comidas, Postres y Snacks',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 20.0),

                  // Categorías de productos
                  _buildCategoryCard(
                    "Desayunos",
                    Colors.orange[100]!,
                    Icons.breakfast_dining,
                    "Huevos con Jamón, Jugo de frutas y café",
                    ["• Huevos con jamón", "• Jugo de frutas", "• Café"],
                  ),

                  _buildCategoryCard(
                    "Comidas",
                    Colors.green[100]!,
                    Icons.lunch_dining,
                    "Platillos del día especiales",
                    ["• Menu ejecutivo", "• Especialidades", "• Sopas"],
                  ),

                  _buildCategoryCard(
                    "Snacks",
                    Colors.blue[100]!,
                    Icons.local_cafe,
                    "Bocadillos y café",
                    ["• Sandwiches", "• Pasteles", "• Bebidas"],
                  ),

                  _buildCategoryCard(
                    "Postres",
                    Colors.purple[100]!,
                    Icons.cake,
                    "Dulces delicias",
                    ["• Pasteles", "• Galletas", "• Helados"],
                  ),

                  SizedBox(height: 20.0),

                  // Botones de acción
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, '/inicio');
                        },
                        icon: Icon(Icons.login),
                        label: Text('Iniciar Sesión'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, '/contactos');
                        },
                        icon: Icon(Icons.contact_support),
                        label: Text('Contactar'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    String title,
    Color color,
    IconData icon,
    String subtitle,
    List<String> items,
  ) {
    return Card(
      color: color,
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.brown),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[800],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.brown[600]),
                  ),
                  SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: items
                        .map(
                          (item) => Text(
                            item,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.brown[700],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarDialogoSalir(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Cerrar Sesión'),
          content: Text('¿Estás seguro de que quieres salir de la aplicación?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Aquí iría la lógica para cerrar sesión
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Sesión cerrada correctamente'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: Text('Salir', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
