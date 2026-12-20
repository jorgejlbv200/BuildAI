import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../core/utils/money.dart';
import 'demo_catalog.dart';

String _norm(String s) {
  const from = 'áéíóúüñ';
  const to = 'aeiouun';
  var out = s.toLowerCase();
  for (var i = 0; i < from.length; i++) {
    out = out.replaceAll(from[i], to[i]);
  }
  return out;
}

/// Pantalla para consultar el catálogo de demostración.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de materiales')),
      body: const SafeArea(child: CatalogList()),
    );
  }
}

/// Abre el catálogo en una hoja inferior y devuelve la entrada elegida.
Future<CatalogEntry?> showCatalogPicker(BuildContext context) {
  return showModalBottomSheet<CatalogEntry>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => SizedBox(
      height: MediaQuery.of(ctx).size.height * 0.85,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Elegir del catálogo',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: 'Cerrar',
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
          ),
          Expanded(child: CatalogList(onSelect: (e) => Navigator.pop(ctx, e))),
        ],
      ),
    ),
  );
}

class CatalogList extends StatefulWidget {
  const CatalogList({super.key, this.onSelect});

  /// Si es nulo, la lista es solo de consulta.
  final ValueChanged<CatalogEntry>? onSelect;

  @override
  State<CatalogList> createState() => _CatalogListState();
}

class _CatalogListState extends State<CatalogList> {
  String _query = '';
  String? _type; // null = todos

  @override
  Widget build(BuildContext context) {
    final q = _norm(_query.trim());
    final list = [
      for (final e in demoCatalog)
        if ((_type == null || e.itemType == _type) &&
            (q.isEmpty ||
                _norm(e.name).contains(q) ||
                _norm(e.category).contains(q)))
          e,
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Buscar material o actividad',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Todos'),
                  selected: _type == null,
                  onSelected: (_) => setState(() => _type = null),
                ),
                ChoiceChip(
                  label: const Text('Materiales'),
                  selected: _type == 'material',
                  onSelected: (_) => setState(() => _type = 'material'),
                ),
                ChoiceChip(
                  label: const Text('Mano de obra'),
                  selected: _type == 'labor',
                  onSelected: (_) => setState(() => _type = 'labor'),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Container(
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
                    demoDisclaimer,
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: list.isEmpty
              ? const Center(child: Text('No se encontraron resultados.'))
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final e = list[i];
                    return Card(
                      child: ListTile(
                        onTap: widget.onSelect == null
                            ? null
                            : () => widget.onSelect!(e),
                        title: Text(
                          e.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('${e.category} · por ${e.unit}'),
                        trailing: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              formatCents(e.unitPriceCents),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Text(
                              'DEMO',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
