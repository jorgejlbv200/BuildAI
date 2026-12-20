import 'package:build_ai/app/app.dart';
import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/database/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _startApp(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(800, 3000);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        projectsStreamProvider.overrideWith((ref) => Stream.value(<Project>[])),
      ],
      child: const BuildAiApp(),
    ),
  );
  expect(find.text('BuildAI'), findsOneWidget);
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Splash lleva al inicio con la barra de 5 opciones', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarding_done': true});
    await _startApp(tester);

    expect(find.text('Crear nuevo proyecto'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Presupuestos'), findsOneWidget);
    expect(find.textContaining('Aún no tienes proyectos'), findsOneWidget);
  });

  testWidgets('La primera vez muestra la introducción y se puede omitir', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _startApp(tester);

    expect(find.text('Imagina tu futura construcción'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();
    expect(find.text('Conoce cuánto necesitas invertir'), findsOneWidget);
    await tester.tap(find.text('Omitir'));
    await tester.pumpAndSettle();
    expect(find.text('Crear nuevo proyecto'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('onboarding_done'), isTrue);
  });

  testWidgets('El nombre guardado aparece en el saludo', (tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarding_done': true,
      'display_name': 'Ana',
    });
    await _startApp(tester);
    expect(find.text('Hola, Ana'), findsOneWidget);
  });
}
