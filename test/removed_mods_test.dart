// Uninstalled mods are kept for a while and can be put back (issue #28).
// Everything here moves real files between real temp directories: what
// matters about this feature is where the bytes are after each step.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sims_mod_manager/src/core/game.dart';
import 'package:sims_mod_manager/src/core/game_adapter.dart';
import 'package:sims_mod_manager/src/core/game_registry.dart';
import 'package:sims_mod_manager/src/core/mod.dart';
import 'package:sims_mod_manager/src/core/package_insight.dart';
import 'package:sims_mod_manager/src/core/removed_mods.dart';
import 'package:sims_mod_manager/src/core/stock_backup.dart';
import 'package:sims_mod_manager/src/services/settings_store.dart';
import 'package:sims_mod_manager/src/ui/app.dart';
import 'package:sims_mod_manager/src/ui/app_controller.dart';
import 'package:sims_mod_manager/src/ui/game_theme.dart';
import 'package:sims_mod_manager/src/ui/l10n.dart';
import 'package:sims_mod_manager/src/ui/removed_mods_dialog.dart';

import 'until.dart';

class _Adapter extends FolderBasedGameAdapter {
  _Adapter(this.dir);

  final Directory dir;

  @override
  Future<Map<String, PackageInsight>> inspectMods(
    List<Mod> mods, {
    void Function(int done, int total)? onProgress,
    void Function(Map<String, PackageInsight> found)? onFound,
    bool Function()? isCancelled,
  }) async =>
      const {};

  @override
  Game get game =>
      const Game(id: 'fake', name: 'Fake Game', series: 'Test', year: 2024);

  @override
  Set<String> get modFileExtensions => const {'.package'};

  @override
  Set<String> get companionFileExtensions => const {'.ini'};

  @override
  String get setupHelpKey => 'test adapter';

  @override
  Future<String?> defaultModsPath() async => dir.path;

  @override
  Duration get lockedFileRetryDelay => Duration.zero;
}

/// A store whose folder goes away between the record and the move.
class _VanishingStore extends RemovedModStore {
  _VanishingStore({required super.root, required super.modsDir});

  @override
  Future<RemovedMod> open(Mod mod, List<File> companions) async {
    final entry = await super.open(mod, companions);
    entry.folder.deleteSync(recursive: true);
    return entry;
  }
}

