import 'package:flutter/material.dart';
import 'package:pukarasports/models/espacio.dart';
import 'package:pukarasports/models/cancha.dart';
import 'package:pukarasports/screens/cliente/canchas_screen.dart';

class EspaciosScreen extends StatelessWidget {
  EspaciosScreen({super.key});

 // Ejemplo de lista de espacios deportivos con 13 canchas
final List<EspacioDeportivo> espacios = [
  EspacioDeportivo(
    nombre: "Polideportivo Pukara",
    descripcion: "Espacio con canchas de futbol y tenis",
    direccion: "Av. Principal #123",
    horaApertura: "07:00",
    horaCierre: "22:00",
    imagenPath: "assets/images/espaciod.jpg",
    canchas: [
      Cancha(
        nombre: "Cancha 1",
        capacidadJugadores: 10,
        precioPorHora: 50,
        disciplinas: ["Fútbol 5"],
        imagenPath: "assets/images/canchasimg/cancha_1_20251116-034632.jpg",
      ),
      Cancha(
        nombre: "Cancha 2",
        capacidadJugadores: 6,
        precioPorHora: 40,
        disciplinas: ["Tenis"],
        imagenPath: "assets/images/canchasimg/cancha_2_20251116-034747.webp",
      ),
      Cancha(
        nombre: "Cancha 3",
        capacidadJugadores: 8,
        precioPorHora: 45,
        disciplinas: ["Basket"],
        imagenPath: "assets/images/canchasimg/cancha_3_20251116-034757.webp",
      ),
      Cancha(
        nombre: "Cancha 4",
        capacidadJugadores: 8,
        precioPorHora: 45,
        disciplinas: ["Voley"],
        imagenPath: "assets/images/canchasimg/cancha_4_20251116-034813.jpg",
      ),
      Cancha(
        nombre: "Cancha 5",
        capacidadJugadores: 6,
        precioPorHora: 40,
        disciplinas: ["Tenis"],
        imagenPath: "assets/images/canchasimg/cancha_5_20251116-034826.webp",
      ),
    ],
  ),
  EspacioDeportivo(
    nombre: "Centro Deportivo Sol",
    descripcion: "Canchas de tenis y basketball",
    direccion: "Calle 45 #12",
    horaApertura: "08:00",
    horaCierre: "21:00",
    imagenPath: "assets/images/espaciod.jpg",
    canchas: [
      Cancha(
        nombre: "Cancha 6",
        capacidadJugadores: 8,
        precioPorHora: 45,
        disciplinas: ["Basket", "Voley"],
        imagenPath: "assets/images/canchasimg/cancha_6_20251116-034844.jpg",
      ),
      Cancha(
        nombre: "Cancha 7",
        capacidadJugadores: 6,
        precioPorHora: 50,
        disciplinas: ["Fútbol 5"],
        imagenPath: "assets/images/canchasimg/cancha_7_20251116-034914.jpg",
      ),
      Cancha(
        nombre: "Cancha 8",
        capacidadJugadores: 6,
        precioPorHora: 40,
        disciplinas: ["Tenis"],
        imagenPath: "assets/images/canchasimg/cancha_8_20251116-034925.webp",
      ),
      Cancha(
        nombre: "Cancha 9",
        capacidadJugadores: 8,
        precioPorHora: 45,
        disciplinas: ["Basket"],
        imagenPath: "assets/images/canchasimg/cancha_9_20251116-034952.jpeg",
      ),
      Cancha(
        nombre: "Cancha 10",
        capacidadJugadores: 6,
        precioPorHora: 40,
        disciplinas: ["Voley"],
        imagenPath: "assets/images/canchasimg/cancha_10_20251116-034959.jpeg",
      ),
    ],
  ),
  EspacioDeportivo(
    nombre: "Estadio Central",
    descripcion: "Espacio para deportes de cancha múltiple",
    direccion: "Av. Secundaria #456",
    horaApertura: "06:00",
    horaCierre: "23:00",
    imagenPath: "assets/images/espaciod.jpg",
    canchas: [
      Cancha(
        nombre: "Cancha 11",
        capacidadJugadores: 10,
        precioPorHora: 55,
        disciplinas: ["Fútbol 7"],
        imagenPath: "assets/images/canchasimg/cancha_11_20251116-035014.jpg",
      ),
      Cancha(
        nombre: "Cancha 12",
        capacidadJugadores: 8,
        precioPorHora: 50,
        disciplinas: ["Basket"],
        imagenPath: "assets/images/canchasimg/cancha_12_20251116-035026.webp",
      ),
      Cancha(
        nombre: "Cancha 13",
        capacidadJugadores: 6,
        precioPorHora: 45,
        disciplinas: ["Tenis"],
        imagenPath: "assets/images/canchasimg/cancha_13_20251116-035039.webp",
      ),
    ],
  ),
];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Espacios Deportivos")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: espacios.length,
        itemBuilder: (context, index) {
          final espacio = espacios[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen local
                Image.asset(
                  espacio.imagenPath,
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
                        espacio.nombre,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(espacio.descripcion),
                      const SizedBox(height: 4),
                      Text("Dirección: ${espacio.direccion}"),
                      const SizedBox(height: 4),
                      Text("Horario: ${espacio.horaApertura} - ${espacio.horaCierre}"),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        child: const Text("Ver canchas"),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CanchasScreen(
                                canchas: espacio.canchas,
                                nombreEspacio: espacio.nombre,
                              ),
                            ),
                          );
                        },
                      ),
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
