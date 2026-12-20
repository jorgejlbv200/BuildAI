import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';
import '../../core/utils/money.dart';
import '../../core/utils/number_format.dart';
import '../budget/budget_summary.dart';
import '../design/design_options.dart';
import 'house_illustration.dart';

/// Pantalla 15: resultado de una propuesta y las demás del proyecto.
class DesignResultPage extends ConsumerWidget {
  const DesignResultPage({
    super.key,
    required this.projectId,
    required this.designId,
  });

  final String projectId;
  final String designId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final project = ref.watch(projectByIdProvider(projectId)).asData?.value;
    final design = ref.watch(designByIdProvider(designId)).asData?.value;
    final items =
        ref.watch(budgetItemsProvider(projectId)).asData?.value ??
        const <BudgetItem>[];
    final spaces =
        ref.watch(projectSpacesProvider(projectId)).asData?.value ??
        const <ProjectSpace>[];
    final others =
        (ref.watch(projectDesignsProvider(projectId)).asData?.value ??
                const <AiDesign>[])
            .where((d) => d.id != designId)
            .toList();

    if (project == null || design == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Propuesta')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    int count(String key) => spaces
        .where((s) => s.spaceType == key)
        .fold(0, (a, s) => a + s.quantity);
    final total = computeProjectBudget(project, items).totalCents;
    final styleLabel =
        styleByKey(design.architecturalStyle)?.label ?? 'Sin definir';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Propuesta'),
        actions: [
          IconButton(
            tooltip: 'Eliminar propuesta',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await ref.read(appDatabaseProvider).deleteDesign(design.id);
              final file = design.imageFileName;
              if (file != null) {
                final storage = await ref.read(imageStorageProvider.future);
                await storage.delete(projectId, file);
              }
              if (context.mounted) context.pop();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          GestureDetector(
            onTap: () => _enlarge(context, ref, project, design),
            child: _DesignImage(project: project, design: design),
          ),
          const SizedBox(height: 4),
          Text('Toca la imagen para ampliarla.', style: text.bodySmall),
          const SizedBox(height: 12),
          Text(
            project.name,
            style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          Text(
            'Creada el '
            '${DateFormat('dd/MM/yyyy HH:mm').format(design.createdAt)}',
            style: text.bodySmall,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _Row(
                    'Área',
                    '${formatQuantity(project.constructionAreaM2)} m²',
                  ),
                  _Row('Pisos', '${project.floors}'),
                  _Row('Habitaciones', '${count('bedroom')}'),
                  _Row('Baños', '${count('bathroom')}'),
                  _Row('Estilo', styleLabel),
                  _Row(
                    'Presupuesto estimado',
                    items.isEmpty ? 'Sin partidas' : formatCents(total),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(design.summary, style: text.bodySmall),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.push('/projects/$projectId'),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Editar características'),
              ),
              OutlinedButton.icon(
                onPressed: () => context.push('/projects/$projectId/design'),
                icon: const Icon(Icons.refresh),
                label: const Text('Generar otra'),
              ),
              OutlinedButton.icon(
                onPressed: () => context.push('/projects/$projectId/budget'),
                icon: const Icon(Icons.pie_chart_outline),
                label: const Text('Ver presupuesto'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            design.isDemo
                ? 'La propuesta quedó guardada en el proyecto. Es una '
                      'ilustración de demostración, no un diseño de IA.'
                : 'La propuesta y su imagen quedaron guardadas en el '
                      'teléfono.',
            style: text.bodySmall,
          ),
          if (others.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text('Otras propuestas de este proyecto', style: text.titleMedium),
            const SizedBox(height: 8),
            for (final d in others)
              Card(
                child: ListTile(
                  leading: Icon(
                    d.isDemo ? Icons.science_outlined : Icons.auto_awesome,
                  ),
                  title: Text(
                    styleByKey(d.architecturalStyle)?.label ?? 'Propuesta',
                  ),
                  subtitle: Text(
                    '${DateFormat('dd/MM/yyyy HH:mm').format(d.createdAt)}'
                    '${d.isDemo ? ' · demostración' : ' · IA'}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.pushReplacement(
                    '/projects/$projectId/design/${d.id}',
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
          Text(
            'Imagen conceptual para inspirarte. No es un plano, un modelo 3D '
            'ni garantiza el cumplimiento de normas constructivas.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }

  void _enlarge(
    BuildContext context,
    WidgetRef ref,
    Project project,
    AiDesign design,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(8),
        child: InteractiveViewer(
          maxScale: 5,
          child: _DesignImage(project: project, design: design),
        ),
      ),
    );
  }
}

class _DesignImage extends ConsumerWidget {
  const _DesignImage({required this.project, required this.design});

  final Project project;
  final AiDesign design;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final file = design.imageFileName;
    final storage = ref.watch(imageStorageProvider).asData?.value;
    if (design.isDemo || file == null || storage == null) {
      return HouseIllustration(
        floors: project.floors,
        styleKey: design.architecturalStyle,
        roofType: project.roofType,
        exteriorColor: project.exteriorColor,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Image.file(storage.fileFor(project.id, file), fit: BoxFit.cover),
          const Positioned(
            left: 8,
            top: 8,
            child: DemoBadge(
              text: 'Imagen generada con IA',
              color: AppColors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
