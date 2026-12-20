import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/features/reports/budget_report.dart';

Project _project() {
  final now = DateTime(2026, 1, 1);
  return Project(
    id: 'p1',
    name: 'Casa Moderna Familiar',
    description: 'Vivienda de dos plantas',
    projectType: 'Casa',
    province: 'Pichincha',
    city: 'Quito',
    landAreaM2: 200,
    constructionAreaM2: 120,
    floors: 2,
    availableBudgetCents: 9000000,
    status: 'draft',
    createdAt: now,
    updatedAt: now,
    deletedAt: null,
    indirectCostCents: 0,
    contingencyRate: 0.05,
    taxRate: 0,
    architecturalStyle: '',
    finishLevel: 'standard',
    facadeMaterial: '',
    roofType: '',
    exteriorColor: '',
  );
}

BudgetItem _item(String category, String description, int dollars) {
  final now = DateTime(2026, 1, 1);
  return BudgetItem(
    id: description,
    projectId: 'p1',
    category: category,
    itemType: 'material',
    description: description,
    quantity: 10,
    unit: 'u',
    unitPriceCents: dollars * 100,
    priceSource: '',
    isDemoPrice: false,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  test('El informe genera un PDF válido con partidas', () async {
    final bytes = await buildBudgetReport(_project(), [
      _item('Cimentación', 'Cemento', 8),
      _item('Acabados', 'Pintura', 30),
    ]);
    expect(bytes.length, greaterThan(1000));
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });

  test('El informe se genera aunque no haya partidas', () async {
    final bytes = await buildBudgetReport(_project(), []);
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });

  test('El informe incluye la foto del proyecto si existe', () async {
    // PNG de 1x1 píxel.
    final png = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
    );
    final without = await buildBudgetReport(_project(), []);
    final withPhoto = await buildBudgetReport(
      _project(),
      [],
      coverImage: png,
      coverCaption: 'Frente del terreno',
    );
    expect(String.fromCharCodes(withPhoto.take(4)), '%PDF');
    expect(withPhoto.length, greaterThan(without.length));
  });
}
