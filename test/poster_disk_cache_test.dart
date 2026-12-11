import 'dart:async';
import 'dart:io';

import 'package:flauncher/poster_disk_cache.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transparent_image/transparent_image.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('retains source bytes across instances and distinguishes revalidation', () async {
    final root = await Directory.systemTemp.createTemp('poster-disk-test-');
    addTearDown(() => root.delete(recursive: true));
    final fetched = DateTime.now().subtract(const Duration(minutes: 2));
    final first = PosterDiskCache(() async => root);
    await first.write('content://source/poster', kTransparentImage, fetchedAt: fetched);

    final reopened = PosterDiskCache(() async => root);
    expect((await reopened.read('content://source/poster'))?.bytes, kTransparentImage);
    expect(
      (await reopened.read('content://source/poster', freshAfter: DateTime.now()))?.fresh,
      isFalse,
    );
    final refresh = DateTime.now();
    await reopened.write('content://source/poster', kTransparentImage, fetchedAt: refresh);
    expect((await reopened.read('content://source/poster', freshAfter: refresh))?.fresh, isTrue);
    expect((await reopened.stats())?.entries, 1);
    final size = (await reopened.stats())!.bytes;
    final other = await File('${root.path}/user-image.jpg').writeAsString('keep');
    expect(await reopened.clear(), size);
    expect(await other.readAsString(), 'keep');
    expect((await reopened.stats())?.entries, 0);
    expect(await reopened.clear(), 0);
    await reopened.remove('content://source/poster');
    expect(await reopened.read('content://source/poster'), isNull);
  });

  test('shrinking disk budget evicts the least recently used image', () async {
    final root = await Directory.systemTemp.createTemp('poster-disk-test-');
    addTearDown(() => root.delete(recursive: true));
    final cache = PosterDiskCache(() async => root);
    final fetched = DateTime.now().subtract(const Duration(seconds: 1));
    await cache.write('one', kTransparentImage, fetchedAt: fetched);
    await cache.write('two', kTransparentImage, fetchedAt: fetched);
    await cache.read('one');
    final stats = (await cache.stats())!;
    expect(stats.entries, 2);
    cache.maximumBytes = stats.bytes ~/ 2;
    expect((await cache.stats())?.entries, 1);
    expect(await cache.read('two'), isNull);
    expect((await cache.read('one'))?.bytes, kTransparentImage);
  });

  test('off deletes copies once, skips I/O and can be reversed', () async {
    final root = await Directory.systemTemp.createTemp('poster-off-');
    addTearDown(() => root.delete(recursive: true));
    var opens = 0;
    final cache = PosterDiskCache(() async { opens++; return root; });
    final now = DateTime.now();
    await cache.write('a', kTransparentImage, fetchedAt: now);
    final custom = await File('${root.path}/mine.png').writeAsString('keep');
    final before = cache.generation;
    cache.maximumBytes = 0;
    expect(await cache.limitApplied, isTrue);
    expect(cache.generation, greaterThan(before));
    expect(await cache.read('a'), isNull);
    await cache.write('a', kTransparentImage, fetchedAt: now);
    await cache.remove('a');
    expect((await cache.stats())?.entries, 0);
    expect(opens, 1);
    expect(await root.list().length, 1);
    expect(await custom.readAsString(), 'keep');
    cache.maximumBytes = 8 << 20;
    await cache.write('b', kTransparentImage, fetchedAt: now);
    expect((await cache.read('b'))?.fresh, isTrue);
  });

  test('background writes are bounded and cleared across a rapid off/on change', () async {
    final root = await Directory.systemTemp.createTemp('poster-race-');
    addTearDown(() => root.delete(recursive: true));
    final pending = Completer<Directory>();
    final cache = PosterDiskCache(() => pending.future);
    for (var i = 0; i < 6; i++) {
      cache.enqueueWrite('$i', kTransparentImage, fetchedAt: DateTime.now());
    }
    expect(cache.diagnostics['droppedWrites'], 2);
    cache.maximumBytes = 0;
    cache.maximumBytes = 8 << 20;
    pending.complete(root);
    expect((await cache.stats())?.entries, 0);
    cache.enqueueWrite('new', kTransparentImage, fetchedAt: DateTime.now());
    expect((await cache.stats())?.entries, 1);
    final file = await root.list().single;
    final old = DateTime.now().subtract(const Duration(hours: 1));
    await File(file.path).setLastModified(old);
    await cache.read('new');
    expect((await file.stat()).modified.isBefore(old.add(const Duration(minutes: 1))), isTrue);
    cache.flushAccessTimes();
    await cache.stats();
    expect((await file.stat()).modified.isAfter(old.add(const Duration(minutes: 1))), isTrue);
    expect(cache.diagnostics['reads'], 1);
    expect(cache.diagnostics['queueWaitUs'], greaterThan(0));
  });
}
