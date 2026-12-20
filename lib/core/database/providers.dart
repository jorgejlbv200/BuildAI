import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final projectsStreamProvider = StreamProvider<List<Project>>((ref) {
  return ref.watch(appDatabaseProvider).watchActiveProjects();
});

final projectByIdProvider = StreamProvider.family<Project?, String>((ref, id) {
  return ref.watch(appDatabaseProvider).watchProject(id);
});

final budgetItemsProvider = StreamProvider.family<List<BudgetItem>, String>((
  ref,
  projectId,
) {
  return ref.watch(appDatabaseProvider).watchBudgetItems(projectId);
});

final projectSpacesProvider = StreamProvider.family<List<ProjectSpace>, String>(
  (ref, projectId) {
    return ref.watch(appDatabaseProvider).watchSpaces(projectId);
  },
);

final projectImagesProvider = StreamProvider.family<List<ProjectImage>, String>(
  (ref, projectId) {
    return ref.watch(appDatabaseProvider).watchImages(projectId);
  },
);

final projectDesignsProvider = StreamProvider.family<List<AiDesign>, String>((
  ref,
  projectId,
) {
  return ref.watch(appDatabaseProvider).watchDesigns(projectId);
});

final designByIdProvider = StreamProvider.family<AiDesign?, String>((ref, id) {
  return ref.watch(appDatabaseProvider).watchDesign(id);
});
