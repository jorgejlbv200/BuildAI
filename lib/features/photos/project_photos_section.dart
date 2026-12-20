import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';
import 'photo_viewer_page.dart';

/// Fotos del terreno o de referencia, guardadas en el teléfono.
class ProjectPhotosSection extends ConsumerStatefulWidget {
  const ProjectPhotosSection({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<ProjectPhotosSection> createState() =>
      _ProjectPhotosSectionState();
}

class _ProjectPhotosSectionState extends ConsumerState<ProjectPhotosSection> {
  bool _saving = false;

  Future<void> _add() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Tomar foto'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Elegir de la galería'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
      );
      if (picked == null) return;
      setState(() => _saving = true);
      final storage = await ref.read(imageStorageProvider.future);
      final saved = await storage.save(widget.projectId, File(picked.path));
      await ref
          .read(appDatabaseProvider)
          .insertImage(
            ProjectImagesCompanion.insert(
              id: const Uuid().v4(),
              projectId: widget.projectId,
              fileName: saved.fileName,
              createdAt: DateTime.now(),
              sizeBytes: Value(saved.sizeBytes),
            ),
          );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo guardar la foto. Revisa los permisos de cámara o '
            'galería.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final images =
        ref.watch(projectImagesProvider(widget.projectId)).asData?.value ??
        const <ProjectImage>[];
    final storage = ref.watch(imageStorageProvider).asData?.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fotos del proyecto',
          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          'Terreno, referencias o avances. Se guardan en tu teléfono y se '
          'ven sin internet.',
          style: text.bodySmall,
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 104,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _AddTile(busy: _saving, onTap: _saving ? null : _add),
              for (final img in images)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: _Thumb(
                    file: storage?.fileFor(img.projectId, img.fileName),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PhotoViewerPage(image: img),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({required this.busy, required this.onTap});

  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 104,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: busy
            ? const Center(child: CircularProgressIndicator())
            : const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, color: AppColors.blue),
                  SizedBox(height: 6),
                  Text('Agregar', style: TextStyle(color: AppColors.blue)),
                ],
              ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.file, required this.onTap});

  final File? file;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final f = file;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 104,
          height: 104,
          child: f == null
              ? const ColoredBox(color: AppColors.border)
              : Image.file(
                  f,
                  fit: BoxFit.cover,
                  cacheWidth: 320,
                  errorBuilder: (_, _, _) => const ColoredBox(
                    color: AppColors.border,
                    child: Icon(Icons.broken_image_outlined),
                  ),
                ),
        ),
      ),
    );
  }
}
