import 'budget_calculator.dart';

/// Parámetros generales con los que se calcula un presupuesto.
class BudgetParams {
  const BudgetParams({
    required this.areaM2,
    required this.availableBudgetCents,
    this.indirectCostCents = 0,
    this.contingencyRate = 0,
    this.taxRate = 0,
  });

  final double areaM2;
  final int availableBudgetCents;
  final int indirectCostCents;
  final double contingencyRate;
  final double taxRate;

  BudgetParams withArea(double area) => BudgetParams(
    areaM2: area,
    availableBudgetCents: availableBudgetCents,
    indirectCostCents: indirectCostCents,
    contingencyRate: contingencyRate,
    taxRate: taxRate,
  );

  BudgetResult calculate(List<BudgetLine> lines) {
    return const BudgetCalculator().calculate(
      lines: lines,
      areaM2: areaM2,
      availableBudgetCents: availableBudgetCents,
      indirectCostCents: indirectCostCents,
      contingencyRate: contingencyRate,
      taxRate: taxRate,
    );
  }
}

/// Niveles de acabado en orden de menor a mayor costo.
const finishLevelOrder = ['economy', 'standard', 'premium'];

/// Factor de precio de las partidas de acabados según el nivel, relativo al
/// nivel estándar. VALORES DE DEMOSTRACIÓN: ilustran la diferencia entre
/// niveles, no son precios verificados del mercado.
const finishPriceFactors = {'economy': 0.75, 'standard': 1.0, 'premium': 1.5};

/// Costo referencial por m² del modo rápido, por nivel de acabado, en
/// centavos. VALORES DE DEMOSTRACIÓN.
const quickCostPerM2Cents = {
  'economy': 35000,
  'standard': 50000,
  'premium': 75000,
};

/// Categorías cuyo precio cambia con el nivel de acabado.
const finishCategories = {'Acabados'};

/// Categorías esenciales que el optimizador nunca propone recortar.
const protectedCategories = {
  'Cimentación',
  'Estructura',
  'Instalaciones eléctricas',
  'Instalaciones sanitarias',
};

/// Unidades que se cuentan por piezas y deben quedar en números enteros.
const _wholeUnits = {'u', 'unidad', 'punto', 'pieza'};

bool isFinishLine(BudgetLine l) => finishCategories.contains(l.category);

/// Cuánto cambia el precio de acabados al pasar de [from] a [to].
double finishScale(String from, String to) {
  final f = finishPriceFactors[from] ?? 1.0;
  final t = finishPriceFactors[to] ?? 1.0;
  return t / f;
}

/// Ajusta el precio unitario de las partidas de acabados al nivel [to].
List<BudgetLine> linesForFinish(
  List<BudgetLine> lines, {
  required String from,
  required String to,
}) {
  final scale = finishScale(from, to);
  return [
    for (final l in lines)
      isFinishLine(l)
          ? l.copyWith(unitPriceCents: (l.unitPriceCents * scale).round())
          : l,
  ];
}

/// Reduce las cantidades en proporción a una superficie menor.
/// Las partidas por piezas se redondean a enteros (mínimo 1).
List<BudgetLine> linesForArea(List<BudgetLine> lines, double factor) {
  return [
    for (final l in lines) l.copyWith(quantity: scaleQuantity(l, factor)),
  ];
}

double scaleQuantity(BudgetLine l, double factor) {
  final q = l.quantity * factor;
  if (_wholeUnits.contains(l.unit.trim().toLowerCase())) {
    final r = q.roundToDouble();
    return l.quantity >= 1 && r < 1 ? 1 : r;
  }
  return (q * 100).roundToDouble() / 100;
}

int finishCostCents(List<BudgetLine> lines) =>
    lines.where(isFinishLine).fold(0, (s, l) => s + l.subtotalCents);

class FinishScenario {
  const FinishScenario({
    required this.level,
    required this.result,
    required this.finishCents,
    required this.quickEstimateCents,
    required this.diffVsCurrentCents,
    required this.variationPercent,
    required this.isCurrent,
  });

  final String level;
  final BudgetResult result;

  /// Costo directo de las partidas de acabados en este escenario.
  final int finishCents;

  /// Estimación del modo rápido (área × costo referencial). Se muestra
  /// aparte: nunca se suma al presupuesto detallado.
  final int? quickEstimateCents;

  /// Total de este escenario menos el total actual (negativo = ahorro).
  final int diffVsCurrentCents;
  final double variationPercent;
  final bool isCurrent;
}

/// Calcula los escenarios Económico, Estándar y Premium a partir de las
/// partidas reales del proyecto, cambiando solo los precios de acabados.
List<FinishScenario> compareFinishScenarios({
  required List<BudgetLine> lines,
  required BudgetParams params,
  required String currentLevel,
}) {
  final current = finishPriceFactors.containsKey(currentLevel)
      ? currentLevel
      : 'standard';
  final currentTotal = params.calculate(lines).totalCents;
  return [
    for (final level in finishLevelOrder)
      () {
        final scenarioLines = linesForFinish(lines, from: current, to: level);
        final r = params.calculate(scenarioLines);
        final diff = r.totalCents - currentTotal;
        return FinishScenario(
          level: level,
          result: r,
          finishCents: finishCostCents(scenarioLines),
          quickEstimateCents: params.areaM2 > 0
              ? (params.areaM2 * quickCostPerM2Cents[level]!).round()
              : null,
          diffVsCurrentCents: diff,
          variationPercent: currentTotal > 0 ? diff / currentTotal * 100 : 0,
          isCurrent: level == current,
        );
      }(),
  ];
}

