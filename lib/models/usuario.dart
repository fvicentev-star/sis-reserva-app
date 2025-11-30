class Usuario {
  final String ci;
  final String nombre;
  final String correo;
  final String password;
  final String rol; // 'cliente', 'controlador', 'adminEspacios', etc.

  Usuario({
    required this.ci,
    required this.nombre,
    required this.correo,
    required this.password,
    required this.rol,
  });
}
