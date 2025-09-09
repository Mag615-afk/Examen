import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  String descripcionDamas = 'Presiona para cargar descripción';
  String descripcionCaballeros = 'Presiona para cargar descripción';
  bool cargandoDamas = false;
  bool cargandoCaballeros = false;

  Future<void> _cargarDescripcionDamas() async {
    setState(() => cargandoDamas = true);
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final texto = await rootBundle.loadString('assets/description/damas.txt');
      setState(() {
        descripcionDamas = texto;
        cargandoDamas = false;
      });
    } catch (e) {
      setState(() {
        descripcionDamas = 'Error al cargar la descripción';
        cargandoDamas = false;
      });
    }
  }

  Future<void> _cargarDescripcionCaballeros() async {
    setState(() => cargandoCaballeros = true);
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final texto = await rootBundle.loadString('assets/description/caballeros.txt');
      setState(() {
        descripcionCaballeros = texto;
        cargandoCaballeros = false;
      });
    } catch (e) {
      setState(() {
        descripcionCaballeros = 'Error al cargar la descripción';
        cargandoCaballeros = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Catálogo de Productos'),
          bottom: const TabBar(tabs: [
            Tab(text: 'Damas'),
            Tab(text: 'Caballeros'),
          ]),
        ),
        body: TabBarView(children: [
          _buildPestanaDamas(),
          _buildPestanaCaballeros(),
        ]),
        // BOTÓN QUE REGRESA A LA PÁGINA DE INICIO (HOME)
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Regresa a la página principal
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: const Icon(Icons.home),
          tooltip: 'Ir al Inicio',
        ),
      ),
    );
  }

  Widget _buildPestanaDamas() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(children: [
        const Text('Productos para Damas', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Image.asset('assets/images/mujer.jpeg', width: 250, height: 250, fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 250, height: 250, color: Colors.grey[200],
            child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
              SizedBox(height: 10),
              Text('Imagen no encontrada', textAlign: TextAlign.center),
            ]),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: cargandoDamas ? null : _cargarDescripcionDamas,
          child: cargandoDamas ? const CircularProgressIndicator() : const Text('Cargar Descripción'),
        ),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
          child: Text(descripcionDamas, textAlign: TextAlign.justify),
        ),
      ]),
    );
  }

  Widget _buildPestanaCaballeros() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(children: [
        const Text('Productos para Caballeros', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Image.asset('assets/images/varon.jpeg', width: 250, height: 250, fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 250, height: 250, color: Colors.grey[200],
            child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
              SizedBox(height: 10),
              Text('Imagen no encontrada', textAlign: TextAlign.center),
            ]),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: cargandoCaballeros ? null : _cargarDescripcionCaballeros,
          child: cargandoCaballeros ? const CircularProgressIndicator() : const Text('Cargar Descripción'),
        ),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
          child: Text(descripcionCaballeros, textAlign: TextAlign.justify),
        ),
      ]),
    );
  }
}