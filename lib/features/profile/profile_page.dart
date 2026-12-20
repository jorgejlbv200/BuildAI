import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/providers.dart';
import '../../core/settings/app_settings.dart';

final projectsWithBudgetProvider = StreamProvider<int>(
  (ref) => ref.watch(appDatabaseProvider).watchProjectsWithBudget(),
);

/// Pantalla 30: perfil (modo invitado).
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _editName(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(
      text: ref.read(settingsProvider).displayName,
    );
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Cómo te llamas?'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 40,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Tu nombre'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    if (name != null) {
      await ref.read(settingsProvider.notifier).setDisplayName(name);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final settings = ref.watch(settingsProvider);
    final projects =
        ref.watch(projectsStreamProvider).asData?.value.length ?? 0;
    final withBudget = ref.watch(projectsWithBudgetProvider).asData?.value ?? 0;
    final name = settings.displayName.trim();
    final initial = name.isEmpty ? null : name.characters.first.toUpperCase();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Perfil', style: text.headlineSmall),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.orangeSoft,
                child: initial == null
                    ? const Icon(
                        Icons.person,
                        color: AppColors.orange,
                        size: 32,
                      )
                    : Text(
                        initial,
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isEmpty ? 'Invitado' : name,
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Perfil invitado · sin correo', style: text.bodySmall),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Editar nombre',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _editName(context, ref),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Stat(label: 'Proyectos', value: '$projects'),
              const SizedBox(width: 8),
              _Stat(label: 'Con presupuesto', value: '$withBudget'),
              const SizedBox(width: 8),
              _Stat(label: 'Disponibles sin internet', value: '$projects'),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                _Link(
                  icon: Icons.folder_outlined,
                  title: 'Mis proyectos',
                  onTap: () => context.go('/projects'),
                ),
                _Link(
                  icon: Icons.settings_outlined,
                  title: 'Configuración',
                  onTap: () => context.push('/profile/settings'),
                ),
                _Link(
                  icon: Icons.storage_outlined,
                  title: 'Almacenamiento',
                  onTap: () => context.push('/projects/storage'),
                ),
                _Link(
                  icon: Icons.help_outline,
                  title: 'Ayuda y soporte',
                  onTap: () => context.push('/profile/help'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.cloud_outlined),
              title: const Text('Cuenta en la nube'),
              subtitle: const Text(
                'Iniciar sesión y guardar copia de tus proyectos estará '
                'disponible en una próxima versión. Mientras tanto, todo se '
                'guarda solo en este teléfono.',
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.lock_clock_outlined),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Como invitado no hay sesión que cerrar.',
            style: text.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              Text(
                value,
                style: text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.blue,
                ),
              ),
              Text(label, style: text.bodySmall, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({required this.icon, required this.title, required this.onTap});

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
