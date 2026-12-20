import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_theme.dart';
import '../../core/budget/budget_calculator.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/money.dart';
import '../../core/utils/number_format.dart';
import '../catalog/demo_catalog.dart';
import '../reports/report_preview_page.dart';
import 'budget_item_form.dart';
import 'budget_settings_dialog.dart';
import 'budget_summary.dart';

const _chartColors = [
  Color(0xFF2563EB),
  Color(0xFFFF9800),
  Color(0xFF16A34A),
  Color(0xFF7C3AED),
  Color(0xFFDC2626),
  Color(0xFF0891B2),
  Color(0xFFCA8A04),
  Color(0xFF64748B),
];

class BudgetPage extends ConsumerWidget {
  const BudgetPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectByIdProvider(projectId));
    final itemsAsync = ref.watch(budgetItemsProvider(projectId));
    final project = projectAsync.asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(project?.name ?? 'Presupuesto'),
        actions: [
          if (project != null && itemsAsync.hasValue)
            IconButton(
              tooltip: 'Compartir PDF',
              icon: const Icon(Icons.share_outlined),
              onPressed: () =>
                  shareReport(context, ref, project, itemsAsync.requireValue),
            ),
          if (project != null)
            IconButton(
              tooltip: 'Informe PDF',
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () =>
                  context.push('/projects/$projectId/budget/report'),
            ),
        ],
      ),
      floatingActionButton: project == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => showBudgetItemForm(context, projectId),
              icon: const Icon(Icons.add),
              label: const Text('Agregar partida'),
            ),
      body: projectAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            const Center(child: Text('No se pudo cargar el proyecto.')),
        data: (p) {
          if (p == null) {
            return const Center(child: Text('Este proyecto ya no existe.'));
          }
          return itemsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                const Center(child: Text('No se pudo cargar el presupuesto.')),
            data: (items) => _BudgetBody(project: p, items: items),
          );
        },
      ),
    );
  }
}

class _BudgetBody extends ConsumerWidget {
  const _BudgetBody({required this.project, required this.items});

