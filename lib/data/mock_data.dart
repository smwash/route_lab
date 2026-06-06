import 'package:flutter/material.dart';

/// A single list row inside a menu.
class MenuItemData {
  const MenuItemData({
    required this.id,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String title;
  final String subtitle;
}

/// A menu entry shown in the middle rail of a module.
class MenuData {
  const MenuData({
    required this.id,
    required this.label,
    required this.icon,
    required this.items,
    this.supportsCreate = false,
  });

  final String id;
  final String label;
  final IconData icon;
  final List<MenuItemData> items;
  final bool supportsCreate;
}

/// A module shown in the left rail.
class ModuleData {
  const ModuleData({
    required this.id,
    required this.label,
    required this.icon,
    required this.menus,
  });

  final String id;
  final String label;
  final IconData icon;
  final List<MenuData> menus;
}

List<MenuItemData> _items(String prefix, String noun, int count) {
  return List<MenuItemData>.generate(count, (i) {
    final n = i + 1;
    return MenuItemData(
      id: '$prefix-${n.toString().padLeft(3, '0')}',
      title: '$noun #${n.toString().padLeft(3, '0')}',
      subtitle: 'Sample $noun record number $n',
    );
  });
}

/// All modules with their menus and list items. Static in-memory data so the
/// concept test never needs a provider or backend to demonstrate that state
/// preservation comes purely from the nested routers.
final List<ModuleData> kModules = [
  ModuleData(
    id: 'inventory',
    label: 'Inventory',
    icon: Icons.inventory_2_outlined,
    menus: [
      MenuData(
        id: 'items',
        label: 'Items',
        icon: Icons.widgets_outlined,
        items: _items('ITM', 'Item', 14),
        supportsCreate: true,
      ),
      MenuData(
        id: 'adjustments',
        label: 'Adjustments',
        icon: Icons.tune_outlined,
        items: _items('ADJ', 'Adjustment', 12),
      ),
      MenuData(
        id: 'transfers',
        label: 'Transfers',
        icon: Icons.swap_horiz_outlined,
        items: _items('TRF', 'Transfer', 10),
      ),
    ],
  ),
  ModuleData(
    id: 'pos',
    label: 'POS',
    icon: Icons.point_of_sale_outlined,
    menus: [
      MenuData(
        id: 'sales',
        label: 'Sales',
        icon: Icons.receipt_long_outlined,
        items: _items('SAL', 'Sale', 16),
        supportsCreate: true,
      ),
      MenuData(
        id: 'invoices',
        label: 'Invoices',
        icon: Icons.description_outlined,
        items: _items('INV', 'Invoice', 13),
      ),
    ],
  ),
  ModuleData(
    id: 'customers',
    label: 'Customers',
    icon: Icons.people_alt_outlined,
    menus: [
      MenuData(
        id: 'customers',
        label: 'Customers',
        icon: Icons.person_outline,
        items: _items('CUS', 'Customer', 15),
        supportsCreate: true,
      ),
      MenuData(
        id: 'payments',
        label: 'Payments',
        icon: Icons.payments_outlined,
        items: _items('PAY', 'Payment', 11),
      ),
    ],
  ),
];

ModuleData moduleById(String id) =>
    kModules.firstWhere((m) => m.id == id);

MenuData menuById(String moduleId, String menuId) =>
    moduleById(moduleId).menus.firstWhere((m) => m.id == menuId);

MenuItemData? itemById(String moduleId, String menuId, String itemId) {
  for (final item in menuById(moduleId, menuId).items) {
    if (item.id == itemId) return item;
  }
  return null;
}
