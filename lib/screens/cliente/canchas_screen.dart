import 'package:flutter/material.dart';
import 'package:pukarasports/models/cancha.dart';
import 'package:pukarasports/screens/cliente/reserva_screen.dart';

class CanchasScreen extends StatelessWidget {
  final List<Cancha> canchas;
  final String nombreEspacio;

  const CanchasScreen({
    super.key,
    required this.canchas,
    required this.nombreEspacio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Canchas - $nombreEspacio"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: canchas.length,
        itemBuilder: (context, index) {
          final cancha = canchas[index];

          return Card(
  margin: const EdgeInsets.only(bottom: 16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Imagen de la cancha
      Image.asset(
        cancha.imagenPath,
        width: double.infinity,
        height: 180,
        fit: BoxFit.cover,
      ),

      Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              cancha.nombre,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text("Capacidad: ${cancha.capacidadJugadores}"),
            Text("Precio por hora: Bs ${cancha.precioPorHora}"),
            Text("Disciplinas: ${cancha.disciplinas.join(', ')}"),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReservaScreen(cancha: cancha),
                  ),
                );
              },
              child: const Text("Reservar cancha"),
            )

          ],
        ),
      ),
    ],
  ),
);

        },
      ),
    );
  }
}
