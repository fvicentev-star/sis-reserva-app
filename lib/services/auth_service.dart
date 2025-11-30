import '../models/usuario.dart';

class AuthService {
  // Usuarios de ejemplo en memoria
  static List<Usuario> usuarios = [
    Usuario(
      ci: "123",
      nombre: "Carlos Cliente",
      correo: "cliente@mail.com",
      password: "12345",
      rol: "cliente",
    ),
    Usuario(
      ci: "999",
      nombre: "Ana Controladora",
      correo: "control@mail.com",
      password: "admin",
      rol: "controlador",
    ),
    Usuario(
      ci: "555",
      nombre: "Alvaro Admin Espacios",
      correo: "admin@mail.com",
      password: "admin123",
      rol: "adminEspacios",
    ),
  ];

  // Login que recibe correo y password (coincide con tu login_screen)
  static Usuario? login(String correo, String password) {
    try {
      return usuarios.firstWhere(
        (u) => u.correo == correo && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  // Registrar usuario en la lista (coincide con tu register_screen)
  static void register(Usuario usuario) {
    usuarios.add(usuario);
  }
}
