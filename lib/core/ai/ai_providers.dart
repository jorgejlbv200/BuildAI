import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ai_assistant_service.dart';
import 'ai_design_service.dart';

/// URL del backend de BuildAI. Se pasa al compilar:
/// flutter run --dart-define=BUILDAI_AI_BACKEND=https://...
/// Sin ella, la app usa los adaptadores de demostración.
const aiBackendUrl = String.fromEnvironment('BUILDAI_AI_BACKEND');

bool get isAiConfigured => aiBackendUrl.isNotEmpty;

final aiDesignServiceProvider = Provider<AiDesignService>((ref) {
  if (!isAiConfigured) return const MockAiDesignService();
  return RemoteAiDesignService(Uri.parse('$aiBackendUrl/generateDesign'));
});

/// El asistente remoto se conectará al mismo backend (`askAssistant`).
/// Mientras tanto se usa el de demostración.
final aiAssistantServiceProvider = Provider<AiAssistantService>(
  (ref) => const MockAiAssistantService(),
);
