import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_theme.dart';
import '../../core/connectivity/connection_status.dart';
import '../../core/database/providers.dart';
import '../../core/storage/image_storage.dart';

final imagesUsageProvider = StreamProvider<({int count, int bytes})>(
  (ref) => ref.watch(appDatabaseProvider).watchImagesUsage(),
);

/// "1,5 MB", "820 KB"
String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

/// Pantalla 25: almacenamiento local y estado de sincronización.
class StoragePage extends ConsumerStatefulWidget {
  const StoragePage({super.key});

  @override
  ConsumerState<StoragePage> createState() => _StoragePageState();
}

class _StoragePageState extends ConsumerState<StoragePage> {
  bool _cleaning = false;

  Future<void> _cleanDeleted() async {
    final db = ref.read(appDatabaseProvider);
    final orphans = await db.imagesOfDeletedProjects();
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (orphans.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No hay fotos de proyectos eliminados.')),
      );
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Liberar espacio?'),
        content: Text(
          'Se borrarán ${orphans.length} fotos de proyectos que ya '
          'eliminaste. No se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _cleaning = true);
    try {
      final storage = await ref.read(imageStorageProvider.future);
      for (final img in orphans) {
        await db.deleteImage(img.id);
        await storage.delete(img.projectId, img.fileName);
      }
      messenger.showSnackBar(
        SnackBar(content: Text('Se borraron ${orphans.length} fotos.')),
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo liberar el espacio.')),
      );
    } finally {
      if (mounted) setState(() => _cleaning = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final projects =
        ref.watch(projectsStreamProvider).asData?.value.length ?? 0;
    final usage =
        ref.watch(imagesUsageProvider).asData?.value ?? (count: 0, bytes: 0);
    final online = ref.watch(isOnlineProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Almacenamiento')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.home_work_outlined),
                  title: const Text('Proyectos locales'),
                  trailing: Text('$projects', style: text.titleMedium),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title: const Text('Fotos guardadas'),
                  trailing: Text('${usage.count}', style: text.titleMedium),
                ),
                ListTile(
                  leading: const Icon(Icons.sd_storage_outlined),
                  title: const Text('Espacio de las fotos'),
                  trailing: Text(
                    formatBytes(usage.bytes),
                    style: text.titleMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    online ? Icons.cloud_outlined : Icons.cloud_off,
                    color: online ? AppColors.green : AppColors.textSecondary,
                  ),
                  title: const Text('Conexión'),
                  trailing: Text(online ? 'En línea' : 'Sin conexión'),
                ),
                const ListTile(
                  leading: Icon(Icons.sync_disabled),
                  title: Text('Sincronización'),
                  subtitle: Text(
                    'Desactivada. Tus datos se guardan solo en este '
                    'teléfono. La copia en la nube llegará con la cuenta de '
                    'usuario.',
                  ),
                ),
                const ListTile(
                  leading: Icon(Icons.pending_actions_outlined),
                  title: Text('Cambios pendientes'),
                  trailing: Text('Ninguno'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _cleaning ? null : _cleanDeleted,
            icon: const Icon(Icons.cleaning_services_outlined),
            label: const Text('Borrar fotos de proyectos eliminados'),
          ),
          const SizedBox(height: 8),
          Text(
            'Si desinstalas la app se borran los proyectos y las fotos, '
            'porque por ahora no hay copia en la nube.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
