import 'package:flutter/material.dart';
import 'package:pukarasports/data/qr_storage.dart';
import 'package:pukarasports/screens/cliente/qr_generado_screen.dart';
import '../../models/cancha.dart';

class ReservaScreen extends StatefulWidget {
  final Cancha cancha;

  const ReservaScreen({super.key, required this.cancha});

  @override
  State<ReservaScreen> createState() => _ReservaScreenState();
}

class _ReservaScreenState extends State<ReservaScreen> {

  // Lista de usuarios simulados (estos luego vendrán de la API)
  List<String> todosLosUsuarios = [
    "diego@gmail.com",
    "dorian@gmail.com",
    "doris@gmail.com",
    "didi@gmail.com",
    "daniel@gmail.com",
    "carla@gmail.com",
    "juan@gmail.com",
    "marcos@gmail.com"
  ];

  List<String> resultados = [];
  List<String> invitadosSeleccionados = [];

  String busqueda = "";

  // FECHAS Y HORARIOS
  List<String> fechasDisponibles = [
    "20/11/2025",
    "21/11/2025",
    "22/11/2025"
  ];

  List<String> horasDisponibles = [
    "07:00 - 08:00",
    "08:00 - 09:00",
    "09:00 - 10:00",
    "17:00 - 18:00",
    "18:00 - 19:00",
  ];

  String? fechaSeleccionada;
  String? horaSeleccionada;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reservar ${widget.cancha.nombre}"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Imagen
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.cancha.imagenPath,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              widget.cancha.nombre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text("Precio por hora: Bs ${widget.cancha.precioPorHora}"),
            Text("Capacidad: ${widget.cancha.capacidadJugadores} jugadores"),

            const SizedBox(height: 24),

            // FECHAS DISPONIBLES
            const Text("Fechas disponibles:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Wrap(
              spacing: 10,
              children: fechasDisponibles.map((f) {
                final seleccionado = fechaSeleccionada == f;
                return ChoiceChip(
                  label: Text(f),
                  selected: seleccionado,
                  onSelected: (_) {
                    setState(() => fechaSeleccionada = f);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // HORARIOS DISPONIBLES
            const Text("Horarios disponibles:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Wrap(
              spacing: 10,
              children: horasDisponibles.map((h) {
                final seleccionado = horaSeleccionada == h;
                return ChoiceChip(
                  label: Text(h),
                  selected: seleccionado,
                  onSelected: (_) {
                    setState(() => horaSeleccionada = h);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // AUTOCOMPLETADO DE USUARIOS
            const Text("Invitar usuarios:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            TextField(
              decoration: const InputDecoration(
                labelText: "Escribe el correo de tu amigo",
              ),
              onChanged: (texto) {
                setState(() {
                  busqueda = texto.toLowerCase();

                  resultados = todosLosUsuarios
                      .where((user) =>
                          user.toLowerCase().startsWith(busqueda) &&
                          !invitadosSeleccionados.contains(user))
                      .toList();
                });
              },
            ),

            const SizedBox(height: 10),

            // LISTA DE RESULTADOS
            if (busqueda.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  children: resultados.map((user) {
                    return ListTile(
                      title: Text(user),
                      onTap: () {
                        setState(() {
                          invitadosSeleccionados.add(user);
                          busqueda = "";
                          resultados.clear();
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

            const SizedBox(height: 20),

            // INVITADOS SELECCIONADOS
            if (invitadosSeleccionados.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Invitados:",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 10,
                    children: invitadosSeleccionados.map((user) {
                      return Chip(
                        label: Text(user),
                        deleteIcon: const Icon(Icons.close),
                        onDeleted: () {
                          setState(() {
                            invitadosSeleccionados.remove(user);
                          });
                        },
                      );
                    }).toList(),
                  )
                ],
              ),

            const SizedBox(height: 30),

            // BOTÓN CONFIRMAR
            ElevatedButton(
              onPressed: () {
                if (fechaSeleccionada == null ||
                    horaSeleccionada == null ||
                    invitadosSeleccionados.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Completa fecha, hora e invitados")),
                  );
                  return;
                }

                // Datos de la reserva
                final reservaData = {
                  "cancha": widget.cancha.nombre,
                  "fecha": fechaSeleccionada,
                  "hora": horaSeleccionada,
                  "invitados": List<String>.from(invitadosSeleccionados),
                  "qrPath": "assets/images/qr/qr_1_20251109-090526.png"  // Tu QR
                };

                // Guardar QR en la lista global
                QRStorage.guardarQR(reservaData);

                // Ir a pantalla QR generado
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QRGeneradoScreen(reserva: reservaData),
                  ),
                );
              },
              child: const Text("Confirmar reserva"),
            ),

          ],
        ),
      ),
    );
  }
}