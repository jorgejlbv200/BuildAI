import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/utils/number_format.dart';

const _projectTypes = [
  'Casa',
  'Departamento',
  'Local comercial',
  'Remodelación',
  'Ampliación',
  'Habitación',
  'Otro',
];

/// Pantalla para editar un proyecto existente (reutiliza el formulario).
class EditProjectPage extends ConsumerWidget {
  const EditProjectPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectByIdProvider(projectId));
    return Scaffold(
      appBar: AppBar(title: const Text('Editar proyecto')),
      body: projectAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            const Center(child: Text('No se pudo cargar el proyecto.')),
        data: (p) => p == null
            ? const Center(child: Text('Este proyecto ya no existe.'))
            : CreateProjectPage(key: ValueKey(p.id), existing: p),
      ),
    );
  }
}

class CreateProjectPage extends ConsumerStatefulWidget {
  const CreateProjectPage({super.key, this.existing});

  /// Si no es nulo, el formulario edita este proyecto en vez de crear uno.
  final Project? existing;

  @override
  ConsumerState<CreateProjectPage> createState() => _CreateProjectPageState();
}

class _CreateProjectPageState extends ConsumerState<CreateProjectPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  final _province = TextEditingController();
  final _city = TextEditingController();
  final _land = TextEditingController();
  final _construction = TextEditingController();
  final _budget = TextEditingController();
  String _type = 'Casa';
  int _floors = 1;
  bool _saving = false;

  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _name.text = e.name;
      _description.text = e.description;
      _province.text = e.province;
      _city.text = e.city;
      _land.text = e.landAreaM2 > 0 ? formatQuantity(e.landAreaM2) : '';
      _construction.text = formatQuantity(e.constructionAreaM2);
      _budget.text = e.availableBudgetCents > 0
          ? (e.availableBudgetCents / 100).toStringAsFixed(2)
          : '';
      _type = e.projectType;
      _floors = e.floors < 1 ? 1 : (e.floors > 4 ? 4 : e.floors);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _province.dispose();
    _city.dispose();
    _land.dispose();
    _construction.dispose();
    _budget.dispose();
    super.dispose();
  }

  double _num(String s) => double.tryParse(s.trim().replaceAll(',', '.')) ?? 0;

  String? _positiveNumber(String? v) {
    final n = double.tryParse((v ?? '').trim().replaceAll(',', '.'));
    if (n == null || n <= 0) return 'Ingresa un número mayor que 0';
    return null;
  }

  String? _optionalNumber(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = double.tryParse(v.trim().replaceAll(',', '.'));
    if (n == null || n < 0) return 'Ingresa un número válido';
    return null;
  }

  void _clear() {
    _name.clear();
    _description.clear();
    _province.clear();
    _city.clear();
    _land.clear();
    _construction.clear();
    _budget.clear();
    setState(() {
      _type = 'Casa';
      _floors = 1;
      _saving = false;
    });
  }

  Future<void> _saveEdit() async {
    try {
      await ref
          .read(appDatabaseProvider)
          .updateProjectDetails(
            id: widget.existing!.id,
            name: _name.text.trim(),
            description: _description.text.trim(),
            projectType: _type,
            province: _province.text.trim(),
            city: _city.text.trim(),
            landAreaM2: _num(_land.text),
            constructionAreaM2: _num(_construction.text),
            floors: _floors,
            availableBudgetCents: (_num(_budget.text) * 100).round(),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Cambios guardados.')));
      context.pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudieron guardar los cambios. Inténtalo de nuevo.',
          ),
        ),
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    if (_editing) {
      await _saveEdit();
      return;
    }
    try {
      final now = DateTime.now();
      await ref
          .read(appDatabaseProvider)
          .upsertProject(
            ProjectsCompanion.insert(
              id: const Uuid().v4(),
              name: _name.text.trim(),
              projectType: _type,
              createdAt: now,
              updatedAt: now,
              description: Value(_description.text.trim()),
              province: Value(_province.text.trim()),
              city: Value(_city.text.trim()),
              landAreaM2: Value(_num(_land.text)),
              constructionAreaM2: Value(_num(_construction.text)),
              floors: Value(_floors),
              availableBudgetCents: Value((_num(_budget.text) * 100).round()),
            ),
          );
      if (!mounted) return;
      _clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Proyecto guardado en tu dispositivo.')),
      );
      context.go('/projects');
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar el proyecto. Inténtalo de nuevo.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              _editing ? 'Datos del proyecto' : 'Nuevo proyecto',
              style: text.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Cuéntanos sobre tu idea. Puedes editar los datos después.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: 20),
            Text('Tipo de proyecto', style: text.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in _projectTypes)
                  ChoiceChip(
                    label: Text(t),
                    selected: _type == t,
                    onSelected: (_) => setState(() => _type = t),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Nombre del proyecto',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Escribe un nombre para tu proyecto'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Descripción (opcional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _province,
                    decoration: const InputDecoration(
                      labelText: 'Provincia',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _city,
                    decoration: const InputDecoration(
                      labelText: 'Ciudad',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _land,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Terreno (m²)',
                      border: OutlineInputBorder(),
                    ),
                    validator: _optionalNumber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _construction,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Construcción (m²)',
                      border: OutlineInputBorder(),
                    ),
                    validator: _positiveNumber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _budget,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Presupuesto disponible (USD)',
                prefixText: '\$ ',
                border: OutlineInputBorder(),
              ),
              validator: _optionalNumber,
            ),
            const SizedBox(height: 16),
            Text('Número de pisos', style: text.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 1, label: Text('1')),
                ButtonSegment(value: 2, label: Text('2')),
                ButtonSegment(value: 3, label: Text('3')),
                ButtonSegment(value: 4, label: Text('4')),
              ],
              selected: {_floors},
              onSelectionChanged: (s) => setState(() => _floors = s.first),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_editing ? 'Guardar cambios' : 'Guardar proyecto'),
            ),
          ],
        ),
      ),
    );
  }
}
