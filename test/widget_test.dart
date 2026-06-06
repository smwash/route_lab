import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:route_lab/main.dart';

void main() {
  testWidgets('App boots into the inventory module list', (tester) async {
    await tester.pumpWidget(RouteLabApp());
    await tester.pumpAndSettle();

    // Left module rail + middle menu rail render their labels.
    expect(find.text('Inventory'), findsWidgets);
    expect(find.text('Items'), findsWidgets);

    // Active route bar reflects the initial deep route.
    expect(find.text('Active route'), findsOneWidget);
    expect(find.textContaining('/inventory/items'), findsOneWidget);
  });

  testWidgets('Active route bar updates on module, menu, and detail navigation',
      (tester) async {
    // Wide desktop layout needs room for three columns + the route bar.
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(RouteLabApp());
    await tester.pumpAndSettle();

    // Switch to Customers module (only one "Customers" label before middle rail updates).
    await tester.tap(find.text('Customers'));
    await tester.pumpAndSettle();

    // Open Payments menu.
    await tester.tap(find.text('Payments'));
    await tester.pumpAndSettle();

    expect(find.textContaining('/customers/payments'), findsOneWidget);

    // Open first payment detail.
    await tester.tap(find.text('Payment #001'));
    await tester.pumpAndSettle();

    expect(find.textContaining('/customers/payments/detail/PAY-001'),
        findsOneWidget);
  });

  testWidgets('Quick create navigates to nested create route', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(RouteLabApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Quick create'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('New Item'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('/inventory/items/create'), findsOneWidget);
    expect(find.text('Create Item'), findsWidgets);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.textContaining('/inventory/items'), findsOneWidget);
    expect(find.textContaining('/inventory/items/create'), findsNothing);
  });
}
