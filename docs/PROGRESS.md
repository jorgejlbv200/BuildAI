# BuildAI: progreso

Última actualización: diciembre de 2026. Estado: **MVP completo, en modo
local**. 70 pruebas automatizadas en verde y `flutter analyze` sin avisos.

## Etapas completadas

| Etapa | Contenido |
|---|---|
| 1–3 | Proyecto Flutter, tema, navegación, splash, inicio con 5 pestañas |
| 4 | Base de datos local (Drift), crear y listar proyectos |
| 5 | Presupuesto por partidas, `BudgetCalculator`, gráfico |
| 6 | Indirectos, imprevistos e impuestos; informe PDF |
| 7 | Detalle del proyecto: espacios, estilo y acabados; editar y duplicar |
| 8 | Catálogo de demostración y pestaña Presupuestos |
| 9 | Comparador de acabados y optimizador de presupuesto |
| 10 | Fotos, modo sin conexión, almacenamiento, compartir PDF |
| 11 | IA en modo demostración: diseño, generación, resultado, distribución y asistente |
| 12 | Introducción, perfil, configuración y ayuda |
| 13 | Nombre e ícono de la app, revisión de pantallas angostas, documentación, APK |

## Criterios del MVP

Cumplidos: la app inicia sin Firebase y sin internet, modo invitado, crear,
editar y eliminar proyectos, área, espacios y estilo, guardado en SQLite,
presupuesto que se recalcula al cambiar cantidades y precios, consulta de
materiales y mano de obra, fotos guardadas localmente, datos recuperados al
reiniciar, PDF generado y compartido, datos de demostración e IA no
configurada claramente identificados, sin claves privadas en el código.

## Pendiente

- **Firebase**: inicio de sesión, registro, copia en la nube y sincronización
  (`UserSettings` y `SyncOperation` se crearán aquí). Requiere crear un
  proyecto de Firebase.
- **IA real**: backend propio y proveedor (`docs/AI_SETUP.md`).
- **Extras**: galería de inspiración, notificaciones internas, historial.
- **Publicación**: clave de firma propia, identificador definitivo
  (hoy `com.buildai.build_ai`), textos legales revisados, datos de contacto.
- Configuración de iOS probada en un Mac.

## Limitaciones conocidas

- Precios de demostración, no del mercado real.
- Los datos viven solo en el teléfono: desinstalar la app los borra.
- El dibujo de diseño es una ilustración esquemática, no una imagen de IA.
