import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/database/providers.dart';
import 'package:build_ai/features/budget/budget_comparison_page.dart';
import 'package:build_ai/features/budget/budget_optimization_page.dart';
import 'package:build_ai/features/budget/budget_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2026, 1, 1);

final _project = Project(
  id: 'p1',
  name: 'Casa de prueba',
  description: '',
  projectType: 'Casa',
  province: '',
  city: '',
  landAreaM2: 200,
  constructionAreaM2: 120,
  floors: 1,
  availableBudgetCents: 1000000,
  status: 'draft',
  createdAt: _now,
  updatedAt: _now,
  deletedAt: null,
  indirectCostCents: 0,
  contingencyRate: 0.1,
  taxRate: 0,
  architecturalStyle: '',
  finishLevel: 'standard',
  facadeMaterial: '',
  roofType: '',
  exteriorColor: '',
);

BudgetItem _item(String id, String category, double qty, int cents) =>
    BudgetItem(
      id: id,
      projectId: 'p1',
      category: category,
      itemType: 'material',
      description: 'Partida $id',
      quantity: qty,
      unit: 'm²',
      unitPriceCents: cents,
      priceSource: '',
      isDemoPrice: false,
      createdAt: _now,
      updatedAt: _now,
    );

final _items = [
  _item('a', 'Estructura', 100, 8500),
  _item('b', 'Acabados', 50, 1400),
];

Widget _wrap(Widget child) => ProviderScope(
  overrides: [
    projectByIdProvider('p1').overrideWith((ref) => Stream.value(_project)),
    budgetItemsProvider('p1').overrideWith((ref) => Stream.value(_items)),
  ],
  child: MaterialApp(home: child),
);

void main() {
  testWidgets('El presupuesto muestra Comparar y Ajustar', (tester) async {
    await tester.pumpWidget(_wrap(const BudgetPage(projectId: 'p1')));
    await tester.pumpAndSettle();
    expect(find.text('Comparar'), findsOneWidget);
    expect(find.text('Ajustar'), findsOneWidget);
  });

  testWidgets('El comparador muestra los tres niveles', (tester) async {
    await tester.pumpWidget(_wrap(const BudgetComparisonPage(projectId: 'p1')));
    await tester.pumpAndSettle();
    expect(find.text('Económico'), findsWidgets);
    expect(find.text('Actual'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Diferencias en acabados'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Diferencias en acabados'), findsOneWidget);
  });

  testWidgets('El optimizador muestra el exceso y permite descartar', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const BudgetOptimizationPage(projectId: 'p1')),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Te excedes por'), findsOneWidget);
    expect(find.text('Cambiar acabados'), findsOneWidget);
    await tester.tap(find.text('Descartar').first);
    await tester.pumpAndSettle();
    expect(find.text('Cambiar acabados'), findsNothing);
    await tester.scrollUntilVisible(
      find.text('Mostrar alternativas descartadas'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Mostrar alternativas descartadas'), findsOneWidget);
  });
}
