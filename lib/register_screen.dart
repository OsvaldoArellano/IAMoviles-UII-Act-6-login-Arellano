import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color redColor = Color(0xFFE30613);
    const Color goldColor = Color(0xFFC1A35F);

    return Scaffold(
      backgroundColor: Colors.white,
      // AppBar transparente para poder regresar a la pantalla anterior
      appBar: AppBar(
        backgroundColor: redColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Encabezado Rojo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 40),
              decoration: const BoxDecoration(
                color: redColor
              ),
              child: Column(
                children: [
                  const Text(
                    "BIENVENIDO!",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Image.network(
                    'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/logo.png',
                    height: 100,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Formulario Dorado
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: goldColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  const Text(
                    "Regístrate",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildInputField("Usuario", Icons.person),
                  _buildInputField("Correo", Icons.email),
                  _buildInputField("Contraseña", Icons.lock, isPass: true),
                  _buildInputField("Confirmar Contraseña", Icons.lock, isPass: true),
                  const SizedBox(height: 20),
                  // Botón de Registro
                  ElevatedButton(
                    onPressed: () {
                      // Acción de registro
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redColor,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      "Registrar",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget para los campos de texto
  Widget _buildInputField(String hint, IconData icon, {bool isPass = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        obscureText: isPass,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white70),
          prefixIcon: Icon(icon, color: Colors.black87),
          suffixIcon: isPass ? const Icon(Icons.visibility, color: Colors.black54) : null,
          filled: true,
          fillColor: const Color(0xFFE30613),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}