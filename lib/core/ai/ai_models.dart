/// Datos que se envían para generar una propuesta de diseño.
class DesignRequest {
  const DesignRequest({
    required this.projectId,
    required this.prompt,
    required this.userDescription,
    this.photoPaths = const [],
  });

  final String projectId;

  /// Prompt estructurado armado con los datos del proyecto.
  final String prompt;
  final String userDescription;

  /// Fotos que el usuario autorizó enviar (vacío si no autorizó).
  final List<String> photoPaths;
}

/// Resultado de una generación.
class DesignProposal {
  const DesignProposal({
    required this.summary,
    required this.isDemo,
    this.imageBytes,
  });

  /// Descripción breve de la propuesta.
  final String summary;

  /// true si la produjo el adaptador de demostración (sin IA real).
  final bool isDemo;

  /// Imagen generada por el proveedor real. En demostración es nula y la app
  /// dibuja una ilustración esquemática claramente identificada.
  final List<int>? imageBytes;
}

enum AiErrorKind { notConfigured, offline, timeout, invalidResponse, server }

class AiException implements Exception {
  const AiException(this.kind, [this.detail = '']);

  final AiErrorKind kind;
  final String detail;

  /// Mensaje para mostrar al usuario.
  String get userMessage => switch (kind) {
    AiErrorKind.notConfigured =>
      'El servicio de IA todavía no está configurado.',
    AiErrorKind.offline => 'Necesitas conexión a internet para generar con IA.',
    AiErrorKind.timeout => 'El servicio tardó demasiado en responder.',
    AiErrorKind.invalidResponse => 'La respuesta del servicio no es válida.',
    AiErrorKind.server => 'El servicio de IA no está disponible ahora.',
  };

  /// Si tiene sentido reintentar.
  bool get canRetry =>
      kind == AiErrorKind.timeout || kind == AiErrorKind.server;

  @override
  String toString() => 'AiException($kind${detail.isEmpty ? '' : ': $detail'})';
}

class ChatMessage {
  const ChatMessage({required this.fromUser, required this.text});

  final bool fromUser;
  final String text;
}
