import 'package:flutter/material.dart';

class ContactosPage extends StatelessWidget {
  const ContactosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contactos'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Información de Contacto',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Estamos aquí para atenderte. Contáctanos a través de los siguientes medios:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const ListTile(
                      leading: Icon(Icons.location_on, color: Colors.red),
                      title: Text('Dirección'),
                      subtitle: Text('Av. Principal #123, Ciudad Café'),
                    ),
                    const Divider(),
                    const ListTile(
                      leading: Icon(Icons.phone, color: Colors.green),
                      title: Text('Teléfono'),
                      subtitle: Text('+1 234 567 8900'),
                    ),
                    const Divider(),
                    const ListTile(
                      leading: Icon(Icons.email, color: Colors.blue),
                      title: Text('Email'),
                      subtitle: Text('contacto@lacafetogo.com'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(
                        Icons.access_time,
                        color: Colors.orange,
                      ),
                      title: const Text('Horario de Atención'),
                      subtitle: const Text(
                        'Lunes a Viernes: 7:00 AM - 10:00 PM',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.info),
                        onPressed: () {
                          _mostrarHorarioCompleto(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Redes Sociales',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSocialButton(Icons.facebook, 'Facebook', Colors.blue),
                _buildSocialButton(Icons.camera_alt, 'Instagram', Colors.pink),
                _buildSocialButton(Icons.chat, 'WhatsApp', Colors.green),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _mostrarFormularioContacto(context);
                },
                icon: const Icon(Icons.message),
                label: const Text('Enviar Mensaje'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 25,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(label),
      ],
    );
  }

  void _mostrarHorarioCompleto(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Horario de Atención'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Lunes a Viernes: 7:00 AM - 10:00 PM'),
              Text('Sábados: 8:00 AM - 11:00 PM'),
              Text('Domingos: 8:00 AM - 9:00 PM'),
              SizedBox(height: 10),
              Text('Festivos: 9:00 AM - 8:00 PM'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  void _mostrarFormularioContacto(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Envíanos un Mensaje',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Tu Nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Tu Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Mensaje',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Mensaje enviado correctamente'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                child: const Text('Enviar Mensaje'),
              ),
            ],
          ),
        );
      },
    );
  }
}
