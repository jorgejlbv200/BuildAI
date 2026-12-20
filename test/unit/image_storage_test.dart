import 'dart:io';

import 'package:build_ai/core/storage/image_storage.dart';
import 'package:build_ai/features/storage/storage_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory tmp;

  setUp(() => tmp = Directory.systemTemp.createTempSync('buildai_test'));
  tearDown(() => tmp.deleteSync(recursive: true));

  test('Guarda una copia de la foto y la puede borrar', () async {
    final source = File('${tmp.path}/origen.JPG')..writeAsBytesSync([1, 2, 3]);
    final storage = ImageStorage('${tmp.path}/project_images');

    final saved = await storage.save('p1', source);
    expect(saved.sizeBytes, 3);
    expect(saved.fileName, endsWith('.jpg'));
    final copy = storage.fileFor('p1', saved.fileName);
    expect(copy.existsSync(), isTrue);
    expect(source.existsSync(), isTrue);

    await storage.delete('p1', saved.fileName);
    expect(copy.existsSync(), isFalse);
    // Borrar algo que ya no existe no falla.
    await storage.delete('p1', saved.fileName);
  });

  test('Formato del espacio usado', () {
    expect(formatBytes(500), '500 B');
    expect(formatBytes(2048), '2 KB');
    expect(formatBytes(1572864), '1.5 MB');
  });
}
