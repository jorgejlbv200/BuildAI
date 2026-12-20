/// 0.07 -> "7", 0.075 -> "7.5"
String formatPercent(double rate) {
  final s = (rate * 100).toStringAsFixed(2);
  return s.replaceFirst(RegExp(r'\.?0+$'), '');
}

/// 3.0 -> "3", 2.5 -> "2.5"
String formatQuantity(double q) {
  return q == q.roundToDouble() ? q.toStringAsFixed(0) : q.toString();
}
