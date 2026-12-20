// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/database/app_database.dart';
import '../../core/utils/money.dart';
import '../../core/utils/number_format.dart';
import '../budget/budget_summary.dart';
import '../catalog/demo_catalog.dart';
import '../design/design_options.dart';

/// Genera el informe de presupuesto en PDF. Funciona sin conexión: usa solo
/// los datos guardados en el dispositivo y fuentes estándar del PDF.
Future<Uint8List> buildBudgetReport(
  Project project,
  List<BudgetItem> items, {
  DateTime? generatedAt,
  List<ProjectSpace> spaces = const [],
  Uint8List? coverImage,
  String coverCaption = '',
}) async {
  final result = computeProjectBudget(project, items);
  final subtotals = subtotalsByCategory(items);
  final date = DateFormat('dd/MM/yyyy HH:mm')
      .format(generatedAt ?? DateTime.now());

  final navy = PdfColor.fromHex('#0F2444');
  final blue = PdfColor.fromHex('#2563EB');
  final orange = PdfColor.fromHex('#FF9800');
  final red = PdfColor.fromHex('#DC2626');
  final green = PdfColor.fromHex('#16A34A');

  pw.Widget kv(String k, String v, {bool bold = false, PdfColor? color}) {
    final style = pw.TextStyle(
      fontSize: 10.5,
      fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      color: color,
    );
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(vertical: 2.5),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(k, style: style),
          pw.Text(v, style: style),
        ],
      ),
    );
  }

  pw.Widget title(String text) => pw.Padding(
    padding: pw.EdgeInsets.only(top: 16, bottom: 6),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        fontSize: 13,
        fontWeight: pw.FontWeight.bold,
        color: navy,
      ),
    ),
  );

  pw.Widget cell(
    String text, {
    bool header = false,
    pw.TextAlign align = pw.TextAlign.left,
  }) {
    return pw.Padding(
      padding: pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      child: pw.Text(
        text,
        textAlign: align,
        style: pw.TextStyle(
          fontSize: 9.5,
          fontWeight: header ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: header ? PdfColors.white : null,
        ),
      ),
    );
  }

  pw.Widget itemsTable(List<BudgetItem> rows) {
    return pw.Table(
      columnWidths: {
        0: pw.FlexColumnWidth(4),
        1: pw.FlexColumnWidth(1.3),
        2: pw.FlexColumnWidth(1.3),
        3: pw.FlexColumnWidth(1.9),
        4: pw.FlexColumnWidth(1.9),
      },
      border: pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
        bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
      ),
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: blue),
          children: [
            cell('Descripción', header: true),
            cell('Cantidad', header: true, align: pw.TextAlign.right),
            cell('Unidad', header: true),
            cell('P. unitario', header: true, align: pw.TextAlign.right),
            cell('Subtotal', header: true, align: pw.TextAlign.right),
          ],
        ),
        for (final i in rows)
          pw.TableRow(
            children: [
              cell(i.isDemoPrice ? '${i.description} (demo)' : i.description),
              cell(formatQuantity(i.quantity), align: pw.TextAlign.right),
              cell(i.unit),
              cell(formatCents(i.unitPriceCents), align: pw.TextAlign.right),
              cell(
                formatCents((i.quantity * i.unitPriceCents).round()),
                align: pw.TextAlign.right,
              ),
            ],
          ),
      ],
    );
  }

  final location = [
    project.city,
    project.province,
  ].where((s) => s.trim().isNotEmpty).join(', ');
  final available = project.availableBudgetCents;
  final diff = result.differenceCents;
  final over = available > 0 && diff < 0;
  final perM2 = result.costPerM2Cents;

  final doc = pw.Document(
    title: 'Presupuesto - ${project.name}',
    author: 'BuildAI',
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.all(32),
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          'Página ${ctx.pageNumber} de ${ctx.pagesCount}',
          style: pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
        ),
      ),
      build: (ctx) => [
        pw.Container(
          padding: pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            color: navy,
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'BuildAI',
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                      color: orange,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'Informe de presupuesto',
                    style: pw.TextStyle(fontSize: 11, color: PdfColors.white),
                  ),
                ],
              ),
              pw.Text(
                date,
                style: pw.TextStyle(fontSize: 10, color: PdfColors.white),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 14),
        pw.Text(
          project.name,
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        if (project.description.trim().isNotEmpty) ...[
          pw.SizedBox(height: 4),
          pw.Text(project.description, style: pw.TextStyle(fontSize: 10)),
        ],
        if (coverImage != null) ...[
          pw.SizedBox(height: 10),
          pw.SizedBox(
            height: 180,
            width: PdfPageFormat.a4.width - 64,
            child: pw.ClipRRect(
              horizontalRadius: 6,
              verticalRadius: 6,
              child: pw.Image(pw.MemoryImage(coverImage), fit: pw.BoxFit.cover),
            ),
          ),
          pw.SizedBox(height: 3),
          pw.Text(
            coverCaption.trim().isEmpty
                ? 'Foto del proyecto'
                : 'Foto del proyecto: $coverCaption',
            style: pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700),
          ),
        ],
        title('Datos del proyecto'),
        kv('Tipo', project.projectType),
        if (location.isNotEmpty) kv('Ubicación', location),
        kv(
          'Área de construcción',
          '${formatQuantity(project.constructionAreaM2)} m²',
        ),
        if (project.landAreaM2 > 0)
          kv('Área del terreno', '${formatQuantity(project.landAreaM2)} m²'),
        kv('Pisos', '${project.floors}'),
        if (styleByKey(project.architecturalStyle) != null)
          kv('Estilo', styleByKey(project.architecturalStyle)!.label),
        kv('Nivel de acabados', finishLabel(project.finishLevel)),
        if (project.facadeMaterial.isNotEmpty)
          kv('Fachada', project.facadeMaterial),
        if (project.roofType.isNotEmpty) kv('Cubierta', project.roofType),
        if (project.exteriorColor.isNotEmpty)
          kv('Color exterior', project.exteriorColor),
        if (spaces.isNotEmpty)
          kv(
            'Espacios',
            spaces
                .map(
                  (s) =>
                      '${s.quantity} ${spaceLabel(s.spaceType).toLowerCase()}',
                )
                .join(', '),
          ),
        title('Resumen del presupuesto'),
        kv('Costo directo', formatCents(result.directCostCents)),
        kv('Costos indirectos', formatCents(result.indirectCostCents)),
        kv(
          'Imprevistos (${formatPercent(project.contingencyRate)}%)',
          formatCents(result.contingencyCents),
        ),
        kv(
          'Impuestos (${formatPercent(project.taxRate)}%)',
          formatCents(result.taxCents),
        ),
        pw.Divider(color: PdfColors.grey400),
        kv('Total estimado', formatCents(result.totalCents), bold: true),
        kv(
          'Costo por m²',
          perM2 == null ? 'No disponible (sin área)' : formatCents(perM2),
        ),
        if (available > 0) ...[
          kv('Presupuesto disponible', formatCents(available)),
          kv(
            over ? 'Excede el presupuesto en' : 'Saldo a favor',
            formatCents(diff.abs()),
            bold: true,
            color: over ? red : green,
          ),
        ],
        title('Detalle por categoría'),
        if (items.isEmpty)
          pw.Text(
            'Este proyecto todavía no tiene partidas registradas.',
            style: pw.TextStyle(fontSize: 10),
          )
        else
          for (final entry in subtotals.entries) ...[
            pw.Padding(
              padding: pw.EdgeInsets.only(top: 8, bottom: 4),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    entry.key,
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    formatCents(entry.value),
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            itemsTable(items.where((i) => i.category == entry.key).toList()),
          ],
        title('Advertencias'),
        if (items.any((i) => i.isDemoPrice))
          pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 6),
            child: pw.Text(
              'Este presupuesto incluye partidas marcadas (demo) con precios '
              'de demostración. $demoPricesWarning',
              style: pw.TextStyle(fontSize: 9.5, color: red),
            ),
          ),
        pw.Text(
          'Este documento es una estimación preliminar de planificación. No es '
          'una cotización definitiva, un plano constructivo ni un cálculo '
          'estructural, y no sustituye el criterio de un arquitecto o '
          'ingeniero. Las cantidades y los precios fueron ingresados por el '
          'usuario; BuildAI no verifica su fuente ni su vigencia.',
          style: pw.TextStyle(fontSize: 9.5, color: PdfColors.grey700),
        ),
      ],
    ),
  );

  return doc.save();
}