  final Project project;
  final List<BudgetItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = computeProjectBudget(project, items);
    final subtotals = subtotalsByCategory(items);
    final text = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        _SummaryCard(project: project, result: result),
        if (items.any((i) => i.isDemoPrice)) ...[
          const SizedBox(height: 12),
          const _DemoNotice(),
        ],
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => showBudgetSettingsDialog(context, project),
          icon: const Icon(Icons.tune),
          label: const Text('Indirectos, imprevistos e impuestos'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () =>
                    context.push('/projects/${project.id}/budget/compare'),
                icon: const Icon(Icons.compare_arrows),
                label: const Text('Comparar'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _OptimizeButton(
                projectId: project.id,
                highlight:
                    project.availableBudgetCents > 0 &&
                    result.differenceCents < 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (subtotals.isNotEmpty) ...[
          _CategoryChart(subtotals: subtotals),
          const SizedBox(height: 16),
        ],
        if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.receipt_long_outlined, size: 48),
                  const SizedBox(height: 12),
                  Text('Aún no hay partidas', style: text.titleMedium),
                  const SizedBox(height: 4),
                  const Text(
                    'Agrega materiales, mano de obra u otros costos y el '
                    'presupuesto se calculará automáticamente.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          for (final entry in subtotals.entries) ...[
            _CategoryHeader(category: entry.key, subtotalCents: entry.value),
            for (final item in items.where((i) => i.category == entry.key))
              _ItemTile(item: item),
            const SizedBox(height: 8),
          ],
        const SizedBox(height: 8),
        Text(
          'Estimación preliminar. No es una cotización definitiva ni '
          'sustituye el criterio de un arquitecto o ingeniero. Los valores '
          'son los que tú ingresas.',
          style: text.bodySmall,
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.project, required this.result});

  final Project project;
  final BudgetResult result;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final available = project.availableBudgetCents;
    final diff = result.differenceCents;
    final over = available > 0 && diff < 0;
    final perM2 = result.costPerM2Cents;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total estimado', style: text.bodyMedium),
            const SizedBox(height: 4),
            Text(
              formatCents(result.totalCents),
              style: text.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: 12),
            _Row('Costo directo', formatCents(result.directCostCents)),
            _Row('Costos indirectos', formatCents(result.indirectCostCents)),
            _Row(
              'Imprevistos (${formatPercent(project.contingencyRate)}%)',
              formatCents(result.contingencyCents),
            ),
            _Row(
              'Impuestos (${formatPercent(project.taxRate)}%)',
              formatCents(result.taxCents),
            ),
            const Divider(height: 24),
            _Row(
              'Costo por m²',
              perM2 == null ? 'Indica los m² del proyecto' : formatCents(perM2),
            ),
            _Row(
              'Presupuesto disponible',
              available > 0 ? formatCents(available) : 'No definido',
            ),
            if (available > 0)
              _Row(
                over ? 'Te excedes por' : 'Te sobra',
                formatCents(diff.abs()),
                color: over ? AppColors.red : AppColors.green,
              ),
            if (over) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.orangeSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: AppColors.orange,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'El presupuesto estimado supera lo disponible en '
                        '${(-diff / available * 100).toStringAsFixed(1)}%.',
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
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

class _CategoryChart extends StatelessWidget {
  const _CategoryChart({required this.subtotals});

  final Map<String, int> subtotals;

  @override
  Widget build(BuildContext context) {
    final total = subtotals.values.fold<int>(0, (s, v) => s + v);
    if (total <= 0) return const SizedBox.shrink();
    final entries = subtotals.entries.toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Costo directo por categoría',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 36,
                  sections: [
                    for (var i = 0; i < entries.length; i++)
                      PieChartSectionData(
                        value: entries[i].value.toDouble(),
                        color: _chartColors[i % _chartColors.length],
                        title: '',
                        radius: 48,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                for (var i = 0; i < entries.length; i++)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _chartColors[i % _chartColors.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${entries[i].key} '
                        '${(entries[i].value / total * 100).toStringAsFixed(0)}%',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader({required this.category, required this.subtotalCents});

  final String category;
  final int subtotalCents;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              category,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          Text(
            formatCents(subtotalCents),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _ItemTile extends ConsumerWidget {
  const _ItemTile({required this.item});

  final BudgetItem item;

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar partida'),
        content: Text('¿Eliminar "${item.description}" del presupuesto?'),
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
      await ref.read(appDatabaseProvider).deleteBudgetItem(item.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subtotal = (item.quantity * item.unitPriceCents).round();
    return Card(
      child: ListTile(
        onTap: () =>
            showBudgetItemForm(context, item.projectId, existing: item),
        title: Text(
          item.description,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${formatQuantity(item.quantity)} ${item.unit} × '
              '${formatCents(item.unitPriceCents)}',
            ),
            if (item.isDemoPrice)
              const Text(
                'Precio de demostración',
                style: TextStyle(
                  color: AppColors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatCents(subtotal),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            IconButton(
              tooltip: 'Eliminar',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _confirmDelete(context, ref),
            ),
          ],
        ),
      ),
    );
  }
}

class _DemoNotice extends StatelessWidget {
  const _DemoNotice();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.orangeSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppColors.orange),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Este presupuesto incluye precios de demostración. '
              '$demoPricesWarning',
              style: TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptimizeButton extends StatelessWidget {
  const _OptimizeButton({required this.projectId, required this.highlight});

  final String projectId;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    void open() => context.push('/projects/$projectId/budget/optimize');
    const icon = Icon(Icons.savings_outlined);
    const label = Text('Ajustar');
    if (highlight) {
      return FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.orange,
          minimumSize: const Size(0, 40),
        ),
        onPressed: open,
        icon: icon,
        label: label,
      );
    }
    return OutlinedButton.icon(onPressed: open, icon: icon, label: label);
  }
}
