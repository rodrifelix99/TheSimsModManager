// Pins kMinWindowSize: at the enforced minimum window size, every screen
// must lay out without RenderFlex overflows and the library must still
// build mod cards (a squeezed grid silently building zero items is as
// broken as an overflow). If a layout change fails this, either fix the
// layout or consciously raise kMinWindowSize in app.dart.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sims_mod_manager/src/core/game.dart';
import 'package:sims_mod_manager/src/core/game_adapter.dart';
import 'package:sims_mod_manager/src/core/game_registry.dart';
import 'package:sims_mod_manager/src/core/mod.dart';
import 'package:sims_mod_manager/src/core/package_insight.dart';
import 'package:sims_mod_manager/src/core/save_game.dart';
import 'package:sims_mod_manager/src/services/github.dart';
import 'package:sims_mod_manager/src/services/settings_store.dart';
import 'package:sims_mod_manager/src/ui/app.dart';
import 'package:sims_mod_manager/src/ui/app_controller.dart';
import 'package:sims_mod_manager/src/ui/l10n.dart';
import 'package:sims_mod_manager/src/ui/shell.dart';

class _FakeAdapter extends FolderBasedGameAdapter {
  _FakeAdapter(this.dir, {this.id = 'fake', this.title = 'Fake Game'});

  final Directory dir;
  final String id;
  final String title;

  /// Real isolates can't finish inside the fake-async test zone.
  @override
  Future<Map<String, PackageInsight>> inspectMods(
    List<Mod> mods, {
    void Function(int done, int total)? onProgress,
    void Function(Map<String, PackageInsight> found)? onFound,
    bool Function()? isCancelled,
  }) async =>
      const {};

  @override
  Game get game => Game(id: id, name: title, series: 'Test', year: 2024);

  @override
  Set<String> get modFileExtensions => const {'.package'};

  @override
  String get setupHelpKey => 'test adapter';

  @override
  Future<String?> defaultModsPath() async => dir.path;

  @override
  bool get hasSaves => true;

  /// A save wide enough to stress every section of the saves screen:
  /// slot cards, the household detail panel, the stats tab.
  @override
  Future<List<SaveGame>> listSaveGames({Directory? modsDir}) async => [
        for (var slot = 0; slot < 3; slot++)
          SaveGame(
            name: 'A rather long legacy save name $slot',
            path: dir.path,
            modifiedAt: DateTime(2026, 7, 20),
            sizeBytes: 12 << 20,
            backupCount: 4,
            gameVersion: '1.125.59.1030',
            worldsVisited: const ['Willow Creek', 'Oasis Springs'],
            households: [
              SaveHousehold(
                name: 'A Very Long Household Name Indeed',
                funds: 1234567,
                lotName: 'An Extremely Long Lot Name On A Hill',
                bedrooms: 4,
                bathrooms: 3,
                members: const [
                  SaveSim(
                    firstName: 'Wilhelmina',
                    lastName: 'Braunschweiger-Lampenschirm',
                    ageKey: 'youngAdult',
                    genderKey: 'female',
                    zodiacKey: 'sagittarius',
                    aspirationKey: 'grilledCheese',
                    skills: {
                      'cooking': 1000,
                      'mechanical': 900,
                      'charisma': 800,
                      'body': 700,
                      'logic': 600,
                      'creativity': 500,
                      'cleaning': 400,
                    },
                    personality: {
                      'neat': 1000,
                      'outgoing': 900,
                      'active': 800,
                      'playful': 700,
                      'nice': 600,
                    },
                    hobbies: {
                      'cuisine': 1000,
                      'film': 900,
                      'tinkering': 800,
                      'music': 700,
                    },
                    predestinedHobbyKey: 'tinkering',
                    education: SaveEducation(
                        major: 'Political Science', gpa: 3.9, semester: 8),
                    familyTies: [
                      SaveFamilyTie(
                          kindKey: 'mother',
                          name: 'Wilhelmina Braunschweiger-Lampenschirm'),
                      SaveFamilyTie(
                          kindKey: 'child', name: 'Another Long Name Here'),
                      SaveFamilyTie(
                          kindKey: 'child', name: 'And One More Long Name'),
                    ],
                  ),
                  SaveSim(firstName: 'Bob', ageKey: 'elder'),
                ],
                relationships: const [
                  SaveRelationship(
                    nameA: 'Wilhelmina Braunschweiger-Lampenschirm',
                    nameB: 'Bob',
                    score: -100,
                    labelKeys: ['married', 'enemies'],
                  ),
                ],
              ),
              const SaveHousehold(name: 'Townie', isPlayed: false),
            ],
            photos: [
              SavePhoto(
                  path: p.join(dir.path, 'missing.png'),
                  caption: 'A snapshot with a very long caption on it',
                  modifiedAt: DateTime(2026, 7, 1)),
              const SavePhoto(kindKey: 'lot'),
            ],
          ),
      ];
}

