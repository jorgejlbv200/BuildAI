import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/money.dart';
import '../../core/utils/number_format.dart';
import '../design/design_options.dart';
import '../photos/project_photos_section.dart';

class ProjectDetailPage extends ConsumerWidget {
  const ProjectDetailPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectByIdProvider(projectId));
    final spacesAsync = ref.watch(projectSpacesProvider(projectId));
    final project = projectAsync.asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(project?.name ?? 'Proyecto'),
        actions: [
          if (project != null)
            IconButton(
              tooltip: 'Editar datos',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push('/projects/$projectId/edit'),
            ),
        ],
      ),
      body: projectAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            const Center(child: Text('No se pudo cargar el proyecto.')),
        data: (p) {
          if (p == null) {
            return const Center(child: Text('Este proyecto ya no existe.'));
          }
          final spaces = spacesAsync.asData?.value ?? const <ProjectSpace>[];
          final quantities = {for (final s in spaces) s.spaceType: s.quantity};
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _InfoCard(project: p),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.push('/projects/${p.id}/budget'),
                      icon: const Icon(Icons.pie_chart_outline),
                      label: const Text('Presupuesto'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () =>
                          context.push('/projects/${p.id}/budget/report'),
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: const Text('Informe PDF'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/projects/${p.id}/design'),
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text('Diseño con IA'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/projects/${p.id}/layout'),
                      icon: const Icon(Icons.dashboard_outlined),
                      label: const Text('Distribución'),
                    ),
                  ),
                ],
              ),
              _DesignsList(projectId: p.id),
              const SizedBox(height: 24),
              ProjectPhotosSection(projectId: p.id),
              const SizedBox(height: 24),
              _SpacesSection(project: p, quantities: quantities),
              const SizedBox(height: 24),
              _StyleSection(project: p),
              const SizedBox(height: 24),
              _FinishesSection(project: p),
              const SizedBox(height: 16),
              Text(
                'La configuración es una guía de planificación. No constituye '
                'un plano ni garantiza el cumplimiento de normas constructivas.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final location = [
      project.city,
      project.province,
    ].where((s) => s.trim().isNotEmpty).join(', ');
    final rows = <(String, String)>[
      ('Tipo', project.projectType),
      if (location.isNotEmpty) ('Ubicación', location),
      (
        'Construcción',
        '${formatQuantity(project.constructionAreaM2)} m² · '
            '${project.floors} ${project.floors == 1 ? 'piso' : 'pisos'}',
      ),
      if (project.landAreaM2 > 0)
        ('Terreno', '${formatQuantity(project.landAreaM2)} m²'),
      (
        'Presupuesto disponible',
        project.availableBudgetCents > 0
            ? formatCents(project.availableBudgetCents)
            : 'No definido',
      ),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (project.description.trim().isNotEmpty) ...[
              Text(project.description),
              const Divider(height: 24),
            ],
            for (final r in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    Expanded(child: Text(r.$1)),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        r.$2,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleLarge),
          if (subtitle != null) Text(subtitle!, style: text.bodySmall),
        ],
      ),
    );
  }
}

class _SpacesSection extends ConsumerWidget {
  const _SpacesSection({required this.project, required this.quantities});

