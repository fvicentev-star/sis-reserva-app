import 'package:flutter/material.dart';
import 'package:pukarasports/models/espacio.dart';

class EspacioDetalleScreen extends StatelessWidget {
  final EspacioDeportivo espacio;

  const EspacioDetalleScreen({super.key, required this.espacio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(espacio.nombre),
      ),
      body: Column(
        children: [
          Image.asset(
            espacio.imagenPath,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 10),

          Text(
            espacio.descripcion,
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          const Text(
            "Canchas disponibles:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: espacio.canchas.length,
              itemBuilder: (context, index) {
                final cancha = espacio.canchas[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: Image.asset(
                      cancha.imagenPath,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                    title: Text(cancha.nombre),
                    subtitle: Text("Disciplina: ${cancha.disciplinas}\nPrecio: Bs ${cancha.precioPorHora}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
