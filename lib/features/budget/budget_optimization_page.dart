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

/// Pantalla 21: alternativas para ajustar el proyecto al dinero disponible.
class BudgetOptimizationPage extends ConsumerStatefulWidget {
  const BudgetOptimizationPage({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<BudgetOptimizationPage> createState() =>
      _BudgetOptimizationPageState();
}

class _BudgetOptimizationPageState
    extends ConsumerState<BudgetOptimizationPage> {
  /// Alternativas que el usuario rechazó en esta visita.
  final _dismissed = <OptimizationKind>{};
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final project = ref
        .watch(projectByIdProvider(widget.projectId))
        .asData
        ?.value;
    final itemsAsync = ref.watch(budgetItemsProvider(widget.projectId));

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustar a mi presupuesto')),
      body: project == null
          ? const Center(child: CircularProgressIndicator())
          : itemsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => const Center(
                child: Text('No se pudo cargar el presupuesto.'),
              ),
              data: (items) => _buildBody(context, project, items),
            ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    Project project,
    List<BudgetItem> items,
  ) {
    final text = Theme.of(context).textTheme;
    final lines = budgetLinesFor(items);
    final analysis = analyzeOptimization(
      lines: lines,
      params: projectBudgetParams(project),
      currentLevel: project.finishLevel,
    );
    final options = analysis.options
        .where((o) => !_dismissed.contains(o.kind))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        _StatusCard(analysis: analysis),
        const SizedBox(height: 16),
        Text('Alternativas de reducción', style: text.titleMedium),
        const SizedBox(height: 8),
        if (items.isEmpty)
          const Text(
            'Agrega partidas al presupuesto para calcular el ahorro de cada '
            'alternativa.',
          ),
        for (final o in options) ...[
          _OptionCard(
            option: o,
            overCents: analysis.overCents,
            busy: _busy,
            onApply: o.canApply ? () => _apply(project, lines, o) : null,
            onDismiss: () => setState(() => _dismissed.add(o.kind)),
          ),
          const SizedBox(height: 10),
        ],
        if (_dismissed.isNotEmpty)
          TextButton(
            onPressed: () => setState(_dismissed.clear),
            child: const Text('Mostrar alternativas descartadas'),
          ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.orangeSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.shield_outlined, color: AppColors.orange),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'BuildAI nunca propone recortar la cimentación, la '
                  'estructura ni las instalaciones eléctricas y sanitarias, '
                  'ni saltarse requisitos legales. Los ahorros son '
                  'estimaciones con datos de demostración; consulta a un '
                  'profesional antes de decidir.',
                  style: TextStyle(color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _apply(
    Project project,
    List<BudgetLine> lines,
    OptimizationOption option,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('¿Aplicar "${option.title}"?'),
        content: Text(
          '${option.description}\n\nEl nuevo total estimado será '
          '${formatCents(option.newTotalCents ?? 0)}. Se modificarán las '
          'partidas de este proyecto. Si prefieres conservar el original, '
          'duplica el proyecto antes de aplicar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Aplicar'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    setState(() => _busy = true);
    final db = ref.read(appDatabaseProvider);
    final messenger = ScaffoldMessenger.of(context);
    try {
      switch (option.kind) {
        case OptimizationKind.finishes:
          final target = option.targetLevel!;
          final scale = finishScale(project.finishLevel, target);
          await db.applyBudgetAdjustment(
            project.id,
            finishLevel: target,
            unitPrices: {
              for (final l in lines.where(isFinishLine))
                if (l.id.isNotEmpty) l.id: (l.unitPriceCents * scale).round(),
            },
            priceNote: 'Ajustado a acabados ${finishLabel(target)}',
          );
        case OptimizationKind.area:
          final factor = option.areaFactor!;
          await db.applyBudgetAdjustment(
            project.id,
            constructionAreaM2: project.constructionAreaM2 * factor,
            quantities: {
              for (final l in lines)
                if (l.id.isNotEmpty) l.id: scaleQuantity(l, factor),
            },
          );
        default:
          return;
      }
      messenger.showSnackBar(
        SnackBar(content: Text('Se aplicó "${option.title}".')),
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo aplicar el cambio.')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.analysis});

  final OptimizationAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final a = analysis;
    final String title;
    final String detail;
    final Color color;
    if (a.availableCents <= 0) {
      title = 'Sin presupuesto disponible';
      detail =
          'Indica cuánto dinero tienes en los datos del proyecto para saber '
          'si te alcanza.';
      color = AppColors.textSecondary;
    } else if (a.isOverBudget) {
      title = 'Te excedes por ${formatCents(a.overCents)}';
      detail =
          'El total estimado (${formatCents(a.totalCents)}) supera tu '
          'presupuesto (${formatCents(a.availableCents)}) en '
          '${a.overPercent.toStringAsFixed(1)} %.';
      color = AppColors.red;
    } else {
      title = 'Tu presupuesto alcanza';
      detail =
          'Te sobran ${formatCents(a.availableCents - a.totalCents)}. Aun así '
          'puedes revisar estas alternativas para ahorrar.';
      color = AppColors.green;
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: text.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 6),
            Text(detail),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.option,
    required this.overCents,
    required this.busy,
    required this.onApply,
    required this.onDismiss,
  });

  final OptimizationOption option;
  final int overCents;
  final bool busy;
  final VoidCallback? onApply;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final o = option;
    final savings = o.savingsCents;
    final covers = savings != null && overCents > 0 && savings >= overCents;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              o.title,
              style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(o.description, style: text.bodySmall),
            if (savings != null) ...[
              const SizedBox(height: 8),
              Text(
                o.isDeferral
                    ? 'Pospones ${formatCents(savings)}'
                    : 'Ahorro estimado: ${formatCents(savings)}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: o.isDeferral ? AppColors.orange : AppColors.green,
                ),
              ),
              if (o.newTotalCents != null)
                Text(
                  o.isDeferral
                      ? 'Primera etapa: ${formatCents(o.newTotalCents!)}'
                      : 'Nuevo total: ${formatCents(o.newTotalCents!)}',
                  style: text.bodySmall,
                ),
              if (covers)
                Text(
                  'Con esto entras en tu presupuesto.',
                  style: text.bodySmall?.copyWith(color: AppColors.green),
                ),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onDismiss,
                  child: const Text('Descartar'),
                ),
                if (onApply != null)
                  TextButton(
                    onPressed: busy ? null : onApply,
                    child: const Text('Aplicar'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
