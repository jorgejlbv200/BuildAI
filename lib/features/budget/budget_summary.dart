import '../../core/budget/budget_calculator.dart';
import '../../core/budget/budget_scenarios.dart';
import '../../core/database/app_database.dart';

/// Calcula el presupuesto de un proyecto a partir de sus partidas guardadas.
/// Toda la aritmética monetaria la hace [BudgetCalculator] (centavos enteros).
BudgetResult computeProjectBudget(Project project, List<BudgetItem> items) {
  return projectBudgetParams(project).calculate(budgetLinesFor(items));
}

/// Convierte las partidas guardadas en líneas para el motor de cálculo.
List<BudgetLine> budgetLinesFor(List<BudgetItem> items) => [
  for (final i in items)
    BudgetLine(
      id: i.id,
      unit: i.unit,
      category: i.category,
      description: i.description,
      quantity: i.quantity,
      unitPriceCents: i.unitPriceCents,
    ),
];

/// Parámetros de cálculo (área, disponible, indirectos, tasas) del proyecto.
BudgetParams projectBudgetParams(Project project) => BudgetParams(
  areaM2: project.constructionAreaM2,
  availableBudgetCents: project.availableBudgetCents,
  indirectCostCents: project.indirectCostCents,
  contingencyRate: project.contingencyRate,
  taxRate: project.taxRate,
);

/// Subtotal directo por categoría, ordenado de mayor a menor.
Map<String, int> subtotalsByCategory(List<BudgetItem> items) {
  final map = <String, int>{};
  for (final i in items) {
    final cents = (i.quantity * i.unitPriceCents).round();
    map[i.category] = (map[i.category] ?? 0) + cents;
  }
  final entries = map.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return {for (final e in entries) e.key: e.value};
}
