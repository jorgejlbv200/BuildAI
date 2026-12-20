import '../../features/design/design_options.dart';
import '../database/app_database.dart';

/// Arma un prompt estructurado con los datos guardados del proyecto, para
/// que la IA no dependa solo de lo que el usuario escribe.
class AiPromptBuilder {
  const AiPromptBuilder();

  String buildDesignPrompt({
    required Project project,
    required List<ProjectSpace> spaces,
    String userDescription = '',
    String? styleOverride,
  }) {
    final styleKey = styleOverride ?? project.architecturalStyle;
    final style = styleByKey(styleKey);
    final parts = <String>[
      'Propuesta arquitectónica conceptual (imagen exterior, no plano técnico).',
      'Tipo: ${project.projectType}.',
      if (project.constructionAreaM2 > 0)
        'Área de construcción: ${_n(project.constructionAreaM2)} m².',
      if (project.landAreaM2 > 0) 'Terreno: ${_n(project.landAreaM2)} m².',
      'Pisos: ${project.floors}.',
      if (style != null) 'Estilo: ${style.label} (${style.traits.join(', ')}).',
      if (spaces.isNotEmpty) 'Espacios: ${describeSpaces(spaces)}.',
      if (project.facadeMaterial.isNotEmpty)
        'Fachada: ${project.facadeMaterial}.',
      if (project.roofType.isNotEmpty) 'Cubierta: ${project.roofType}.',
      if (project.exteriorColor.isNotEmpty)
        'Color exterior: ${project.exteriorColor}.',
      'Acabados: ${finishLabel(project.finishLevel)}.',
      if (project.city.isNotEmpty || project.province.isNotEmpty)
        'Ubicación de referencia: '
            '${[project.city, project.province].where((s) => s.isNotEmpty).join(', ')}, Ecuador.',
      if (userDescription.trim().isNotEmpty)
        'Descripción del usuario: ${_clean(userDescription)}',
    ];
    return parts.join('\n');
  }

  String describeSpaces(List<ProjectSpace> spaces) {
    return [
      for (final s in spaces)
        if (s.quantity > 0)
          '${s.quantity} ${spaceLabel(s.spaceType).toLowerCase()}',
    ].join(', ');
  }

  /// Limita el largo y quita saltos de línea repetidos.
  String _clean(String s) {
    final t = s.trim().replaceAll(RegExp(r'\s+'), ' ');
    return t.length > 600 ? '${t.substring(0, 600)}…' : t;
  }

  String _n(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
