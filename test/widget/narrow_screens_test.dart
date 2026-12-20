import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/database/providers.dart';
import 'package:build_ai/features/budget/budget_comparison_page.dart';
import 'package:build_ai/features/budget/budget_optimization_page.dart';
import 'package:build_ai/features/budget/budget_page.dart';
import 'package:build_ai/features/ai/design_result_page.dart';
import 'package:build_ai/features/home/home_page.dart';
import 'package:build_ai/features/projects/project_detail_page.dart';
import 'package:build_ai/features/storage/storage_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2026, 1, 1);
final _project = Project(
  id: 'p1',
  name: 'Casa de prueba con un nombre bastante largo',
  description: '',
  projectType: 'Casa',
  province: 'Pichincha',
  city: 'Quito',
  landAreaM2: 200,
  constructionAreaM2: 170,
  floors: 2,
  availableBudgetCents: 200000,
  status: 'draft',
  createdAt: _now,
  updatedAt: _now,
  deletedAt: null,
  indirectCostCents: 0,
  contingencyRate: 0.1,
  taxRate: 0.15,
  architecturalStyle: 'modern',
  finishLevel: 'premium',
  facadeMaterial: '',
  roofType: '',
  exteriorColor: '',
);

BudgetItem _item(String id, String cat, String desc) => BudgetItem(
  id: id,
  projectId: 'p1',
  category: cat,
  itemType: 'material',
  description: desc,
  quantity: 12345.5,
  unit: 'm²',
  unitPriceCents: 987654,
  priceSource: '',
  isDemoPrice: true,
  createdAt: _now,
  updatedAt: _now,
);

final _design = AiDesign(
  id: 'd1',
  projectId: 'p1',
  userDescription: '',
  prompt: 'p',
  summary: 'Ilustración de demostración basada en tu proyecto.',
  architecturalStyle: 'modern',
  isDemo: true,
  imageFileName: null,
  createdAt: _now,
);

final _items = [
  _item(
    'a',
    'Instalaciones sanitarias',
    'Tubería PVC 1/2" (3 m) de alta presión',
  ),
  _item('b', 'Acabados', 'Ventana de aluminio y vidrio templado grande'),
];

Widget _wrap(Widget child) => ProviderScope(
  overrides: [
    projectByIdProvider('p1').overrideWith((ref) => Stream.value(_project)),
    budgetItemsProvider('p1').overrideWith((ref) => Stream.value(_items)),
    projectsStreamProvider.overrideWith((ref) => Stream.value([_project])),
    projectSpacesProvider('p1').overrideWith(
      (ref) => Stream.value(const [
        ProjectSpace(projectId: 'p1', spaceType: 'bedroom', quantity: 3),
        ProjectSpace(projectId: 'p1', spaceType: 'bathroom', quantity: 2),
      ]),
    ),
    projectImagesProvider('p1').overrideWith((ref) => Stream.value(const [])),
    projectDesignsProvider('p1').overrideWith((ref) => Stream.value([_design])),
    designByIdProvider('d1').overrideWith((ref) => Stream.value(_design)),
    imagesUsageProvider.overrideWith(
      (ref) => Stream.value((count: 3, bytes: 5000000)),
    ),
  ],
  child: MaterialApp(home: child),
);

void main() {
  final pages = <String, Widget>{
    'presupuesto': const BudgetPage(projectId: 'p1'),
    'comparador': const BudgetComparisonPage(projectId: 'p1'),
    'optimizador': const BudgetOptimizationPage(projectId: 'p1'),
    'almacenamiento': const StoragePage(),
    'detalle del proyecto': const ProjectDetailPage(projectId: 'p1'),
    'resultado de diseño': const DesignResultPage(
      projectId: 'p1',
      designId: 'd1',
    ),
    'inicio': const Scaffold(body: HomePage()),
  };
  for (final e in pages.entries) {
    testWidgets('${e.key} no se desborda en un teléfono angosto', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({'display_name': 'Ana'});
      await tester.pumpWidget(_wrap(e.value));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
