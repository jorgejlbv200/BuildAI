import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_theme.dart';
import '../../core/budget/budget_calculator.dart';
import '../../core/budget/budget_scenarios.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/money.dart';
import '../design/design_options.dart';
import 'budget_summary.dart';

/// Pantalla 20: compara los escenarios Económico, Estándar y Premium.
class BudgetComparisonPage extends ConsumerWidget {
  const BudgetComparisonPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final project = ref.watch(projectByIdProvider(projectId)).asData?.value;
    final itemsAsync = ref.watch(budgetItemsProvider(projectId));

    return Scaffold(
      appBar: AppBar(title: const Text('Comparar acabados')),
      body: project == null
          ? const Center(child: CircularProgressIndicator())
          : itemsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => const Center(
                child: Text('No se pudo cargar el presupuesto.'),
              ),
              data: (items) => _ComparisonBody(project: project, items: items),
            ),
    );
  }
}

class _ComparisonBody extends StatelessWidget {
  const _ComparisonBody({required this.project, required this.items});

  final Project project;
  final List<BudgetItem> items;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final lines = budgetLinesFor(items);
    final scenarios = compareFinishScenarios(
      lines: lines,
      params: projectBudgetParams(project),
      currentLevel: project.finishLevel,
    );
    final finishLines = lines.where(isFinishLine).toList();
    final current = scenarios.firstWhere((s) => s.isCurrent);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Text(
          'Tu proyecto usa acabados '
          '${finishLabel(current.level).toLowerCase()}. Así cambiaría el '
          'total con los otros niveles:',
          style: text.bodyMedium,
        ),
        const SizedBox(height: 12),
        for (final s in scenarios) ...[
          _ScenarioCard(scenario: s),
          const SizedBox(height: 10),
        ],
        if (finishLines.isEmpty)
          const _Notice(
            icon: Icons.info_outline,
            text:
                'Aún no tienes partidas en la categoría Acabados, así que el '
                'presupuesto detallado es igual en los tres niveles. Agrega '
                'cerámica, pintura, puertas o ventanas para ver la diferencia.',
          )
        else ...[
          const SizedBox(height: 8),
          Text('Diferencias en acabados', style: text.titleMedium),
          const SizedBox(height: 8),
          _FinishTable(lines: finishLines, currentLevel: current.level),
        ],
        const SizedBox(height: 16),
        const _Notice(
          icon: Icons.science_outlined,
          text:
              'Los factores entre niveles (económico 75 %, estándar 100 %, '
              'premium 150 % del precio de acabados) y el costo referencial '
              'por m² son datos de demostración. Solo cambian las partidas de '
              'Acabados: estructura, cimentación e instalaciones se mantienen.',
        ),
      ],
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({required this.scenario});

  final FinishScenario scenario;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final s = scenario;
    final r = s.result;
    final diff = s.diffVsCurrentCents;
    final diffColor = diff < 0
        ? AppColors.green
        : diff > 0
        ? AppColors.red
        : AppColors.textSecondary;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: s.isCurrent ? AppColors.blue : AppColors.border,
          width: s.isCurrent ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    finishLabel(s.level),
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (s.isCurrent)
                  const Chip(
                    label: Text('Actual'),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              formatCents(r.totalCents),
              style: text.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: 8),
            _Line(
              'Costo por m²',
              r.costPerM2Cents == null ? '—' : formatCents(r.costPerM2Cents!),
            ),
            _Line('Acabados', formatCents(s.finishCents)),
            if (!s.isCurrent)
              _Line(
                diff <= 0 ? 'Ahorro frente al actual' : 'Aumento',
                '${formatCents(diff.abs())} '
                '(${diff > 0
                    ? '+'
                    : diff < 0
                    ? '−'
                    : ''}'
                '${s.variationPercent.abs().toStringAsFixed(1)} %)',
                color: diffColor,
              ),
            if (s.quickEstimateCents != null)
              _Line(
                'Modo rápido (referencia)',
                formatCents(s.quickEstimateCents!),
                color: AppColors.textSecondary,
              ),
          ],
        ),
      ),
    );
  }
}

class _FinishTable extends StatelessWidget {
  const _FinishTable({required this.lines, required this.currentLevel});

  final List<BudgetLine> lines;
  final String currentLevel;

  @override
  Widget build(BuildContext context) {
    final small = Theme.of(context).textTheme.bodySmall;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(flex: 3, child: Text('Partida')),
                for (final level in finishLevelOrder)
                  Expanded(
                    flex: 2,
                    child: Text(
                      finishLabel(level),
                      textAlign: TextAlign.right,
                      style: small?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
            const Divider(),
            for (final l in lines)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: Text(l.description, style: small)),
                    for (final level in finishLevelOrder)
                      Expanded(
                        flex: 2,
                        child: Text(
                          formatCents(
                            (l.subtotalCents * finishScale(currentLevel, level))
                                .round(),
                          ),
                          textAlign: TextAlign.right,
                          style: small?.copyWith(
                            fontWeight: level == currentLevel
                                ? FontWeight.w700
                                : FontWeight.normal,
                          ),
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

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontWeight: FontWeight.w700, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text});

  final IconData icon;
  final String text;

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
          Icon(icon, color: AppColors.orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
