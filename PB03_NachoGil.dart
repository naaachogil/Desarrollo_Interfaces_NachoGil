import 'package:flutter/material.dart';

const Color azul = Color(0xFF2454C8);
const Color oscuro = Color(0xFF0B1F3A);
const Color azulClaro = Color(0xFFDBEAFE);
const Color rojo = Color(0xFFB51F25);

/// Inicia de forma independiente la aplicación del PB03.
void main() {
  runApp(const MiAppPB03());
}

/// Configura el tema y abre directamente el inicio personalizado.
class MiAppPB03 extends StatelessWidget {
  const MiAppPB03({super.key});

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
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFF7F9FC),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
      home: const PantallaBienvenidaPB03(),
    );
  }
}


/// Pantalla de bienvenida independiente del PB03.
/// Mantiene la identidad visual de Daily Emergency y permite entrar al inicio.
class PantallaBienvenidaPB03 extends StatelessWidget {
  const PantallaBienvenidaPB03({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                        child: Icon(Icons.accessibility_new,
                            color: Colors.white, size: 17),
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
              _PasoBienvenidaPB03(
                numero: 1,
                titulo: 'Apoyos necesarios',
                descripcion: 'Visuales, auditivos, motores o cognitivos.',
              ),
              _PasoBienvenidaPB03(
                numero: 2,
                titulo: 'Forma de interacción',
                descripcion: 'Táctil, voz, gestos o controles externos.',
              ),
              _PasoBienvenidaPB03(
                numero: 3,
                titulo: 'Objetivos cotidianos',
                descripcion: 'Prioriza tareas, recordatorios y accesos rápidos.',
              ),
              _PasoBienvenidaPB03(
                numero: 4,
                titulo: 'Emergencia principal',
                descripcion: 'Elige cómo prefieres pedir ayuda.',
                emergencia: true,
              ),
              const SizedBox(height: 2),
              SizedBox(
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PantallaInicioPersonalizado(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.home_outlined, size: 17),
                  label: const Text('Ir a mi inicio'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: azul,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dibuja cada uno de los pasos de la bienvenida del PB03.
class _PasoBienvenidaPB03 extends StatelessWidget {
  final int numero;
  final String titulo;
  final String descripcion;
  final bool emergencia;

  const _PasoBienvenidaPB03({
    required this.numero,
    required this.titulo,
    required this.descripcion,
    this.emergencia = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color fondo = emergencia
        ? const Color(0xFFFFF1F1)
        : const Color(0xFFF0F5FF);
    final Color acento = emergencia ? rojo : azul;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: emergencia
            ? const Color(0xFFF5CCCC)
            : azulClaro),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: acento,
            child: Text('$numero',
                style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: TextStyle(
                  color: emergencia ? rojo : oscuro,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                )),
                const SizedBox(height: 3),
                Text(descripcion, style: const TextStyle(
                  fontSize: 10,
                  color: Colors.blueGrey,
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Representa una actividad de la pantalla de inicio personalizado.
class Actividad {
  final String titulo;
  final String descripcion;
  final IconData icono;
  final String tipo;
  bool completada;

  Actividad({
    required this.titulo,
    required this.descripcion,
    required this.icono,
    required this.tipo,
    this.completada = false,
  });
}

/// Muestra el inicio personalizado con apoyo visual y sus actividades.
class PantallaInicioPersonalizado extends StatefulWidget {
  const PantallaInicioPersonalizado({super.key});

  @override
  State<PantallaInicioPersonalizado> createState() =>
      _PantallaInicioPersonalizadoState();
}

class _PantallaInicioPersonalizadoState
    extends State<PantallaInicioPersonalizado> {
  /// Lista dinámica de actividades que se muestran en la pantalla.
  final List<Actividad> actividades = [
    Actividad(
      titulo: 'Transporte',
      descripcion: 'Prepara tu próximo trayecto.',
      icono: Icons.directions_bus_outlined,
      tipo: 'Audio',
    ),
    Actividad(
      titulo: 'Compras',
      descripcion: 'Escucha o lee tu lista.',
      icono: Icons.shopping_cart_outlined,
      tipo: 'Audio',
    ),
    Actividad(
      titulo: 'Recordatorios',
      descripcion: 'Consulta tus tareas del día.',
      icono: Icons.notifications_none,
      tipo: 'Audio',
    ),
  ];

  /// Cambia el estado de una actividad entre pendiente y completada.
  void _marcarCompletada(int index) {
    setState(() {
      actividades[index].completada = !actividades[index].completada;
    });

    final String mensaje = actividades[index].completada
        ? '${actividades[index].titulo} completado'
        : '${actividades[index].titulo} pendiente';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Elimina una actividad de la lista después de deslizar su tarjeta.
  void _eliminarActividad(int index) {
    final Actividad eliminada = actividades[index];

    setState(() {
      actividades.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${eliminada.titulo} eliminado'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Deshacer',
          onPressed: () {
            setState(() {
              actividades.insert(
                index.clamp(0, actividades.length).toInt(),
                eliminada,
              );
            });
          },
        ),
      ),
    );
  }

  /// Muestra un aviso informativo para las acciones aún no conectadas.
  void _mostrarAviso(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                children: [
                  // Tarjeta de emergencia con el contenido de la pantalla Figma.
                  Container(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3F3),
                      border: Border.all(color: const Color(0xFFDDA4A4)),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Expanded(
                              child: Text(
                                'Emergencia',
                                style: TextStyle(
                                  color: Color(0xFF8F3035),
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              'Tu opción principal',
                              style: TextStyle(
                                color: Color(0xFF8F3035),
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Tu opción para pedir ayuda.',
                          style: TextStyle(
                            color: Color(0xFF8F3035),
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Icon(
                          Icons.call_outlined,
                          color: Color(0xFF9E252B),
                          size: 17,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tu contacto de confianza',
                          style: TextStyle(
                            color: Color(0xFF8F3035),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Ayuda de la persona que elijas.',
                          style: TextStyle(
                            color: Color(0xFF8F3035),
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () => _mostrarAviso(
                              'Preparando llamada a tu apoyo.',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB51F25),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9),
                              ),
                            ),
                            child: const Text(
                              'Llamar a mi apoyo',
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 23),
                  const Text(
                    'Mi día',
                    style: TextStyle(
                      color: oscuro,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Apoyo visual · lectura y audio',
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2454C8),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Escuchar mi día',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _mostrarAviso(
                                'La lectura de audio estará disponible próximamente.',
                              ),
                              icon: const Icon(Icons.volume_up_outlined, size: 13),
                              label: const Text(
                                'Escuchar',
                                style: TextStyle(fontSize: 9),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: oscuro,
                                backgroundColor: Colors.white,
                                side: BorderSide.none,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                minimumSize: Size.zero,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Escucha tus recordatorios cuando quieras. '
                          'También puedes leerlos aquí.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Actividades cotidianas',
                    style: TextStyle(
                      color: oscuro,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (actividades.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 22),
                      child: Center(
                        child: Text(
                          'No tienes actividades pendientes.',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: actividades.length,
                      itemBuilder: (context, index) {
                        final Actividad actividad = actividades[index];

                        return Dismissible(
                          key: ValueKey(
                            '${actividad.titulo}_${actividad.hashCode}',
                          ),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 9),
                            padding: const EdgeInsets.only(right: 18),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: rojo,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.delete_outline,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (direction) {
                            _eliminarActividad(index);
                          },
                          child: Card(
                            margin: const EdgeInsets.only(bottom: 9),
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: Color(0xFFE8EDF4),
                              ),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => _marcarCompletada(index),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 35,
                                      height: 35,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF2F5FA),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        actividad.icono,
                                        color: oscuro,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            actividad.titulo,
                                            style: TextStyle(
                                              color: oscuro,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              decoration: actividad.completada
                                                  ? TextDecoration.lineThrough
                                                  : TextDecoration.none,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            actividad.completada
                                                ? 'Completado'
                                                : actividad.descripcion,
                                            style: const TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: actividad.completada
                                            ? const Color(0xFFE3F5EE)
                                            : const Color(0xFFE8FAF7),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        actividad.completada
                                            ? 'Hecho'
                                            : actividad.tipo,
                                        style: TextStyle(
                                          color: actividad.completada
                                              ? const Color(0xFF087F5B)
                                              : const Color(0xFF087F75),
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            Container(
              height: 57,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Color(0xFFE9EDF2)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ElementoNavegacion(
                    icono: Icons.home_outlined,
                    texto: 'Inicio',
                    seleccionado: true,
                    onTap: () {},
                  ),
                  _ElementoNavegacion(
                    icono: Icons.shield_outlined,
                    texto: 'Apoyos',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PantallaApoyos(),
                        ),
                      );
                    },
                  ),
                  _ElementoNavegacion(
                    icono: Icons.settings_outlined,
                    texto: 'Ajustes',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PantallaAjustes(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dibuja una opción de la barra de navegación inferior.
class _ElementoNavegacion extends StatelessWidget {
  final IconData icono;
  final String texto;
  final bool seleccionado;
  final VoidCallback onTap;

  const _ElementoNavegacion({
    required this.icono,
    required this.texto,
    this.seleccionado = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = seleccionado ? oscuro : Colors.blueGrey;

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 85,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, color: color, size: 19),
            const SizedBox(height: 2),
            Text(
              texto,
              style: TextStyle(
                color: color,
                fontSize: 9,
                fontWeight:
                    seleccionado ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Muestra los apoyos de accesibilidad configurados.
class PantallaApoyos extends StatelessWidget {
  const PantallaApoyos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apoyos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'Tus apoyos activos',
            style: TextStyle(
              color: oscuro,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.visibility_outlined, color: azul),
              title: Text('Visión'),
              subtitle: Text('Texto grande y alto contraste.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.directions_walk, color: azul),
              title: Text('Movilidad / destreza'),
              subtitle: Text('Controles amplios para facilitar el uso.'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Muestra ajustes accesibles con campos de entrada y estado dinámico.
class PantallaAjustes extends StatefulWidget {
  const PantallaAjustes({super.key});

  @override
  State<PantallaAjustes> createState() => _PantallaAjustesState();
}

class _PantallaAjustesState extends State<PantallaAjustes> {
  /// Guarda el nombre del contacto de confianza.
  final TextEditingController contactoController = TextEditingController();

  /// Guarda la preferencia de lectura de la aplicación.
  String tamanoTexto = 'Normal';

  /// Indica si se desea activar la guía por voz.
  bool guiaVoz = true;

  @override
  void dispose() {
    contactoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Personaliza tu experiencia',
            style: TextStyle(
              color: oscuro,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: contactoController,
            decoration: const InputDecoration(
              labelText: 'Contacto de confianza',
              hintText: 'Escribe el nombre de tu contacto',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: tamanoTexto,
            decoration: const InputDecoration(
              labelText: 'Tamaño del texto',
              prefixIcon: Icon(Icons.text_fields),
            ),
            items: const [
              DropdownMenuItem(value: 'Normal', child: Text('Normal')),
              DropdownMenuItem(value: 'Grande', child: Text('Grande')),
              DropdownMenuItem(value: 'Muy grande', child: Text('Muy grande')),
            ],
            onChanged: (valor) {
              if (valor != null) {
                setState(() => tamanoTexto = valor);
              }
            },
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Guía por voz'),
            subtitle: const Text('Activar indicaciones habladas.'),
            value: guiaVoz,
            onChanged: (valor) => setState(() => guiaVoz = valor),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 46,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Preferencias guardadas.')),
                );
              },
              child: const Text('Guardar preferencias'),
            ),
          ),
        ],
      ),
    );
  }
}
