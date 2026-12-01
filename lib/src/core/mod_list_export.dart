/// A game's mods written out as a spreadsheet, asked for by a player who
/// wanted a list of everything they had downloaded per game - to keep,
/// to share, to rebuild a folder from after a reinstall.
///
/// CSV because every spreadsheet opens it and so does every text editor.
/// The column names are English whatever the app's language, the same
/// way a file's own name is: this is data that leaves the app, and a
/// header row that changes with a setting breaks whatever the player
/// built on top of the last one they exported.
library;

/// One mod as a row. Everything is already worded by the caller, so this
/// file knows nothing about how the library draws a mod.
class ModListRow {
  const ModListRow({
    required this.name,
    required this.file,
    required this.folder,
    required this.enabled,
    required this.category,
    this.sizeBytes,
    this.modified,
    this.added,
    this.tags = const [],
    this.hidden = false,
  });

  final String name;
  final String file;
  final String folder;
  final bool enabled;
  final String category;
  final int? sizeBytes;
  final DateTime? modified;
  final DateTime? added;
  final List<String> tags;
  final bool hidden;
}

const modListColumns = [
  'Name',
  'File',
  'Folder',
  'Status',
  'Type',
  'Size (bytes)',
  'Modified',
  'Added',
  'Tags',
  'Hidden',
];

/// [rows] as CSV, header first, lines ended `\r\n` the way RFC 4180 and
/// Excel both expect. Starts with a byte order mark so Excel reads the
/// accents in a creator's name as UTF-8 rather than as Windows-1252.
String modListCsv(Iterable<ModListRow> rows) {
  final out = StringBuffer('\uFEFF')
    ..write(modListColumns.map(csvCell).join(','))
    ..write('\r\n');
  for (final row in rows) {
    out
      ..write([
        row.name,
        row.file,
        row.folder,
        row.enabled ? 'Enabled' : 'Disabled',
        row.category,
        row.sizeBytes?.toString() ?? '',
        _date(row.modified),
        _date(row.added),
        row.tags.join('; '),
        row.hidden ? 'Yes' : '',
      ].map(csvCell).join(','))
      ..write('\r\n');
  }
  return out.toString();
}

/// One field, quoted when it has to be. A file name is somebody else's
/// text, and one that starts with `=`, `+`, `-` or `@` is a formula to a
/// spreadsheet - so those are led with an apostrophe, which every
/// spreadsheet reads as "this is text" and does not draw.
String csvCell(String value) {
  var text = value;
  if (text.isNotEmpty && '=+-@\t\r'.contains(text[0])) text = "'$text";
  if (text.contains(RegExp('[",\r\n]'))) {
    return '"${text.replaceAll('"', '""')}"';
  }
  return text;
}

/// ISO 8601 to the second, in local time: sorts as text, and reads the
/// same in every locale a spreadsheet might be opened in.
String _date(DateTime? when) {
  if (when == null) return '';
  final local = when.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)} '
      '${two(local.hour)}:${two(local.minute)}:${two(local.second)}';
}
