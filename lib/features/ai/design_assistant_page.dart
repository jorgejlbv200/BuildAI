import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_theme.dart';
import '../../core/ai/ai_models.dart';
import '../../core/ai/ai_prompt_builder.dart';
import '../../core/ai/ai_providers.dart';
import '../../core/connectivity/connection_status.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';
import '../design/design_options.dart';

/// Pantalla 13: asistente de diseño con IA.
class DesignAssistantPage extends ConsumerStatefulWidget {
  const DesignAssistantPage({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<DesignAssistantPage> createState() =>
      _DesignAssistantPageState();
}

class _DesignAssistantPageState extends ConsumerState<DesignAssistantPage> {
  final _description = TextEditingController();
  String? _style;
  bool _includePhotos = false;

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  String _prompt(Project p, List<ProjectSpace> spaces) {
    return const AiPromptBuilder().buildDesignPrompt(
      project: p,
      spaces: spaces,
      userDescription: _description.text,
      styleOverride: _style,
    );
  }

  Future<void> _generate(
    Project p,
    List<ProjectSpace> spaces,
    List<ProjectImage> photos,
  ) async {
    final service = ref.read(aiDesignServiceProvider);
    var photoPaths = <String>[];
    if (_includePhotos && photos.isNotEmpty && service.isRemote) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('¿Enviar tus fotos?'),
          content: Text(
            'Se enviarán ${photos.length.clamp(0, 3)} fotos de este proyecto '
            'al servicio de IA para generar la propuesta. Pueden mostrar tu '
            'terreno o tu casa.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('No enviar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Enviar'),
            ),
          ],
        ),
      );
      if (ok == true) {
        final storage = await ref.read(imageStorageProvider.future);
        photoPaths = [
          for (final img in photos.take(3))
            storage.fileFor(img.projectId, img.fileName).path,
        ];
      }
    }
    if (!mounted) return;
    context.push(
      '/projects/${p.id}/design/generate',
      extra: DesignRequest(
        projectId: p.id,
        prompt: _prompt(p, spaces),
        userDescription: _description.text.trim(),
        photoPaths: photoPaths,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final project = ref
        .watch(projectByIdProvider(widget.projectId))
        .asData
        ?.value;
    final spaces =
        ref.watch(projectSpacesProvider(widget.projectId)).asData?.value ??
        const <ProjectSpace>[];
    final photos =
        ref.watch(projectImagesProvider(widget.projectId)).asData?.value ??
        const <ProjectImage>[];
    final service = ref.watch(aiDesignServiceProvider);
    final online = ref.watch(isOnlineProvider);
    final blocked = service.isRemote && !online;

    if (project == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final style = _style ?? project.architecturalStyle;

    return Scaffold(
      appBar: AppBar(title: const Text('Diseño con IA')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _ModeBanner(isRemote: service.isRemote),
          const SizedBox(height: 16),
          Text('Describe tu idea', style: text.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: _description,
            minLines: 3,
            maxLines: 6,
            maxLength: 600,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText:
                  'Ej.: Quiero una casa moderna de dos pisos, tres '
                  'habitaciones, dos baños, garaje y jardín, con un '
                  'presupuesto de \$80.000.',
            ),
          ),
          const SizedBox(height: 8),
          Text('Estilo', style: text.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final s in architecturalStyles)
                ChoiceChip(
                  label: Text(s.label),
                  selected: style == s.key,
                  onSelected: (_) => setState(() => _style = s.key),
                ),
            ],
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _includePhotos && photos.isNotEmpty,
            onChanged: photos.isEmpty
                ? null
                : (v) => setState(() => _includePhotos = v),
            title: const Text('Incluir fotos del proyecto'),
            subtitle: Text(
              photos.isEmpty
                  ? 'Agrega fotos o bocetos en el detalle del proyecto.'
                  : '${photos.length} fotos guardadas. Te preguntaré antes '
                        'de enviarlas.',
            ),
          ),
          Card(
            child: ExpansionTile(
              shape: const Border(),
              title: const Text('Datos del proyecto que se usarán'),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(_prompt(project, spaces), style: text.bodySmall),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: blocked
                ? null
                : () => _generate(project, spaces, photos),
            icon: const Icon(Icons.auto_awesome),
            label: Text(
              service.isRemote
                  ? 'Generar propuesta'
                  : 'Generar ilustración de demostración',
            ),
          ),
          if (blocked) ...[
            const SizedBox(height: 8),
            const Text(
              'La generación con IA necesita conexión a internet.',
              style: TextStyle(color: AppColors.red),
            ),
          ],
        ],
      ),
    );
  }
}

class _ModeBanner extends StatelessWidget {
  const _ModeBanner({required this.isRemote});

  final bool isRemote;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.orangeSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isRemote ? Icons.wifi : Icons.science_outlined,
            color: AppColors.orange,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              isRemote
                  ? 'La generación usa un servicio de IA en internet y '
                        'necesita conexión.'
                  : 'Modo demostración: la IA todavía no está configurada. '
                        'Verás una ilustración esquemática hecha con los '
                        'datos de tu proyecto, no una imagen generada por IA.',
              style: const TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
