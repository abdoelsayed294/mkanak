import 'package:flutter/material.dart';

class ServiceCategoryModel {
  final String id;
  final String nameEn;
  final IconData icon;

  const ServiceCategoryModel({
    required this.id,
    required this.nameEn,
    required this.icon,
  });

  static const List<ServiceCategoryModel> dailyServices = [
    ServiceCategoryModel(
      id: 'all',
      nameEn: 'All',
      icon: Icons.storefront_outlined,
    ),
    ServiceCategoryModel(
      id: 'markets',
      nameEn: 'Markets',
      icon: Icons.shopping_cart_outlined,
    ),
    ServiceCategoryModel(
      id: 'groceries',
      nameEn: 'Groceries',
      icon: Icons.eco_outlined,
    ),
    ServiceCategoryModel(
      id: 'bakeries',
      nameEn: 'Bakeries',
      icon: Icons.bakery_dining_outlined,
    ),
    ServiceCategoryModel(
      id: 'restaurants',
      nameEn: 'Restaurants',
      icon: Icons.restaurant_outlined,
    ),
    ServiceCategoryModel(
      id: 'cafes',
      nameEn: 'Cafés',
      icon: Icons.local_cafe_outlined,
    ),
    ServiceCategoryModel(
      id: 'pharmacies',
      nameEn: 'Pharmacies',
      icon: Icons.medication_outlined,
    ),
  ];
}