/// Whether a mod is currently active in the game.
enum ModStatus { enabled, disabled }

/// A single installed mod as seen on disk.
///
/// Immutable snapshot: operations that change a mod (enable/disable,
/// remove) go through the game's adapter, which returns fresh instances.
class Mod {
  const Mod({
    required this.name,
    required this.path,
    required this.status,
    this.sizeBytes,
    this.category = 'Package',
    this.modifiedAt,
    this.addedAt,
  });

  /// File name without the `.disabled` marker, so the name stays put
  /// when a mod is toggled.
  final String name;

  /// Absolute path, which for a disabled mod still carries `.disabled`.
  final String path;

  final ModStatus status;

  final int? sizeBytes;

  /// Coarse content type derived from the file extension by the adapter,
  /// e.g. `Script`, `Package`, `Object`.
  final String category;

  final DateTime? modifiedAt;

  /// When the file arrived where it is: the creation time on Windows, the
  /// inode change on Linux and macOS (both reset by a copy). A download
  /// copied in today keeps the modification date its creator saved it
  /// with - 2004, for a Sims 1 skin - so [modifiedAt] alone files today's
  /// downloads among the game's own. Its own sort rather than folded into
  /// [modifiedAt]'s, because a library that was moved or synced whole
  /// arrived all at once, and there only the modification date says
  /// anything.
  final DateTime? addedAt;

  bool get isEnabled => status == ModStatus.enabled;
}
