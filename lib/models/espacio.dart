import 'package:pukarasports/models/cancha.dart';

class EspacioDeportivo {
  final String nombre;
  final String descripcion;
  final String direccion;
  final String horaApertura;
  final String horaCierre;
  final String imagenPath;
  final List<Cancha> canchas;  // <<--- IMPORTANTE

  EspacioDeportivo({
    required this.nombre,
    required this.descripcion,
    required this.direccion,
    required this.horaApertura,
    required this.horaCierre,
    required this.imagenPath,
    required this.canchas,   // <<--- IMPORTANTE
  });
}
