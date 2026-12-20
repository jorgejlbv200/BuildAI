import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/providers.dart';
import 'projects_page.dart';

class RecentProjectsSection extends ConsumerWidget {
  const RecentProjectsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectsStreamProvider);
    return projects.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('No se pudieron cargar tus proyectos.'),
        ),
      ),
      data: (list) {
        if (list.isEmpty) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.folder_open),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Aún no tienes proyectos. Crea el primero para verlo aquí.',
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return Column(
          children: [
            for (final p in list.take(3))
              Card(
                child: ListTile(
                  leading: const Icon(Icons.home_work_outlined),
                  title: Text(
                    p.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(projectSummary(p)),
                  isThreeLine: true,
                ),
              ),
          ],
        );
      },
    );
  }
}
