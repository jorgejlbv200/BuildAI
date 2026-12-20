# BuildAI

**Construye tus sueños, planifica tu presupuesto.**

App móvil (Flutter, Android e iOS) para que cualquier persona registre su idea
de construcción, configure los espacios y el estilo, y obtenga un presupuesto
estimado en dólares. Mercado inicial: Ecuador. Funciona sin internet.

## Qué hace (MVP)

- Proyectos: crear, editar, duplicar y eliminar; espacios, estilo
  arquitectónico, acabados, fachada, cubierta y color.
- Presupuesto detallado por partidas (materiales, mano de obra, otros) con
  indirectos, imprevistos e impuestos, gráfico por categoría y costo por m².
- Catálogo de materiales y mano de obra **de demostración** (marcado como tal).
- Comparador de acabados (económico, estándar, premium) y optimizador para
  ajustarse al presupuesto disponible.
- Fotos del proyecto guardadas en el teléfono.
- Informe PDF con foto, vista previa, impresión y compartir.
- Modo sin conexión con aviso, y pantalla de almacenamiento.
- Diseño con IA, distribución conceptual y asistente **en modo demostración**
  (ver `docs/AI_SETUP.md`).
- Introducción, perfil invitado, configuración (tema claro, oscuro o del
  sistema) y ayuda.

## Requisitos

- Flutter 3.47 o superior (Dart 3.13).
- Android Studio o el SDK de Android para compilar el APK.

## Ejecutar

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Validar

```powershell
dart format lib test
flutter analyze
flutter test
```

## Generar el APK

```powershell
flutter build apk --release
```

El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`. Está
firmado con la clave de depuración: sirve para instalarlo en teléfonos de
prueba, pero no para publicarlo en Google Play (para eso hay que crear una
clave de firma propia).

## Estructura

```
lib/
  app/          tema y rutas
  core/         base de datos (Drift), presupuesto, IA, conexión, ajustes
  features/     pantallas por funcionalidad
test/           pruebas unitarias y de widgets
docs/           base de datos, IA y progreso
```

## Documentación

- `docs/PROGRESS.md`: avance por etapas y pendientes.
- `docs/DATABASE.md`: esquema y diagrama de la base de datos.
- `docs/AI_SETUP.md`: cómo conectar un proveedor de IA real.

## Avisos

Los precios incluidos son **datos de demostración**, no precios actuales del
mercado ecuatoriano. BuildAI da estimaciones para planificar: no es una
cotización, un plano ni un cálculo estructural, y no sustituye a un
arquitecto o ingeniero.
