// Importa la biblioteca principal de Flutter para construir interfaces gráficas.
import 'package:flutter/material.dart';
// Importa servicios del sistema, como para cargar archivos desde los assets.
import 'package:flutter/services.dart';

// Declara un StatefulWidget llamado TabsScreen, que puede tener cambios de estado.
class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key}); // Constructor constante con clave opcional para identificación de widgets.

  @override
  State<TabsScreen> createState() => _TabsScreenState(); // Crea y retorna la instancia del estado asociado.
}

// Clase que contiene el estado de TabsScreen.
class _TabsScreenState extends State<TabsScreen> {
  // Variables que almacenan las descripciones para cada pestaña.
  String descripcionDamas = 'Presiona para cargar descripción';
  String descripcionCaballeros = 'Presiona para cargar descripción';

  // Variables booleanas para controlar el estado de carga de cada botón.
  bool cargandoDamas = false;
  bool cargandoCaballeros = false;

  // Función asíncrona para cargar la descripción de productos para damas desde un archivo.
  Future<void> _cargarDescripcionDamas() async {
    setState(() => cargandoDamas = true); // Indica que está cargando.
    try {
      await Future.delayed(const Duration(milliseconds: 500)); // Simula un pequeño retardo de carga.
      final texto = await rootBundle.loadString('assets/description/dama.txt'); // Carga el texto desde el archivo de assets.
      setState(() {
        descripcionDamas = texto; // Actualiza el texto cargado.
        cargandoDamas = false; // Finaliza la carga.
      });
    } catch (e) {
      setState(() {
        descripcionDamas = 'Error al cargar la descripción'; // Maneja errores.
        cargandoDamas = false;
      });
    }
  }

  // Función asíncrona para cargar la descripción de productos para caballeros desde un archivo.
  Future<void> _cargarDescripcionCaballeros() async {
    setState(() => cargandoCaballeros = true); // Indica que está cargando.
    try {
      await Future.delayed(const Duration(milliseconds: 500)); // Simula una espera.
      final texto = await rootBundle.loadString('assets/description/caballero.txt'); // Carga el texto desde el archivo.
      setState(() {
        descripcionCaballeros = texto; // Actualiza la descripción.
        cargandoCaballeros = false; // Termina la carga.
      });
    } catch (e) {
      setState(() {
        descripcionCaballeros = 'Error al cargar la descripción'; // En caso de error.
        cargandoCaballeros = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController( // Controlador por defecto para manejar pestañas.
      length: 2, // Número de pestañas.
      child: Scaffold( // Estructura general de la interfaz.
        appBar: AppBar( // Barra superior de la aplicación.
          title: const Text('Catálogo de Productos'), // Título de la AppBar.
          bottom: const TabBar(tabs: [ // Pestañas de navegación.
            Tab(text: 'Damas'), // Primera pestaña.
            Tab(text: 'Caballeros'), // Segunda pestaña.
          ]),
        ),
        body: TabBarView(children: [ // Contenido de cada pestaña.
          _buildPestanaDamas(), // Llama a la función que construye la vista de damas.
          _buildPestanaCaballeros(), // Llama a la función que construye la vista de caballeros.
        ]),
        // BOTÓN QUE REGRESA A LA PÁGINA DE INICIO (HOME)
        floatingActionButton: FloatingActionButton( // Botón flotante.
          onPressed: () {
            // Regresa a la pantalla inicial eliminando todas las rutas hasta la primera.
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: const Icon(Icons.home), // Icono de casa.
          tooltip: 'Ir al Inicio', // Texto flotante al pasar el cursor (solo en desktop/web).
        ),
      ),
    );
  }

  // Función que construye el contenido de la pestaña de Damas.
  Widget _buildPestanaDamas() {
    return SingleChildScrollView( // Permite desplazamiento vertical si hay mucho contenido.
      padding: const EdgeInsets.all(20.0), // Espaciado interno.
      child: Column(children: [ // Columna vertical de elementos.
        const Text('Productos para Damas', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), // Título.
        const SizedBox(height: 20), // Espacio vertical.
        Image.asset( // Muestra una imagen desde los assets.
          'assets/images/mujer1.jpg',
          width: 250,
          height: 250,
          fit: BoxFit.cover, // Ajusta la imagen al tamaño del contenedor.
          errorBuilder: (context, error, stackTrace) => Container( // Muestra contenedor alternativo si falla la carga.
            width: 250,
            height: 250,
            color: Colors.grey[200],
            child: const Column( // Mensaje alternativo.
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                SizedBox(height: 10),
                Text('Imagen no encontrada', textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Subtítulo.
        const SizedBox(height: 10),
        ElevatedButton( // Botón para cargar descripción.
          onPressed: cargandoDamas ? null : _cargarDescripcionDamas, // Deshabilita si está cargando.
          child: cargandoDamas ? const CircularProgressIndicator() : const Text('Cargar Descripción'), // Muestra texto o indicador de carga.
        ),
        const SizedBox(height: 20),
        Container( // Contenedor para mostrar la descripción.
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(descripcionDamas, textAlign: TextAlign.justify), // Muestra la descripción.
        ),
      ]),
    );
  }

  // Función que construye el contenido de la pestaña de Caballeros.
  Widget _buildPestanaCaballeros() {
    return SingleChildScrollView( // Scroll para evitar desbordamiento en pantallas pequeñas.
      padding: const EdgeInsets.all(20.0), // Espaciado alrededor.
      child: Column(children: [ // Coloca widgets en forma vertical.
        const Text('Productos para Caballeros', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), // Título.
        const SizedBox(height: 20), // Espacio vertical.
        Image.asset( // Carga imagen de caballeros.
          'assets/images/varon1.jpeg',
          width: 250,
          height: 250,
          fit: BoxFit.cover, // Ajuste de imagen.
          errorBuilder: (context, error, stackTrace) => Container( // En caso de error con la imagen.
            width: 250,
            height: 250,
            color: Colors.grey[200],
            child: const Column( // Mensaje de error con ícono.
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                SizedBox(height: 10),
                Text('Imagen no encontrada', textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Subtítulo.
        const SizedBox(height: 10),
        ElevatedButton( // Botón para cargar descripción de caballeros.
          onPressed: cargandoCaballeros ? null : _cargarDescripcionCaballeros, // Desactiva si está en proceso de carga.
          child: cargandoCaballeros ? const CircularProgressIndicator() : const Text('Cargar Descripción'), // Indicador o texto.
        ),
        const SizedBox(height: 20),
        Container( // Contenedor del texto cargado.
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(descripcionCaballeros, textAlign: TextAlign.justify), // Texto de la descripción.
        ),
      ]),
    );
  }
}
