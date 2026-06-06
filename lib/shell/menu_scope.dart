import 'package:flutter/widgets.dart';

/// Provides the (moduleId, menuId) identity of the current menu to the generic
/// [ListPage]/[DetailPage] below it.
///
/// This carries *identity only* (which static dataset to render), never
/// navigation state. State preservation across tabs/stacks is entirely the
/// router's job (nested IndexedStacks + per-menu navigators), which is the
/// whole point of this concept test.
class MenuScope extends InheritedWidget {
  const MenuScope({
    super.key,
    required this.moduleId,
    required this.menuId,
    required super.child,
  });

  final String moduleId;
  final String menuId;

  static MenuScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MenuScope>();
    assert(scope != null, 'No MenuScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(MenuScope oldWidget) =>
      moduleId != oldWidget.moduleId || menuId != oldWidget.menuId;
}
