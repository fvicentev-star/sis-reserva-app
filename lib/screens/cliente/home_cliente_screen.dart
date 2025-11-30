import 'package:flutter/material.dart';
import 'package:pukarasports/screens/cliente/espacios_screen.dart';
import 'package:pukarasports/screens/cliente/mis_qr_screen.dart';
import 'package:pukarasports/screens/cliente/perfil_screen.dart';
import '../../models/usuario.dart';

class HomeClienteScreen extends StatelessWidget {
  final Usuario usuario;

  const HomeClienteScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bienvenido ${usuario.nombre}")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Pantalla del Cliente",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Botón Ver Perfil
            ElevatedButton(
              child: const Text("Ver Perfil"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PerfilScreen(usuario: usuario),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            // Botón Ver Espacios Deportivos
            ElevatedButton(
              child: const Text("Ver espacios deportivos"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EspaciosScreen()),
                );
              },
            ),

            const SizedBox(height: 10),

            // Botón Mi QR
            ElevatedButton(
              child: const Text("Mi QR"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MisQRScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
