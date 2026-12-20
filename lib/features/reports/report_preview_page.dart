import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';
import 'budget_report.dart';

/// Nombre de archivo seguro para el PDF de un proyecto.
String reportFileName(Project project) {
  final safe = project.name.replaceAll(
    RegExp(r'[^\p{L}\p{N} ._-]', unicode: true),
    '',
  );
  return 'Presupuesto ${safe.trim().isEmpty ? 'BuildAI' : safe.trim()}.pdf';
}

/// Genera el PDF con los datos guardados y la foto más reciente, si existe.
Future<Uint8List> buildReportFor(
  WidgetRef ref,
  Project project,
  List<BudgetItem> items,
) async {
  final spaces =
      ref.read(projectSpacesProvider(project.id)).asData?.value ??
      const <ProjectSpace>[];
  final images =
      ref.read(projectImagesProvider(project.id)).asData?.value ??
      const <ProjectImage>[];
  Uint8List? cover;
  var caption = '';
  if (images.isNotEmpty) {
    try {
      final storage = await ref.read(imageStorageProvider.future);
      final file = storage.fileFor(project.id, images.first.fileName);
      if (await file.exists()) {
        cover = await file.readAsBytes();
        caption = images.first.caption;
      }
    } catch (_) {
      cover = null;
    }
  }
  return buildBudgetReport(
    project,
    items,
    spaces: spaces,
    coverImage: cover,
    coverCaption: caption,
  );
}

/// Comparte el PDF por WhatsApp, correo, Drive u otra app del teléfono.
Future<void> shareReport(
  BuildContext context,
  WidgetRef ref,
  Project project,
  List<BudgetItem> items,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    final bytes = await buildReportFor(ref, project, items);
    await Printing.sharePdf(bytes: bytes, filename: reportFileName(project));
  } catch (_) {
    messenger.showSnackBar(
      const SnackBar(content: Text('No se pudo compartir el informe.')),
    );
  }
}

class ReportPreviewPage extends ConsumerWidget {
  const ReportPreviewPage({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectByIdProvider(projectId));
    final itemsAsync = ref.watch(budgetItemsProvider(projectId));
    // Se observan para que la vista previa se actualice si cambian.
    ref.watch(projectSpacesProvider(projectId));
    ref.watch(projectImagesProvider(projectId));
    final project = projectAsync.asData?.value;
    final items = itemsAsync.asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Informe PDF'),
        actions: [
          if (project != null && items != null)
            IconButton(
              tooltip: 'Compartir',
              icon: const Icon(Icons.share_outlined),
              onPressed: () => shareReport(context, ref, project, items),
            ),
        ],
      ),
      body: projectAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            const Center(child: Text('No se pudo cargar el proyecto.')),
        data: (project) {
          if (project == null) {
            return const Center(child: Text('Este proyecto ya no existe.'));
          }
          return itemsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                const Center(child: Text('No se pudo cargar el presupuesto.')),
            data: (items) => PdfPreview(
              build: (format) => buildReportFor(ref, project, items),
              pdfFileName: reportFileName(project),
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
            ),
          );
        },
      ),
    );
  }
}
