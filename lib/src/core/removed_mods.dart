import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'app_data_dir.dart';
import 'app_message.dart';
import 'game_adapter.dart';
import 'install_path.dart';
import 'mod.dart';
import 'stock_backup.dart';

/// Where an uninstalled mod goes instead of nowhere (issue #28, from a
/// Sims 3 player who uninstalled everything by mistake).
///
/// The app's own folder rather than the system's recycle bin. The three
/// platforms reach theirs three different ways, Windows quietly deletes
/// for good on a drive that has none, and none of them can be asked to
/// put a file back. It is not somewhere beside the mods either, because
/// the games read their folders and would go on loading what is in it.
///
/// One folder per mod, holding its files and an `entry.json` that says
/// where they came from. The record sits with the files rather than in a
/// preference so neither can outlive the other, and it is written before
/// anything moves: a crash halfway leaves a record with no file, which is
/// ignored, and never a file nobody can place.

/// How long an uninstalled mod is kept.
const removedModsKeptFor = Duration(days: 30);

const _entryFile = 'entry.json';

/// Where a game's uninstalled mods are kept, or null on a machine with no
/// data folder to keep them in.
Directory? removedModsFolder(String gameId) =>
    appDataFolder(['removed', gameId]);

/// One file of an uninstalled mod: the name it is stored under, and where
/// it goes back to, relative to the mods folder (a file from one of the
/// game's own folders climbs out with `..`, the way placed mods do).
typedef RemovedFile = ({String stored, String original});

/// One uninstalled mod. The first of [files] is the mod itself and the
/// rest came with it, like a SimCity 4 plugin's settings.
class RemovedMod {
  const RemovedMod({
    required this.folder,
    required this.files,
    required this.removedAt,
    required this.sizeBytes,
    required this.placed,
  });

  final Directory folder;
  final List<RemovedFile> files;
  final DateTime removedAt;
  final int sizeBytes;

  /// Whether it sat in a folder the game keeps its own files in, where
  /// putting it back may mean parking one of the game's again.
  final bool placed;

  /// Where the mod goes back to, relative to the mods folder.
  String get original => files.first.original;

  String get name => p.basename(original);
}

/// The uninstalled mods of one game.
class RemovedModStore {
  RemovedModStore({
    required this.root,
    required this.modsDir,
    this.placed = const {},
  });

  final Directory root;

  /// The mods folder in use. Records are relative to it, so a mod goes
  /// back to wherever that folder is now.
  final Directory modsDir;

  /// The app's own files in the game's folders, as canonical paths.
  final Set<String> placed;

  /// Writes down that [mod] and [companions] are about to be taken, and
  /// hands back the entry to [take] them into.
  Future<RemovedMod> open(Mod mod, List<File> companions) async {
    final stamp = DateTime.now();
    Directory folder;
    for (var n = 0;; n++) {
      folder = Directory(p.join(root.path, '${stamp.microsecondsSinceEpoch}-$n'));
      if (!await folder.exists()) break;
    }
    await folder.create(recursive: true);
    final paths = [mod.path, for (final file in companions) file.path];
    final entry = RemovedMod(
      folder: folder,
      files: [
        for (final (i, path) in paths.indexed)
          (
            // Numbered, so no two files and no file and the record can
            // want one name; fitted to the platform's path limit because
            // this folder may be deeper than the one the mod came from.
            stored: p.basename(
                installTargetPath(folder.path, '$i-${p.basename(path)}')),
            original: p.relative(path, from: modsDir.path),
          ),
      ],
      removedAt: stamp,
      sizeBytes: mod.sizeBytes ?? 0,
      placed: placed.contains(p.canonicalize(enabledPathOf(mod.path))),
    );
    try {
      await File(p.join(folder.path, _entryFile))
          .writeAsString(_encode(entry), flush: true);
    } catch (_) {
      await discard(entry);
      rethrow;
    }
    return entry;
  }

