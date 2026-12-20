import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Guarda las fotos de los proyectos en la carpeta privada de la app, para
/// que se puedan ver sin internet. La base solo guarda el nombre del archivo.
class ImageStorage {
  ImageStorage(this.rootPath);

  /// Carpeta raíz: `documentos de la app/project_images`.
  final String rootPath;

  static Future<ImageStorage> open() async {
    final docs = await getApplicationDocumentsDirectory();
    return ImageStorage(p.join(docs.path, 'project_images'));
  }

  File fileFor(String projectId, String fileName) =>
      File(p.join(rootPath, projectId, fileName));

  /// Copia [source] dentro de la carpeta del proyecto y devuelve el nombre
  /// del archivo guardado y su tamaño.
  Future<({String fileName, int sizeBytes})> save(
    String projectId,
    File source,
  ) async {
    final dir = Directory(p.join(rootPath, projectId));
    await dir.create(recursive: true);
    final ext = p.extension(source.path).toLowerCase();
    final name = '${const Uuid().v4()}${ext.isEmpty ? '.jpg' : ext}';
    final copy = await source.copy(p.join(dir.path, name));
    return (fileName: name, sizeBytes: await copy.length());
  }

  Future<void> delete(String projectId, String fileName) async {
    final f = fileFor(projectId, fileName);
    if (await f.exists()) await f.delete();
  }
}

final imageStorageProvider = FutureProvider<ImageStorage>(
  (ref) => ImageStorage.open(),
);
