import 'package:flutter/material.dart';

import 'community_member.dart';

class ToolItem {
  final String id;
  final String name;
  final String category;
  final String condition;
  final String description;
  final double distanceKm;
  final bool isAvailable;
  final int maxBorrowDays;
  final IconData icon;
  final Color accentColor;
  final CommunityMember owner;

  const ToolItem({
    required this.id,
    required this.name,
    required this.category,
    required this.condition,
    required this.description,
    required this.distanceKm,
    required this.isAvailable,
    required this.maxBorrowDays,
    required this.icon,
    required this.accentColor,
    required this.owner,
  });
}