  final Project project;
  final Map<String, int> quantities;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(appDatabaseProvider);
    final estimated = estimateBuiltArea(quantities);
    final built = project.constructionAreaM2;
    final exceeds = built > 0 && estimated > built;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(
          'Distribución de espacios',
          subtitle: 'Indica cuántos espacios necesitas de cada tipo.',
        ),
        Card(
          child: Column(
            children: [
              for (final s in spaceTypes)
                _SpaceRow(
                  type: s,
                  quantity: quantities[s.key] ?? 0,
                  onChanged: (q) => db.setSpaceQuantity(project.id, s.key, q),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (estimated > 0)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: exceeds ? AppColors.orangeSoft : const Color(0xFFE8F5EC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  exceeds
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_outline,
                  color: exceeds ? AppColors.orange : AppColors.green,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    exceeds
                        ? 'Los espacios elegidos suman unos '
                              '${estimated.toStringAsFixed(0)} m² de referencia y '
                              'tu construcción es de '
                              '${formatQuantity(built)} m². Puede que no quepan: '
                              'reduce espacios o aumenta el área.'
                        : 'Los espacios suman unos ${estimated.toStringAsFixed(0)} '
                              'm² de referencia'
                              '${built > 0 ? ' de ${formatQuantity(built)} m² construidos' : ''}.',
                    style: const TextStyle(color: AppColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 4),
        Text(
          'Las áreas por espacio son valores de referencia ilustrativos, no '
          'un plano. Patio y jardín no cuentan como área construida.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _SpaceRow extends StatelessWidget {
  const _SpaceRow({
    required this.type,
    required this.quantity,
    required this.onChanged,
  });

  final SpaceType type;
  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(type.icon, color: AppColors.blue),
      title: Text(type.label),
      subtitle: Text('≈ ${type.refAreaM2.toStringAsFixed(0)} m² c/u'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Quitar uno',
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: quantity > 0 ? () => onChanged(quantity - 1) : null,
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            tooltip: 'Agregar uno',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: quantity < 20 ? () => onChanged(quantity + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _StyleSection extends ConsumerWidget {
  const _StyleSection({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(appDatabaseProvider);
    final selected = styleByKey(project.architecturalStyle);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle('Estilo arquitectónico'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in architecturalStyles)
              ChoiceChip(
                label: Text(s.label),
                selected: project.architecturalStyle == s.key,
                onSelected: (_) => db.updateProjectDesign(
                  project.id,
                  architecturalStyle: s.key,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (selected == null)
          Text(
            'Elige un estilo para ver sus características.',
            style: Theme.of(context).textTheme.bodyMedium,
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selected.label,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(selected.description),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      for (final t in selected.traits)
                        Chip(
                          label: Text(t),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _FinishesSection extends ConsumerWidget {
  const _FinishesSection({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(appDatabaseProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(
          'Acabados',
          subtitle:
              'Por ahora se guardan como parte del proyecto; aún no '
              'modifican el cálculo del presupuesto.',
        ),
        SegmentedButton<String>(
          segments: [
            for (final e in finishLevels.entries)
              ButtonSegment(value: e.key, label: Text(e.value)),
          ],
          selected: {
            finishLevels.containsKey(project.finishLevel)
                ? project.finishLevel
                : 'standard',
          },
          onSelectionChanged: (s) =>
              db.updateProjectDesign(project.id, finishLevel: s.first),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: facadeMaterials.contains(project.facadeMaterial)
              ? project.facadeMaterial
              : null,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Material de fachada',
            border: OutlineInputBorder(),
          ),
          items: [
            for (final m in facadeMaterials)
              DropdownMenuItem(value: m, child: Text(m)),
          ],
          onChanged: (v) {
            if (v != null) {
              db.updateProjectDesign(project.id, facadeMaterial: v);
            }
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: roofTypes.contains(project.roofType)
              ? project.roofType
              : null,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Tipo de cubierta',
            border: OutlineInputBorder(),
          ),
          items: [
            for (final r in roofTypes)
              DropdownMenuItem(value: r, child: Text(r)),
          ],
          onChanged: (v) {
            if (v != null) db.updateProjectDesign(project.id, roofType: v);
          },
        ),
        const SizedBox(height: 16),
        Text('Color exterior', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in exteriorColors)
              FilterChip(
                label: Text(c),
                selected: project.exteriorColor == c,
                onSelected: (on) => db.updateProjectDesign(
                  project.id,
                  exteriorColor: on ? c : '',
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Propuestas guardadas del proyecto (acceso rápido a la última).
class _DesignsList extends ConsumerWidget {
  const _DesignsList({required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final designs =
        ref.watch(projectDesignsProvider(projectId)).asData?.value ??
        const <AiDesign>[];
    if (designs.isEmpty) return const SizedBox.shrink();
    final last = designs.first;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Card(
        child: ListTile(
          leading: Icon(
            last.isDemo ? Icons.science_outlined : Icons.auto_awesome,
          ),
          title: Text(
            designs.length == 1
                ? '1 propuesta guardada'
                : '${designs.length} propuestas guardadas',
          ),
          subtitle: Text(
            last.isDemo ? 'Última: demostración' : 'Última: generada con IA',
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/projects/$projectId/design/${last.id}'),
        ),
      ),
    );
  }
}