/// A folder on a different drive from the system's temp folder that a
/// test may write to, if this machine has one. Never a drive that merely
/// exists: that could be somebody's USB stick.
Directory? _otherDrive() {
  if (Platform.isLinux) {
    final shm = Directory('/dev/shm');
    return shm.existsSync() ? shm : null;
  }
  final runner = Platform.environment['RUNNER_TEMP'];
  if (!Platform.isWindows || runner == null) return null;
  return p.equals(p.rootPrefix(runner), p.rootPrefix(Directory.systemTemp.path))
      ? null
      : Directory(runner);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory scratch;
  late Directory modsDir;
  late Directory kept;

  setUp(() {
    scratch = Directory.systemTemp.createTempSync('mod_manager_removed');
    modsDir = Directory(p.join(scratch.path, 'Mods'))..createSync();
    kept = Directory(p.join(scratch.path, 'kept'));
    SharedPreferences.setMockInitialValues({'soundEffects': false});
  });

  tearDown(() => scratch.deleteSync(recursive: true));

  File at(String relative) =>
      File(p.joinAll([modsDir.path, ...relative.split('/')]));

  File writeMod(String relative, [String content = 'x']) => at(relative)
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(content);

  Future<AppController> makeController() async {
    final controller = AppController(
      registry: GameRegistry([_Adapter(modsDir)]),
      settings: await SettingsStore.load(),
      checkUpdates: () async => null,
      removedModsFolder: (gameId) => Directory(p.join(kept.path, gameId)),
    );
    await controller.refresh();
    return controller;
  }

  Mod named(AppController c, String name) =>
      c.mods.firstWhere((mod) => p.basename(mod.path) == name);

  List<String> names(List<RemovedMod> entries) =>
      [for (final entry in entries) entry.name]..sort();

  Future<Mod> modOf(_Adapter adapter, String name) async =>
      (await adapter.listMods(modsDir))
          .firstWhere((mod) => p.basename(mod.path) == name);

  group('uninstalling and putting back', () {
    test('a mod comes back where it was, byte for byte', () async {
      final file = writeMod('cc/hair.package', 'the hair');
      final c = await makeController();

      await c.removeMod(named(c, 'hair.package'));
      expect(file.existsSync(), isFalse);
      expect(c.mods, isEmpty);

      final entries = await c.listRemovedMods();
      expect(names(entries), ['hair.package']);
      expect(entries.single.sizeBytes, 'the hair'.length);

      expect(await c.restoreMods(entries), isNull);
      expect(file.readAsStringSync(), 'the hair');
      expect(names(await c.listRemovedMods()), isEmpty);
      expect(c.mods.single.path, file.path);
      // Nothing is left behind to pile up.
      expect(Directory(p.join(kept.path, 'fake')).listSync(), isEmpty);
    });

    test('a disabled mod comes back disabled', () async {
      writeMod('hair.package.disabled');
      final c = await makeController();
      await c.removeMod(c.mods.single);
      await c.restoreMods(await c.listRemovedMods());
      expect(at('hair.package.disabled').existsSync(), isTrue);
      expect(c.mods.single.isEnabled, isFalse);
    });

    test('a whole library uninstalled by mistake comes back', () async {
      final before = {
        for (var i = 0; i < 25; i++) 'folder${i % 4}/sub/mod$i.package': 'body$i',
      };
      before.forEach(writeMod);
      final c = await makeController();

      c.selectAllVisible();
      await c.removeSelected();
      expect(c.mods, isEmpty);
      expect(await c.listRemovedMods(), hasLength(25));

      expect(await c.restoreMods(await c.listRemovedMods()), isNull);
      before.forEach((path, body) =>
          expect(at(path).readAsStringSync(), body, reason: path));
      expect(c.mods, hasLength(25));
    });

    test('a deleted folder gives its mods back, subfolders included',
        () async {
      writeMod('cc/a.package', 'a');
      writeMod('cc/deep/b.package', 'b');
      writeMod('cc/readme.txt');
      final c = await makeController();

      await c.deleteFolder('cc');
      expect(Directory(p.join(modsDir.path, 'cc')).existsSync(), isFalse);

      await c.restoreMods(await c.listRemovedMods());
      expect(at('cc/a.package').readAsStringSync(), 'a');
      expect(at('cc/deep/b.package').readAsStringSync(), 'b');
    });

    test('what came with a mod leaves and comes back with it', () async {
      writeMod('plugin.package');
      final settings = writeMod('plugin.ini', 'volume=3');
      final c = await makeController();

      await c.removeMod(c.mods.single);
      expect(settings.existsSync(), isFalse);

      await c.restoreMods(await c.listRemovedMods());
      expect(settings.readAsStringSync(), 'volume=3');
    });

    test('settings written since stay, and the kept ones are not lost',
        () async {
      writeMod('plugin.package');
      writeMod('plugin.ini', 'old');
      final c = await makeController();
      await c.removeMod(c.mods.single);
      writeMod('plugin.ini', 'new');

      final entry = (await c.listRemovedMods()).single;
      expect(await c.restoreMods([entry]), isNull);
      expect(at('plugin.ini').readAsStringSync(), 'new');
      expect(
          File(p.join(entry.folder.path, entry.files[1].stored))
              .readAsStringSync(),
          'old');
      // Its mod has gone back, so it is nothing anybody can restore.
      expect(await c.listRemovedMods(), isEmpty);
    });

    test('putting one back never overwrites what took its place', () async {
      writeMod('hair.package', 'old');
      final c = await makeController();
      await c.removeMod(c.mods.single);
      writeMod('hair.package', 'new');

      final error = await c.restoreMods(await c.listRemovedMods());
      expect(error?.key, 'fileNameTaken');
      expect(at('hair.package').readAsStringSync(), 'new');
      expect(names(await c.listRemovedMods()), ['hair.package']);
    });

    test('two uninstalls of the same name are two entries', () async {
      final c = await makeController();
      for (final body in ['first', 'second']) {
        writeMod('hair.package', body);
        await c.refresh();
        await c.removeMod(c.mods.single);
      }
      final entries = await c.listRemovedMods();
      expect(entries, hasLength(2));

      // Newest first, and only one of them can have the name.
      final error = await c.restoreMods(entries);
      expect(error?.key, 'fileNameTaken');
      expect(at('hair.package').readAsStringSync(), 'second');
      expect(await c.listRemovedMods(), hasLength(1));
    });

    test('a mod goes back to wherever the mods folder is now', () async {
      writeMod('cc/hair.package', 'the hair');
      final c = await makeController();
      await c.removeMod(c.mods.single);

      final moved = Directory(p.join(scratch.path, 'Moved'))..createSync();
      final store = RemovedModStore(
          root: Directory(p.join(kept.path, 'fake')), modsDir: moved);
      final path = await store.restore((await store.list()).single);
      expect(path, p.join(moved.path, 'cc', 'hair.package'));
      expect(File(path).readAsStringSync(), 'the hair');
    });

    test('switched off, an uninstall deletes, and what was kept stays',
        () async {
      writeMod('one.package');
      writeMod('two.package');
      final c = await makeController();
      await c.removeMod(named(c, 'one.package'));

      await c.settings.setKeepRemovedMods(false);
      expect(c.keepsRemovedMods, isFalse);
      expect(c.canRestoreMods, isTrue);
      await c.removeMod(named(c, 'two.package'));

      expect(names(await c.listRemovedMods()), ['one.package']);
    });

    test('deleting them for good empties the folder and touches no mod',
        () async {
      writeMod('gone.package');
      final stays = writeMod('stays.package');
      final c = await makeController();
      await c.removeMod(named(c, 'gone.package'));

      expect(await c.eraseRemovedMods(await c.listRemovedMods()), isNull);
      expect(await c.listRemovedMods(), isEmpty);
      expect(stays.existsSync(), isTrue);
    });

    test('under test, nothing reaches the real folder by default', () async {
      writeMod('hair.package');
      final c = AppController(
        registry: GameRegistry([_Adapter(modsDir)]),
        settings: await SettingsStore.load(),
        checkUpdates: () async => null,
      );
      await c.refresh();
      expect(c.canRestoreMods, isFalse);
      expect(c.keepsRemovedMods, isFalse);
    });
  });

  group('when something goes wrong', () {
    test('a kept folder that vanishes is not read as the mod being gone',
        () async {
      final file = writeMod('hair.package', 'the hair');
      final adapter = _Adapter(modsDir);
      final mod = await modOf(adapter, 'hair.package');

      await expectLater(
        adapter.removeMod(mod,
            keepIn: _VanishingStore(root: kept, modsDir: modsDir)),
        throwsA(isA<ModActionException>()),
      );
      expect(file.readAsStringSync(), 'the hair');
    });

    test('a mod already off the disk leaves no entry behind', () async {
      final file = writeMod('hair.package');
      final adapter = _Adapter(modsDir);
      final mod = await modOf(adapter, 'hair.package');
      file.deleteSync();

      final store = RemovedModStore(root: kept, modsDir: modsDir);
      await adapter.removeMod(mod, keepIn: store);
      expect(await store.list(), isEmpty);
      expect(kept.listSync(), isEmpty);
    });

    // Only where there is another drive that is nobody's: CI has one on
    // Linux, and may have one on Windows. It is the one way to find out
    // what the system really answers a rename between two with.
    test('a mod really on another drive leaves and comes back', () async {
      final elsewhere = _otherDrive();
      if (elsewhere == null) {
        markTestSkipped('no second drive to test with');
        return;
      }
      final far = elsewhere.createTempSync('mod_manager_removed');
      addTearDown(() => far.deleteSync(recursive: true));
      final probe = File(p.join(scratch.path, 'probe'))..writeAsStringSync('x');
      try {
        probe.renameSync(p.join(far.path, 'probe'));
        markTestSkipped('the two are one drive after all');
        return;
      } on FileSystemException {
        // Two drives, which is the case this is about.
      }

      final file = File(p.join(far.path, 'hair.package'))
        ..writeAsStringSync('the hair');
      final adapter = _Adapter(far);
      final mod = (await adapter.listMods(far)).single;
      final store = RemovedModStore(root: kept, modsDir: far);

      await adapter.removeMod(mod, keepIn: store);
      expect(file.existsSync(), isFalse);
      await store.restore((await store.list()).single);
      expect(file.readAsStringSync(), 'the hair');
      expect(kept.listSync(), isEmpty);
    });

    test('across drives, the original goes only once the copy stands',
        () async {
      final source = writeMod('big.package', 'body');
      final target = p.join(scratch.path, 'copy');
      await copyThenDelete(source, target, delete: (file) async {
        expect(File(target).readAsStringSync(), 'body');
        await file.delete();
      });
      expect(source.existsSync(), isFalse);
      expect(File(target).readAsStringSync(), 'body');
      expect(File('$target.part').existsSync(), isFalse);
    });

    test('across drives, a refused delete takes the copy back out', () async {
      final source = writeMod('locked.package', 'body');
      final target = p.join(scratch.path, 'copy');
      await expectLater(
        copyThenDelete(source, target,
            delete: (file) async =>
                throw PathAccessException(file.path, const OSError('in use'))),
        throwsA(isA<PathAccessException>()),
      );
      expect(source.readAsStringSync(), 'body');
      expect(File(target).existsSync(), isFalse);
    });

    test('a record that reaches outside its folder is not believed',
        () async {
      final precious = File(p.join(scratch.path, 'precious.txt'))
        ..writeAsStringSync('keep me');
      for (final (i, stored) in ['../precious.txt', '..', ''].indexed) {
        final folder = Directory(p.join(kept.path, 'bad$i'))
          ..createSync(recursive: true);
        File(p.join(folder.path, 'entry.json')).writeAsStringSync(jsonEncode({
          'removedAt': '2020-01-01T00:00:00Z',
          'files': [
            {'stored': stored, 'original': 'x.package'},
          ],
        }));
      }
      final store = RemovedModStore(root: kept, modsDir: modsDir);
      expect(await store.list(), isEmpty);
      expect(precious.existsSync(), isTrue);
    });
  });

  group('files that replaced one of the game\'s own', () {
    test('putting one back parks the game\'s file again', () async {
      final path = at('World.package').path;
      writeMod('World.package', 'the fix');
      File(stockBackupPathOf(path)).writeAsStringSync('the original');
      final adapter = _Adapter(modsDir);
      final mod = await modOf(adapter, 'World.package');

      await adapter.removeMod(mod,
          keepIn: RemovedModStore(
              root: kept, modsDir: modsDir, placed: {p.canonicalize(path)}));
      expect(File(path).readAsStringSync(), 'the original');

      // Uninstalling dropped the placed record.
      final store = RemovedModStore(root: kept, modsDir: modsDir);
      await store.restore((await store.list()).single);
      expect(File(path).readAsStringSync(), 'the fix');
      expect(File(stockBackupPathOf(path)).readAsStringSync(), 'the original');
    });

    test('but never parks another mod as if it were the game\'s', () async {
      final path = at('World.package').path;
      writeMod('World.package', 'old mod');
      final adapter = _Adapter(modsDir);
      final placed = {p.canonicalize(path)};
      await adapter.removeMod(await modOf(adapter, 'World.package'),
          keepIn:
              RemovedModStore(root: kept, modsDir: modsDir, placed: placed));
      writeMod('World.package', 'newer mod');

      final store =
          RemovedModStore(root: kept, modsDir: modsDir, placed: placed);
      await expectLater(store.restore((await store.list()).single),
          throwsA(isA<ModActionException>()));
      expect(File(path).readAsStringSync(), 'newer mod');
      expect(File(stockBackupPathOf(path)).existsSync(), isFalse);
      expect(await store.list(), hasLength(1));
    });
  });

  group('expiry', () {
    test('only entries past their time go', () async {
      writeMod('old.package');
      writeMod('new.package');
      final c = await makeController();
      await c.removeMod(named(c, 'old.package'));
      await c.removeMod(named(c, 'new.package'));
      final root = Directory(p.join(kept.path, 'fake'));
      final old =
          (await c.listRemovedMods()).firstWhere((e) => e.name == 'old.package');
      final record = File(p.join(old.folder.path, 'entry.json'));
      final json = jsonDecode(record.readAsStringSync()) as Map;
      json['removedAt'] = DateTime.now()
          .toUtc()
          .subtract(removedModsKeptFor + const Duration(hours: 1))
          .toIso8601String();
      record.writeAsStringSync(jsonEncode(json));

      expect(await purgeRemovedMods(root), 1);
      expect(names(await c.listRemovedMods()), ['new.package']);
    });

    test('one whose record does not read is left alone', () async {
      final folder = Directory(p.join(kept.path, 'mystery'))
        ..createSync(recursive: true);
      File(p.join(folder.path, 'entry.json')).writeAsStringSync('{not json');
      final held = File(p.join(folder.path, '0-hair.package'))
        ..writeAsStringSync('x');
      final future = DateTime.now().add(const Duration(days: 4000));
      expect(await purgeRemovedMods(kept, now: future), 0);
      expect(held.existsSync(), isTrue);
    });

    test('a folder that was never made is nothing to do', () async {
      expect(await purgeRemovedMods(kept), 0);
    });
  });

  // Every label in the dialog is longer in translation, and its footer
  // holds three of them.
  for (final language in appLanguages) {
    testWidgets('the dialog fits and works in ${language.code}',
        (tester) async {
      tester.view.physicalSize = kMinWindowSize;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late AppController c;
      await tester.runAsync(() async {
        writeMod('some/rather/deep/folder/a-long-enough-name.package', 'body');
        writeMod('b.package');
        c = await makeController();
        c.selectAllVisible();
        await c.removeSelected();
      });
      late BuildContext host;
      await tester.pumpWidget(MaterialApp(
        locale: Locale(language.code),
        supportedLocales: appSupportedLocales,
        localizationsDelegates: L.localizationsDelegates,
        home: Builder(builder: (context) {
          host = context;
          return const Scaffold();
        }),
      ));

      final l = L.of(host);
      final theme = GameTheme.forTheme('default', Brightness.light);
      showRemovedMods(host, c, theme: theme);
      await until(tester, find.text(l.removedModsRestore));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.text(l.removedModsRestore), findsNWidgets(2));

      await tester.tap(find.text(l.removedModsErase));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.text(l.removedModsEraseConfirm(2)), findsOneWidget);
      await tester.tap(find.text(l.cancel));
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.text(l.removedModsRestoreAll));
      await until(tester, find.text(l.removedModsEmpty));
      expect(tester.takeException(), isNull);
      expect(find.text(l.removedModsEmpty), findsOneWidget);
      expect(
          at('some/rather/deep/folder/a-long-enough-name.package')
              .readAsStringSync(),
          'body');
      expect(at('b.package').existsSync(), isTrue);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
