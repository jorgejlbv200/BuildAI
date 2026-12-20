import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/utils/number_format.dart';
import 'package:build_ai/features/budget/budget_summary.dart';

Project project({
  double area = 120,
  int available = 9000000,
  int indirect = 0,
  double contingency = 0,
  double tax = 0,
}) {
  final now = DateTime(2026, 1, 1);
  return Project(
    id: 'p1',
    name: 'Casa Moderna Familiar',
    description: '',
    projectType: 'Casa',
    province: '',
    city: '',
    landAreaM2: 0,
    constructionAreaM2: area,
    floors: 1,
    availableBudgetCents: available,
    status: 'draft',
    createdAt: now,
    updatedAt: now,
    deletedAt: null,
    indirectCostCents: indirect,
    contingencyRate: contingency,
    taxRate: tax,
    architecturalStyle: '',
    finishLevel: 'standard',
    facadeMaterial: '',
    roofType: '',
    exteriorColor: '',
  );
}

BudgetItem item(String category, int dollars, {double qty = 1}) {
  final now = DateTime(2026, 1, 1);
  return BudgetItem(
    id: '$category$dollars',
    projectId: 'p1',
    category: category,
    itemType: 'material',
    description: category,
    quantity: qty,
    unit: 'u',
    unitPriceCents: dollars * 100,
    priceSource: '',
    isDemoPrice: false,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  test('Las partidas guardadas dan 88.000 y 733,33 por m2', () {
    final items = [
      item('Materiales', 42000),
      item('Mano de obra', 23000),
      item('Instalaciones eléctricas', 5000),
      item('Instalaciones sanitarias', 4000),
      item('Acabados', 8000),
      item('Otros gastos', 2000),
      item('Imprevistos', 4000),
    ];
    final r = computeProjectBudget(project(), items);
    expect(r.totalCents, 8800000);
    expect(r.costPerM2Cents, 73333);
    expect(r.differenceCents, 200000);
  });

  test('Imprevistos e impuestos del proyecto se aplican', () {
    final r = computeProjectBudget(project(contingency: 0.10, tax: 0.15), [
      item('Materiales', 1000),
    ]);
    expect(r.totalCents, 126500);
  });

  test('Sin partidas el total es cero', () {
    final r = computeProjectBudget(project(), []);
    expect(r.totalCents, 0);
  });

  test('Subtotales por categoría, de mayor a menor', () {
    final map = subtotalsByCategory([
      item('Acabados', 10),
      item('Estructura', 50, qty: 2),
      item('Acabados', 5),
    ]);
    expect(map.keys.toList(), ['Estructura', 'Acabados']);
    expect(map['Estructura'], 10000);
    expect(map['Acabados'], 1500);
  });

  test('Formato de porcentaje y cantidad', () {
    expect(formatPercent(0.07), '7');
    expect(formatPercent(0.075), '7.5');
    expect(formatPercent(0), '0');
    expect(formatQuantity(3), '3');
    expect(formatQuantity(2.5), '2.5');
  });
}
