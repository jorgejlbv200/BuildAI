import 'package:build_ai/core/ai/ai_assistant_service.dart';
import 'package:build_ai/core/ai/ai_providers.dart';
import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/database/providers.dart';
import 'package:build_ai/features/ai/assistant_page.dart';
import 'package:build_ai/features/ai/concept_layout_page.dart';
import 'package:build_ai/features/ai/design_assistant_page.dart';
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
  floors: 2,
  availableBudgetCents: 0,
  status: 'draft',
  createdAt: _now,
  updatedAt: _now,
  deletedAt: null,
  indirectCostCents: 0,
  contingencyRate: 0,
  taxRate: 0,
  architecturalStyle: 'modern',
  finishLevel: 'standard',
  facadeMaterial: '',
  roofType: '',
  exteriorColor: 'Blanco',
);

Widget _wrap(Widget child) => ProviderScope(
  overrides: [
    projectByIdProvider('p1').overrideWith((ref) => Stream.value(_project)),
    projectsStreamProvider.overrideWith((ref) => Stream.value([_project])),
    projectSpacesProvider('p1').overrideWith(
      (ref) => Stream.value(const [
        ProjectSpace(projectId: 'p1', spaceType: 'bedroom', quantity: 3),
        ProjectSpace(projectId: 'p1', spaceType: 'living', quantity: 1),
      ]),
    ),
    projectImagesProvider('p1').overrideWith((ref) => Stream.value(const [])),
    aiAssistantServiceProvider.overrideWithValue(
      const MockAiAssistantService(delay: Duration.zero),
    ),
  ],
  child: MaterialApp(home: child),
);

void main() {
  testWidgets('El asistente de diseño avisa que es demostración', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const DesignAssistantPage(projectId: 'p1')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Modo demostración'), findsOneWidget);
    expect(find.text('Moderno'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Generar ilustración de demostración'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Generar ilustración de demostración'), findsOneWidget);
  });

  testWidgets('La distribución dibuja los dos pisos', (tester) async {
    await tester.pumpWidget(_wrap(const ConceptLayoutPage(projectId: 'p1')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Piso 1'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Piso 2'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Piso 2'), findsOneWidget);
  });

  testWidgets('El asistente responde una pregunta sugerida', (tester) async {
    await tester.pumpWidget(_wrap(const AssistantPage()));
    await tester.pumpAndSettle();
    expect(find.textContaining('Asistente de demostración'), findsOneWidget);
    await tester.tap(find.text('¿Qué acabados puedo utilizar?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('tres niveles de acabados'), findsOneWidget);
  });
}
