import 'package:flutter/material.dart';
import 'package:pukarasports/data/espacios_data.dart';
import 'package:pukarasports/models/cancha.dart';

class CanchasListaScreen extends StatelessWidget {
  const CanchasListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Unificamos todas las canchas de todos los espacios
    final List<Cancha> todasLasCanchas = [];

    for (var espacio in espaciosDeportivos) {
      todasLasCanchas.addAll(espacio.canchas);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todas las Canchas"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: todasLasCanchas.length,
        itemBuilder: (context, index) {
          final cancha = todasLasCanchas[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Image.asset(
                cancha.imagenPath,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
              title: Text(cancha.nombre),
              subtitle: Text("Disciplina: ${cancha.disciplinas}\nPrecio por Hora: Bs ${cancha.precioPorHora}"),
            ),
          );
        },
      ),
    );
  }
}
