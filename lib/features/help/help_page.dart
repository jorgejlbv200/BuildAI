import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';

class _Topic {
  const _Topic(this.icon, this.title, this.body);

  final IconData icon;
  final String title;
  final String body;
}

const _topics = [
  _Topic(
    Icons.add_home_outlined,
    'Cómo crear un proyecto',
    '1. Toca Crear y llena el nombre, el tipo, la ubicación, las áreas y tu '
        'presupuesto disponible.\n'
        '2. Abre el proyecto y agrega los espacios (habitaciones, baños, '
        'sala…), el estilo y los acabados.\n'
        '3. Toca Presupuesto y agrega partidas a mano o desde el catálogo.\n'
        '4. Revisa el informe PDF y compártelo.',
  ),
  _Topic(
    Icons.calculate_outlined,
    'Cómo se calcula el presupuesto',
    'Cada partida es cantidad × precio unitario. La suma es el costo directo. '
        'A eso se suman los costos indirectos, luego los imprevistos (un % '
        'del costo directo más indirectos) y por último los impuestos (un % de '
        'todo lo anterior). El costo por m² es el total dividido para el área '
        'de construcción.\n\n'
        'Los precios del catálogo son datos de demostración, no precios '
        'actuales del mercado ecuatoriano. Usa precios de tus proveedores para '
        'una estimación real.',
  ),
  _Topic(
    Icons.compare_arrows,
    'Comparar y ajustar el presupuesto',
    'Comparar muestra cuánto cambiaría el total con acabados económicos, '
        'estándar o premium. Ajustar propone formas de ahorrar si te pasas de '
        'tu presupuesto. BuildAI nunca propone recortar la cimentación, la '
        'estructura ni las instalaciones.',
  ),
  _Topic(
    Icons.auto_awesome,
    'Cómo funciona la IA',
    'En esta versión la IA está en modo demostración: el diseño es una '
        'ilustración esquemática hecha con los datos de tu proyecto, y el '
        'asistente responde con reglas fijas. Todo está marcado como '
        'demostración. Cuando se conecte un servicio real, la app pedirá tu '
        'permiso antes de enviar fotos.',
  ),
  _Topic(
    Icons.cloud_off_outlined,
    'Uso sin internet',
    'Proyectos, presupuestos, fotos, catálogo y PDF funcionan sin conexión, '
        'porque todo se guarda en tu teléfono. Sin internet verás una barra '
        'que lo indica. Si desinstalas la app se borran los datos, porque '
        'todavía no hay copia en la nube.',
  ),
  _Topic(
    Icons.privacy_tip_outlined,
    'Privacidad',
    'BuildAI no envía tus proyectos ni tus fotos a ningún servidor: se '
        'guardan solo en este teléfono. No pide correo ni contraseña en modo '
        'invitado.\n\n'
        'Borrador provisional: este texto no es una política de privacidad '
        'definitiva y debe revisarse antes de publicar la app.',
  ),
  _Topic(
    Icons.gavel_outlined,
    'Términos y condiciones',
    'BuildAI da estimaciones para planificar. No es una cotización, un '
        'plano ni un cálculo estructural, y no sustituye a un arquitecto o '
        'ingeniero.\n\n'
        'Borrador provisional: no es un texto legal definitivo.',
  ),
];

const _faq = [
  (
    '¿Los precios son reales?',
    'No. El catálogo trae precios de demostración. Edita cada partida con '
        'los precios que te den tus proveedores.',
  ),
  (
    '¿Puedo usar BuildAI en otro teléfono?',
    'Todavía no: los datos están solo en este teléfono. La cuenta en la nube '
        'llegará en una próxima versión.',
  ),
  (
    '¿Cómo comparto mi presupuesto?',
    'En el presupuesto o en el informe PDF toca el botón de compartir y '
        'elige WhatsApp, correo u otra app.',
  ),
  (
    '¿Qué pasa si borro un proyecto?',
    'Deja de mostrarse. Sus fotos se pueden borrar después desde '
        'Almacenamiento para liberar espacio.',
  ),
];

/// Pantalla 32: ayuda y soporte.
class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Ayuda y soporte')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text('Preguntas frecuentes', style: text.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (final (q, a) in _faq)
                  ExpansionTile(
                    shape: const Border(),
                    title: Text(q),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(alignment: Alignment.centerLeft, child: Text(a)),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Guías', style: text.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (final t in _topics)
                  ExpansionTile(
                    shape: const Border(),
                    leading: Icon(t.icon, color: AppColors.blue),
                    title: Text(t.title),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(t.body),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'BuildAI · versión de desarrollo. Los datos de contacto de soporte '
            'se agregarán cuando la app se publique.',
            style: text.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
