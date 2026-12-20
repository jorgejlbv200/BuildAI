import 'dart:math' as math;
import 'dart:ui';

import '../design/design_options.dart';

/// Bloque de un espacio en la distribución conceptual (medidas en metros).
class LayoutBlock {
  const LayoutBlock({
    required this.key,
    required this.label,
    required this.areaM2,
    required this.rect,
  });

  final String key;
  final String label;
  final double areaM2;
  final Rect rect;
}

class LayoutFloor {
  const LayoutFloor({required this.number, required this.blocks});

  final int number;
  final List<LayoutBlock> blocks;

  double get width => blocks.fold(0, (m, b) => math.max(m, b.rect.right));
  double get depth => blocks.fold(0, (m, b) => math.max(m, b.rect.bottom));
  double get areaM2 => blocks.fold(0, (s, b) => s + b.areaM2);
}

class ConceptLayout {
  const ConceptLayout({required this.floors, required this.exterior});

  final List<LayoutFloor> floors;

  /// Espacios exteriores (patio, jardín): no se dibujan dentro de la casa.
  final List<({String label, int quantity, double areaM2})> exterior;
}

const _upstairs = {'bedroom', 'office', 'balcony', 'terrace'};
const _rowDepth = 4.0;

/// Reparte los espacios por piso en bloques rectangulares con el área de
/// referencia de cada tipo. Es un esquema orientativo, NO un plano.
ConceptLayout buildConceptLayout(Map<String, int> quantities, int floors) {
  final levels = floors.clamp(1, 3);
  final perFloor = List.generate(levels, (_) => <(SpaceType, int)>[]);
  final exterior = <({String label, int quantity, double areaM2})>[];

  for (final type in spaceTypes) {
    final qty = quantities[type.key] ?? 0;
    if (qty <= 0) continue;
    if (!type.countsAsBuilt) {
      exterior.add((
        label: type.label,
        quantity: qty,
        areaM2: type.refAreaM2 * qty,
      ));
      continue;
    }
    for (var i = 0; i < qty; i++) {
      var floor = 0;
      if (levels > 1) {
        if (type.key == 'terrace') {
          floor = levels - 1;
        } else if (_upstairs.contains(type.key)) {
          floor = 1;
        } else if (type.key == 'bathroom' && i > 0) {
          floor = 1;
        }
      }
      perFloor[floor].add((type, i + 1));
    }
  }

  return ConceptLayout(
    floors: [
      for (var f = 0; f < levels; f++)
        LayoutFloor(number: f + 1, blocks: _pack(perFloor[f])),
    ],
    exterior: exterior,
  );
}

List<LayoutBlock> _pack(List<(SpaceType, int)> spaces) {
  if (spaces.isEmpty) return const [];
  final total = spaces.fold<double>(0, (s, e) => s + e.$1.refAreaM2);
  final widest = spaces.fold<double>(
    0,
    (m, e) => math.max(m, e.$1.refAreaM2 / _rowDepth),
  );
  final maxWidth = math.max(widest, math.sqrt(total) * 1.3);
  final blocks = <LayoutBlock>[];
  var x = 0.0;
  var y = 0.0;
  for (final (type, n) in spaces) {
    final w = type.refAreaM2 / _rowDepth;
    if (x > 0 && x + w > maxWidth + 0.01) {
      x = 0;
      y += _rowDepth;
    }
    final count = spaces.where((e) => e.$1.key == type.key).length;
    blocks.add(
      LayoutBlock(
        key: type.key,
        label: count > 1 ? '${_singular(type)} $n' : _singular(type),
        areaM2: type.refAreaM2,
        rect: Rect.fromLTWH(x, y, w, _rowDepth),
      ),
    );
    x += w;
  }
  return blocks;
}

String _singular(SpaceType t) => switch (t.key) {
  'bedroom' => 'Habitación',
  'bathroom' => 'Baño',
  _ => t.label,
};