  /// Moves file number [index] of [entry] in. [delete] is how the
  /// original goes when it had to be copied from another drive.
  Future<void> take(RemovedMod entry, int index, File source,
      {required Future<void> Function(File) delete}) async {
    try {
      await _moveFile(
          source, p.join(entry.folder.path, entry.files[index].stored),
          delete: delete);
    } on PathNotFoundException catch (e) {
      // A rename says "not found" for either end. A caller reads it as
      // the mod being gone already, so when it is this folder that has
      // gone the answer has to be something else.
      if (!await source.exists()) rethrow;
      throw FileSystemException(e.message, entry.folder.path, e.osError);
    }
  }

  /// Drops an entry whose mod was never taken. One that does hold it is
  /// left alone: this only ever tidies up after a failure.
  Future<void> discard(RemovedMod entry) async {
    if (await _stored(entry, 0).exists()) return;
    try {
      await entry.folder.delete(recursive: true);
    } on FileSystemException {
      // An entry with no mod in it is never listed, and expires.
    }
  }

  /// Everything that can be put back, newest first. An entry that does
  /// not parse, or whose mod is not there, costs only itself.
  Future<List<RemovedMod>> list() async {
    final found = <RemovedMod>[
      for (final entry in await _entries())
        if (await _stored(entry, 0).exists()) entry,
    ];
    return found..sort((a, b) => b.removedAt.compareTo(a.removedAt));
  }

  /// Puts [entry] back where it was and returns the mod's path.
  ///
  /// Refuses rather than overwrites when something has taken its place,
  /// with one exception: a mod that had replaced one of the game's own
  /// files finds that file there, put back by the uninstall, and parks it
  /// again as the install did.
  Future<String> restore(RemovedMod entry) async {
    final target = _originalPath(entry, 0);
    final name = entry.name;
    var parked = false;
    if (await _taken(target)) {
      parked = entry.placed &&
          p.equals(enabledPathOf(target), target) &&
          !placed.contains(p.canonicalize(target)) &&
          await backUpStockFile(target);
      if (!parked) {
        throw ModActionException(
            ModActionFailure.nameTaken, AppMessage('fileNameTaken', [name]));
      }
    }
    try {
      await retryWhileLocked(() => _putBack(entry, 0),
          name: name, inUse: () => AppMessage('fileInUseRename', [name]));
    } catch (e) {
      if (parked) await restoreStockFile(target);
      if (e is! PathNotFoundException) rethrow;
      throw ModActionException(
          ModActionFailure.fileMissing, AppMessage('fileMissing', [name]));
    }
    var emptied = true;
    for (var i = 1; i < entry.files.length; i++) {
      if (!await _stored(entry, i).exists()) continue;
      try {
        // Settings written since are the ones in use, so they stay.
        if (await _taken(_originalPath(entry, i))) {
          emptied = false;
        } else {
          await _putBack(entry, i);
        }
      } on FileSystemException {
        emptied = false;
      }
    }
    // Whatever could not go back is kept until the entry expires.
    if (emptied) {
      try {
        await entry.folder.delete(recursive: true);
      } on FileSystemException {
        // Its mod has left, so it is no longer listed.
      }
    }
    return target;
  }

  /// Deletes [entry] for good.
  Future<void> erase(RemovedMod entry) =>
      entry.folder.delete(recursive: true);

  Future<void> _putBack(RemovedMod entry, int index) async {
    final target = _originalPath(entry, index);
    await Directory(p.dirname(target)).create(recursive: true);
    await _moveFile(_stored(entry, index), target,
        delete: (file) => file.delete());
  }

  File _stored(RemovedMod entry, int index) =>
      File(p.join(entry.folder.path, entry.files[index].stored));

  String _originalPath(RemovedMod entry, int index) =>
      p.normalize(p.join(modsDir.path, entry.files[index].original));

  Future<bool> _taken(String path) async =>
      await FileSystemEntity.type(path) != FileSystemEntityType.notFound;

  Future<List<RemovedMod>> _entries() => _entriesIn(root);
}

