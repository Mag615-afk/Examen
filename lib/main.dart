// Importa la librería que contiene la página del catálogo
import 'package:examen/pages/pagina02.dart';

// Importa el framework principal de Flutter (Material Design)
import 'package:flutter/material.dart';

// Función principal que ejecuta la aplicación
void main() {
  runApp(const MyApp()); // Inicia la app con el widget raíz MyApp
}

// Clase principal de la aplicación que no cambia de estado (StatelessWidget)
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor constante con super.key para optimización

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // Widget que configura la aplicación con estilo Material Design
      title: 'Catálogo Virtual', // Título de la app
      theme: ThemeData( // Definición del tema global de la app
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Paleta de colores a partir de un color base
        useMaterial3: true, // Activa la compatibilidad con Material 3
      ), 
      home: const MyHomePage(title: 'Catálogo Virtual'), // Página inicial de la aplicación
    ); // MaterialApp 
  }
}

// Clase que representa una pantalla que puede tener estado (StatefulWidget)
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title}); // Constructor que recibe el título obligatorio

  final String title; // Variable final que guarda el título de la pantalla

  @override
  State<MyHomePage> createState() => _MyHomePageState(); // Crea el estado asociado a este widget
}

// Clase que maneja el estado de MyHomePage
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( // Estructura principal de la pantalla
      appBar: AppBar( // Barra superior de la aplicación
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        title: Text(widget.title), // Usa el título que viene desde el widget padre
      ), // AppBar
      body: Center( // Centra el contenido en la pantalla
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column( // Organiza los widgets en una columna vertical
            mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos en el eje vertical
            children: <Widget>[ // Lista de widgets hijos
              
              const SizedBox(height: 20),
              const Text(
                'Bienvenido a mi catálogo virtual', 
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () => { // Acción al presionar el botón
                  Navigator.push( // Método para navegar hacia otra página
                    context, // Contexto actual
                    MaterialPageRoute(builder: (context) => Pagina02()), // Define la ruta hacia la página 02
                  ),
                },
                child: const Text('Ingresar al Catálogo'),
              ), // ElevatedButton
            ], // <Widget>[]
          ), // Column
        ), // Padding
      ), // Center
    ); // Scaffold
  }
}