import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/money.dart';
import 'budget_summary.dart';

/// Pestaña "Presupuestos": acceso al catálogo y al presupuesto de cada proyecto.
class BudgetsOverviewPage extends ConsumerWidget {
  const BudgetsOverviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectsStreamProvider);
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Presupuestos', style: text.headlineSmall),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: const Text(
                'Catálogo de materiales',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Materiales y mano de obra con precios de demostración.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/budgets/catalog'),
            ),
          ),
          const SizedBox(height: 16),
          Text('Presupuesto de tus proyectos', style: text.titleMedium),
          const SizedBox(height: 8),
          projects.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => const Text('No se pudieron cargar tus proyectos.'),
            data: (list) {
              if (list.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          'Aún no tienes proyectos. Crea uno para armar su '
                          'presupuesto.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => context.go('/create'),
                          child: const Text('Crear proyecto'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  for (final p in list) _ProjectBudgetTile(project: p),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectBudgetTile extends ConsumerWidget {
  const _ProjectBudgetTile({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(budgetItemsProvider(project.id));
    final subtitle = items.when(
      loading: () => 'Calculando…',
      error: (e, _) => 'No se pudo calcular',
      data: (list) {
        if (list.isEmpty) return 'Sin partidas todavía';
        final total = computeProjectBudget(project, list).totalCents;
        return '${list.length} ${list.length == 1 ? 'partida' : 'partidas'} · '
            'Total ${formatCents(total)}';
      },
    );
    return Card(
      child: ListTile(
        leading: const Icon(Icons.pie_chart_outline),
        title: Text(
          project.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go('/projects/${project.id}/budget'),
      ),
    );
  }
}
