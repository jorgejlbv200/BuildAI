import 'package:build_ai/features/shell/main_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('El aviso sin conexión muestra el mensaje acordado', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: OfflineBanner())),
    );
    expect(
      find.text(
        'Modo sin conexión. Puedes continuar trabajando con tus proyectos '
        'guardados.',
      ),
      findsOneWidget,
    );
  });
}
