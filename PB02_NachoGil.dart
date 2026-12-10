import 'package:flutter/material.dart';

const Color azul = Color(0xFF1D4ED8);
const Color oscuro = Color(0xFF0B1F3A);
const Color azulClaro = Color(0xFFDBEAFE);
const Color rojo = Color(0xFFB91C1C);

/// Inicia la aplicación Daily Emergency.
void main() {
  runApp(const MiApp());
}

/// Configura el tema general y la primera pantalla de la aplicación.
class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: azul,
          primary: azul,
          secondary: azulClaro,
          error: rojo,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: oscuro,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFF7F9FC),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: azul, width: 1.5),
          ),
        ),
      ),
      home: const PantallaBienvenida(),
    );
  }
}

/// Muestra la bienvenida y permite iniciar el cuestionario de accesibilidad.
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
              const _Paso(
                numero: 1,
                titulo: 'Apoyos necesarios',
                descripcion: 'Visuales, auditivos, motores o cognitivos.',
              ),
              const _Paso(
                numero: 2,
                titulo: 'Forma de interacción',
                descripcion: 'Táctil, voz, gestos o controles externos.',
              ),
              const _Paso(
                numero: 3,
                titulo: 'Objetivos cotidianos',
                descripcion: 'Prioriza tareas, recordatorios y accesos rápidos.',
              ),
              const _Paso(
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
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('El inicio de sesión se conectará en otra tarea.'),
                      ),
                    );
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

/// Representa visualmente uno de los cuatro pasos del cuestionario.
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
    final Color colorNumero = esEmergencia ? rojo : azul;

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
                    color: esEmergencia ? rojo : oscuro,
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

/// Permite seleccionar los apoyos de accesibilidad necesarios.
class PantallaCuestionario extends StatefulWidget {
  const PantallaCuestionario({super.key});

  @override
  State<PantallaCuestionario> createState() => _PantallaCuestionarioState();
}

class _PantallaCuestionarioState extends State<PantallaCuestionario> {
  /// Conserva las opciones de apoyo seleccionadas por el usuario.
  final List<String> apoyosSeleccionados = [];

  final List<String> apoyos = [
    'Visuales',
    'Auditivos',
    'Motores',
    'Cognitivos',
  ];

