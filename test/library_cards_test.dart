// The library's two card sizes (issues #29 and #30): a card shows the
// whole of a mod's picture, and the small ones hold everything they carry
// in every language.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sims_mod_manager/src/core/game.dart';
import 'package:sims_mod_manager/src/core/game_adapter.dart';
import 'package:sims_mod_manager/src/core/game_registry.dart';
import 'package:sims_mod_manager/src/core/mod.dart';
import 'package:sims_mod_manager/src/core/package_insight.dart';
import 'package:sims_mod_manager/src/services/settings_store.dart';
import 'package:sims_mod_manager/src/ui/app.dart';
import 'package:sims_mod_manager/src/ui/l10n.dart';
import 'package:sims_mod_manager/src/ui/widgets.dart';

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
      {
        // Not a picture anything can draw, which is all a layout test
        // needs: the frame around it is laid out either way.
        for (final mod in mods)
          mod.path: PackageInsight(thumbnail: Uint8List.fromList([1, 2, 3])),
      };

  @override
  Game get game =>
      const Game(id: 'fake', name: 'Fake Game', series: 'Test', year: 2024);

  @override
  Set<String> get modFileExtensions => const {'.package'};

  @override
  String get setupHelpKey => 'test adapter';

  @override
  Future<String?> defaultModsPath() async => dir.path;
}

void main() {
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('mod_manager_cards');
    // Two versions of one mod, so there is a conflict badge to fit.
    for (final name in [
      'Cozy_Sofa_v1.0.package',
      'Cozy_Sofa_v2.0.package',
      'a_very_long_name_that_no_small_card_could_ever_hold.package',
    ]) {
      File('${dir.path}/$name').writeAsStringSync(name);
    }
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<SettingsStore> open(WidgetTester tester, Map<String, Object> prefs,
      {Size size = kMinWindowSize}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'soundEffects': false, ...prefs});
    final settings = await SettingsStore.load();
    await tester.runAsync(() => tester.pumpWidget(ModManagerApp(
        registry: GameRegistry([_Adapter(dir)]),
        settings: settings,
        fetchShop: () async => const [])));
    await until(tester, find.byType(ModThumb));
    await tester.pump(const Duration(milliseconds: 500));
    return settings;
  }

  for (final layout in ['grid', 'smallGrid']) {
    testWidgets('$layout cards show the whole picture', (tester) async {
      await open(tester, {'libraryLayout': layout});
      final thumbs = tester.widgetList<ModThumb>(find.byType(ModThumb));
      expect(thumbs, isNotEmpty);
      expect(thumbs.every((thumb) => thumb.fit == BoxFit.contain), isTrue);
    });
  }

  testWidgets('the small cards are a button away, and are remembered',
      (tester) async {
    final settings = await open(tester, const {}, size: const Size(1280, 824));
    final l = await L.delegate.load(const Locale('en'));
    final big = tester.getSize(find.byType(ModThumb).first);

    await tester.tap(find.byTooltip(l.viewSmallGrid));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final small = tester.getSize(find.byType(ModThumb).first);
    expect(small.width, lessThan(big.width * .7));
    // Smaller cards, not smaller pictures: the strip is taller.
    expect(small.height, greaterThan(big.height));
    expect(settings.libraryLayout, 'smallGrid');
  });

  for (final language in appLanguages) {
    testWidgets('small cards fit everything in ${language.code}',
        (tester) async {
      await open(tester, {
        'localeCode': language.code,
        'libraryLayout': 'smallGrid',
      });
      expect(find.byType(ConflictBadge), findsNWidgets(2));
      expect(tester.takeException(), isNull);

      // Ticks appear on every card once one is ticked.
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.tap(find.byType(ModThumb).first);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);

      // The badge is inside its card, not cut off by its edge.
      for (final badge in find.byType(ConflictBadge).evaluate()) {
        final card = find.ancestor(
            of: find.byWidget(badge.widget),
            matching: find.byType(AnimatedContainer));
        final within = tester.getRect(card.first);
        final rect = tester.getRect(find.byWidget(badge.widget));
        expect(rect.left, greaterThanOrEqualTo(within.left));
        expect(rect.right, lessThanOrEqualTo(within.right));
      }
    });
  }
}
