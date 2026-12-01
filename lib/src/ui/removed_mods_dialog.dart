import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import '../core/app_message.dart';
import '../core/game_adapter.dart';
import '../core/mod_name.dart';
import '../core/removed_mods.dart';
import '../services/sfx.dart';
import 'app_controller.dart';
import 'game_skin.dart';
import 'game_theme.dart';
import 'l10n.dart';
import 'mod_presentation.dart';
import 'widgets.dart';

/// What has been uninstalled from the game on screen and can still be put
/// back, one at a time or all at once.
Future<void> showRemovedMods(
  BuildContext context,
  AppController controller, {
  required GameTheme theme,
}) async {
  controller.playSound(UiSound.open);
  await showDialog<void>(
    context: context,
    builder: (context) =>
        _RemovedModsDialog(theme: theme, controller: controller),
  );
}

class _RemovedModsDialog extends StatefulWidget {
  const _RemovedModsDialog({required this.theme, required this.controller});

  final GameTheme theme;
  final AppController controller;

  @override
  State<_RemovedModsDialog> createState() => _RemovedModsDialogState();
}

class _RemovedModsDialogState extends State<_RemovedModsDialog> {
  /// Null until the folder has been read.
  List<RemovedMod>? _entries;

  AppMessage? _error;
  bool _busy = false;

  /// Whether the dialog is asking about deleting everything, which it
  /// does in its own footer rather than in a second dialog over itself.
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final entries = await widget.controller.listRemovedMods();
    if (mounted) setState(() => _entries = entries);
  }

  Future<void> _run(Future<AppMessage?> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _confirming = false;
      _error = null;
    });
    final error = await action();
    final entries = await widget.controller.listRemovedMods();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
      _entries = entries;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    final c = widget.controller;
    final l = L.of(context);
    final entries = _entries;
    final any = entries != null && entries.isNotEmpty;
    final quiet = TextStyle(
        fontSize: 13.5, fontWeight: FontWeight.w600, color: t.muted);
    return AlertDialog(
      backgroundColor: t.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        l.removedModsTitle,
        style:
            TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: t.text),
      ),
      content: SizedBox(
        width: 560,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_error case final error?) ...[
              Text(
                l.errorText(error),
                style: quiet.copyWith(
                    fontWeight: FontWeight.w800, color: t.warning),
              ),
              const SizedBox(height: 12),
            ],
            if (entries == null)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (!any)
              Text(l.removedModsEmpty, style: quiet)
            else if (_confirming)
              Text(l.removedModsEraseConfirm(entries.length), style: quiet)
            else
              // A fixed height rather than a shrink-wrapped list: that one
              // builds every row, and this can be a whole library.
              SizedBox(
                height: (entries.length * 62.0).clamp(62.0, 340.0),
                child: ListView.builder(
                  itemExtent: 62,
                  itemCount: entries.length,
                  itemBuilder: (context, i) => _row(t, c, l, entries[i]),
                ),
              ),
          ],
        ),
      ),
      actions: _confirming && any
          ? [
              TextButton(
                onPressed: () => setState(() => _confirming = false),
                child: Text(l.cancel,
                    style: TextStyle(
                        color: t.muted, fontWeight: FontWeight.w800)),
              ),
              FilledButton(
                onPressed: () => _run(() => c.eraseRemovedMods(entries)),
                style: FilledButton.styleFrom(backgroundColor: t.warning),
                child: Text(l.removedModsErase,
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ]
          : [
              if (any) ...[
                TextButton(
                  onPressed:
                      _busy ? null : () => setState(() => _confirming = true),
                  child: Text(l.removedModsErase,
                      style: TextStyle(
                          color: t.warning, fontWeight: FontWeight.w800)),
                ),
                TextButton(
                  onPressed:
                      _busy ? null : () => _run(() => c.restoreMods(entries)),
                  child: Text(l.removedModsRestoreAll,
                      style: TextStyle(
                          color: t.accent, fontWeight: FontWeight.w800)),
                ),
              ],
              FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(backgroundColor: t.accent),
                child: Text(l.tagDone,
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ],
    );
  }

  Widget _row(GameTheme t, AppController c, L l, RemovedMod entry) {
    final folder = p.dirname(entry.original);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: t.skin.decorate(t, SkinSurface.panel,
            radius: 11, fill: t.surfaceAlt),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    humanizeModName(enabledPathOf(entry.name)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: t.text),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      if (folder != '.') folder,
                      shortDate(entry.removedAt),
                      formatBytes(entry.sizeBytes),
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: _busy ? null : () => _run(() => c.restoreMods([entry])),
              child: Text(l.removedModsRestore,
                  style:
                      TextStyle(color: t.accent, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
      ),
    );
  }
}
