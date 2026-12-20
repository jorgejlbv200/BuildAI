import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/settings/app_settings.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class BuildAiApp extends ConsumerStatefulWidget {
  const BuildAiApp({super.key});

  @override
  ConsumerState<BuildAiApp> createState() => _BuildAiAppState();
}

class _BuildAiAppState extends ConsumerState<BuildAiApp> {
  late final GoRouter _router = createAppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BuildAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ref.watch(settingsProvider.select((s) => s.themeMode)),
      routerConfig: _router,
    );
  }
}
