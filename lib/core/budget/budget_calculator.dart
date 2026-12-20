class BudgetLine {
  const BudgetLine({
    required this.category,
    required this.description,
    required this.quantity,
    required this.unitPriceCents,
    this.id = '',
    this.unit = '',
  });

  /// Identificador de la partida guardada (vacío en cálculos sueltos).
  final String id;
  final String unit;
  final String category;
  final String description;
  final double quantity;
  final int unitPriceCents;

  int get subtotalCents => (quantity * unitPriceCents).round();

  BudgetLine copyWith({double? quantity, int? unitPriceCents}) => BudgetLine(
    id: id,
    unit: unit,
    category: category,
    description: description,
    quantity: quantity ?? this.quantity,
    unitPriceCents: unitPriceCents ?? this.unitPriceCents,
  );
}

class BudgetResult {
  const BudgetResult({
    required this.directCostCents,
    required this.indirectCostCents,
    required this.contingencyCents,
    required this.taxCents,
    required this.totalCents,
    required this.costPerM2Cents,
    required this.differenceCents,
  });

  final int directCostCents;
  final int indirectCostCents;
  final int contingencyCents;
  final int taxCents;
  final int totalCents;
  final int? costPerM2Cents;
  final int differenceCents;
}

/// Calculo determinista. Todos los montos en centavos enteros (sin doubles).
class BudgetCalculator {
  const BudgetCalculator();

  BudgetResult calculate({
    required List<BudgetLine> lines,
    required double areaM2,
    required int availableBudgetCents,
    int indirectCostCents = 0,
    double contingencyRate = 0,
    double taxRate = 0,
  }) {
    if (indirectCostCents < 0 || contingencyRate < 0 || taxRate < 0) {
      throw ArgumentError('Los valores no pueden ser negativos.');
    }
    if (availableBudgetCents < 0) {
      throw ArgumentError('El presupuesto disponible no puede ser negativo.');
    }
    for (final l in lines) {
      if (l.quantity < 0 || l.unitPriceCents < 0) {
        throw ArgumentError('Cantidad y precio no pueden ser negativos.');
      }
    }

    final direct = lines.fold<int>(0, (s, l) => s + l.subtotalCents);
    final base = direct + indirectCostCents;
    final contingency = (base * contingencyRate).round();
    final tax = ((base + contingency) * taxRate).round();
    final total = base + contingency + tax;
    final perM2 = areaM2 > 0 ? (total / areaM2).round() : null;

    return BudgetResult(
      directCostCents: direct,
      indirectCostCents: indirectCostCents,
      contingencyCents: contingency,
      taxCents: tax,
      totalCents: total,
      costPerM2Cents: perM2,
      differenceCents: availableBudgetCents - total,
    );
  }
}
