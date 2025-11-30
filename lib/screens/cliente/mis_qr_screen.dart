import 'package:flutter/material.dart';
import '../../data/qr_storage.dart';

class MisQRScreen extends StatelessWidget {
  const MisQRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lista = QRStorage.misQR;

    return Scaffold(
      appBar: AppBar(title: const Text("Mis QRs")),
      body: lista.isEmpty
          ? const Center(child: Text("No tienes QRs guardados"))
          : ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final item = lista[index];

                return Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // QR grande
                        Image.asset(
                          item["qrPath"],
                          width: 250, // ancho del QR
                          height: 250, // alto del QR
                        ),
                        const SizedBox(height: 16),

                        // Datos adicionales de la reserva
                        Text(
                          "Cancha: ${item["cancha"]}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Fecha: ${item["fecha"]}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        Text(
                          "Hora: ${item["hora"]}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 10),

                        // Lista de invitados
                        if ((item["invitados"] as List).isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Invitados:",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              ...item["invitados"].map<Widget>((inv) => Text(inv)).toList(),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}