void main() {
  late Directory tempDir;
  late List<String> overflows;
  late FlutterExceptionHandler? priorOnError;

  setUp(() {
    SharedPreferences.setMockInitialValues({'soundEffects': false});
    // Sync IO only outside runAsync; see widget_test.dart.
    tempDir = Directory.systemTemp.createTempSync('mod_manager_minsize');
    File(p.join(tempDir.path, 'cozy_sofa.package')).writeAsStringSync('x');
    final sub = Directory(p.join(tempDir.path, 'CAS'))..createSync();
    File(p.join(sub.path, 'long_hair.package')).writeAsStringSync('x');

    // Overflow reports arrive via FlutterError.onError during layout;
    // collect them so one test can assert on all screens at once.
    overflows = [];
    priorOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      final text = details.exceptionAsString();
      if (text.contains('overflowed')) {
        overflows.add(text.split('\n').first);
      } else {
        priorOnError?.call(details);
      }
    };
  });

  tearDown(() {
    FlutterError.onError = priorOnError;
    tempDir.deleteSync(recursive: true);
  });

  /// Pumps until [finder] matches, giving the app's first load - real
  /// file IO, off in its own async world - as long as the machine needs.
  /// A fixed delay is a coin flip on a busy CI runner.
  Future<void> pumpUntil(WidgetTester tester, Finder finder) async {
    for (var attempt = 0; attempt < 60; attempt++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
      if (finder.evaluate().isNotEmpty) return;
    }
  }

  testWidgets('every screen fits the minimum window size', (tester) async {
    tester.view.physicalSize = kMinWindowSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final registry = GameRegistry([_FakeAdapter(tempDir)]);
    final settings = await SettingsStore.load();

    await tester.runAsync(() async {
      await tester
          .pumpWidget(ModManagerApp(registry: registry, settings: settings));
    });
    await pumpUntil(tester, find.text('Fake Game Library'));
    await tester.pump(const Duration(milliseconds: 500));

    // Library: toolbar, chips, stats, and at least one real card built.
    expect(find.text('Fake Game Library'), findsOneWidget);
    expect(find.text('cozy sofa'), findsOneWidget,
        reason: 'the grid must still build cards at the minimum size');
    expect(overflows, isEmpty, reason: 'library overflowed at $kMinWindowSize');

    // Detail: fixed 300px left column + facts column.
    await tester.tap(find.text('cozy sofa'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Enabled'), findsWidgets);
    expect(overflows, isEmpty,
        reason: 'detail view overflowed at $kMinWindowSize');

    // Settings.
    await tester.tap(find.text('Settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(overflows, isEmpty,
        reason: 'settings overflowed at $kMinWindowSize');

    // Saves: header with slot cards, households + detail panel, then the
    // album and stats tabs.
    await tester.runAsync(() async {
      await tester.tap(find.text('Saves'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('legacy save name'), findsWidgets);
    expect(overflows, isEmpty,
        reason: 'saves households overflowed at $kMinWindowSize');
    await tester.tap(find.text('Photo album'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(overflows, isEmpty,
        reason: 'saves album overflowed at $kMinWindowSize');
    await tester.tap(find.text('World stats'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(overflows, isEmpty,
        reason: 'saves stats overflowed at $kMinWindowSize');
  });

  // The sidebar's height is the number of games plus whatever the bottom
  // cluster is carrying, and the test above ships one game - which is how
  // a five-game sidebar came to overflow by 83px at the old minimum. This
  // one runs the shipped shape: every game, the update banner up, the
  // disk bar filled in.
  testWidgets('the full sidebar fits the minimum window size', (tester) async {
    tester.view.physicalSize = kMinWindowSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final registry = GameRegistry([
      for (final (i, name) in [
        'The Sims',
        'The Sims 2',
        'The Sims 3',
        'The Sims Medieval',
        'The Sims 4',
      ].indexed)
        _FakeAdapter(tempDir, id: 'game$i', title: name),
    ]);
    final settings = await SettingsStore.load();
    // AppShell rather than ModManagerApp: the update banner is the
    // tallest thing the sidebar ever holds, and only the controller can
    // be told there is an update.
    final controller = AppController(
      registry: registry,
      settings: settings,
      checkUpdates: () async =>
          UpdateInfo(version: '99.0.0', url: 'https://example.invalid'),
      fetchShop: () async => const [],
    );
    await tester.runAsync(() async {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: L.localizationsDelegates,
        supportedLocales: appSupportedLocales,
        home: AppShell(controller: controller),
      ));
    });
    await pumpUntil(tester, find.text('The Sims 4'));
    // The banner and the disk bar arrive over their own async round
    // trips; the sidebar is only at full height once both have landed.
    await pumpUntil(tester, find.text('Update available'));
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.availableUpdate, isNotNull);
    expect(find.text('The Exchange'), findsOneWidget);
    expect(overflows, isEmpty,
        reason: 'the five-game sidebar overflowed at $kMinWindowSize');
  });

  // Everything above assumes the floor holds. It did not: minimumSize maps
  // to setContentMinSize on macOS, which never grows a window that opened
  // smaller, and the macOS runner takes its frame from the nib - 800x600,
  // Flutter's stock size. So the shipped app ran 140px under its own
  // minimum and the library header overflowed by 9.9px on a width no test
  // reached. main() now grows the window before showing it, but the floor
  // is enforced by a plugin against an OS, so the layout should survive
  // losing that argument rather than depend on winning it.
  testWidgets('the library survives a window below the minimum',
      (tester) async {
    tester.view.physicalSize = _stockMacOSWindowSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final registry = GameRegistry([_FakeAdapter(tempDir)]);
    final settings = await SettingsStore.load();

    await tester.runAsync(() async {
      await tester
          .pumpWidget(ModManagerApp(registry: registry, settings: settings));
    });
    await pumpUntil(tester, find.text('Fake Game Library'));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('cozy sofa'), findsOneWidget,
        reason: 'the grid must still build cards below the minimum');
    expect(overflows, isEmpty,
        reason: 'library overflowed at $_stockMacOSWindowSize');
  });
}

/// What the macOS runner's nib hands the app when nothing resizes it:
/// Flutter's stock frame, and comfortably under [kMinWindowSize].
const _stockMacOSWindowSize = Size(800, 600);
