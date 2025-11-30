import 'package:flutter/material.dart';
import '../../models/usuario.dart';
//import 'controlador_screen.dart';
import 'perfil_controlador_screen.dart';

class HomeControladorScreen extends StatelessWidget {
  final Usuario usuario;

  const HomeControladorScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Controlador: ${usuario.nombre}")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Pantalla del Controlador",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
/*
            // Botón Escanear QR
            ElevatedButton(
              child: const Text("Escanear QR"),
              onPressed: () {
                // Navega al ControladorScreen y le pasa el usuario y maxQR
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ControladorScreen(
                      usuario: usuario,
                      maxQR: 10, // Ajusta el máximo que quieras
                    ),
                  ),
                );
              },
            ),
*/
            const SizedBox(height: 10),

            // Botón Ver Perfil
            ElevatedButton(
              child: const Text("Ver Perfil"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PerfilControladorScreen(usuario: usuario),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
