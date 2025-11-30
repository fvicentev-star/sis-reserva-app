import 'package:flutter/material.dart';
import 'package:pukarasports/data/espacios_data.dart';
import 'package:pukarasports/screens/admin/espacios/espacio_detalle_screen.dart';

class EspaciosListaScreen extends StatelessWidget {
  const EspaciosListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final espacios = espaciosDeportivos; // Importado desde espacios_data.dart

    return Scaffold(
      appBar: AppBar(
        title: const Text("Espacios Deportivos"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: espacios.length,
        itemBuilder: (context, index) {
          final espacio = espacios[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Image.asset(
                espacio.imagenPath,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
              title: Text(espacio.nombre),
              subtitle: Text(espacio.direccion),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EspacioDetalleScreen(espacio: espacio),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
