import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../router/app_router.dart';
import '../widgets/active_route_bar.dart';
import 'menu_rail_layout.dart';

/// Level 1: the root shell. Hosts an [AutoTabsRouter] over the module routes,
/// so every module's whole subtree stays alive in an IndexedStack. The left
/// rail just drives [TabsRouter.setActiveIndex] - no provider holds the router.
@RoutePage()
class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  bool _menuRailExpanded = true;

  void _toggleMenuRail() {
    setState(() => _menuRailExpanded = !_menuRailExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        InventoryModuleRoute(),
        PosModuleRoute(),
        CustomersModuleRoute(),
      ],
      lazyLoad: false,
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return MenuRailLayout(
          expanded: _menuRailExpanded,
          onToggle: _toggleMenuRail,
          child: Scaffold(
            body: Column(
              children: [
                const ActiveRouteBar(),
                Expanded(
                  child: Row(
                    children: [
                      _ModuleRail(
                        activeIndex: tabsRouter.activeIndex,
                        onSelect: tabsRouter.setActiveIndex,
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: child),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Far-left icon rail of modules (level 1 selector).
class _ModuleRail extends StatelessWidget {
  const _ModuleRail({required this.activeIndex, required this.onSelect});

  final int activeIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 92,
      color: scheme.surfaceContainerHighest,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Icon(Icons.hub, color: scheme.primary),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: kModules.length,
              itemBuilder: (context, index) {
                final module = kModules[index];
                final selected = index == activeIndex;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onSelect(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: selected
                            ? scheme.primary.withValues(alpha: 0.14)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            module.icon,
                            color: selected
                                ? scheme.primary
                                : scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            module.label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: selected
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
