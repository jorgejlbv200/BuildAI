import '../../features/catalog/demo_catalog.dart';
import '../budget/budget_calculator.dart';
import '../budget/budget_scenarios.dart';
import '../utils/money.dart';
import 'ai_models.dart';

/// Datos del proyecto que el usuario autorizó usar en el asistente.
class AssistantContext {
  const AssistantContext({
    required this.projectName,
    required this.areaM2,
    required this.finishLevel,
    required this.lines,
    required this.params,
  });

  final String projectName;
  final double areaM2;
  final String finishLevel;
  final List<BudgetLine> lines;
  final BudgetParams params;
}

abstract class AiAssistantService {
  bool get isRemote;

  Future<String> ask(
    String question, {
    List<ChatMessage> history = const [],
    AssistantContext? context,
  });
}

/// Asistente de DEMOSTRACIÓN: responde con reglas fijas y los cálculos de la
/// app. No es IA ni da cálculos estructurales certificados.
class MockAiAssistantService implements AiAssistantService {
  const MockAiAssistantService({
    this.delay = const Duration(milliseconds: 600),
  });

  final Duration delay;

  @override
  bool get isRemote => false;

  @override
  Future<String> ask(
    String question, {
    List<ChatMessage> history = const [],
    AssistantContext? context,
  }) async {
    await Future<void>.delayed(delay);
    return answer(question, context);
  }

  String answer(String question, AssistantContext? ctx) {
    final q = _normalize(question);
    if (_has(q, ['reduc', 'ahorr', 'barat', 'alcanza', 'optimiz'])) {
      return _reduce(ctx);
    }
    if (_has(q, ['etapa', 'fase', 'por partes'])) return _stages(ctx);
    if (_has(q, ['acabado', 'ceramica', 'piso', 'pintura'])) {
      return _finishes();
    }
    if (_has(q, ['material', 'necesito', 'comprar'])) return _materials();
    if (_has(q, ['cuanto cuesta', 'costo', 'precio', 'cuesta', 'valor'])) {
      return _cost(q, ctx);
    }
    return 'Puedo ayudarte con preguntas como:\n'
        '• ¿Cuánto cuesta construir una casa de 100 m²?\n'
        '• ¿Cómo puedo reducir mi presupuesto?\n'
        '• ¿Qué materiales necesito?\n'
        '• ¿Qué acabados puedo utilizar?\n'
        '• ¿Cómo puedo organizar mi construcción por etapas?';
  }

  String _cost(String q, AssistantContext? ctx) {
    final m = RegExp(r'(\d+(?:[.,]\d+)?)\s*(m2|m²|metros)').firstMatch(q);
    final area = m != null
        ? double.parse(m.group(1)!.replaceAll(',', '.'))
        : (ctx?.areaM2 ?? 0);
    if (area <= 0) {
      return 'Dime cuántos m² quieres construir, por ejemplo: "¿Cuánto cuesta '
          'una casa de 100 m²?"';
    }
    String row(String level, String name) =>
        '• $name: ${formatCents((area * quickCostPerM2Cents[level]!).round())}';
    final buf = StringBuffer(
      'Referencia rápida para ${_n(area)} m² (valores de demostración):\n'
      '${row('economy', 'Económico')}\n'
      '${row('standard', 'Estándar')}\n'
      '${row('premium', 'Premium')}',
    );
    if (ctx != null && ctx.lines.isNotEmpty && m == null) {
      final total = ctx.params.calculate(ctx.lines).totalCents;
      buf.write(
        '\n\nEl presupuesto detallado de "${ctx.projectName}" va en '
        '${formatCents(total)}.',
      );
    }
    buf.write(
      '\n\nEs una estimación para planificar, no una cotización. Pide '
      'precios a proveedores de tu ciudad.',
    );
    return buf.toString();
  }

  String _reduce(AssistantContext? ctx) {
    if (ctx == null || ctx.lines.isEmpty) {
      return 'Para reducir el presupuesto puedes:\n'
          '• Bajar el nivel de acabados.\n'
          '• Reducir algunos m² de construcción.\n'
          '• Simplificar la fachada y los elementos decorativos.\n'
          '• Comparar al menos tres cotizaciones de materiales.\n'
          '• Construir por etapas.\n'
          'Nunca recortes la cimentación, la estructura ni las instalaciones.'
          '\n\nSi activas "Usar datos de mi proyecto" calculo el ahorro de '
          'cada opción.';
    }
    final a = analyzeOptimization(
      lines: ctx.lines,
      params: ctx.params,
      currentLevel: ctx.finishLevel,
    );
    final buf = StringBuffer();
    if (a.isOverBudget) {
      buf.write(
        '"${ctx.projectName}" se pasa por ${formatCents(a.overCents)} '
        '(${a.overPercent.toStringAsFixed(1)} %). ',
      );
    }
    buf.write('Estas son las opciones con su efecto estimado:');
    for (final o in a.options) {
      final s = o.savingsCents;
      buf.write('\n• ${o.title}');
      if (s != null) {
        buf.write(
          o.isDeferral
              ? ': pospones ${formatCents(s)}'
              : ': ahorras ${formatCents(s)}',
        );
      }
    }
    buf.write(
      '\n\nPuedes aplicarlas en Presupuesto → Ajustar. La estructura y las '
      'instalaciones no se tocan.',
    );
    return buf.toString();
  }

  String _stages(AssistantContext? ctx) {
    final buf = StringBuffer(
      'Una forma común de construir por etapas:\n'
      '1. Estudios, permisos y cimentación.\n'
      '2. Estructura, paredes y cubierta (obra gris).\n'
      '3. Instalaciones eléctricas y sanitarias.\n'
      '4. Acabados: pisos, pintura, puertas y ventanas.',
    );
    if (ctx != null && ctx.lines.isNotEmpty) {
      final first = ctx.params.calculate(
        ctx.lines.where((l) => !isFinishLine(l)).toList(),
      );
      buf.write(
        '\n\nEn "${ctx.projectName}", todo menos los acabados suma '
        '${formatCents(first.totalCents)}.',
      );
    }
    buf.write('\n\nConsulta a un profesional el orden exacto de tu obra.');
    return buf.toString();
  }

  String _finishes() =>
      'Hay tres niveles de acabados en BuildAI:\n'
      '• Económico: cerámica nacional básica, pintura látex y carpintería '
      'estándar.\n'
      '• Estándar: porcelanato o cerámica de mejor calidad y aluminio en '
      'ventanas.\n'
      '• Premium: porcelanato grande, madera y ventanería de mayor '
      'aislamiento.\n'
      'En Presupuesto → Comparar ves cuánto cambia tu total con cada nivel.';

  String _materials() {
    final materials = demoCatalog
        .where((e) => e.itemType == 'material')
        .map((e) => e.name.split(' (').first)
        .take(10)
        .join(', ');
    return 'Para una vivienda típica se usan, entre otros: $materials.\n\n'
        'Las cantidades dependen del diseño. Puedes agregarlos desde el '
        'catálogo al crear una partida.';
  }

  bool _has(String q, List<String> keys) => keys.any(q.contains);

  String _normalize(String s) => s
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u');

  String _n(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