  /// Comprueba la selección y avanza al siguiente paso.
  void _continuar() {
    if (apoyosSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona al menos un apoyo')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaInteraccion(
          apoyosSeleccionados: List<String>.from(apoyosSeleccionados),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cuestionario · Paso 1 de 4')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¿Qué apoyos necesitas?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: oscuro,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Selecciona todas las opciones que se adapten a ti.'),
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
                onPressed: _continuar,
                child: const Text('Continuar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Recoge la forma de interacción y un detalle adicional del usuario.
class PantallaInteraccion extends StatefulWidget {
  final List<String> apoyosSeleccionados;

  const PantallaInteraccion({
    super.key,
    required this.apoyosSeleccionados,
  });

  @override
  State<PantallaInteraccion> createState() => _PantallaInteraccionState();
}

class _PantallaInteraccionState extends State<PantallaInteraccion> {
  /// Guarda el método de interacción elegido.
  String formaInteraccion = 'Táctil';

  /// Guarda una indicación escrita por el usuario.
  final TextEditingController detalleController = TextEditingController();

  @override
  void dispose() {
    detalleController.dispose();
    super.dispose();
  }

  /// Avanza al paso de objetivos cotidianos.
  void _continuar() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaObjetivos(
          apoyosSeleccionados: widget.apoyosSeleccionados,
          formaInteraccion: formaInteraccion,
          detalle: detalleController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cuestionario · Paso 2 de 4')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            '¿Cómo prefieres interactuar?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: oscuro,
            ),
          ),
          const SizedBox(height: 10),
          const Text('Selecciona la forma de interacción que te resulte más cómoda.'),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            value: formaInteraccion,
            decoration: const InputDecoration(
              labelText: 'Forma de interacción',
            ),
            items: const [
              DropdownMenuItem(value: 'Táctil', child: Text('Táctil')),
              DropdownMenuItem(value: 'Voz', child: Text('Voz')),
              DropdownMenuItem(value: 'Gestos', child: Text('Gestos')),
              DropdownMenuItem(
                value: 'Controles externos',
                child: Text('Controles externos'),
              ),
            ],
            onChanged: (valor) {
              if (valor != null) {
                setState(() {
                  formaInteraccion = valor;
                });
              }
            },
          ),
          const SizedBox(height: 20),
          TextField(
            controller: detalleController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: '¿Necesitas indicar algo más?',
              hintText: 'Escribe aquí tus preferencias (opcional)',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _continuar,
              child: const Text('Continuar'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Permite configurar objetivos cotidianos y las preferencias de emergencia.
class PantallaObjetivos extends StatefulWidget {
  final List<String> apoyosSeleccionados;
  final String formaInteraccion;
  final String detalle;

  const PantallaObjetivos({
    super.key,
    required this.apoyosSeleccionados,
    required this.formaInteraccion,
    required this.detalle,
  });

  @override
  State<PantallaObjetivos> createState() => _PantallaObjetivosState();
}

class _PantallaObjetivosState extends State<PantallaObjetivos> {
  /// Indica si el usuario quiere recibir recordatorios.
  bool recordatoriosActivos = true;

  /// Guarda el canal preferido para pedir ayuda.
  String emergenciaPrincipal = 'Llamada';

  /// Termina el cuestionario y muestra un resumen de las preferencias.
  void _finalizar() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaResumen(
          apoyosSeleccionados: widget.apoyosSeleccionados,
          formaInteraccion: widget.formaInteraccion,
          detalle: widget.detalle,
          recordatoriosActivos: recordatoriosActivos,
          emergenciaPrincipal: emergenciaPrincipal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cuestionario · Pasos 3 y 4')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Objetivos cotidianos',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: oscuro,
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Activar recordatorios'),
            subtitle: const Text('Recibir avisos de tus tareas del día.'),
            value: recordatoriosActivos,
            onChanged: (valor) {
              setState(() {
                recordatoriosActivos = valor;
              });
            },
          ),
          const SizedBox(height: 18),
          const Text(
            'Emergencia principal',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: oscuro,
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: emergenciaPrincipal,
            decoration: const InputDecoration(
              labelText: 'Cómo prefieres pedir ayuda',
            ),
            items: const [
              DropdownMenuItem(value: 'Llamada', child: Text('Llamada')),
              DropdownMenuItem(value: 'Mensaje', child: Text('Mensaje')),
              DropdownMenuItem(value: 'Aviso a mi apoyo', child: Text('Aviso a mi apoyo')),
            ],
            onChanged: (valor) {
              if (valor != null) {
                setState(() {
                  emergenciaPrincipal = valor;
                });
              }
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _finalizar,
              child: const Text('Finalizar cuestionario'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Presenta las preferencias recogidas al terminar el cuestionario.
class PantallaResumen extends StatelessWidget {
  final List<String> apoyosSeleccionados;
  final String formaInteraccion;
  final String detalle;
  final bool recordatoriosActivos;
  final String emergenciaPrincipal;

  const PantallaResumen({
    super.key,
    required this.apoyosSeleccionados,
    required this.formaInteraccion,
    required this.detalle,
    required this.recordatoriosActivos,
    required this.emergenciaPrincipal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen del cuestionario')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Tus preferencias',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: oscuro,
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              title: const Text('Apoyos necesarios'),
              subtitle: Text(apoyosSeleccionados.join(', ')),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Forma de interacción'),
              subtitle: Text(formaInteraccion),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Preferencias adicionales'),
              subtitle: Text(detalle.isEmpty ? 'Sin indicaciones' : detalle),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Recordatorios'),
              subtitle: Text(recordatoriosActivos ? 'Activados' : 'Desactivados'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Emergencia principal'),
              subtitle: Text(emergenciaPrincipal),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.popUntil(context, (ruta) => ruta.isFirst);
            },
            child: const Text('Volver al inicio'),
          ),
        ],
      ),
    );
  }
}
