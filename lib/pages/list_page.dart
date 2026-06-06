import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../router/app_router.dart';
import '../shell/menu_scope.dart';

/// The initial (parameterless) route of every menu's nested stack. It reads its
/// identity from [MenuScope] and renders that menu's list. Tapping a row pushes
/// [DetailRoute] onto *this* menu's stack, so the list/detail position is kept
/// independently per menu by the router.
@RoutePage()
class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = MenuScope.of(context);
    final menu = menuById(scope.moduleId, scope.menuId);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 28, 28, 8),
            child: Row(
              children: [
                Text(
                  menu.label,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 12),
                Chip(
                  label: Text('${menu.items.length}'),
                  visualDensity: VisualDensity.compact,
                ),
                const Spacer(),
                if (menu.supportsCreate)
                  FilledButton.icon(
                    onPressed: () => context.router.push(const CreateRoute()),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(
                      'New ${menu.label.replaceAll(RegExp(r's$'), '')}',
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 12),
            child: Text(
              'Tap a row to open its detail. Leave, switch menu/module, come '
              'back - the router keeps you exactly where you were.',
              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 4),
              itemCount: menu.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = menu.items[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: scheme.primary.withValues(alpha: 0.12),
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(item.title),
                  subtitle: Text(item.id),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      context.router.push(DetailRoute(itemId: item.id)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
