import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';

/// Muestra una foto a pantalla completa, con nota y opción de eliminar.
class PhotoViewerPage extends ConsumerWidget {
  const PhotoViewerPage({super.key, required this.image});

  final ProjectImage image;

  Future<void> _editCaption(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(text: image.caption);
    final caption = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nota de la foto'),
        content: TextField(
          controller: controller,
          maxLength: 120,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Ej.: frente del terreno',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    if (caption == null) return;
    await ref.read(appDatabaseProvider).updateImageCaption(image.id, caption);
    if (context.mounted) Navigator.pop(context);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Eliminar esta foto?'),
        content: const Text('Se borrará del teléfono y no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(appDatabaseProvider).deleteImage(image.id);
    final storage = await ref.read(imageStorageProvider.future);
    await storage.delete(image.projectId, image.fileName);
    if (context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storage = ref.watch(imageStorageProvider).asData?.value;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(image.caption.isEmpty ? 'Foto' : image.caption),
        actions: [
          IconButton(
            tooltip: 'Editar nota',
            icon: const Icon(Icons.edit_note),
            onPressed: () => _editCaption(context, ref),
          ),
          IconButton(
            tooltip: 'Eliminar',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _delete(context, ref),
          ),
        ],
      ),
      body: storage == null
          ? const Center(child: CircularProgressIndicator())
          : InteractiveViewer(
              child: Center(
                child: Image.file(
                  storage.fileFor(image.projectId, image.fileName),
                  errorBuilder: (_, _, _) => const Text(
                    'No se encontró el archivo de esta foto.',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
    );
  }
}
