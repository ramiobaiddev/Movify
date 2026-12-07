import 'package:material_ui/material_ui.dart';
import 'package:movify/core/whats_new/whats_new_gate.dart';
import 'package:movify/core/whats_new/whats_new_sheet.dart';

/// Decides when the release notes may appear on their own.
///
/// It waits a moment so it does not collide with the Play in-app update
/// prompt or an ad shown at launch, and gives up if another screen or
/// dialog is already on top.
abstract final class WhatsNewLauncher {
  static const Duration _delay = Duration(milliseconds: 1500);

  static Future<void> maybeShow(BuildContext context) async {
    if (!WhatsNewGate.shouldShow()) {
      return;
    }
    await Future<void>.delayed(_delay);
    if (!context.mounted) {
      return;
    }
    if (ModalRoute.of(context)?.isCurrent == false) {
      return;
    }
    // Marked first so a killed app never replays the sheet on every launch.
    await WhatsNewGate.markSeen();
    if (!context.mounted) {
      return;
    }
    await showWhatsNewSheet(context);
  }
}
