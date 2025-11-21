import 'package:flutter/material.dart';
import 'package:mi_primer_proyecto_flutter/screens/registro_usuario.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Iniciar Sesión',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),
            Text(
              'Utiliza tu correo y contraseña para continuar',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegistroUsuario(),
                  ),
                );
              },
              child: Text(
                '¿No tienes una cuenta? Regístrate',
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
