import 'ai_models.dart';

/// Revisa lo que devuelve un proveedor antes de mostrarlo.
class AiResponseValidator {
  const AiResponseValidator({this.maxImageBytes = 8 * 1024 * 1024});

  final int maxImageBytes;

  DesignProposal validateDesign(DesignProposal p) {
    if (p.summary.trim().isEmpty) {
      throw const AiException(AiErrorKind.invalidResponse, 'sin resumen');
    }
    final img = p.imageBytes;
    if (!p.isDemo) {
      if (img == null || img.isEmpty) {
        throw const AiException(AiErrorKind.invalidResponse, 'sin imagen');
      }
      if (img.length > maxImageBytes) {
        throw const AiException(AiErrorKind.invalidResponse, 'imagen grande');
      }
      if (!_isPng(img) && !_isJpeg(img)) {
        throw const AiException(AiErrorKind.invalidResponse, 'formato');
      }
    }
    return p;
  }

  String validateAnswer(String answer) {
    final t = answer.trim();
    if (t.isEmpty) {
      throw const AiException(AiErrorKind.invalidResponse, 'vacía');
    }
    return t.length > 4000 ? t.substring(0, 4000) : t;
  }

  bool _isPng(List<int> b) =>
      b.length > 8 && b[0] == 0x89 && b[1] == 0x50 && b[2] == 0x4E;

  bool _isJpeg(List<int> b) => b.length > 3 && b[0] == 0xFF && b[1] == 0xD8;
}
