import 'package:flutter/material.dart';
import '../../models/usuario.dart';

class PerfilControladorScreen extends StatelessWidget {
  final Usuario usuario;

  const PerfilControladorScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil del Controlador")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                child: Text(
                  usuario.nombre.isNotEmpty ? usuario.nombre[0] : "C",
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              "Nombre: ${usuario.nombre}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),

            Text(
              "Correo: ${usuario.correo}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),

            Text(
              "Rol: Controlador",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}
