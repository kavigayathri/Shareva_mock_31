import 'package:flutter/material.dart';

class ToolCategoryItem {
  final String name;
  final IconData icon;
  final Color color;

  const ToolCategoryItem({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class AppConstants {
  AppConstants._();

  static const String appName = 'Shareva';
  static const String tagline = 'Shareva tools, Build community';

  static const List<ToolCategoryItem> toolCategories = [
    ToolCategoryItem(
      name: 'Gardening Tools',
      icon: Icons.grass_rounded,
      color: Color(0xFF16A34A),
    ),
    ToolCategoryItem(
      name: 'Construction Tools',
      icon: Icons.construction_rounded,
      color: Color(0xFFD97706),
    ),
    ToolCategoryItem(
      name: 'Electrical Tools',
      icon: Icons.electrical_services_rounded,
      color: Color(0xFF2563EB),
    ),
    ToolCategoryItem(
      name: 'Kitchen Equipment',
      icon: Icons.kitchen_rounded,
      color: Color(0xFFDC2626),
    ),
    ToolCategoryItem(
      name: 'Other Tools',
      icon: Icons.handyman_rounded,
      color: Color(0xFF7C3AED),
    ),
  ];

  static const List<String> categories = [
    'All',
    'Gardening Tools',
    'Construction Tools',
    'Electrical Tools',
    'Kitchen Equipment',
    'Other Tools',
  ];

  static const List<String> conditions = [
    'Like New',
    'Good',
    'Fair',
  ];
}
