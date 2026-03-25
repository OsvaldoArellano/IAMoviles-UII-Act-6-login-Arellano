import 'package:flutter/material.dart';
import 'welcome_screen.dart'; // Importamos la primera pantalla

void main() {
  runApp(const LaCasitaDePapelApp());
}

class LaCasitaDePapelApp extends StatelessWidget {
  const LaCasitaDePapelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita de Papel',
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WelcomeScreen(),
    );
  }
}