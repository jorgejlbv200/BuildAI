import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/core/budget/budget_calculator.dart';

BudgetLine line(String cat, int dollars) => BudgetLine(
  category: cat,
  description: cat,
  quantity: 1,
  unitPriceCents: dollars * 100,
);

void main() {
  const calc = BudgetCalculator();

  test('Casa Moderna Familiar: total 88.000 y 733,33 por m2', () {
    final r = calc.calculate(
      lines: [
        line('Materiales', 42000),
        line('Mano de obra', 23000),
        line('Electricas', 5000),
        line('Sanitarias', 4000),
        line('Acabados', 8000),
        line('Otros', 2000),
        line('Imprevistos', 4000),
      ],
      areaM2: 120,
      availableBudgetCents: 90000 * 100,
    );
    expect(r.totalCents, 8800000);
    expect(r.costPerM2Cents, 73333);
    expect(r.differenceCents, 200000);
  });

  test('Imprevistos e impuestos por porcentaje', () {
    final r = calc.calculate(
      lines: [line('Materiales', 1000)],
      areaM2: 10,
      availableBudgetCents: 0,
      contingencyRate: 0.10,
      taxRate: 0.15,
    );
    expect(r.contingencyCents, 10000);
    expect(r.taxCents, 16500);
    expect(r.totalCents, 126500);
  });

  test('Area cero no divide por cero', () {
    final r = calc.calculate(
      lines: [line('Materiales', 100)],
      areaM2: 0,
      availableBudgetCents: 0,
    );
    expect(r.costPerM2Cents, isNull);
  });

  test('Valores negativos lanzan error', () {
    expect(
      () => calc.calculate(
        lines: [
          const BudgetLine(
            category: 'x',
            description: 'x',
            quantity: -1,
            unitPriceCents: 100,
          ),
        ],
        areaM2: 10,
        availableBudgetCents: 0,
      ),
      throwsArgumentError,
    );
  });
}
