import 'package:flutter_test/flutter_test.dart';
import 'package:build_ai/core/utils/money.dart';

void main() {
  test('formatCents muestra dólares con separadores', () {
    expect(formatCents(8800000), r'$88.000,00');
    expect(formatCents(73333), r'$733,33');
  });
}
