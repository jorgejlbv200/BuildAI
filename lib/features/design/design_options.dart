import 'package:flutter/material.dart';

/// Tipos de espacio que el usuario puede configurar.
///
/// [refAreaM2] es un área de REFERENCIA ILUSTRATIVA por unidad, usada solo para
/// advertir si la distribución parece no caber. No es un plano ni una norma.
/// [countsAsBuilt] indica si el espacio cuenta dentro del área construida
/// (el patio y el jardín son exteriores y no cuentan).
class SpaceType {
  const SpaceType(
    this.key,
    this.label,
    this.icon,
    this.refAreaM2,
    this.countsAsBuilt,
  );

  final String key;
  final String label;
  final IconData icon;
  final double refAreaM2;
  final bool countsAsBuilt;
}

const spaceTypes = [
  SpaceType('bedroom', 'Habitaciones', Icons.bed_outlined, 12, true),
  SpaceType('bathroom', 'Baños', Icons.bathtub_outlined, 4, true),
  SpaceType('living', 'Sala', Icons.weekend_outlined, 18, true),
  SpaceType('dining', 'Comedor', Icons.table_restaurant_outlined, 12, true),
  SpaceType('kitchen', 'Cocina', Icons.kitchen_outlined, 10, true),
  SpaceType('garage', 'Garaje', Icons.garage_outlined, 15, true),
  SpaceType('patio', 'Patio', Icons.yard_outlined, 20, false),
  SpaceType('balcony', 'Balcón', Icons.balcony_outlined, 6, true),
  SpaceType('terrace', 'Terraza', Icons.deck_outlined, 15, true),
  SpaceType(
    'laundry',
    'Lavandería',
    Icons.local_laundry_service_outlined,
    4,
    true,
  ),
  SpaceType('office', 'Oficina', Icons.work_outline, 9, true),
  SpaceType('garden', 'Jardín', Icons.park_outlined, 25, false),
  SpaceType('storage', 'Bodega', Icons.inventory_2_outlined, 4, true),
];

String spaceLabel(String key) {
  for (final s in spaceTypes) {
    if (s.key == key) return s.label;
  }
  return key;
}

/// Suma el área de referencia de los espacios que cuentan como construidos.
double estimateBuiltArea(Map<String, int> quantities) {
  var total = 0.0;
  for (final s in spaceTypes) {
    if (!s.countsAsBuilt) continue;
    total += s.refAreaM2 * (quantities[s.key] ?? 0);
  }
  return total;
}

class ArchitecturalStyle {
  const ArchitecturalStyle(this.key, this.label, this.description, this.traits);

  final String key;
  final String label;
  final String description;
  final List<String> traits;
}

const architecturalStyles = [
  ArchitecturalStyle(
    'modern',
    'Moderno',
    'Líneas rectas, grandes ventanales y volúmenes limpios.',
    ['Techos planos', 'Ventanales amplios', 'Espacios abiertos'],
  ),
  ArchitecturalStyle(
    'minimalist',
    'Minimalista',
    'Pocos elementos, colores neutros y mucha luz natural.',
    ['Formas simples', 'Paleta neutra', 'Sin ornamentos'],
  ),
  ArchitecturalStyle(
    'contemporary',
    'Contemporáneo',
    'Mezcla materiales y formas actuales con soluciones sostenibles.',
    ['Materiales mixtos', 'Fachadas con relieve', 'Eficiencia energética'],
  ),
  ArchitecturalStyle(
    'classic',
    'Clásico',
    'Simetría, proporciones tradicionales y detalles decorativos.',
    ['Simetría', 'Molduras', 'Techos inclinados'],
  ),
  ArchitecturalStyle(
    'industrial',
    'Industrial',
    'Estructura y materiales a la vista, inspirado en fábricas y lofts.',
    ['Hormigón visto', 'Metal', 'Techos altos'],
  ),
  ArchitecturalStyle(
    'rustic',
    'Rústico',
    'Materiales naturales y ambientes cálidos que se integran al paisaje.',
    ['Madera y piedra', 'Texturas naturales', 'Aleros amplios'],
  ),
  ArchitecturalStyle(
    'mediterranean',
    'Mediterráneo',
    'Paredes claras, arcos y patios pensados para el clima cálido.',
    ['Paredes blancas', 'Arcos', 'Teja de barro'],
  ),
  ArchitecturalStyle(
    'colonial',
    'Colonial',
    'Patios interiores, balcones y corredores de inspiración histórica.',
    ['Patio central', 'Balcones', 'Corredores con columnas'],
  ),
];

ArchitecturalStyle? styleByKey(String key) {
  for (final s in architecturalStyles) {
    if (s.key == key) return s;
  }
  return null;
}

const finishLevels = {
  'economy': 'Económico',
  'standard': 'Estándar',
  'premium': 'Premium',
};

String finishLabel(String key) => finishLevels[key] ?? key;

const facadeMaterials = [
  'Enlucido y pintura',
  'Ladrillo visto',
  'Hormigón visto',
  'Piedra',
  'Madera',
  'Fachada ventilada',
];

const roofTypes = [
  'Losa plana',
  'Teja',
  'Cubierta metálica',
  'Fibrocemento inclinado',
];

const exteriorColors = [
  'Blanco',
  'Gris',
  'Beige',
  'Negro',
  'Terracota',
  'Azul',
  'Verde',
];
