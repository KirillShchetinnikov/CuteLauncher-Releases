import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../launcher_dialog.dart';

/// Protect text still in a nested dialog as well as the account form itself.
Future<bool> confirmDiscardAccountChanges(BuildContext context) async {
  final l = AppLocalizations.of(context)!;
  return await showLauncherDialog<bool>(
        context: context,
        builder: (d) => LauncherAlertDialog(
          title: Text(l.discardChangesTitle),
          content: Text(l.discardChangesMessage),
          actions: [
            LauncherDialogButton(
              autofocus: true,
              onPressed: () => Navigator.pop(d, false),
              child: Text(l.backupStay),
            ),
            LauncherDialogButton(
              onPressed: () => Navigator.pop(d, true),
              child: Text(l.backupDiscard),
            ),
          ],
        ),
      ) ??
      false;
}
