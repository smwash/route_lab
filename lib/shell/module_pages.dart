import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../router/app_router.dart';
import 'module_shell.dart';

/// Thin per-module wrappers. Each is a distinct [RoutePage] because they are
/// tabs in the level-1 [AutoTabsRouter]; the actual work is in [ModuleShell].

@RoutePage()
class InventoryModulePage extends StatelessWidget {
  const InventoryModulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleShell(
      moduleId: 'inventory',
      menuRoutes: [
        ItemsMenuRoute(),
        AdjustmentsMenuRoute(),
        TransfersMenuRoute(),
      ],
    );
  }
}

@RoutePage()
class PosModulePage extends StatelessWidget {
  const PosModulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleShell(
      moduleId: 'pos',
      menuRoutes: [
        SalesMenuRoute(),
        InvoicesMenuRoute(),
      ],
    );
  }
}

@RoutePage()
class CustomersModulePage extends StatelessWidget {
  const CustomersModulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleShell(
      moduleId: 'customers',
      menuRoutes: [
        CustomersMenuRoute(),
        PaymentsMenuRoute(),
      ],
    );
  }
}
