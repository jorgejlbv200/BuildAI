import 'package:intl/intl.dart';

/// Convierte centavos enteros a texto, por ejemplo 8800000 -> $88.000,00
String formatCents(int cents) {
  final value = NumberFormat('#,##0.00', 'es').format(cents / 100);
  return '\$$value';
}
