import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ditmesh/training/atomic_json_file.dart';
import 'package:ditmesh/i18n/key_value_store.dart';

void main() {
  late Directory directory;
  late File file;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('ditmesh_atomic_');
    file = File('${directory.path}/document.json');
  });

  tearDown(() async {
    await directory.delete(recursive: true);
  });

  test(
    'overlapping writes keep invocation order across file instances',
    () async {
      final writes = <Future<void>>[
        for (var value = 0; value < 20; value++)
          AtomicJsonFile(file).write(<String, Object?>{'value': value}),
      ];

      await Future.wait(writes);

      expect(await AtomicJsonFile(file).read(), <String, Object?>{'value': 19});
      expect(
        await AtomicJsonFile(File('${file.path}.bak')).read(),
        <String, Object?>{'value': 18},
      );
    },
  );

  test('delete queued after a write cannot resurrect its document', () async {
    await AtomicJsonFile(file).write(<String, Object?>{'value': 1});
    final save = AtomicJsonFile(file).write(<String, Object?>{'value': 2});
    final clear = AtomicJsonFile(file).delete();

    await Future.wait(<Future<void>>[save, clear]);

    expect(await AtomicJsonFile(file).read(), isNull);
    expect(await File('${file.path}.tmp').exists(), isFalse);
    expect(await File('${file.path}.bak').exists(), isFalse);
  });

  test('a read after an unawaited save sees the committed document', () async {
    final store = AtomicJsonFile(file);
    final write = store.write(<String, Object?>{'value': 4});
    final read = AtomicJsonFile(file).read();

    final loaded = await read;
    await write;
    expect(loaded, <String, Object?>{'value': 4});
  });

  test(
    'settings recover a valid backup when the primary contains invalid types',
    () async {
      final primary = File(file.path);
      final backup = File('${file.path}.bak');
      await primary.writeAsString('{"locale":42}');
      await backup.writeAsString('{"locale":"zh-CN"}');

      final store = await JsonFileKeyValueStore.open(primary);

      expect(store.getString('locale'), 'zh-CN');
    },
  );

  test(
    'settings rotation preserves the valid backup if the primary changes to invalid types',
    () async {
      final primary = File(file.path);
      final backup = File('${file.path}.bak');
      await primary.writeAsString('{"locale":"zh-CN"}');
      await backup.writeAsString('{"locale":"en"}');
      final store = await JsonFileKeyValueStore.open(primary);
      await primary.writeAsString('{"locale":42}');

      await store.setString('test', 'value');

      expect(
        (await JsonFileKeyValueStore.open(backup)).getString('locale'),
        'en',
      );
      expect(
        (await JsonFileKeyValueStore.open(primary)).getString('locale'),
        'zh-CN',
      );
    },
  );

  test('a failed write does not prevent later writes', () async {
    final blocker = File('${directory.path}/blocked');
    await blocker.writeAsString('not a directory');
    final store = AtomicJsonFile(File('${blocker.path}/document.json'));
    await expectLater(
      store.write(<String, Object?>{'value': 1}),
      throwsA(isA<FileSystemException>()),
    );
    await blocker.delete();

    await store.write(<String, Object?>{'value': 2});

    expect(await store.read(), <String, Object?>{'value': 2});
  });
}
