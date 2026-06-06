import 'package:flutter/widgets.dart';

/// Shell layout preference for the middle menu rail (expanded vs icon-only).
///
/// Not navigation state — only whether the menu column is visible. Held at
/// [HomeShellPage] so the preference survives module switches without a
/// provider package.
class MenuRailLayout extends InheritedWidget {
  const MenuRailLayout({
    super.key,
    required this.expanded,
    required this.onToggle,
    required super.child,
  });

  final bool expanded;
  final VoidCallback onToggle;

  static MenuRailLayout of(BuildContext context) {
    final layout = context.dependOnInheritedWidgetOfExactType<MenuRailLayout>();
    assert(layout != null, 'No MenuRailLayout found in context');
    return layout!;
  }

  @override
  bool updateShouldNotify(MenuRailLayout oldWidget) =>
      expanded != oldWidget.expanded;
}
