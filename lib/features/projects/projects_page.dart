import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/money.dart';

String projectSummary(Project p) {
  final place = p.city.isEmpty ? p.projectType : '${p.projectType} · ${p.city}';
  final area = '${p.constructionAreaM2.toStringAsFixed(0)} m²';
  final budget = p.availableBudgetCents > 0
      ? ' · ${formatCents(p.availableBudgetCents)}'
      : '';
  return '$place\n$area$budget';
}

class ProjectsPage extends ConsumerWidget {
  const ProjectsPage({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Project p,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar proyecto'),
        content: Text('¿Seguro que quieres eliminar "${p.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(appDatabaseProvider).softDeleteProject(p.id);
    }
  }

  Future<void> _duplicate(
    BuildContext context,
    WidgetRef ref,
    Project p,
  ) async {
    try {
      await ref.read(appDatabaseProvider).duplicateProject(p.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Proyecto duplicado.')));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo duplicar el proyecto.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectsStreamProvider);
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: projects.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('No se pudieron cargar tus proyectos.'),
          ),
        ),
        data: (list) {
          if (list.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.folder_open, size: 64),
                    const SizedBox(height: 16),
                    Text('Aún no tienes proyectos', style: text.titleLarge),
                    const SizedBox(height: 8),
                    const Text(
                      'Crea el primero y quedará guardado en tu dispositivo.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () => context.go('/create'),
                      child: const Text('Crear proyecto'),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              if (i == 0) {
                return Row(
                  children: [
                    Expanded(
                      child: Text('Mis proyectos', style: text.headlineSmall),
                    ),
                    IconButton(
                      tooltip: 'Almacenamiento',
                      icon: const Icon(Icons.storage_outlined),
                      onPressed: () => context.push('/projects/storage'),
                    ),
                  ],
                );
              }
              final p = list[i - 1];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: const Icon(Icons.home_work_outlined),
                  title: Text(
                    p.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(projectSummary(p)),
                  isThreeLine: true,
                  onTap: () => context.push('/projects/${p.id}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) {
                      if (v == 'budget') {
                        context.push('/projects/${p.id}/budget');
                      }
                      if (v == 'edit') {
                        context.push('/projects/${p.id}/edit');
                      }
                      if (v == 'duplicate') _duplicate(context, ref, p);
                      if (v == 'delete') _confirmDelete(context, ref, p);
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'budget',
                        child: Text('Presupuesto'),
                      ),
                      PopupMenuItem(value: 'edit', child: Text('Editar')),
                      PopupMenuItem(
                        value: 'duplicate',
                        child: Text('Duplicar'),
                      ),
                      PopupMenuItem(value: 'delete', child: Text('Eliminar')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
