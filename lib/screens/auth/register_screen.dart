import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../models/usuario.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final ciCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String rol = "cliente"; // default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: ciCtrl,
              decoration: const InputDecoration(
                labelText: "Carnet (CI)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: correoCtrl,
              decoration: const InputDecoration(
                labelText: "Correo",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Contraseña",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Text("Seleccionar tipo de usuario:"),
            DropdownButton<String>(
              value: rol,
              onChanged: (val) {
                setState(() => rol = val!);
              },
              items: const [
                DropdownMenuItem(
                    value: "cliente", child: Text("Cliente")),
                DropdownMenuItem(
                    value: "controlador", child: Text("Controlador")),
                DropdownMenuItem(
                    value: "admin_espacios", child: Text("Administrador de Espacios")),

              ],
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Registrarse"),
              onPressed: () {
                AuthService.register(
                  Usuario(
                    ci: ciCtrl.text.trim(),
                    nombre: nombreCtrl.text.trim(),
                    correo: correoCtrl.text.trim(),
                    password: passCtrl.text.trim(),
                    rol: rol,
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
