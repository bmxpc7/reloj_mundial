// Libreria para Timer
import 'dart:async';
// Libreria de Material
import 'package:flutter/material.dart';
// Libreria para internalizacion
import 'package:intl/intl.dart';

// Metodo Main
void main() {
  // Inicializacion de componente principal
  runApp(const RelojMundialApp());
}

// Creacion de la clase principal, Extiende de
class RelojMundialApp extends StatelessWidget {
  const RelojMundialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reloj Mundial',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const PantallaReloj(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PantallaReloj extends StatefulWidget {
  const PantallaReloj({super.key});

  @override
  State<PantallaReloj> createState() => _PantallaRelojState();
}

class _PantallaRelojState extends State<PantallaReloj> {
  DateTime _horaActual = DateTime.now();
  late Timer _timer;
  bool _mostrarSegundos = true;
  bool _formato24Horas = true;

  final List<Map<String, dynamic>> _ciudades = [
    {'nombre': 'Londres', 'bandera': '🇬🇧', 'diferencia': 0},
    {'nombre': 'París', 'bandera': '🇫🇷', 'diferencia': 1},
    {'nombre': 'Nueva York', 'bandera': '🇺🇸', 'diferencia': -5},
    {'nombre': 'Tokio', 'bandera': '🇯🇵', 'diferencia': 9},
    {'nombre': 'Sídney', 'bandera': '🇦🇺', 'diferencia': 11},
    {'nombre': 'México', 'bandera': '🇲🇽', 'diferencia': -6},
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _horaActual = DateTime.now();
      });
    });
  }

  String _obtenerHoraZonaHoraria(int diferencia) {
    final ahora = DateTime.now().toUtc();
    final horaZona = ahora.add(Duration(hours: diferencia));

    if (_formato24Horas) {
      return DateFormat(_mostrarSegundos ? 'HH:mm:ss' : 'HH:mm')
          .format(horaZona);
    } else {
      return DateFormat(_mostrarSegundos ? 'hh:mm:ss a' : 'hh:mm a')
          .format(horaZona);
    }
  }

  String _obtenerHoraLocal() {
    if (_formato24Horas) {
      return DateFormat(_mostrarSegundos ? 'HH:mm:ss' : 'HH:mm')
          .format(_horaActual);
    } else {
      return DateFormat(_mostrarSegundos ? 'hh:mm:ss a' : 'hh:mm a')
          .format(_horaActual);
    }
  }

  Widget _buildRelojPrincipal() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20), // Reducido
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, Colors.purple.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withAlpha(30),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            // ✅ Ajusta tamaño automáticamente
            fit: BoxFit.scaleDown,
            child: Text(
              DateFormat('EEEE, d MMMM y').format(_horaActual),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16, // Reducido
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 15),
          FittedBox(
            // ✅ CRUCIAL: Ajusta el tamaño del reloj
            fit: BoxFit.scaleDown,
            child: Text(
              _obtenerHoraLocal(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48, // Reducido base
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                letterSpacing: 1,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Tu ubicación',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelojCiudad(Map<String, dynamic> ciudad) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade700),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // IMPORTANTE: Evita overflow
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            ciudad['bandera'],
            style: const TextStyle(fontSize: 30),
          ),
          const SizedBox(height: 8),
          Text(
            ciudad['nombre'],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            _obtenerHoraZonaHoraria(ciudad['diferencia']),
            style: const TextStyle(
              color: Colors.green,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            ciudad['diferencia'] == 0
                ? 'GMT'
                : ciudad['diferencia'] > 0
                    ? 'GMT+${ciudad['diferencia']}'
                    : 'GMT${ciudad['diferencia']}',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectorFormatos() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _mostrarSegundos = !_mostrarSegundos;
              });
            },
            icon: Icon(_mostrarSegundos ? Icons.timer_off : Icons.timer),
            label: Text(_mostrarSegundos ? 'Ocultar seg.' : 'Mostrar seg.'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[800],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _formato24Horas = !_formato24Horas;
              });
            },
            icon: const Icon(Icons.access_time),
            label: Text(_formato24Horas ? '12h' : '24h'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple[800],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🌍 Reloj Mundial',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
      ),
      body: SafeArea(
        // IMPORTANTE: Evita overlap con notches
        child: SingleChildScrollView(
          // ¡PERMITE SCROLL!
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20), // Espacio extra
            child: Column(
              mainAxisSize:
                  MainAxisSize.min, // CRUCIAL: No expande más de lo necesario
              children: [
                const SizedBox(height: 10),

                _buildRelojPrincipal(),

                const SizedBox(height: 20),

                _buildSelectorFormatos(),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Zonas horarias del mundo',
                    style: TextStyle(
                      color: Colors.blue[200],
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Grid de ciudades - Uso LayoutBuilder para responsive
                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                    return GridView.builder(
                      physics:
                          const NeverScrollableScrollPhysics(), // No scroll interno
                      shrinkWrap: true, // IMPORTANTE: Se ajusta al contenido
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: _ciudades.length,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemBuilder: (context, index) {
                        return _buildRelojCiudad(_ciudades[index]);
                      },
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Información adicional
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'ℹ️ Información',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Todas las horas se actualizan automáticamente cada segundo. '
                        'Los tiempos mostrados son en tiempo real.',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _horaActual = DateTime.now();
          });
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