enum OptimizationKind { finishes, area, stages, decorative, equivalents }

class OptimizationOption {
  const OptimizationOption({
    required this.kind,
    required this.title,
    required this.description,
    this.savingsCents,
    this.newTotalCents,
    this.targetLevel,
    this.areaFactor,
    this.canApply = false,
    this.isDeferral = false,
  });

  final OptimizationKind kind;
  final String title;
  final String description;

  /// Ahorro estimado; nulo si la recomendación no tiene un monto calculable.
  final int? savingsCents;
  final int? newTotalCents;
  final String? targetLevel;
  final double? areaFactor;

  /// Si la app puede aplicar el cambio sobre las partidas.
  final bool canApply;

  /// El monto no se ahorra: se pospone para una etapa posterior.
  final bool isDeferral;
}

class OptimizationAnalysis {
  const OptimizationAnalysis({
    required this.totalCents,
    required this.availableCents,
    required this.overCents,
    required this.overPercent,
    required this.options,
  });

  final int totalCents;
  final int availableCents;

  /// Cuánto se excede el total del disponible (0 si alcanza).
  final int overCents;
  final double overPercent;
  final List<OptimizationOption> options;

  bool get isOverBudget => overCents > 0;
}

/// Propone alternativas de reducción con su ahorro estimado. Nunca recorta
/// partidas de [protectedCategories] por separado.
OptimizationAnalysis analyzeOptimization({
  required List<BudgetLine> lines,
  required BudgetParams params,
  required String currentLevel,
  double areaFactor = 0.9,
}) {
  final base = params.calculate(lines);
  final total = base.totalCents;
  final available = params.availableBudgetCents;
  final over = available > 0 && total > available ? total - available : 0;
  final options = <OptimizationOption>[];

  // 1. Acabados más económicos.
  final current = finishPriceFactors.containsKey(currentLevel)
      ? currentLevel
      : 'standard';
  final idx = finishLevelOrder.indexOf(current);
  if (idx > 0 && lines.any(isFinishLine)) {
    final target = finishLevelOrder[idx - 1];
    final r = params.calculate(
      linesForFinish(lines, from: current, to: target),
    );
    options.add(
      OptimizationOption(
        kind: OptimizationKind.finishes,
        title: 'Cambiar acabados',
        description:
            'Usa el nivel ${_levelName(target).toLowerCase()} en las partidas '
            'de Acabados. La estructura y las instalaciones no cambian.',
        savingsCents: total - r.totalCents,
        newTotalCents: r.totalCents,
        targetLevel: target,
        canApply: true,
      ),
    );
  }

  // 2. Superficie menor.
  if (lines.isNotEmpty && params.areaM2 > 0 && areaFactor < 1) {
    final newArea = params.areaM2 * areaFactor;
    final r = params
        .withArea(newArea)
        .calculate(linesForArea(lines, areaFactor));
    final pct = ((1 - areaFactor) * 100).round();
    options.add(
      OptimizationOption(
        kind: OptimizationKind.area,
        title: 'Ajustar superficie',
        description:
            'Construir un $pct % menos (${_m2(newArea)} m² en lugar de '
            '${_m2(params.areaM2)} m²). Las cantidades bajan en la misma '
            'proporción; la calidad estructural se mantiene.',
        savingsCents: total - r.totalCents,
        newTotalCents: r.totalCents,
        areaFactor: areaFactor,
        canApply: true,
      ),
    );
  }

  // 3. Construir por etapas: los acabados se dejan para después.
  final withoutFinishes = lines.where((l) => !isFinishLine(l)).toList();
  if (withoutFinishes.length < lines.length && withoutFinishes.isNotEmpty) {
    final r = params.calculate(withoutFinishes);
    options.add(
      OptimizationOption(
        kind: OptimizationKind.stages,
        title: 'Construir por etapas',
        description:
            'Primera etapa: obra gris, estructura e instalaciones. Los '
            'acabados se hacen después, cuando tengas el dinero.',
        savingsCents: total - r.totalCents,
        newTotalCents: r.totalCents,
        isDeferral: true,
      ),
    );
  }

  // 4 y 5. Recomendaciones sin monto calculable.
  options.add(
    const OptimizationOption(
      kind: OptimizationKind.decorative,
      title: 'Simplificar elementos decorativos',
      description:
          'Menos molduras, formas más simples en fachada y cubierta. El '
          'ahorro depende del diseño final.',
    ),
  );
  options.add(
    const OptimizationOption(
      kind: OptimizationKind.equivalents,
      title: 'Comparar materiales equivalentes',
      description:
          'Pide al menos tres cotizaciones de los materiales más caros y '
          'elige equivalentes con la misma norma técnica.',
    ),
  );

  return OptimizationAnalysis(
    totalCents: total,
    availableCents: available,
    overCents: over,
    overPercent: over > 0 ? over / available * 100 : 0,
    options: options,
  );
}

String _levelName(String level) => switch (level) {
  'economy' => 'Económico',
  'premium' => 'Premium',
  _ => 'Estándar',
};

String _m2(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
