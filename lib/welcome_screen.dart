import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color redColor = Color(0xFFE30613);
    const Color goldColor = Color(0xFFC1A35F);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: goldColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _customButton("INICIAR SESIÓN", redColor, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                  }),
                  const SizedBox(height: 20),
                  _customButton("REGISTRARSE", redColor, () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                  }),
                  const SizedBox(height: 30),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Continuar sin cuenta", style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget reutilizable para el encabezado
  static Widget _buildHeader(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 300,
          decoration: const BoxDecoration(
            color: Color(0xFFE30613)
          ),
        ),
        Center(
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Text("BIENVENIDO!", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 10),
              Image.network(
                'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/logo.png',
                height: 150,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _customButton(String text, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}