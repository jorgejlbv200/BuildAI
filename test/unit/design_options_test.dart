import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/features/design/design_options.dart';

void main() {
  test('El área de referencia suma solo los espacios construidos', () {
    // 3 habitaciones (36) + 2 baños (8) + sala (18) = 62
    final area = estimateBuiltArea({
      'bedroom': 3,
      'bathroom': 2,
      'living': 1,
      'garden': 2, // exterior: no cuenta
      'patio': 1, // exterior: no cuenta
    });
    expect(area, 62);
  });

  test('Sin espacios el área es cero', () {
    expect(estimateBuiltArea({}), 0);
  });

  test('Las claves de espacios y estilos no se repiten', () {
    expect(spaceTypes.map((s) => s.key).toSet().length, spaceTypes.length);
    expect(
      architecturalStyles.map((s) => s.key).toSet().length,
      architecturalStyles.length,
    );
  });

  test('Etiquetas y búsqueda por clave', () {
    expect(spaceLabel('bedroom'), 'Habitaciones');
    expect(styleByKey('modern')?.label, 'Moderno');
    expect(styleByKey('nope'), isNull);
    expect(finishLabel('premium'), 'Premium');
  });
}
