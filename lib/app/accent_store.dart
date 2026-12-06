import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme.dart';

const _key = 'theme.accent';

/// Reads the saved accent before the first frame (no colour flash on start-up).
Future<void> loadAccent() async {
  final prefs = await SharedPreferences.getInstance();
  K1cColors.accent = AccentTheme.byName(prefs.getString(_key));
}

class AccentNotifier extends Notifier<AccentTheme> {
  @override
  AccentTheme build() => K1cColors.accent;

  /// Saves the accent and repaints every screen, including the pages already open.
  Future<void> select(AccentTheme accent, BuildContext context) async {
    K1cColors.accent = accent;
    state = accent;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, accent.name);
    if (!context.mounted) return;
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    // Many widgets read K1cColors.primary directly (and some were const): mark the whole tree dirty.
    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  }
}

final accentProvider = NotifierProvider<AccentNotifier, AccentTheme>(AccentNotifier.new);
