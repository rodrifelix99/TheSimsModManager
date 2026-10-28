import 'dart:convert';

/// Mods and folders the player has asked not to be shown. Asked for by a
/// Sims 1 player whose install arrived with hundreds of the game's own
/// skins and walls in the folders the library lists, among which the
/// handful they had downloaded could not be found.
///
/// Hidden is about the library, never about the game: a hidden mod is
/// still on disk, still enabled or disabled exactly as it was, and still
/// in the conflict scan, since the game loads it whether anyone is
/// looking at it or not.
///
/// A mod is written down the way tags and settled clashes are - the path
/// it carries while switched on, relative to the mods folder - and a
/// folder by the key its chip uses (`cc/defaults`, or `Skins` for one of
/// The Sims 1's routed folders). Hiding a folder hides everything below
/// it, whatever the chips are set to count, because "I don't want to
/// see this folder" means its subfolders too.
class HiddenEntries {
  HiddenEntries({Set<String>? mods, Set<String>? folders})
      : mods = mods ?? {},
        folders = folders ?? {};

  final Set<String> mods;
  final Set<String> folders;

  bool get isEmpty => mods.isEmpty && folders.isEmpty;
}

/// The records as the `hiddenMods` pref holds them, by game id. Anything
/// that is not the shape written by [encodeHiddenMods] is dropped rather
/// than trusted: a preference file is editable.
Map<String, HiddenEntries> parseHiddenMods(String? json) {
  if (json == null || json.isEmpty) return {};
  Object? decoded;
  try {
    decoded = jsonDecode(json);
  } on FormatException {
    return {};
  }
  if (decoded is! Map) return {};
  Set<String> strings(Object? list) => {
        if (list is List)
          for (final item in list)
            if (item is String && item.isNotEmpty) item,
      };
  final result = <String, HiddenEntries>{};
  decoded.forEach((game, value) {
    if (game is! String || value is! Map) return;
    final entries = HiddenEntries(
        mods: strings(value['mods']), folders: strings(value['folders']));
    if (!entries.isEmpty) result[game] = entries;
  });
  return result;
}

String encodeHiddenMods(Map<String, HiddenEntries> records) => jsonEncode({
      for (final entry in records.entries)
        if (!entry.value.isEmpty)
          entry.key: {
            if (entry.value.mods.isNotEmpty)
              'mods': (entry.value.mods.toList()..sort()),
            if (entry.value.folders.isNotEmpty)
              'folders': (entry.value.folders.toList()..sort()),
          },
    });
