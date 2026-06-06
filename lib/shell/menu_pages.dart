import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'menu_scope.dart';

/// Level 3: thin per-menu wrappers. Each is a distinct [RoutePage] (they are
/// tabs in a module's level-2 [AutoTabsRouter]) that hosts a nested
/// [AutoRouter] - the list/detail stack for that menu. The menu identity is
/// handed down via [MenuScope] so the list/detail pages stay generic.
class _MenuHost extends StatelessWidget {
  const _MenuHost({required this.moduleId, required this.menuId});

  final String moduleId;
  final String menuId;

  @override
  Widget build(BuildContext context) {
    return MenuScope(
      moduleId: moduleId,
      menuId: menuId,
      child: const AutoRouter(),
    );
  }
}

// ---- Inventory menus ----
@RoutePage()
class ItemsMenuPage extends StatelessWidget {
  const ItemsMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'inventory', menuId: 'items');
}

@RoutePage()
class AdjustmentsMenuPage extends StatelessWidget {
  const AdjustmentsMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'inventory', menuId: 'adjustments');
}

@RoutePage()
class TransfersMenuPage extends StatelessWidget {
  const TransfersMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'inventory', menuId: 'transfers');
}

// ---- POS menus ----
@RoutePage()
class SalesMenuPage extends StatelessWidget {
  const SalesMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'pos', menuId: 'sales');
}

@RoutePage()
class InvoicesMenuPage extends StatelessWidget {
  const InvoicesMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'pos', menuId: 'invoices');
}

// ---- Customers menus ----
@RoutePage()
class CustomersMenuPage extends StatelessWidget {
  const CustomersMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'customers', menuId: 'customers');
}

@RoutePage()
class PaymentsMenuPage extends StatelessWidget {
  const PaymentsMenuPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const _MenuHost(moduleId: 'customers', menuId: 'payments');
}
