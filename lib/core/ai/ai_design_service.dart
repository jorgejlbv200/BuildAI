import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'ai_models.dart';

/// Genera propuestas visuales. La app solo depende de esta interfaz.
abstract class AiDesignService {
  /// true si usa un proveedor real (necesita internet y envía datos fuera).
  bool get isRemote;

  Future<DesignProposal> generateDesign(DesignRequest request);
}

/// Adaptador de DEMOSTRACIÓN: no llama a ninguna IA. Devuelve un resumen
/// armado con el prompt y la app dibuja una ilustración esquemática que se
/// identifica como demostración.
class MockAiDesignService implements AiDesignService {
  const MockAiDesignService({this.delay = const Duration(seconds: 2)});

  final Duration delay;

  @override
  bool get isRemote => false;

  @override
  Future<DesignProposal> generateDesign(DesignRequest request) async {
    await Future<void>.delayed(delay);
    final lines = request.prompt.split('\n').skip(1).take(4).join(' ');
    return DesignProposal(
      summary: 'Ilustración de demostración basada en tu proyecto. $lines',
      isDemo: true,
    );
  }
}

/// Adaptador para el backend propio de BuildAI (función `generateDesign`).
/// Las claves del proveedor de IA viven en el backend, nunca en la app.
/// Contrato: POST JSON {prompt, description, photos:[base64]} y respuesta
/// JSON {summary, imageBase64}.
class RemoteAiDesignService implements AiDesignService {
  RemoteAiDesignService(
    this.endpoint, {
    this.timeout = const Duration(seconds: 90),
  });

  final Uri endpoint;
  final Duration timeout;

  @override
  bool get isRemote => true;

  @override
  Future<DesignProposal> generateDesign(DesignRequest request) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final photos = <String>[
        for (final p in request.photoPaths.take(3))
          base64Encode(await File(p).readAsBytes()),
      ];
      final req = await client.postUrl(endpoint);
      req.headers.contentType = ContentType.json;
      req.write(
        jsonEncode({
          'prompt': request.prompt,
          'description': request.userDescription,
          'photos': photos,
        }),
      );
      final res = await req.close().timeout(timeout);
      final body = await res.transform(utf8.decoder).join().timeout(timeout);
      if (res.statusCode != 200) {
        throw AiException(AiErrorKind.server, 'HTTP ${res.statusCode}');
      }
      final json = jsonDecode(body);
      if (json is! Map ||
          json['summary'] is! String ||
          json['imageBase64'] is! String) {
        throw const AiException(AiErrorKind.invalidResponse);
      }
      return DesignProposal(
        summary: json['summary'] as String,
        imageBytes: base64Decode(json['imageBase64'] as String),
        isDemo: false,
      );
    } on TimeoutException {
      throw const AiException(AiErrorKind.timeout);
    } on SocketException {
      throw const AiException(AiErrorKind.offline);
    } on FormatException {
      throw const AiException(AiErrorKind.invalidResponse);
    } finally {
      client.close(force: true);
    }
  }
}
