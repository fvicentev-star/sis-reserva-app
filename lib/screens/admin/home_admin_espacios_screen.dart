import 'package:flutter/material.dart';
import 'package:pukarasports/models/usuario.dart';
import 'package:pukarasports/screens/admin/espacios/espacios_lista_screen.dart';
import 'package:pukarasports/screens/admin/canchas/canchas_lista_screen.dart';

class HomeAdminScreen extends StatelessWidget {
  final Usuario usuario;

  const HomeAdminScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Administrador de Espacios Deportivos"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bienvenido, ${usuario.nombre}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Opciones disponibles:",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),

            // 📌 Botón 1 -> Ver espacios deportivos
            ListTile(
              leading: const Icon(Icons.location_city),
              title: const Text("Ver espacios deportivos"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EspaciosListaScreen(),
                  ),
                );
              },
            ),

            // 📌 Botón 2 -> Ver todas las canchas
            ListTile(
              leading: const Icon(Icons.sports_soccer),
              title: const Text("Ver todas las canchas"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CanchasListaScreen(),
                  ),
                );
              },
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                child: const Text("Cerrar sesión"),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/', (route) => false);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
