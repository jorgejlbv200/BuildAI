import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/features/budget/budget_item_form.dart';
import 'package:build_ai/features/catalog/demo_catalog.dart';

void main() {
  test('Los identificadores del catálogo no se repiten', () {
    final ids = demoCatalog.map((e) => e.id).toSet();
    expect(ids.length, demoCatalog.length);
  });

  test('Cada entrada tiene precio válido, categoría y tipo conocidos', () {
    for (final e in demoCatalog) {
      expect(e.unitPriceCents, greaterThan(0), reason: e.name);
      expect(budgetCategories, contains(e.category), reason: e.name);
      expect(['material', 'labor'], contains(e.itemType), reason: e.name);
    }
  });

  test('Incluye los materiales iniciales pedidos', () {
    final names = demoCatalog.map((e) => e.name.toLowerCase()).join('|');
    for (final m in [
      'cemento',
      'arena',
      'grava',
      'bloque',
      'varilla',
      'pintura',
      'cerámica',
      'tubería',
      'cable',
      'tomacorriente',
      'interruptor',
      'breaker',
      'puerta',
      'ventana',
    ]) {
      expect(names, contains(m));
    }
  });

  test('El aviso de demostración está presente', () {
    expect(demoDisclaimer, contains('Datos de demostración'));
    expect(demoDisclaimer, contains('mercado ecuatoriano'));
  });
}
