/// Catálogo inicial de DEMOSTRACIÓN para poder probar la app sin internet.
///
/// Los precios son valores ilustrativos inventados para la demo: NO son
/// precios de mercado verificados. Se reemplazarán al importar catálogos
/// reales de materiales y mano de obra.
const demoPricesWarning =
    'No representan precios actuales verificados del mercado ecuatoriano.';

const demoDisclaimer = 'Datos de demostración. $demoPricesWarning';

const demoPriceSource = 'Catálogo de demostración de BuildAI';
const userPriceSource = 'Ingresado por el usuario';

class CatalogEntry {
  const CatalogEntry({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.unitPriceCents,
    required this.itemType,
  });

  final String id;
  final String name;
  final String category;
  final String unit;
  final int unitPriceCents;

  /// material | labor
  final String itemType;
}

const demoCatalog = [
  // Materiales
  CatalogEntry(
    id: 'm_cement',
    name: 'Cemento (saco 50 kg)',
    category: 'Estructura',
    unit: 'saco',
    unitPriceCents: 850,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_sand',
    name: 'Arena',
    category: 'Estructura',
    unit: 'm³',
    unitPriceCents: 1800,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_gravel',
    name: 'Grava',
    category: 'Cimentación',
    unit: 'm³',
    unitPriceCents: 2000,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_block',
    name: 'Bloque de hormigón',
    category: 'Mampostería',
    unit: 'u',
    unitPriceCents: 55,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_rebar',
    name: 'Varilla de acero 12 mm (12 m)',
    category: 'Estructura',
    unit: 'u',
    unitPriceCents: 1150,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_paint',
    name: 'Pintura látex (galón)',
    category: 'Acabados',
    unit: 'galón',
    unitPriceCents: 2800,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_ceramic',
    name: 'Cerámica de piso',
    category: 'Acabados',
    unit: 'm²',
    unitPriceCents: 1400,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_pipe',
    name: 'Tubería PVC 1/2" (3 m)',
    category: 'Instalaciones sanitarias',
    unit: 'u',
    unitPriceCents: 380,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_cable',
    name: 'Cable eléctrico #12 (rollo 100 m)',
    category: 'Instalaciones eléctricas',
    unit: 'rollo',
    unitPriceCents: 8500,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_outlet',
    name: 'Tomacorriente doble',
    category: 'Instalaciones eléctricas',
    unit: 'u',
    unitPriceCents: 220,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_switch',
    name: 'Interruptor simple',
    category: 'Instalaciones eléctricas',
    unit: 'u',
    unitPriceCents: 190,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_breaker',
    name: 'Breaker 20 A',
    category: 'Instalaciones eléctricas',
    unit: 'u',
    unitPriceCents: 650,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_door',
    name: 'Puerta interior',
    category: 'Acabados',
    unit: 'u',
    unitPriceCents: 9500,
    itemType: 'material',
  ),
  CatalogEntry(
    id: 'm_window',
    name: 'Ventana de aluminio y vidrio',
    category: 'Acabados',
    unit: 'm²',
    unitPriceCents: 7500,
    itemType: 'material',
  ),
  // Mano de obra
  CatalogEntry(
    id: 'l_excavation',
    name: 'Excavación',
    category: 'Mano de obra',
    unit: 'm³',
    unitPriceCents: 900,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_foundation',
    name: 'Cimentación (hormigón armado)',
    category: 'Mano de obra',
    unit: 'm³',
    unitPriceCents: 12000,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_structure',
    name: 'Estructura (hormigón armado)',
    category: 'Mano de obra',
    unit: 'm³',
    unitPriceCents: 16000,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_masonry',
    name: 'Albañilería (paredes)',
    category: 'Mano de obra',
    unit: 'm²',
    unitPriceCents: 800,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_electrical',
    name: 'Instalación eléctrica',
    category: 'Mano de obra',
    unit: 'punto',
    unitPriceCents: 1800,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_plumbing',
    name: 'Instalación sanitaria',
    category: 'Mano de obra',
    unit: 'punto',
    unitPriceCents: 2200,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_carpentry',
    name: 'Carpintería',
    category: 'Mano de obra',
    unit: 'm²',
    unitPriceCents: 3500,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_painting',
    name: 'Pintura (mano de obra)',
    category: 'Mano de obra',
    unit: 'm²',
    unitPriceCents: 350,
    itemType: 'labor',
  ),
  CatalogEntry(
    id: 'l_finishes',
    name: 'Acabados (enlucido y masillado)',
    category: 'Mano de obra',
    unit: 'm²',
    unitPriceCents: 600,
    itemType: 'labor',
  ),
];
