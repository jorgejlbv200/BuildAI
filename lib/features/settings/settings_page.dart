import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/settings/app_settings.dart';

/// Pantalla 31: configuración guardada en el teléfono.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final text = Theme.of(context).textTheme;

    Widget header(String t) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        t,
        style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          header('Apariencia'),
          RadioGroup<ThemeMode>(
            groupValue: s.themeMode,
            onChanged: (m) {
              if (m != null) notifier.setThemeMode(m);
            },
            child: const Column(
              children: [
                RadioListTile(
                  value: ThemeMode.system,
                  title: Text('Tema del sistema'),
                ),
                RadioListTile(
                  value: ThemeMode.light,
                  title: Text('Tema claro'),
                ),
                RadioListTile(
                  value: ThemeMode.dark,
                  title: Text('Tema oscuro'),
                ),
              ],
            ),
          ),
          header('Región'),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('Idioma'),
            subtitle: Text('Español. Más idiomas en próximas versiones.'),
          ),
          const ListTile(
            leading: Icon(Icons.attach_money),
            title: Text('Moneda'),
            subtitle: Text('Dólar estadounidense (USD)'),
          ),
          const ListTile(
            leading: Icon(Icons.straighten),
            title: Text('Unidades'),
            subtitle: Text('Sistema métrico (m, m², m³)'),
          ),
          header('Datos'),
          const ListTile(
            leading: Icon(Icons.save_outlined),
            title: Text('Guardado automático'),
            subtitle: Text(
              'Siempre activo: cada cambio se guarda al momento en el teléfono.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.sync_disabled),
            title: Text('Sincronización'),
            subtitle: Text('Requiere una cuenta en la nube (próximamente).'),
            enabled: false,
          ),
          ListTile(
            leading: const Icon(Icons.storage_outlined),
            title: const Text('Almacenamiento'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/projects/storage'),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacidad'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/profile/help'),
          ),
          header('Introducción'),
          ListTile(
            leading: const Icon(Icons.slideshow_outlined),
            title: const Text('Ver la introducción otra vez'),
            onTap: () async {
              await notifier.setOnboardingDone(false);
              if (context.mounted) context.go('/onboarding');
            },
          ),
        ],
      ),
    );
  }
}
