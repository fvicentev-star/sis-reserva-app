import 'package:flutter/material.dart';
import 'package:pukarasports/screens/admin/home_admin_espacios_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/cliente/home_cliente_screen.dart';
import 'screens/controlador/home_controlador_screen.dart';
import 'models/usuario.dart';
import 'services/auth_service.dart';
//import 'screens/admin/home_admin_espacios_screen.dart';


void main() {
  runApp(const PukaraSportsApp());
}

class PukaraSportsApp extends StatelessWidget {
  const PukaraSportsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pukara Sports',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: LoginScreen(),
    );
  }
}
void navigateByRole(BuildContext context, Usuario user) {
  if (user.rol == 'cliente') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeClienteScreen(usuario: user)),
    );
  } else if (user.rol == 'controlador') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeControladorScreen(usuario: user)),
    );
  } else if (user.rol == 'admin_espacios') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeAdminScreen(usuario: user)),
    );
  }
}

