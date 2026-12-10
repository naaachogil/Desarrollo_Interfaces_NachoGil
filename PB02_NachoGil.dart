import 'package:flutter/material.dart';

const Color azul = Color(0xFF1D4ED8);
const Color oscuro = Color(0xFF0B1F3A);
const Color azulClaro = Color(0xFFDBEAFE);

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaBienvenida(),
    );
  }
}

class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 22),
              Center(
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: azul,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.add, color: Colors.white, size: 32),
                      Positioned(
                        right: 3,
                        bottom: 3,
                        child: Icon(
                          Icons.accessibility_new,
                          color: Colors.white,
                          size: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Daily Emergency',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: oscuro,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                '♿ Interfaz adaptable · Accesible',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: Colors.teal),
              ),

              const SizedBox(height: 22),
              const Text(
                'Tu acceso a la ayuda en momentos críticos',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: oscuro,
                  height: 1.15,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Personaliza cómo recibes alertas y activas '
                'emergencias según tus necesidades de accesibilidad.',
                style: TextStyle(fontSize: 12, color: Colors.black87),
              ),

              const SizedBox(height: 15),

              const Text(
                '4 pasos para personalizar',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 9),

              _Paso(
                numero: 1,
                titulo: 'Apoyos necesarios',
                descripcion: 'Visuales, auditivos, motores o cognitivos.',
              ),

              _Paso(
                numero: 2,
                titulo: 'Forma de interacción',
                descripcion: 'Táctil, voz, gestos o controles externos.',
              ),

              _Paso(
                numero: 3,
                titulo: 'Objetivos cotidianos',
                descripcion: 'Prioriza tareas, recordatorios y accesos rápidos.',
              ),

              _Paso(
                numero: 4,
                titulo: 'Emergencia principal',
                descripcion: 'Elige cómo prefieres pedir ayuda.',
                esEmergencia: true,
              ),

              const SizedBox(height: 2),
              SizedBox(
                height: 46,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PantallaCuestionario(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: azul,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment_outlined, size: 17),
                      SizedBox(width: 8),
                      Text(
                        'Empezar cuestionario',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 7),
              SizedBox(
                height: 43,
                child: OutlinedButton(
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No hay una pantalla anterior.'),
                        ),
                      );
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFF0F6FF),
                    foregroundColor: oscuro,
                    side: const BorderSide(color: azulClaro),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info_outline, size: 15),
                      SizedBox(width: 7),
                      Text(
                        'Volver al inicio de sesión',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Puedes ajustar tus preferencias en cualquier '
                'momento desde ajustes.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, color: Colors.blueGrey),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _Paso extends StatelessWidget {
  final int numero;
  final String titulo;
  final String descripcion;
  final bool esEmergencia;

  const _Paso({
    required this.numero,
    required this.titulo,
    required this.descripcion,
    this.esEmergencia = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color colorFondo =
        esEmergencia ? const Color(0xFFFFF1F1) : const Color(0xFFF0F5FF);
    final Color colorBorde =
        esEmergencia ? const Color(0xFFF5CCCC) : azulClaro;
    final Color colorNumero = esEmergencia ? Colors.red : azul;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: colorNumero,
            child: Text(
              '$numero',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: esEmergencia ? Colors.red : oscuro,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  descripcion,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.blueGrey,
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

class PantallaCuestionario extends StatefulWidget {
  const PantallaCuestionario({super.key});

  @override
  State<PantallaCuestionario> createState() => _PantallaCuestionarioState();
}

class _PantallaCuestionarioState extends State<PantallaCuestionario> {
  final List<String> apoyosSeleccionados = [];
  final List<String> apoyos = [
    'Visuales',
    'Auditivos',
    'Motores',
    'Cognitivos',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cuestionario'),
        backgroundColor: azul,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Paso 1 de 4',
              style: TextStyle(
                color: azul,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              '¿Qué apoyos necesitas?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: oscuro,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Selecciona todas las opciones que se adapten '
              'a tus necesidades.',
            ),

            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: apoyos.length,
                itemBuilder: (context, index) {
                  final String apoyo = apoyos[index];

                  return Card(
                    child: CheckboxListTile(
                      title: Text(apoyo),
                      value: apoyosSeleccionados.contains(apoyo),
                      onChanged: (valor) {
                        setState(() {
                          if (valor == true) {
                            apoyosSeleccionados.add(apoyo);
                          } else {
                            apoyosSeleccionados.remove(apoyo);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  if (apoyosSeleccionados.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Selecciona al menos un apoyo'),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Apoyos seleccionados: '
                          '${apoyosSeleccionados.join(', ')}',
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: azul,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Continuar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
