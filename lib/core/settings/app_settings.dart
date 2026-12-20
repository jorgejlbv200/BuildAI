import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Preferencias del usuario guardadas en el teléfono.
class AppSettings {
  const AppSettings({
    this.loaded = false,
    this.onboardingDone = false,
    this.displayName = '',
    this.themeMode = ThemeMode.system,
  });

  /// false hasta leer las preferencias guardadas.
  final bool loaded;
  final bool onboardingDone;

  /// Nombre que el invitado quiere ver en la app (puede estar vacío).
  final String displayName;
  final ThemeMode themeMode;

  // Fijos en esta versión (preparados para ampliarse).
  String get language => 'es';
  String get currency => 'USD';
  String get measurementSystem => 'metric';

  String get greetingName =>
      displayName.trim().isEmpty ? 'invitado' : displayName.trim();

  AppSettings copyWith({
    bool? loaded,
    bool? onboardingDone,
    String? displayName,
    ThemeMode? themeMode,
  }) => AppSettings(
    loaded: loaded ?? this.loaded,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    displayName: displayName ?? this.displayName,
    themeMode: themeMode ?? this.themeMode,
  );
}

class _Keys {
  static const onboarding = 'onboarding_done';
  static const name = 'display_name';
  static const theme = 'theme_mode';
}

class SettingsNotifier extends Notifier<AppSettings> {
  SharedPreferences? _prefs;

  @override
  AppSettings build() {
    _load();
    return const AppSettings();
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      _prefs = p;
      state = AppSettings(
        loaded: true,
        onboardingDone: p.getBool(_Keys.onboarding) ?? false,
        displayName: p.getString(_Keys.name) ?? '',
        themeMode: ThemeMode.values.firstWhere(
          (m) => m.name == p.getString(_Keys.theme),
          orElse: () => ThemeMode.system,
        ),
      );
    } catch (_) {
      // Si no se pueden leer, la app arranca con valores por defecto.
      state = state.copyWith(loaded: true);
    }
  }

  Future<void> setOnboardingDone(bool done) async {
    state = state.copyWith(onboardingDone: done);
    await _prefs?.setBool(_Keys.onboarding, done);
  }

  Future<void> setDisplayName(String name) async {
    final clean = name.trim();
    state = state.copyWith(displayName: clean);
    await _prefs?.setString(_Keys.name, clean);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _prefs?.setString(_Keys.theme, mode.name);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
