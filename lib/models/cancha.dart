class Cancha {
  final String nombre;
  final int capacidadJugadores;
  final double precioPorHora;
  final List<String> disciplinas;
  final String imagenPath;   // <-- AGREGADO

  Cancha({
    required this.nombre,
    required this.capacidadJugadores,
    required this.precioPorHora,
    required this.disciplinas,
    required this.imagenPath,  // <-- AGREGADO
  });
}