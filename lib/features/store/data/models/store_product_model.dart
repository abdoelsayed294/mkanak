import 'package:flutter/material.dart';

class StoreProductModel {
  final String id;
  final String name;
  final String subtitle;
  final String category;
  final double price;
  final double? oldPrice;
  final bool isOutOfStock;
  final IconData icon;
  final Color tintColor;

  const StoreProductModel({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.price,
    this.oldPrice,
    this.isOutOfStock = false,
    required this.icon,
    required this.tintColor,
  });

  static const List<String> categories = [
    'Popular',
    'Fresh Produce',
    'Dairy & Eggs',
    'Bakery',
    'Beverages',
  ];

  static const List<StoreProductModel> dummyProducts = [
    StoreProductModel(
      id: 'p1',
      name: 'Juhayna Full Cream Milk',
      subtitle: '1 Liter Carton',
      category: 'Dairy & Eggs',
      price: 42.00,
      oldPrice: 46.00,
      icon: Icons.local_drink_outlined,
      tintColor: Color(0xFFEAF2FF),
    ),
    StoreProductModel(
      id: 'p2',
      name: 'Domty White Feta Plus',
      subtitle: '500g Fresh Pack',
      category: 'Dairy & Eggs',
      price: 38.50,
      icon: Icons.inventory_2_outlined,
      tintColor: Color(0xFFF3EFE6),
    ),
    StoreProductModel(
      id: 'p3',
      name: 'Crystal Sunflower Oil',
      subtitle: '1.6 Liter Bottle',
      category: 'Fresh Produce',
      price: 115.00,
      icon: Icons.water_drop_outlined,
      tintColor: Color(0xFFFFF8E1),
    ),
    StoreProductModel(
      id: 'p4',
      name: 'Al-Doha Egyptian Rice',
      subtitle: '1kg Premium Grain',
      category: 'Fresh Produce',
      price: 39.00,
      isOutOfStock: true,
      icon: Icons.rice_bowl_outlined,
      tintColor: Color(0xFFECEFF1),
    ),
    StoreProductModel(
      id: 'p5',
      name: 'TBS Sourdough Loaf',
      subtitle: '450g Freshly Baked',
      category: 'Bakery',
      price: 58.00,
      icon: Icons.bakery_dining_outlined,
      tintColor: Color(0xFFFFF3E0),
    ),
    StoreProductModel(
      id: 'p6',
      name: 'V7 Sparkling Lemon',
      subtitle: '330ml Can',
      category: 'Beverages',
      price: 18.00,
      icon: Icons.local_cafe_outlined,
      tintColor: Color(0xFFE8F5E9),
    ),
  ];
}
