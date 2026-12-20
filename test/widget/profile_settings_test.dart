import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/core/database/providers.dart';
import 'package:build_ai/core/settings/app_settings.dart';
import 'package:build_ai/features/help/help_page.dart';
import 'package:build_ai/features/profile/profile_page.dart';
import 'package:build_ai/features/settings/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) => ProviderScope(
  overrides: [
    projectsStreamProvider.overrideWith((ref) => Stream.value(<Project>[])),
    projectsWithBudgetProvider.overrideWith((ref) => Stream.value(0)),
  ],
  child: MaterialApp(home: Scaffold(body: child)),
);

void main() {
  testWidgets('El perfil invitado se puede renombrar', (tester) async {
    SharedPreferences.setMockInitialValues({});
    // Teléfono angosto (360 x 740) para detectar desbordes.
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_wrap(const ProfilePage()));
    await tester.pumpAndSettle();
    expect(find.text('Invitado'), findsOneWidget);
    expect(find.text('Perfil invitado · sin correo'), findsOneWidget);

    await tester.tap(find.byTooltip('Editar nombre'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Ana');
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Ana'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('display_name'), 'Ana');
  });

  testWidgets('El tema elegido se guarda', (tester) async {
    SharedPreferences.setMockInitialValues({});
    late WidgetRef ref;
    await tester.pumpWidget(
      _wrap(
        Consumer(
          builder: (context, r, _) {
            ref = r;
            return const SettingsPage();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tema oscuro'));
    await tester.pumpAndSettle();
    expect(ref.read(settingsProvider).themeMode, ThemeMode.dark);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');
  });

  testWidgets('La ayuda marca los textos legales como borrador', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: HelpPage()));
    await tester.tap(find.text('Términos y condiciones'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('no es un texto legal definitivo'),
      findsOneWidget,
    );
  });
}
