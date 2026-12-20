import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

class Projects extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get projectType => text()();
  TextColumn get province => text().withDefault(const Constant(''))();
  TextColumn get city => text().withDefault(const Constant(''))();
  RealColumn get landAreaM2 => real().withDefault(const Constant(0))();
  RealColumn get constructionAreaM2 => real().withDefault(const Constant(0))();
  IntColumn get floors => integer().withDefault(const Constant(1))();
  IntColumn get availableBudgetCents =>
      integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  // Parámetros de presupuesto (se añadieron en la versión 2 de la base).
  IntColumn get indirectCostCents => integer().withDefault(const Constant(0))();
  RealColumn get contingencyRate => real().withDefault(const Constant(0))();
  RealColumn get taxRate => real().withDefault(const Constant(0))();

  // Configuración de diseño (se añadió en la versión 3 de la base).
  TextColumn get architecturalStyle => text().withDefault(const Constant(''))();
  TextColumn get finishLevel =>
      text().withDefault(const Constant('standard'))();
  TextColumn get facadeMaterial => text().withDefault(const Constant(''))();
  TextColumn get roofType => text().withDefault(const Constant(''))();
  TextColumn get exteriorColor => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Partidas del presupuesto de un proyecto (materiales, mano de obra, otros).
class BudgetItems extends Table {
  TextColumn get id => text()();
  TextColumn get projectId => text().references(Projects, #id)();
  TextColumn get category => text()();
  TextColumn get itemType => text()(); // material | labor | other
  TextColumn get description => text().withLength(min: 1, max: 160)();
  RealColumn get quantity => real()();
  TextColumn get unit => text().withDefault(const Constant('u'))();
  IntColumn get unitPriceCents => integer()();
  // Origen del precio (se añadió en la versión 4 de la base).
  TextColumn get priceSource => text().withDefault(const Constant(''))();
  BoolColumn get isDemoPrice => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Espacios que el usuario quiere en el proyecto (habitaciones, baños, etc.).
class ProjectSpaces extends Table {
  TextColumn get projectId => text().references(Projects, #id)();
  TextColumn get spaceType => text()();
  IntColumn get quantity => integer()();

  @override
  Set<Column> get primaryKey => {projectId, spaceType};
}

/// Fotos del proyecto (terreno, referencias). El archivo se guarda en la
/// carpeta privada de la app; aquí solo se guarda su nombre (versión 5).
class ProjectImages extends Table {
  TextColumn get id => text()();
  TextColumn get projectId => text().references(Projects, #id)();
  TextColumn get fileName => text()();
  TextColumn get caption => text().withDefault(const Constant(''))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Propuestas de diseño generadas (versión 6). [isDemo] marca las del modo
/// de demostración, que no son imágenes generadas por IA.
class AiDesigns extends Table {
  TextColumn get id => text()();
  TextColumn get projectId => text().references(Projects, #id)();
  TextColumn get userDescription => text().withDefault(const Constant(''))();
  TextColumn get prompt => text()();
  TextColumn get summary => text().withDefault(const Constant(''))();
  TextColumn get architecturalStyle => text().withDefault(const Constant(''))();
  BoolColumn get isDemo => boolean().withDefault(const Constant(true))();

  /// Imagen guardada en el teléfono (solo propuestas reales de IA).
  TextColumn get imageFileName => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [Projects, BudgetItems, ProjectSpaces, ProjectImages, AiDesigns],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'build_ai'));

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(budgetItems);
        await m.addColumn(projects, projects.indirectCostCents);
        await m.addColumn(projects, projects.contingencyRate);
        await m.addColumn(projects, projects.taxRate);
      }
      if (from < 3) {
        await m.createTable(projectSpaces);
        await m.addColumn(projects, projects.architecturalStyle);
        await m.addColumn(projects, projects.finishLevel);
        await m.addColumn(projects, projects.facadeMaterial);
        await m.addColumn(projects, projects.roofType);
        await m.addColumn(projects, projects.exteriorColor);
      }
      if (from < 4) {
        await m.addColumn(budgetItems, budgetItems.priceSource);
        await m.addColumn(budgetItems, budgetItems.isDemoPrice);
      }
      if (from < 5) {
        await m.createTable(projectImages);
      }
      if (from < 6) {
        await m.createTable(aiDesigns);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Stream<List<Project>> watchActiveProjects() {
    return (select(projects)
          ..where((p) => p.deletedAt.isNull())
          ..orderBy([(p) => OrderingTerm.desc(p.updatedAt)]))
        .watch();
  }

  Stream<Project?> watchProject(String id) {
    return (select(
      projects,
    )..where((p) => p.id.equals(id))).watchSingleOrNull();
  }

  Future<void> upsertProject(ProjectsCompanion entry) {
    return into(projects).insertOnConflictUpdate(entry);
  }

  /// Eliminación lógica: el registro se conserva pero deja de mostrarse.
  Future<void> softDeleteProject(String id) {
    final now = DateTime.now();
    return (update(projects)..where((p) => p.id.equals(id))).write(
      ProjectsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  }

  Future<void> updateBudgetSettings(
    String projectId, {
    required int indirectCostCents,
    required double contingencyRate,
    required double taxRate,
  }) {
    return (update(projects)..where((p) => p.id.equals(projectId))).write(
      ProjectsCompanion(
        indirectCostCents: Value(indirectCostCents),
        contingencyRate: Value(contingencyRate),
        taxRate: Value(taxRate),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<BudgetItem>> watchBudgetItems(String projectId) {
    return (select(budgetItems)
          ..where((i) => i.projectId.equals(projectId))
          ..orderBy([(i) => OrderingTerm.asc(i.createdAt)]))
        .watch();
  }

  Future<void> upsertBudgetItem(BudgetItemsCompanion entry) {
    return into(budgetItems).insertOnConflictUpdate(entry);
  }

  Future<void> deleteBudgetItem(String id) {
    return (delete(budgetItems)..where((i) => i.id.equals(id))).go();
  }

  Future<void> updateProjectDetails({
    required String id,
    required String name,
    required String description,
    required String projectType,
    required String province,
    required String city,
    required double landAreaM2,
    required double constructionAreaM2,
    required int floors,
    required int availableBudgetCents,
  }) {
    return (update(projects)..where((p) => p.id.equals(id))).write(
      ProjectsCompanion(
        name: Value(name),
        description: Value(description),
        projectType: Value(projectType),
        province: Value(province),
        city: Value(city),
        landAreaM2: Value(landAreaM2),
        constructionAreaM2: Value(constructionAreaM2),
        floors: Value(floors),
        availableBudgetCents: Value(availableBudgetCents),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<ProjectSpace>> watchSpaces(String projectId) {
    return (select(
      projectSpaces,
    )..where((s) => s.projectId.equals(projectId))).watch();
  }

  /// Fija la cantidad de un tipo de espacio; con 0 se elimina el registro.
  Future<void> setSpaceQuantity(
    String projectId,
    String spaceType,
    int quantity,
  ) async {
    if (quantity <= 0) {
      await (delete(projectSpaces)..where(
            (s) =>
                s.projectId.equals(projectId) & s.spaceType.equals(spaceType),
          ))
          .go();
    } else {
      await into(projectSpaces).insertOnConflictUpdate(
        ProjectSpacesCompanion.insert(
          projectId: projectId,
          spaceType: spaceType,
          quantity: quantity,
        ),
      );
    }
  }

  /// Actualiza solo los campos de diseño que se pasan (los nulos no cambian).
  Future<void> updateProjectDesign(
    String id, {
    String? architecturalStyle,
    String? finishLevel,
    String? facadeMaterial,
    String? roofType,
    String? exteriorColor,
  }) {
    return (update(projects)..where((p) => p.id.equals(id))).write(
      ProjectsCompanion(
        architecturalStyle: architecturalStyle == null
            ? const Value.absent()
            : Value(architecturalStyle),
        finishLevel: finishLevel == null
            ? const Value.absent()
            : Value(finishLevel),
        facadeMaterial: facadeMaterial == null
            ? const Value.absent()
            : Value(facadeMaterial),
        roofType: roofType == null ? const Value.absent() : Value(roofType),
        exteriorColor: exteriorColor == null
            ? const Value.absent()
            : Value(exteriorColor),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<ProjectImage>> watchImages(String projectId) {
    return (select(projectImages)
          ..where((i) => i.projectId.equals(projectId))
          ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]))
        .watch();
  }

  Future<void> insertImage(ProjectImagesCompanion entry) {
    return into(projectImages).insert(entry);
  }

  Future<void> updateImageCaption(String id, String caption) {
    return (update(projectImages)..where((i) => i.id.equals(id))).write(
      ProjectImagesCompanion(caption: Value(caption)),
    );
  }

  Future<void> deleteImage(String id) {
    return (delete(projectImages)..where((i) => i.id.equals(id))).go();
  }

  /// Cantidad de fotos guardadas y bytes que ocupan, de todos los proyectos.
  Stream<({int count, int bytes})> watchImagesUsage() {
    final count = projectImages.id.count();
    final bytes = projectImages.sizeBytes.sum();
    return (selectOnly(projectImages)..addColumns([count, bytes]))
        .map(
          (row) => (count: row.read(count) ?? 0, bytes: row.read(bytes) ?? 0),
        )
        .watchSingle();
  }

  /// Fotos que pertenecen a proyectos eliminados (ya no se muestran).
  Future<List<ProjectImage>> imagesOfDeletedProjects() {
    final q = select(projectImages).join([
      innerJoin(projects, projects.id.equalsExp(projectImages.projectId)),
    ])..where(projects.deletedAt.isNotNull());
    return q.map((row) => row.readTable(projectImages)).get();
  }

  Stream<List<AiDesign>> watchDesigns(String projectId) {
    return (select(aiDesigns)
          ..where((d) => d.projectId.equals(projectId))
          ..orderBy([(d) => OrderingTerm.desc(d.createdAt)]))
        .watch();
  }

  Stream<AiDesign?> watchDesign(String id) {
    return (select(
      aiDesigns,
    )..where((d) => d.id.equals(id))).watchSingleOrNull();
  }

  Future<void> insertDesign(AiDesignsCompanion entry) {
    return into(aiDesigns).insert(entry);
  }

  Future<void> deleteDesign(String id) {
    return (delete(aiDesigns)..where((d) => d.id.equals(id))).go();
  }

  /// Cuántos proyectos activos tienen al menos una partida de presupuesto.
  Stream<int> watchProjectsWithBudget() {
    final q = selectOnly(budgetItems, distinct: true)
      ..addColumns([budgetItems.projectId])
      ..join([
        innerJoin(projects, projects.id.equalsExp(budgetItems.projectId)),
      ])
      ..where(projects.deletedAt.isNull());
    return q.watch().map((rows) => rows.length);
  }

  /// Aplica un ajuste del optimizador en una transacción: nivel de acabados,
  /// área construida, precios y cantidades de partidas (por id).
  /// Las partidas con precio cambiado anotan [priceNote] como origen.
  Future<void> applyBudgetAdjustment(
    String projectId, {
    String? finishLevel,
    double? constructionAreaM2,
    Map<String, int> unitPrices = const {},
    Map<String, double> quantities = const {},
    String priceNote = 'Ajustado por el optimizador',
  }) {
    return transaction(() async {
      final now = DateTime.now();
      await (update(projects)..where((p) => p.id.equals(projectId))).write(
        ProjectsCompanion(
          finishLevel: finishLevel == null
              ? const Value.absent()
              : Value(finishLevel),
          constructionAreaM2: constructionAreaM2 == null
              ? const Value.absent()
              : Value(constructionAreaM2),
          updatedAt: Value(now),
        ),
      );
      final ids = {...unitPrices.keys, ...quantities.keys};
      for (final id in ids) {
        final price = unitPrices[id];
        final qty = quantities[id];
        await (update(
          budgetItems,
        )..where((i) => i.id.equals(id) & i.projectId.equals(projectId))).write(
          BudgetItemsCompanion(
            unitPriceCents: price == null ? const Value.absent() : Value(price),
            priceSource: price == null
                ? const Value.absent()
                : Value(priceNote),
            quantity: qty == null ? const Value.absent() : Value(qty),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  /// Copia un proyecto con partidas, espacios y diseño en una transacción.
  /// Devuelve el id del proyecto nuevo.
  Future<String> duplicateProject(String id) {
    return transaction(() async {
      final original = await (select(
        projects,
      )..where((p) => p.id.equals(id))).getSingle();
      final items = await (select(
        budgetItems,
      )..where((i) => i.projectId.equals(id))).get();
      final spaces = await (select(
        projectSpaces,
      )..where((s) => s.projectId.equals(id))).get();
      final newId = const Uuid().v4();
      final now = DateTime.now();
      final base = original.name.length > 110
          ? original.name.substring(0, 110)
          : original.name;

      await into(projects).insert(
        ProjectsCompanion.insert(
          id: newId,
          name: '$base (copia)',
          projectType: original.projectType,
          createdAt: now,
          updatedAt: now,
          description: Value(original.description),
          province: Value(original.province),
          city: Value(original.city),
          landAreaM2: Value(original.landAreaM2),
          constructionAreaM2: Value(original.constructionAreaM2),
          floors: Value(original.floors),
          availableBudgetCents: Value(original.availableBudgetCents),
          status: Value(original.status),
          indirectCostCents: Value(original.indirectCostCents),
          contingencyRate: Value(original.contingencyRate),
          taxRate: Value(original.taxRate),
          architecturalStyle: Value(original.architecturalStyle),
          finishLevel: Value(original.finishLevel),
          facadeMaterial: Value(original.facadeMaterial),
          roofType: Value(original.roofType),
          exteriorColor: Value(original.exteriorColor),
        ),
      );
      for (final i in items) {
        await into(budgetItems).insert(
          BudgetItemsCompanion.insert(
            id: const Uuid().v4(),
            projectId: newId,
            category: i.category,
            itemType: i.itemType,
            description: i.description,
            quantity: i.quantity,
            unitPriceCents: i.unitPriceCents,
            createdAt: now,
            updatedAt: now,
            unit: Value(i.unit),
            priceSource: Value(i.priceSource),
            isDemoPrice: Value(i.isDemoPrice),
          ),
        );
      }
      for (final sp in spaces) {
        await into(projectSpaces).insert(
          ProjectSpacesCompanion.insert(
            projectId: newId,
            spaceType: sp.spaceType,
            quantity: sp.quantity,
          ),
        );
      }
      return newId;
    });
  }
}
