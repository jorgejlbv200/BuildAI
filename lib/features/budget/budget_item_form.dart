import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../catalog/catalog_page.dart';
import '../catalog/demo_catalog.dart';

const budgetCategories = [
  'Cimentación',
  'Estructura',
  'Mampostería',
  'Cubierta',
  'Instalaciones eléctricas',
  'Instalaciones sanitarias',
  'Acabados',
  'Mano de obra',
  'Transporte',
  'Otros gastos',
];

Future<void> showBudgetItemForm(
  BuildContext context,
  String projectId, {
  BudgetItem? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _BudgetItemForm(projectId: projectId, existing: existing),
  );
}

class _BudgetItemForm extends ConsumerStatefulWidget {
  const _BudgetItemForm({required this.projectId, this.existing});

  final String projectId;
  final BudgetItem? existing;

  @override
  ConsumerState<_BudgetItemForm> createState() => _BudgetItemFormState();
}

class _BudgetItemFormState extends ConsumerState<_BudgetItemForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _description;
  late final TextEditingController _quantity;
  late final TextEditingController _unit;
  late final TextEditingController _price;
  late String _category;
  late String _type;
  CatalogEntry? _picked;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _description = TextEditingController(text: e?.description ?? '');
    _quantity = TextEditingController(
      text: e == null
          ? ''
          : (e.quantity == e.quantity.roundToDouble()
                ? e.quantity.toStringAsFixed(0)
                : e.quantity.toString()),
    );
    _unit = TextEditingController(text: e?.unit ?? 'u');
    _price = TextEditingController(
      text: e == null ? '' : (e.unitPriceCents / 100).toStringAsFixed(2),
    );
    _category = e?.category ?? budgetCategories.first;
    _type = e?.itemType ?? 'material';
  }

  @override
  void dispose() {
    _description.dispose();
    _quantity.dispose();
    _unit.dispose();
    _price.dispose();
    super.dispose();
  }

  double? _parse(String? s) =>
      double.tryParse((s ?? '').trim().replaceAll(',', '.'));

  Future<void> _pickFromCatalog() async {
    final e = await showCatalogPicker(context);
    if (e == null || !mounted) return;
    setState(() {
      _picked = e;
      _description.text = e.name;
      _unit.text = e.unit;
      _price.text = (e.unitPriceCents / 100).toStringAsFixed(2);
      _category = e.category;
      _type = e.itemType;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final existing = widget.existing;
    final cents = (_parse(_price.text)! * 100).round();
    // Se marca como demostración solo si el precio sigue siendo el del catálogo.
    final isDemo = _picked != null
        ? cents == _picked!.unitPriceCents
        : (existing != null &&
              existing.isDemoPrice &&
              cents == existing.unitPriceCents);
    await ref
        .read(appDatabaseProvider)
        .upsertBudgetItem(
          BudgetItemsCompanion(
            id: Value(existing?.id ?? const Uuid().v4()),
            projectId: Value(widget.projectId),
            category: Value(_category),
            itemType: Value(_type),
            description: Value(_description.text.trim()),
            quantity: Value(_parse(_quantity.text)!),
            unit: Value(_unit.text.trim()),
            unitPriceCents: Value(cents),
            priceSource: Value(isDemo ? demoPriceSource : userPriceSource),
            isDemoPrice: Value(isDemo),
            createdAt: Value(existing?.createdAt ?? now),
            updatedAt: Value(now),
          ),
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const numeric = TextInputType.numberWithOptions(decimal: true);
    final editing = widget.existing != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                editing ? 'Editar partida' : 'Agregar partida',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              if (!editing) ...[
                OutlinedButton.icon(
                  onPressed: _pickFromCatalog,
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Elegir del catálogo (demostración)'),
                ),
                if (_picked != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      'Precio de demostración: no es un precio real de mercado.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                const SizedBox(height: 12),
              ],
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'material', label: Text('Material')),
                  ButtonSegment(value: 'labor', label: Text('Mano de obra')),
                  ButtonSegment(value: 'other', label: Text('Otro')),
                ],
                selected: {_type},
                onSelectionChanged: (s) => setState(() => _type = s.first),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                key: ValueKey(_category),
                initialValue: _category,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final c in budgetCategories)
                    DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _description,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Descripción (ej. Cemento, Albañil)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Escribe una descripción'
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _quantity,
                      keyboardType: numeric,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) {
                        final n = _parse(v);
                        return (n == null || n <= 0) ? 'Mayor que 0' : null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _unit,
                      decoration: const InputDecoration(
                        labelText: 'Unidad (m², saco, día)',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Indica la unidad'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _price,
                keyboardType: numeric,
                decoration: const InputDecoration(
                  labelText: 'Precio unitario (USD)',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final n = _parse(v);
                  return (n == null || n < 0)
                      ? 'Ingresa un precio válido'
                      : null;
                },
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _save,
                child: Text(editing ? 'Guardar cambios' : 'Agregar partida'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
