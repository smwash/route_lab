// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AdjustmentsMenuPage]
class AdjustmentsMenuRoute extends PageRouteInfo<void> {
  const AdjustmentsMenuRoute({List<PageRouteInfo>? children})
    : super(AdjustmentsMenuRoute.name, initialChildren: children);

  static const String name = 'AdjustmentsMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AdjustmentsMenuPage();
    },
  );
}

/// generated route for
/// [CreatePage]
class CreateRoute extends PageRouteInfo<void> {
  const CreateRoute({List<PageRouteInfo>? children})
    : super(CreateRoute.name, initialChildren: children);

  static const String name = 'CreateRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CreatePage();
    },
  );
}

/// generated route for
/// [CustomersMenuPage]
class CustomersMenuRoute extends PageRouteInfo<void> {
  const CustomersMenuRoute({List<PageRouteInfo>? children})
    : super(CustomersMenuRoute.name, initialChildren: children);

  static const String name = 'CustomersMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CustomersMenuPage();
    },
  );
}

/// generated route for
/// [CustomersModulePage]
class CustomersModuleRoute extends PageRouteInfo<void> {
  const CustomersModuleRoute({List<PageRouteInfo>? children})
    : super(CustomersModuleRoute.name, initialChildren: children);

  static const String name = 'CustomersModuleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CustomersModulePage();
    },
  );
}

/// generated route for
/// [DetailPage]
class DetailRoute extends PageRouteInfo<DetailRouteArgs> {
  DetailRoute({Key? key, required String itemId, List<PageRouteInfo>? children})
    : super(
        DetailRoute.name,
        args: DetailRouteArgs(key: key, itemId: itemId),
        rawPathParams: {'itemId': itemId},
        initialChildren: children,
      );

  static const String name = 'DetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DetailRouteArgs>(
        orElse: () => DetailRouteArgs(itemId: pathParams.getString('itemId')),
      );
      return DetailPage(key: args.key, itemId: args.itemId);
    },
  );
}

class DetailRouteArgs {
  const DetailRouteArgs({this.key, required this.itemId});

  final Key? key;

  final String itemId;

  @override
  String toString() {
    return 'DetailRouteArgs{key: $key, itemId: $itemId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailRouteArgs) return false;
    return key == other.key && itemId == other.itemId;
  }

  @override
  int get hashCode => key.hashCode ^ itemId.hashCode;
}

/// generated route for
/// [HomeShellPage]
class HomeShellRoute extends PageRouteInfo<void> {
  const HomeShellRoute({List<PageRouteInfo>? children})
    : super(HomeShellRoute.name, initialChildren: children);

  static const String name = 'HomeShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeShellPage();
    },
  );
}

/// generated route for
/// [InventoryModulePage]
class InventoryModuleRoute extends PageRouteInfo<void> {
  const InventoryModuleRoute({List<PageRouteInfo>? children})
    : super(InventoryModuleRoute.name, initialChildren: children);

  static const String name = 'InventoryModuleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const InventoryModulePage();
    },
  );
}

/// generated route for
/// [InvoicesMenuPage]
class InvoicesMenuRoute extends PageRouteInfo<void> {
  const InvoicesMenuRoute({List<PageRouteInfo>? children})
    : super(InvoicesMenuRoute.name, initialChildren: children);

  static const String name = 'InvoicesMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const InvoicesMenuPage();
    },
  );
}

/// generated route for
/// [ItemsMenuPage]
class ItemsMenuRoute extends PageRouteInfo<void> {
  const ItemsMenuRoute({List<PageRouteInfo>? children})
    : super(ItemsMenuRoute.name, initialChildren: children);

  static const String name = 'ItemsMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ItemsMenuPage();
    },
  );
}

/// generated route for
/// [ListPage]
class ListRoute extends PageRouteInfo<void> {
  const ListRoute({List<PageRouteInfo>? children})
    : super(ListRoute.name, initialChildren: children);

  static const String name = 'ListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ListPage();
    },
  );
}

/// generated route for
/// [PaymentsMenuPage]
class PaymentsMenuRoute extends PageRouteInfo<void> {
  const PaymentsMenuRoute({List<PageRouteInfo>? children})
    : super(PaymentsMenuRoute.name, initialChildren: children);

  static const String name = 'PaymentsMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentsMenuPage();
    },
  );
}

/// generated route for
/// [PosModulePage]
class PosModuleRoute extends PageRouteInfo<void> {
  const PosModuleRoute({List<PageRouteInfo>? children})
    : super(PosModuleRoute.name, initialChildren: children);

  static const String name = 'PosModuleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PosModulePage();
    },
  );
}

/// generated route for
/// [SalesMenuPage]
class SalesMenuRoute extends PageRouteInfo<void> {
  const SalesMenuRoute({List<PageRouteInfo>? children})
    : super(SalesMenuRoute.name, initialChildren: children);

  static const String name = 'SalesMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SalesMenuPage();
    },
  );
}

/// generated route for
/// [TransfersMenuPage]
class TransfersMenuRoute extends PageRouteInfo<void> {
  const TransfersMenuRoute({List<PageRouteInfo>? children})
    : super(TransfersMenuRoute.name, initialChildren: children);

  static const String name = 'TransfersMenuRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TransfersMenuPage();
    },
  );
}
