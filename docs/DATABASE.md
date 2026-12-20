# BuildAI: base de datos local

SQLite con [Drift](https://drift.simonbinder.eu/). Versión actual del esquema: **6**.
Archivo: `lib/core/database/app_database.dart`. Las migraciones están en
`MigrationStrategy.onUpgrade` y solo agregan tablas o columnas, para no perder
datos.

```mermaid
erDiagram
    PROJECTS ||--o{ BUDGET_ITEMS : tiene
    PROJECTS ||--o{ PROJECT_SPACES : tiene
    PROJECTS ||--o{ PROJECT_IMAGES : tiene
    PROJECTS ||--o{ AI_DESIGNS : tiene

    PROJECTS {
        text id PK
        text name
        text projectType
        text province
        text city
        real landAreaM2
        real constructionAreaM2
        int floors
        int availableBudgetCents
        int indirectCostCents
        real contingencyRate
        real taxRate
        text architecturalStyle
        text finishLevel
        text facadeMaterial
        text roofType
        text exteriorColor
        datetime deletedAt "borrado lógico"
    }
    BUDGET_ITEMS {
        text id PK
        text projectId FK
        text category
        text itemType "material | labor | other"
        text description
        real quantity
        text unit
        int unitPriceCents
        text priceSource
        bool isDemoPrice
    }
    PROJECT_SPACES {
        text projectId PK,FK
        text spaceType PK
        int quantity
    }
    PROJECT_IMAGES {
        text id PK
        text projectId FK
        text fileName "archivo en la carpeta privada"
        text caption
        int sizeBytes
    }
    AI_DESIGNS {
        text id PK
        text projectId FK
        text prompt
        text summary
        text architecturalStyle
        bool isDemo
        text imageFileName "nulo en demostración"
    }
```

## Decisiones

- **Montos en centavos enteros** (`int`), nunca `double`, para evitar errores
  de redondeo.
- **Borrado lógico** de proyectos (`deletedAt`): se ocultan pero no se pierden.
- **Claves foráneas activas** (`PRAGMA foreign_keys = ON`).
- **Diseño arquitectónico** (estilo, fachada, cubierta, color, acabados) vive
  en `PROJECTS` porque hay uno por proyecto; `AI_DESIGNS` guarda cada
  propuesta generada.
- **Preferencias del usuario** (tema, nombre, introducción vista) se guardan
  con `shared_preferences`, no en SQLite, porque son pocas y no tienen
  relaciones. Idioma, moneda (USD) y unidades (métricas) son fijos por ahora.
- `UserSettings` y `SyncOperation` de la especificación se crearán con la cuenta
  en la nube (Firebase).

## Historial de versiones

| Versión | Cambio |
|---|---|
| 1 | Proyectos |
| 2 | Partidas de presupuesto e indirectos, imprevistos e impuestos |
| 3 | Espacios y diseño (estilo, acabados, fachada, cubierta, color) |
| 4 | Origen del precio y marca de precio de demostración |
| 5 | Fotos del proyecto |
| 6 | Propuestas de diseño |
