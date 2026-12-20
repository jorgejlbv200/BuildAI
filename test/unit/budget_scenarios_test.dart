import 'package:build_ai/core/budget/budget_calculator.dart';
import 'package:build_ai/core/budget/budget_scenarios.dart';
import 'package:flutter_test/flutter_test.dart';

BudgetLine line(
  String cat,
  int dollars, {
  double qty = 1,
  String unit = 'gl',
}) => BudgetLine(
  id: cat,
  category: cat,
  description: cat,
  quantity: qty,
  unit: unit,
  unitPriceCents: dollars * 100,
);

/// Casa Moderna Familiar: 120 m², total 88.000 con acabados estándar.
final casa = [
  line('Estructura', 42000),
  line('Mano de obra', 23000),
  line('Instalaciones eléctricas', 5000),
  line('Instalaciones sanitarias', 4000),
  line('Acabados', 8000),
  line('Otros gastos', 2000),
  line('Imprevistos', 4000),
];

const params = BudgetParams(areaM2: 120, availableBudgetCents: 8500000);

void main() {
  group('Comparador de escenarios', () {
    final scenarios = compareFinishScenarios(
      lines: casa,
      params: params,
      currentLevel: 'standard',
    );

    test('Calcula los tres niveles en orden', () {
      expect(scenarios.map((s) => s.level), ['economy', 'standard', 'premium']);
      expect(scenarios.map((s) => s.result.totalCents), [
        8600000,
        8800000,
        9200000,
      ]);
      expect(scenarios[1].isCurrent, isTrue);
    });

    test('Ahorro, variación y acabados frente al actual', () {
      expect(scenarios[0].diffVsCurrentCents, -200000);
      expect(scenarios[0].variationPercent, closeTo(-2.27, 0.01));
      expect(scenarios[2].diffVsCurrentCents, 400000);
      expect(scenarios[0].finishCents, 600000);
      expect(scenarios[2].finishCents, 1200000);
      expect(scenarios[1].diffVsCurrentCents, 0);
    });

    test('El modo rápido se muestra aparte y no altera el detallado', () {
      expect(scenarios[1].quickEstimateCents, 120 * 50000);
      expect(scenarios[1].result.totalCents, 8800000);
    });

    test('Si el actual es premium, el económico se calcula desde premium', () {
      final premiumCasa = linesForFinish(casa, from: 'standard', to: 'premium');
      final s = compareFinishScenarios(
        lines: premiumCasa,
        params: params,
        currentLevel: 'premium',
      );
      expect(s[0].finishCents, 600000);
      expect(s[2].isCurrent, isTrue);
    });

    test('Solo cambian las partidas de acabados', () {
      final eco = linesForFinish(casa, from: 'standard', to: 'economy');
      for (var i = 0; i < casa.length; i++) {
        if (casa[i].category == 'Acabados') continue;
        expect(eco[i].unitPriceCents, casa[i].unitPriceCents);
      }
    });
  });

  group('Optimizador', () {
    final a = analyzeOptimization(
      lines: casa,
      params: params,
      currentLevel: 'standard',
    );

    test('Diferencia y porcentaje excedido', () {
      expect(a.isOverBudget, isTrue);
      expect(a.overCents, 300000);
      expect(a.overPercent, closeTo(3.53, 0.01));
    });

    test('Ahorro estimado de cada alternativa', () {
      OptimizationOption of(OptimizationKind k) =>
          a.options.firstWhere((o) => o.kind == k);
      final finishes = of(OptimizationKind.finishes);
      expect(finishes.targetLevel, 'economy');
      expect(finishes.savingsCents, 200000);
      expect(finishes.canApply, isTrue);

      final area = of(OptimizationKind.area);
      expect(area.savingsCents, 880000);
      expect(area.newTotalCents, 7920000);

      final stages = of(OptimizationKind.stages);
      expect(stages.isDeferral, isTrue);
      expect(stages.savingsCents, 800000);
      expect(stages.canApply, isFalse);

      expect(of(OptimizationKind.decorative).savingsCents, isNull);
    });

    test('Con acabados económicos no propone bajar más el nivel', () {
      final r = analyzeOptimization(
        lines: casa,
        params: params,
        currentLevel: 'economy',
      );
      expect(r.options.any((o) => o.kind == OptimizationKind.finishes), false);
    });

    test('Sin presupuesto disponible no hay exceso', () {
      final r = analyzeOptimization(
        lines: casa,
        params: const BudgetParams(areaM2: 120, availableBudgetCents: 0),
        currentLevel: 'standard',
      );
      expect(r.overCents, 0);
      expect(r.isOverBudget, isFalse);
    });
  });

  test('Las piezas se redondean a enteros al reducir superficie', () {
    expect(scaleQuantity(line('Acabados', 1, qty: 10, unit: 'u'), 0.9), 9);
    expect(scaleQuantity(line('Acabados', 1, qty: 1, unit: 'u'), 0.9), 1);
    expect(scaleQuantity(line('Acabados', 1, qty: 3, unit: 'punto'), 0.9), 3);
    expect(
      scaleQuantity(line('Acabados', 1, qty: 12.345, unit: 'm²'), 0.9),
      11.11,
    );
  });
}
