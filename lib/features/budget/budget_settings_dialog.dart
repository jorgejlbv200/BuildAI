import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/number_format.dart';

Future<void> showBudgetSettingsDialog(BuildContext context, Project project) {
  return showDialog<void>(
    context: context,
    builder: (_) => _BudgetSettingsDialog(project: project),
  );
}

class _BudgetSettingsDialog extends ConsumerStatefulWidget {
  const _BudgetSettingsDialog({required this.project});

  final Project project;

  @override
  ConsumerState<_BudgetSettingsDialog> createState() =>
      _BudgetSettingsDialogState();
}

class _BudgetSettingsDialogState extends ConsumerState<_BudgetSettingsDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _indirect;
  late final TextEditingController _contingency;
  late final TextEditingController _tax;

  @override
  void initState() {
    super.initState();
    final p = widget.project;
    _indirect = TextEditingController(
      text: p.indirectCostCents == 0
          ? ''
          : (p.indirectCostCents / 100).toStringAsFixed(2),
    );
    _contingency = TextEditingController(
      text: p.contingencyRate == 0 ? '' : formatPercent(p.contingencyRate),
    );
    _tax = TextEditingController(
      text: p.taxRate == 0 ? '' : formatPercent(p.taxRate),
    );
  }

  @override
  void dispose() {
    _indirect.dispose();
    _contingency.dispose();
    _tax.dispose();
    super.dispose();
  }

  double _num(String s) => double.tryParse(s.trim().replaceAll(',', '.')) ?? 0;

  String? _validateMoney(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = double.tryParse(v.trim().replaceAll(',', '.'));
    if (n == null || n < 0) return 'Ingresa un valor válido';
    return null;
  }

  String? _validatePercent(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = double.tryParse(v.trim().replaceAll(',', '.'));
    if (n == null || n < 0 || n > 100) return 'Ingresa un valor entre 0 y 100';
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(appDatabaseProvider)
        .updateBudgetSettings(
          widget.project.id,
          indirectCostCents: (_num(_indirect.text) * 100).round(),
          contingencyRate: _num(_contingency.text) / 100,
          taxRate: _num(_tax.text) / 100,
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const numeric = TextInputType.numberWithOptions(decimal: true);
    return AlertDialog(
      title: const Text('Parámetros del presupuesto'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _indirect,
                keyboardType: numeric,
                decoration: const InputDecoration(
                  labelText: 'Costos indirectos (USD)',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                ),
                validator: _validateMoney,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _contingency,
                keyboardType: numeric,
                decoration: const InputDecoration(
                  labelText: 'Imprevistos (%)',
                  suffixText: '%',
                  border: OutlineInputBorder(),
                ),
                validator: _validatePercent,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tax,
                keyboardType: numeric,
                decoration: const InputDecoration(
                  labelText: 'Impuestos (%)',
                  suffixText: '%',
                  border: OutlineInputBorder(),
                ),
                validator: _validatePercent,
              ),
              const SizedBox(height: 8),
              Text(
                'Define tú los porcentajes según tu caso. La app no asume '
                'valores por defecto.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _save, child: const Text('Guardar')),
      ],
    );
  }
}
