import 'package:flutter/material.dart';

class QRGeneradoScreen extends StatelessWidget {
  final Map<String, dynamic> reserva;

  const QRGeneradoScreen({super.key, required this.reserva});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("QR de reserva")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "¡Reserva confirmada!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // QR
            Center(
              child: Image.asset(
                reserva["qrPath"],
                width: 250,
                height: 250,
              ),
            ),

            const SizedBox(height: 20),

            // Datos de la reserva
            Text("Cancha: ${reserva["cancha"]}", style: const TextStyle(fontSize: 18)),
            Text("Fecha: ${reserva["fecha"]}", style: const TextStyle(fontSize: 18)),
            Text("Hora: ${reserva["hora"]}", style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 20),

            // Invitados
            const Text("Invitados:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if ((reserva["invitados"] as List).isEmpty)
              const Text("No hay invitados", style: TextStyle(fontSize: 16)),
            if ((reserva["invitados"] as List).isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: (reserva["invitados"] as List<String>).map((inv) {
                  return Chip(
                    label: Text(inv),
                    backgroundColor: Colors.blue[100],
                  );
                }).toList(),
              ),

            const Spacer(),

            // Botón volver al inicio
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Volver al inicio"),
            )
          ],
        ),
      ),
    );
  }
}