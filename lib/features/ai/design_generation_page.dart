import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_theme.dart';
import '../../core/ai/ai_models.dart';
import '../../core/ai/ai_providers.dart';
import '../../core/ai/ai_response_validator.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';

const _maxAttempts = 3;
const _timeout = Duration(seconds: 120);

/// Pantalla 14: procesa la solicitud con estados, cancelación y reintentos.
class DesignGenerationPage extends ConsumerStatefulWidget {
  const DesignGenerationPage({super.key, required this.request});

  final DesignRequest request;

  @override
  ConsumerState<DesignGenerationPage> createState() =>
      _DesignGenerationPageState();
}

class _DesignGenerationPageState extends ConsumerState<DesignGenerationPage> {
  static const _steps = [
    'Preparando los datos de tu proyecto…',
    'Enviando la solicitud…',
    'Esperando la propuesta…',
  ];

  int _attempt = 0;
  int _step = 0;
  bool _running = false;
  bool _cancelled = false;
  AiException? _error;
  Timer? _stepTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  @override
  void dispose() {
    _cancelled = true;
    _stepTimer?.cancel();
    super.dispose();
  }

  Future<void> _run() async {
    // Evita solicitudes duplicadas (pueden costar dinero).
    if (_running || _attempt >= _maxAttempts) return;
    setState(() {
      _running = true;
      _error = null;
      _step = 0;
      _attempt++;
    });
    _stepTimer?.cancel();
    _stepTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (mounted && _step < _steps.length - 1) setState(() => _step++);
    });

    try {
      final service = ref.read(aiDesignServiceProvider);
      final proposal = const AiResponseValidator().validateDesign(
        await service
            .generateDesign(widget.request)
            .timeout(
              _timeout,
              onTimeout: () => throw const AiException(AiErrorKind.timeout),
            ),
      );
      if (_cancelled || !mounted) return;
      final id = await _save(proposal);
      if (!mounted || _cancelled) return;
      context.pushReplacement(
        '/projects/${widget.request.projectId}/design/$id',
      );
    } on AiException catch (e) {
      if (mounted) setState(() => _error = e);
    } catch (_) {
      if (mounted) {
        setState(() => _error = const AiException(AiErrorKind.server));
      }
    } finally {
      _stepTimer?.cancel();
      if (mounted) setState(() => _running = false);
    }
  }

  Future<String> _save(DesignProposal p) async {
    final id = const Uuid().v4();
    String? fileName;
    final bytes = p.imageBytes;
    if (!p.isDemo && bytes != null) {
      // Copia local para verla sin internet.
      final storage = await ref.read(imageStorageProvider.future);
      final tmp = File('${Directory.systemTemp.path}/$id.png');
      await tmp.writeAsBytes(bytes);
      fileName = (await storage.save(widget.request.projectId, tmp)).fileName;
      await tmp.delete();
    }
    final project = ref
        .read(projectByIdProvider(widget.request.projectId))
        .asData
        ?.value;
    await ref
        .read(appDatabaseProvider)
        .insertDesign(
          AiDesignsCompanion.insert(
            id: id,
            projectId: widget.request.projectId,
            prompt: widget.request.prompt,
            createdAt: DateTime.now(),
            userDescription: Value(widget.request.userDescription),
            summary: Value(p.summary),
            architecturalStyle: Value(project?.architecturalStyle ?? ''),
            isDemo: Value(p.isDemo),
            imageFileName: Value(fileName),
          ),
        );
    return id;
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final e = _error;
    final canRetry = e != null && e.canRetry && _attempt < _maxAttempts;

    return Scaffold(
      appBar: AppBar(title: const Text('Generando propuesta')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: e == null
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 24),
                    Text(
                      _steps[_step],
                      textAlign: TextAlign.center,
                      style: text.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Puede tardar hasta dos minutos.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () {
                        _cancelled = true;
                        context.pop();
                      },
                      child: const Text('Cancelar'),
                    ),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      e.userMessage,
                      textAlign: TextAlign.center,
                      style: text.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (!canRetry && e.canRetry)
                      const Text(
                        'Ya se intentó varias veces. Prueba más tarde.',
                        textAlign: TextAlign.center,
                      ),
                    const SizedBox(height: 24),
                    if (canRetry)
                      FilledButton(
                        onPressed: _running ? null : _run,
                        child: Text(
                          'Reintentar (${_maxAttempts - _attempt} restantes)',
                        ),
                      ),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Volver'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
