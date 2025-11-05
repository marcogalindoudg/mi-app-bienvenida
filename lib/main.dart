import 'package:flutter/material.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la cinta de "Debug"
      home: HomeScreen(), // Nuestra pantalla de inicio
    );
  }
}

// --- Esta es la pantalla de inicio que creamos ---

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Capa 1: Imagen de Fondo
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                // Usamos una imagen de internet para probar rápido
                image: NetworkImage('https://picsum.photos/seed/flutter/800/1200'),
                fit: BoxFit.cover, // Para que cubra toda la pantalla
              ),
            ),
          ),
          
          // Capa 2: Contenido (Textos)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
              children: [
                // Requisito: Nombre de la aplicación
                const Text(
                  'Mi Gran App',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                
                const SizedBox(height: 20), // Un espacio entre los textos
                
                // Requisito: Mensaje de bienvenida
                const Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white70, // Un blanco un poco más suave
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}