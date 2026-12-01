// Moving through the library from the keyboard (issue #29, from somebody
// a scroll wheel hurts).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
      const {};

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
    dir = Directory.systemTemp.createTempSync('mod_manager_keys');
    for (var i = 0; i < 120; i++) {
      final name = 'mod_${String.fromCharCode(97 + i ~/ 26)}'
          '${String.fromCharCode(97 + i % 26)}';
      File('${dir.path}/$name.package').writeAsStringSync(name);
    }
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> open(WidgetTester tester, String layout) async {
    tester.view.physicalSize = const Size(1280, 824);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(
        {'soundEffects': false, 'libraryLayout': layout});
    final settings = await SettingsStore.load();
    await tester.runAsync(() => tester.pumpWidget(ModManagerApp(
        registry: GameRegistry([_Adapter(dir)]),
        settings: settings,
        fetchShop: () async => const [])));
    await until(tester, find.byType(ModThumb));
    await tester.pump(const Duration(milliseconds: 500));
  }

  ScrollPosition shelf(WidgetTester tester) =>
      tester.state<ScrollableState>(find.byType(Scrollable).last).position;

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  bool searching(WidgetTester tester) => tester
      .widget<EditableText>(find.byType(EditableText))
      .focusNode
      .hasFocus;

  for (final (layout, row) in [
    ('grid', 226.0),
    ('smallGrid', 188.0),
    ('list', 80.0),
    ('folders', 80.0),
  ]) {
    testWidgets('the arrows move the $layout a row at a time', (tester) async {
      await open(tester, layout);
      expect(shelf(tester).pixels, 0);
      final focused = FocusManager.instance.primaryFocus;

      for (var presses = 1; presses <= 3; presses++) {
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(shelf(tester).pixels, closeTo(row * presses, .5));
        // Left to Flutter, the first one focuses the sort button.
        expect(FocusManager.instance.primaryFocus, same(focused));
      }
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(shelf(tester).pixels, closeTo(row * 2, .5));
    });
  }

  testWidgets('Page Down, End, Page Up and Home', (tester) async {
    await open(tester, 'list');
    final position = shelf(tester);

    await press(tester, LogicalKeyboardKey.pageDown);
    expect(position.pixels, closeTo(position.viewportDimension * .9, .5));
    await press(tester, LogicalKeyboardKey.end);
    expect(position.pixels, position.maxScrollExtent);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(position.pixels, position.maxScrollExtent);
    await press(tester, LogicalKeyboardKey.pageUp);
    expect(position.pixels, lessThan(position.maxScrollExtent));
    await press(tester, LogicalKeyboardKey.home);
    expect(position.pixels, 0);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(position.pixels, 0);
  });

  testWidgets('quick presses add up', (tester) async {
    await open(tester, 'grid');
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 20));
    }
    await tester.pump(const Duration(milliseconds: 500));
    expect(shelf(tester).pixels, closeTo(226.0 * 3, .5));
  });

  testWidgets('holding a key keeps moving', (tester) async {
    await open(tester, 'grid');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 33));
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(shelf(tester).pixels, closeTo(226.0 + 60 * 10, .5));
  });

  testWidgets('the wheel and the keys share one position', (tester) async {
    await open(tester, 'list');
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -400));
    await tester.pumpAndSettle();
    final left = shelf(tester).pixels;
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(shelf(tester).pixels, closeTo(left + 80, .5));
  });

  testWidgets('in the search box the keys are the text\'s', (tester) async {
    await open(tester, 'list');
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.tap(find.byType(EditableText));
    await tester.pump();
    expect(searching(tester), isTrue);
    for (final key in [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.end]) {
      await press(tester, key);
      expect(shelf(tester).pixels, closeTo(80, .5));
    }
  });

  testWidgets('with a menu open the shelf stays where it is', (tester) async {
    await open(tester, 'list');
    final l = await L.delegate.load(const Locale('en'));
    await tester.tap(find.byTooltip(l.sortTooltip));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(
        tester
            .stateList<ScrollableState>(find.byType(Scrollable))
            .every((s) => s.position.pixels == 0),
        isTrue);
  });

  testWidgets('switching layout leaves the keys working', (tester) async {
    await open(tester, 'grid');
    final l = await L.delegate.load(const Locale('en'));
    await press(tester, LogicalKeyboardKey.arrowDown);
    for (final (tooltip, row) in [
      (l.viewSmallGrid, 188.0),
      (l.viewList, 80.0),
      (l.viewFolders, 80.0),
    ]) {
      await tester.tap(find.byTooltip(tooltip));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(shelf(tester).pixels, 0);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(shelf(tester).pixels, closeTo(row, .5));
    }
    // And the first one is still where it was left.
    await tester.tap(find.byTooltip(l.viewGrid));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(shelf(tester).pixels, closeTo(226, .5));
  });
}
