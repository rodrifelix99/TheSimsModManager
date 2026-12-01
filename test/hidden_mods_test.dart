import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sims_mod_manager/src/core/game.dart';
import 'package:sims_mod_manager/src/core/game_adapter.dart';
import 'package:sims_mod_manager/src/core/game_registry.dart';
import 'package:sims_mod_manager/src/core/hidden_mods.dart';
import 'package:sims_mod_manager/src/core/mod.dart';
import 'package:sims_mod_manager/src/core/mod_list_export.dart';
import 'package:sims_mod_manager/src/core/package_insight.dart';
import 'package:sims_mod_manager/src/services/settings_store.dart';
import 'package:sims_mod_manager/src/ui/app_controller.dart';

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
  Set<String> get modFileExtensions => const {'.package', '.ts4script'};

  @override
  String get setupHelpKey => 'test adapter';

  @override
  Future<String?> defaultModsPath() async => dir.path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory modsDir;

  setUp(() {
    modsDir = Directory.systemTemp.createTempSync('mod_manager_hidden');
  });

  tearDown(() => modsDir.deleteSync(recursive: true));

  File writeMod(String relative) {
    final file = File(p.joinAll([modsDir.path, ...relative.split('/')]));
    file.parent.createSync(recursive: true);
    file.writeAsStringSync('x');
    return file;
  }

  Future<AppController> makeController(
      {String? Function(String)? savePath}) async {
    final controller = AppController(
      registry: GameRegistry([_Adapter(modsDir)]),
      settings: await SettingsStore.load(),
      checkUpdates: () async => null,
      pickSavePath: savePath == null ? null : (name) async => savePath(name),
    );
    await controller.refresh();
    return controller;
  }

  List<String> shown(AppController c) =>
      [for (final mod in c.filteredMods) mod.name]..sort();

  Mod named(AppController c, String name) =>
      c.mods.firstWhere((mod) => mod.name == name);

  group('hiding mods from the library', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({'soundEffects': false});
    });

    test('a hidden mod leaves the shelf and every count, not the disk',
        () async {
      writeMod('mine.package');
      writeMod('stock/skin_a.package');
      final skinB = writeMod('stock/skin_b.package');
      final c = await makeController();
      expect(c.shownCount, 3);

      await c.hideMods([named(c, 'skin_b.package')]);

      expect(shown(c), ['mine.package', 'skin_a.package']);
      expect(c.shownCount, 2);
      expect(c.hiddenCount, 1);
      expect(c.categoryCount('All'), 2);
      expect(c.folderCount('stock'), 1);
      expect(skinB.existsSync(), isTrue);
    });

    test('tag and kind chips count what the library shows', () async {
      writeMod('mine.ts4script');
      writeMod('theirs.ts4script');
      final c = await makeController();
      await c.addTag(c.mods, 'spooky');
      await c.addTag([named(c, 'theirs.ts4script')], 'old');
      expect(c.kindCounts, {'Script': 2});

      await c.hideMods([named(c, 'theirs.ts4script')]);
      expect(c.kindCounts, {'Script': 1});
      expect(c.shownTagCounts, {'spooky': 1});
      // Still offered by the tag dialog, which is about every mod.
      expect(c.tagCounts, {'old': 1, 'spooky': 2});

      c.setShowHidden(true);
      expect(c.kindCounts, {'Script': 2});
      expect(c.shownTagCounts, {'old': 1, 'spooky': 2});
    });

    test('a hidden folder takes everything below it, chip included',
        () async {
      writeMod('mine.package');
      writeMod('stock/skin_a.package');
      writeMod('stock/deeper/skin_b.package');
      final c = await makeController();

      await c.hideFolder('stock');

      expect(shown(c), ['mine.package']);
      expect(c.folders, isNot(contains('stock')));
      expect(c.folders, isNot(contains('stock/deeper')));
      expect(c.hiddenCount, 2);
      expect(c.isFolderHidden('stock'), isTrue);
    });

    test('showing hidden mods brings them back without unhiding them',
        () async {
      writeMod('mine.package');
      writeMod('stock/skin_a.package');
      final c = await makeController();
      await c.hideFolder('stock');

      c.setShowHidden(true);
      expect(shown(c), ['mine.package', 'skin_a.package']);
      expect(c.isHidden(named(c, 'skin_a.package')), isTrue);
      expect(c.folders, contains('stock'));

      c.setShowHidden(false);
      expect(shown(c), ['mine.package']);
    });

    test('unhiding a mod also lets go of the folder that hid it', () async {
      writeMod('stock/skin_a.package');
      writeMod('stock/skin_b.package');
      final c = await makeController();
      await c.hideFolder('stock');
      c.setShowHidden(true);

      await c.unhideMods([named(c, 'skin_a.package')]);

      expect(c.isFolderHidden('stock'), isFalse);
      expect(c.hiddenCount, 0);
      // Nothing is hidden any more, so there is nothing left to show.
      expect(c.showHidden, isFalse);
    });

    test('ticks on a mod that gets hidden go with it', () async {
      writeMod('a.package');
      writeMod('b.package');
      final c = await makeController();
      c.selectAllVisible();
      expect(c.selectedCount, 2);

      await c.hideMods([named(c, 'b.package')]);

      expect(c.selectedCount, 1);
      expect(c.selectedMods.single.name, 'a.package');
    });

    test('a hidden mod stays hidden when switched off and after a restart',
        () async {
      writeMod('a.package');
      writeMod('b.package');
      var c = await makeController();
      await c.hideMods([named(c, 'b.package')]);
      c.setShowHidden(true);
      await c.toggleMod(named(c, 'b.package'));
      c.setShowHidden(false);
      expect(shown(c), ['a.package']);

      c = await makeController();
      expect(shown(c), ['a.package']);
      expect(c.hiddenCount, 1);
    });

    test('uninstalling a hidden mod forgets it, so a reinstall shows',
        () async {
      writeMod('a.package');
      writeMod('b.package');
      final c = await makeController();
      await c.hideMods([named(c, 'b.package')]);
      c.setShowHidden(true);
      await c.removeMod(named(c, 'b.package'));
      c.setShowHidden(false);

      writeMod('b.package');
      await c.refresh();
      expect(shown(c), ['a.package', 'b.package']);
    });

    test('the records survive a round trip and refuse what is not theirs',
        () {
      final records = {
        'fake': HiddenEntries(mods: {'x.package'}, folders: {'stock'}),
        'empty': HiddenEntries(),
      };
      final back = parseHiddenMods(encodeHiddenMods(records));
      expect(back.keys, ['fake']);
      expect(back['fake']!.mods, {'x.package'});
      expect(back['fake']!.folders, {'stock'});

      expect(parseHiddenMods('not json'), isEmpty);
      expect(parseHiddenMods('[1,2]'), isEmpty);
      expect(parseHiddenMods('{"fake": {"mods": [3, "", "ok"]}}')['fake']!.mods,
          {'ok'});
    });
  });

  group('exporting the mod list', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({'soundEffects': false});
    });

    test('every mod goes in, hidden and disabled ones included', () async {
      writeMod('cc/Cozy_Sofa.package');
      writeMod('stock/maxis.package');
      File(p.join(modsDir.path, 'off.package.disabled'))
          .writeAsStringSync('x');
      final out = p.join(modsDir.path, '..',
          'export_${DateTime.now().microsecondsSinceEpoch}.csv');
      addTearDown(() {
        if (File(out).existsSync()) File(out).deleteSync();
      });
      String? suggested;
      final c = await makeController(savePath: (name) {
        suggested = name;
        return out;
      });
      await c.hideFolder('stock');

      expect(await c.exportModList(), isTrue);
      expect(suggested, 'Fake Game mods.csv');

      final bytes = File(out).readAsBytesSync();
      expect(bytes.sublist(0, 3), [0xEF, 0xBB, 0xBF]);
      final lines = utf8.decode(bytes.sublist(3)).trimRight().split('\r\n');
      expect(lines.first, modListColumns.join(','));
      expect(lines, hasLength(4));
      expect(lines.any((l) => l.contains('Cozy_Sofa.package,cc,Enabled')),
          isTrue);
      expect(lines.any((l) => l.contains('off.package,,Disabled')), isTrue);
      expect(lines.any((l) => l.startsWith('maxis,maxis.package,stock') &&
          l.endsWith(',Yes')), isTrue);
    });

    test('cancelling the dialog writes nothing', () async {
      writeMod('a.package');
      final c = await makeController(savePath: (_) => null);
      expect(await c.exportModList(), isFalse);
    });

    test('cells are quoted when they must be and never run as formulas',
        () {
      expect(csvCell('plain'), 'plain');
      expect(csvCell('a,b'), '"a,b"');
      expect(csvCell('say "hi"'), '"say ""hi"""');
      expect(csvCell('line\nbreak'), '"line\nbreak"');
      expect(csvCell('=HYPERLINK("x")'), '"\'=HYPERLINK(""x"")"');
      expect(csvCell('+1'), "'+1");
      expect(csvCell('-cc'), "'-cc");
      expect(csvCell('@me'), "'@me");
    });
  });
}
