// Regression tests: atomic app-data persistence.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/bloc/atomic_json_store.dart';

void main() {
  late Directory dir;
  late AtomicJsonStoreBackend backend;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('keynest_atomic_store_');
    backend = AtomicJsonStoreBackend(() async => dir.path);
  });

  tearDown(() {
    if (dir.existsSync()) {
      dir.deleteSync(recursive: true);
    }
  });

  File live() => File('${dir.path}/AppData.json');

  test('uses the same file name as the stock backend', () async {
    final store = await backend.storeForFile('AppData');
    expect(await store.exists(), isFalse);
    await store.save('{"a":1}');
    expect(live().readAsStringSync(), '{"a":1}');
    expect(await store.load(), '{"a":1}');
  });

  test('a truncated file falls back to the last good version', () async {
    final store = await backend.storeForFile('AppData');
    await store.save('{"version":1}');
    await store.save('{"version":2}');

    // Simulate a process killed after truncating the live file.
    live().writeAsStringSync('');
    expect(await store.load(), '{"version":1}');

    // ...or killed half way through writing it.
    live().writeAsStringSync('{"version":');
    expect(await store.load(), '{"version":1}');
  });

  test('a corrupt live file never replaces the good backup', () async {
    final store = await backend.storeForFile('AppData');
    await store.save('{"version":1}');
    await store.save('{"version":2}');
    live().writeAsStringSync('{"version":');

    await store.save('{"version":3}');

    expect(await store.load(), '{"version":3}');
    live().writeAsStringSync('');
    expect(await store.load(), '{"version":1}');
  });

  test('a missing live file is restored from the backup', () async {
    final store = await backend.storeForFile('AppData');
    await store.save('{"version":1}');
    await store.save('{"version":2}');
    live().deleteSync();

    expect(await store.exists(), isTrue);
    expect(await store.load(), '{"version":1}');
  });

  test('delete removes every file', () async {
    final store = await backend.storeForFile('AppData');
    await store.save('{"version":1}');
    await store.save('{"version":2}');
    await store.delete();
    expect(await store.exists(), isFalse);
    expect(dir.listSync(), isEmpty);
  });
}