/// Deletes what has been under [root] for longer than
/// [removedModsKeptFor], and answers how many mods that was.
///
/// Only a folder whose record reads is ever deleted: one that doesn't has
/// no date to go by, and guessing is the wrong way round for the folder
/// whose whole job is not losing things.
Future<int> purgeRemovedMods(Directory root, {DateTime? now}) async {
  final cutoff = (now ?? DateTime.now()).subtract(removedModsKeptFor);
  var purged = 0;
  for (final entry in await _entriesIn(root)) {
    if (!entry.removedAt.isBefore(cutoff)) continue;
    try {
      await entry.folder.delete(recursive: true);
      purged++;
    } on FileSystemException {
      // Next launch tries again.
    }
  }
  return purged;
}

Future<List<RemovedMod>> _entriesIn(Directory root) async {
  final entries = <RemovedMod>[];
  try {
    if (!await root.exists()) return entries;
    await for (final folder in root.list(followLinks: false)) {
      if (folder is! Directory) continue;
      try {
        final source =
            await File(p.join(folder.path, _entryFile)).readAsString();
        if (_decode(folder, source) case final entry?) entries.add(entry);
      } on FileSystemException {
        continue;
      }
    }
  } on FileSystemException {
    // What was read before the folder stopped answering still counts.
  }
  return entries;
}

String _encode(RemovedMod entry) => jsonEncode({
      'removedAt': entry.removedAt.toUtc().toIso8601String(),
      'size': entry.sizeBytes,
      if (entry.placed) 'placed': true,
      'files': [
        for (final file in entry.files)
          {'stored': file.stored, 'original': file.original},
      ],
    });

RemovedMod? _decode(Directory folder, String source) {
  try {
    final json = jsonDecode(source);
    if (json is! Map) return null;
    final removedAt = DateTime.tryParse('${json['removedAt']}');
    final listed = json['files'];
    if (removedAt == null || listed is! List || listed.isEmpty) return null;
    final files = <RemovedFile>[];
    for (final file in listed) {
      if (file is! Map) return null;
      final stored = file['stored'];
      final original = file['original'];
      if (stored is! String || original is! String || original.isEmpty) {
        return null;
      }
      // A bare name and nothing else: this is joined onto the folder.
      if (stored.isEmpty || stored == '..' || p.basename(stored) != stored) {
        return null;
      }
      files.add((stored: stored, original: original));
    }
    final size = json['size'];
    return RemovedMod(
      folder: folder,
      files: files,
      removedAt: removedAt.toLocal(),
      sizeBytes: size is int ? size : 0,
      placed: json['placed'] == true,
    );
  } on FormatException {
    return null;
  }
}

/// What the system answers a rename between two drives with:
/// ERROR_NOT_SAME_DEVICE on Windows, EXDEV everywhere else.
final _crossDevice = Platform.isWindows ? 17 : 18;

/// A rename, or a copy where a rename cannot reach.
///
/// The original is deleted only once the whole copy stands under its
/// final name, and a delete that is refused takes the copy back out, so
/// the mod is never in both places or in neither.
Future<void> _moveFile(File source, String target,
    {required Future<void> Function(File) delete}) async {
  try {
    await source.rename(target);
    return;
  } on FileSystemException catch (e) {
    if (e.osError?.errorCode != _crossDevice) rethrow;
  }
  await copyThenDelete(source, target, delete: delete);
}

/// The other-drive half of a move, apart so a test can reach it on a
/// machine with one drive.
Future<void> copyThenDelete(File source, String target,
    {required Future<void> Function(File) delete}) async {
  final part = File('$target.part');
  try {
    await source.copy(part.path);
    final expected = await source.length();
    if (await part.length() != expected) {
      throw FileSystemException('Incomplete copy', source.path);
    }
    await part.rename(target);
  } catch (_) {
    if (await part.exists()) await part.delete();
    rethrow;
  }
  try {
    await delete(source);
  } on PathNotFoundException {
    // Gone by itself, which leaves the copy as the only one there is.
  } catch (_) {
    await File(target).delete();
    rethrow;
  }
}
