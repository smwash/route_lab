import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../pages/create_page.dart';
import '../pages/detail_page.dart';
import '../pages/list_page.dart';
import '../shell/home_shell_page.dart';
import '../shell/menu_pages.dart';
import '../shell/module_pages.dart';

part 'app_router.gr.dart';

/// The whole concept lives in this tree. Three nested layers of routers:
///
///   HomeShell           -> AutoTabsRouter over MODULES   (level 1)
///     ModulePage        -> AutoTabsRouter over MENUS     (level 2)
///       MenuPage        -> AutoRouter list/detail/create stack  (level 3)
///         List (initial) -> Detail (pushed) -> Create (pushed)
///
/// Each AutoTabsRouter keeps its tabs alive in an IndexedStack, so state is
/// preserved across module/menu switches without any provider. Each menu's
/// nested AutoRouter keeps its own stack, so a detail or create view you left
/// is exactly where you find it when you come back.
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: HomeShellRoute.page,
          path: '/',
          initial: true,
          children: [
            // ---- Inventory module ----
            AutoRoute(
              page: InventoryModuleRoute.page,
              path: 'inventory',
              initial: true,
              children: [
                _menu(ItemsMenuRoute.page, 'items', initial: true,
                    supportsCreate: true),
                _menu(AdjustmentsMenuRoute.page, 'adjustments'),
                _menu(TransfersMenuRoute.page, 'transfers'),
              ],
            ),
            // ---- POS module ----
            AutoRoute(
              page: PosModuleRoute.page,
              path: 'pos',
              children: [
                _menu(SalesMenuRoute.page, 'sales', initial: true,
                    supportsCreate: true),
                _menu(InvoicesMenuRoute.page, 'invoices'),
              ],
            ),
            // ---- Customers module ----
            AutoRoute(
              page: CustomersModuleRoute.page,
              path: 'customers',
              children: [
                _menu(CustomersMenuRoute.page, 'customers', initial: true,
                    supportsCreate: true),
                _menu(PaymentsMenuRoute.page, 'payments'),
              ],
            ),
          ],
        ),
      ];

  /// Every menu hosts a list/detail stack. List is the initial child; detail
  /// and create are pushed. Create is only registered when [supportsCreate].
  static AutoRoute _menu(
    PageInfo page,
    String path, {
    bool initial = false,
    bool supportsCreate = false,
  }) {
    return AutoRoute(
      page: page,
      path: path,
      initial: initial,
      children: [
        AutoRoute(page: ListRoute.page, path: '', initial: true),
        AutoRoute(page: DetailRoute.page, path: 'detail/:itemId'),
        if (supportsCreate)
          AutoRoute(page: CreateRoute.page, path: 'create'),
      ],
    );
  }
}
