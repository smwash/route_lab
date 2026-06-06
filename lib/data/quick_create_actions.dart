import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../router/app_router.dart';

/// A quick-create entry that navigates to a nested create route via the router.
class QuickCreateAction {
  const QuickCreateAction({
    required this.label,
    required this.icon,
    required this.group,
    required this.route,
  });

  final String label;
  final IconData icon;
  final String group;
  final PageRouteInfo<dynamic> route;
}

/// Minimal quick-create targets: Items, Customers, Sales.
final List<QuickCreateAction> kQuickCreateActions = [
  QuickCreateAction(
    label: 'New Item',
    icon: Icons.add_box_outlined,
    group: 'Inventory',
    route: InventoryModuleRoute(children: [
      ItemsMenuRoute(children: [ListRoute(), CreateRoute()]),
    ]),
  ),
  QuickCreateAction(
    label: 'New Customer',
    icon: Icons.person_add_outlined,
    group: 'Customers',
    route: CustomersModuleRoute(children: [
      CustomersMenuRoute(children: [ListRoute(), CreateRoute()]),
    ]),
  ),
  QuickCreateAction(
    label: 'New Sale',
    icon: Icons.add_shopping_cart_outlined,
    group: 'POS',
    route: PosModuleRoute(children: [
      SalesMenuRoute(children: [ListRoute(), CreateRoute()]),
    ]),
  ),
];
