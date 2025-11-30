import 'package:flutter/material.dart';
import '../../models/usuario.dart';

class PerfilScreen extends StatelessWidget {
  final Usuario usuario;

  const PerfilScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil del Usuario")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen de perfil (puedes reemplazar con foto del usuario si la tienes)
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/user_default.png'), // Imagen por defecto
              ),
            ),
            const SizedBox(height: 20),

            // Nombre
            Text(
              "Nombre: ${usuario.nombre}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Correo
            Text(
              "Correo: ${usuario.correo}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),

            // Botón para editar perfil (opcional)
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Aquí puedes poner la lógica para editar perfil
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Función de editar perfil aún no implementada")),
                  );
                },
                child: const Text("Editar perfil"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
