import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/quick_create_panel.dart';
import 'menu_rail_layout.dart';

/// Level 2: a module's shell. Hosts an [AutoTabsRouter] over that module's menu
/// routes, keeping each menu's nested list/detail stack alive in an
/// IndexedStack. The middle rail drives [TabsRouter.setActiveIndex].
///
/// This is a plain widget (not a route) reused by every module wrapper page;
/// only [moduleId] and [menuRoutes] differ.
class ModuleShell extends StatelessWidget {
  const ModuleShell({
    super.key,
    required this.moduleId,
    required this.menuRoutes,
  });

  final String moduleId;
  final List<PageRouteInfo<dynamic>> menuRoutes;

  @override
  Widget build(BuildContext context) {
    final module = moduleById(moduleId);
    return AutoTabsRouter(
      routes: menuRoutes,
      lazyLoad: false,
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Row(
          children: [
            _MenuRail(
              module: module,
              activeIndex: tabsRouter.activeIndex,
              onSelect: tabsRouter.setActiveIndex,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        );
      },
    );
  }
}

const double _menuRailExpandedWidth = 240;
const double _menuRailCollapsedWidth = 64;

/// Middle column listing the menus of the active module (level 2 selector).
/// Can collapse to an icon-only strip via [MenuRailLayout].
class _MenuRail extends StatelessWidget {
  const _MenuRail({
    required this.module,
    required this.activeIndex,
    required this.onSelect,
  });

  final ModuleData module;
  final int activeIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final layout = MenuRailLayout.of(context);
    final expanded = layout.expanded;
    final scheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: expanded ? _menuRailExpandedWidth : _menuRailCollapsedWidth,
      color: scheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MenuRailHeader(
            module: module,
            expanded: expanded,
            onToggle: layout.onToggle,
          ),
          if (expanded)
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                'Menu',
                style: TextStyle(fontSize: 12, letterSpacing: 0.5),
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: expanded ? 12 : 6),
              itemCount: module.menus.length,
              itemBuilder: (context, index) {
                final menu = module.menus[index];
                final selected = index == activeIndex;
                final tile = Material(
                  color: selected
                      ? scheme.primary.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onSelect(index),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: expanded ? 12 : 8,
                        vertical: 12,
                      ),
                      child: expanded
                          ? Row(
                              children: [
                                Icon(
                                  menu.icon,
                                  size: 20,
                                  color: selected
                                      ? scheme.primary
                                      : scheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    menu.label,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: selected
                                          ? scheme.primary
                                          : scheme.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Center(
                              child: Icon(
                                menu.icon,
                                size: 22,
                                color: selected
                                    ? scheme.primary
                                    : scheme.onSurfaceVariant,
                              ),
                            ),
                    ),
                  ),
                );

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: expanded
                      ? tile
                      : Tooltip(message: menu.label, child: tile),
                );
              },
            ),
          ),
          _QuickCreateButton(expanded: expanded),
        ],
      ),
    );
  }
}

class _QuickCreateButton extends StatelessWidget {
  const _QuickCreateButton({required this.expanded});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(expanded ? 16 : 8, 8, expanded ? 16 : 8, 16),
      child: expanded
          ? FilledButton.icon(
              onPressed: () => showQuickCreatePanel(context),
              icon: const Icon(Icons.add),
              label: const Text('Quick create'),
            )
          : Tooltip(
              message: 'Quick create',
              child: IconButton.filled(
                onPressed: () => showQuickCreatePanel(context),
                icon: const Icon(Icons.add),
              ),
            ),
    );
  }
}

class _MenuRailHeader extends StatelessWidget {
  const _MenuRailHeader({
    required this.module,
    required this.expanded,
    required this.onToggle,
  });

  final ModuleData module;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(expanded ? 12 : 4, 16, expanded ? 12 : 4, 8),
      child: expanded
          ? Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      module.label,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Collapse menu',
                  onPressed: onToggle,
                  icon: const Icon(Icons.chevron_left),
                ),
              ],
            )
          : Column(
              children: [
                IconButton(
                  tooltip: 'Expand menu',
                  onPressed: onToggle,
                  icon: Icon(Icons.chevron_right, color: scheme.primary),
                ),
                Tooltip(
                  message: module.label,
                  child: Icon(module.icon, size: 20, color: scheme.primary),
                ),
              ],
            ),
    );
  }
}
