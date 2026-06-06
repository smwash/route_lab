import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../data/quick_create_actions.dart';

/// Opens a grouped quick-create dialog. Each action navigates via the root
/// router to a nested module/menu/create stack — no providers involved.
void showQuickCreatePanel(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final grouped = <String, List<QuickCreateAction>>{};
      for (final action in kQuickCreateActions) {
        grouped.putIfAbsent(action.group, () => []).add(action);
      }

      return AlertDialog(
        title: const Text('Quick create'),
        content: SizedBox(
          width: 320,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final entry in grouped.entries) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 4),
                    child: Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  for (final action in entry.value)
                    ListTile(
                      leading: Icon(action.icon),
                      title: Text(action.label),
                      onTap: () {
                        Navigator.of(dialogContext).pop();
                        context.router.root.navigate(action.route);
                      },
                    ),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      );
    },
  );
}
