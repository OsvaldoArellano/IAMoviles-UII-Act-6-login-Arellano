import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos los colores exactos para reutilizarlos fácilmente
    const Color redColor = Color(0xFFE30613); // Rojo intenso del diseño
    const Color goldColor = Color(0xFFC1A35F); // Dorado/Beige del diseño
    
    // URL de la imagen del Logo proporcionada
    const String logoUrl = 'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/logo.png';

    return Scaffold(
      backgroundColor: Colors.white,
      // AppBar transparente con botón para regresar
      appBar: AppBar(
        backgroundColor: redColor, // Fondo rojo para que coincida con el encabezado
        elevation: 0, // Sin sombra
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white), // Flecha blanca
          onPressed: () => Navigator.pop(context), // Regresa a la pantalla anterior
        ),
      ),
      // SingleChildScrollView permite hacer scroll si el contenido es muy largo (ej. al abrir teclado)
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- ENCABEZADO ROJO CON LOGO E IMAGEN (Como en el prediseño) ---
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
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Imagen del Logo desde la URL
                  Image.network(
                    logoUrl,
                    height: 120, // Ajusta la altura según necesites
                    fit: BoxFit.contain,
                    // Muestra un indicador de carga mientras descarga la imagen
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator(color: Colors.white));
                    },
                    // Muestra un icono de error si no se puede cargar la imagen
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.white, size: 50),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30), // Espacio entre el encabezado y el formulario
            
            // --- FORMULARIO DORADO DE LOGIN ---
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: goldColor,
                borderRadius: BorderRadius.circular(30), // Bordes redondeados del contenedor
              ),
              child: Column(
                children: [
                  const Text(
                    "INICIAR SESIÓN",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Campo de Usuario (reutilizando el estilo definido abajo)
                  _buildInputField("Usuario", Icons.person),
                  
                  // Campo de Contraseña (con asteriscos)
                  _buildInputField("Contraseña", Icons.lock, isPass: true),
                  
                  // Enlace de "Olvide mi contraseña" alineado a la izquierda
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {
                        // Acción para recuperar contraseña
                      },
                      child: const Text(
                        "¿Olvidaste tu contraseña?",
                        style: TextStyle(color: Colors.blue, fontSize: 13),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Botón de INICIAR SESIÓN
                  ElevatedButton(
                    onPressed: () {
                      // Acción de login (validación, etc.)
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: redColor, // Botón rojo
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25), // Bordes muy redondeados
                      ),
                      elevation: 3,
                    ),
                    child: const Text(
                      "INICIAR",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20), // Espacio inferior final
          ],
        ),
      ),
    );
  }

  // --- WIDGET AUXILIAR PARA CREAR CAMPOS DE TEXTO ESTILIZADOS ---
  Widget _buildInputField(String hint, IconData icon, {bool isPass = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        obscureText: isPass, // Oculta el texto si es contraseña
        style: const TextStyle(color: Colors.white), // Color del texto que escribe el usuario
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white70), // Color del texto de ayuda
          prefixIcon: Icon(icon, color: Colors.black87), // Icono izquierdo negro
          // Si es contraseña, añade el icono de ojo a la derecha
          suffixIcon: isPass ? const Icon(Icons.visibility, color: Colors.black54) : null,
          filled: true,
          fillColor: const Color(0xFFE30613), // Fondo rojo semitransparente del campo
          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          // Bordes redondeados y sin línea
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}