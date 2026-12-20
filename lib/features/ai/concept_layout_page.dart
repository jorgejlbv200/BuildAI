import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import 'concept_layout.dart';

const _blockColors = {
  'bedroom': Color(0xFFDBEAFE),
  'bathroom': Color(0xFFCFFAFE),
  'living': Color(0xFFFFEDD5),
  'dining': Color(0xFFFEF3C7),
  'kitchen': Color(0xFFFDE68A),
  'garage': Color(0xFFE5E7EB),
  'laundry': Color(0xFFE0E7FF),
  'office': Color(0xFFEDE9FE),
  'storage': Color(0xFFF3F4F6),
  'balcony': Color(0xFFDCFCE7),
  'terrace': Color(0xFFD1FAE5),
};

/// Pantalla 16: distribución conceptual por bloques.
class ConceptLayoutPage extends ConsumerWidget {
  const ConceptLayoutPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final project = ref.watch(projectByIdProvider(projectId)).asData?.value;
    final spaces =
        ref.watch(projectSpacesProvider(projectId)).asData?.value ??
        const <ProjectSpace>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Distribución conceptual')),
      body: project == null
          ? const Center(child: CircularProgressIndicator())
          : _body(context, text, project, spaces),
    );
  }

  Widget _body(
    BuildContext context,
    TextTheme text,
    Project project,
    List<ProjectSpace> spaces,
  ) {
    final layout = buildConceptLayout({
      for (final s in spaces) s.spaceType: s.quantity,
    }, project.floors);
    final empty = layout.floors.every((f) => f.blocks.isEmpty);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Text(
          'Bloques con el área de referencia de cada espacio. Sirve para '
          'imaginar el tamaño, no para construir.',
          style: text.bodyMedium,
        ),
        const SizedBox(height: 12),
        if (empty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Agrega espacios (habitaciones, baños, sala…) en el detalle '
                'del proyecto para ver la distribución.',
              ),
            ),
          ),
        for (final floor in layout.floors)
          if (floor.blocks.isNotEmpty) ...[
            Text(
              layout.floors.length > 1
                  ? 'Piso ${floor.number} · ≈${floor.areaM2.round()} m²'
                  : 'Planta · ≈${floor.areaM2.round()} m²',
              style: text.titleMedium,
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: AspectRatio(
                  aspectRatio: floor.width / floor.depth,
                  child: CustomPaint(painter: _FloorPainter(floor)),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        if (layout.exterior.isNotEmpty) ...[
          Text('Exteriores', style: text.titleMedium),
          for (final e in layout.exterior)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.park_outlined),
              title: Text('${e.label} (${e.quantity})'),
              trailing: Text('≈${e.areaM2.round()} m²'),
            ),
        ],
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.orangeSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Esquema orientativo. No es un plano arquitectónico ni '
            'estructural, y no garantiza el cumplimiento de normas. Un '
            'arquitecto debe definir la distribución real.',
            style: TextStyle(color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}

class _FloorPainter extends CustomPainter {
  _FloorPainter(this.floor);

  final LayoutFloor floor;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / floor.width;
    final border = Paint()
      ..color = AppColors.navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final b in floor.blocks) {
      final r = Rect.fromLTWH(
        b.rect.left * scale,
        b.rect.top * scale,
        b.rect.width * scale,
        b.rect.height * scale,
      );
      canvas.drawRect(
        r,
        Paint()..color = _blockColors[b.key] ?? const Color(0xFFF1F5F9),
      );
      canvas.drawRect(r, border);
      final tp = TextPainter(
        text: TextSpan(
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 10),
          children: [
            TextSpan(
              text: '${b.label}\n',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(text: '≈${b.areaM2.round()} m²'),
          ],
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
        maxLines: 3,
        ellipsis: '…',
      )..layout(maxWidth: r.width - 4);
      tp.paint(
        canvas,
        Offset(r.center.dx - tp.width / 2, r.center.dy - tp.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(_FloorPainter old) => old.floor != floor;
}
