import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../shell/menu_scope.dart';

/// The pushed detail route of a menu's nested stack. [itemId] comes from the
/// path param; the module/menu identity comes from [MenuScope]. Because this
/// page sits on the menu's own navigator, it survives module/menu switches.
@RoutePage()
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, @PathParam('itemId') required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context) {
    final scope = MenuScope.of(context);
    final item = itemById(scope.moduleId, scope.menuId, itemId);
    final menu = menuById(scope.moduleId, scope.menuId);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(item?.title ?? itemId),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.router.maybePop(),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Card(
            margin: const EdgeInsets.all(28),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${scope.moduleId} / ${menu.label}',
                      style: TextStyle(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    item?.title ?? 'Unknown item',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('ID: $itemId'),
                  const SizedBox(height: 8),
                  Text(item?.subtitle ?? '-'),
                  const SizedBox(height: 28),
                  Text(
                    'This detail view lives on the menu\'s own navigator stack. '
                    'Go back to the list, switch to another menu or module, then '
                    'return: this exact screen is still here.',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => context.router.maybePop(),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Back to list'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
