import 'package:flutter/material.dart';

import '../models/borrow_request.dart';
import '../models/community_member.dart';
import '../models/tool_item.dart';

class MockData {
  MockData._();

  static const CommunityMember currentUser = CommunityMember(
    id: 'u1',
    name: 'Aarav Patel',
    email: 'aarav.patel@shareva.local',
    phone: '+1 (555) 234-8910',
    neighborhood: 'Oakridge Commons',
    rating: 4.9,
    toolsShared: 6,
    timesHelped: 18,
    initials: 'AP',
  );

  static const CommunityMember maya = CommunityMember(
    id: 'u2',
    name: 'Maya Lin',
    neighborhood: 'Maple Street',
    rating: 4.8,
    toolsShared: 9,
    timesHelped: 24,
    initials: 'ML',
  );

  static const CommunityMember david = CommunityMember(
    id: 'u3',
    name: 'David Brooks',
    neighborhood: 'Cedar Park',
    rating: 4.7,
    toolsShared: 4,
    timesHelped: 11,
    initials: 'DB',
  );

  static const CommunityMember priya = CommunityMember(
    id: 'u4',
    name: 'Priya Nair',
    neighborhood: 'Oakridge Commons',
    rating: 5.0,
    toolsShared: 12,
    timesHelped: 31,
    initials: 'PN',
  );

  static const List<ToolItem> tools = [
    ToolItem(
      id: 't1',
      name: 'Cordless Hammer Drill',
      category: 'Power Tools',
      condition: 'Like New',
      description:
          '20V brushless hammer drill with two batteries, fast charger, and a 24-piece masonry & wood bit set.',
      distanceKm: 0.4,
      isAvailable: true,
      maxBorrowDays: 3,
      icon: Icons.build_rounded,
      accentColor: Color(0xFF0F766E),
      owner: maya,
    ),
    ToolItem(
      id: 't2',
      name: 'Folding Extension Ladder (12 ft)',
      category: 'Ladders',
      condition: 'Good',
      description:
          'Sturdy aluminum multi-position ladder suitable for gutter cleaning, painting, and ceiling fixtures.',
      distanceKm: 0.7,
      isAvailable: true,
      maxBorrowDays: 2,
      icon: Icons.stairs_rounded,
      accentColor: Color(0xFFD97706),
      owner: david,
    ),
    ToolItem(
      id: 't3',
      name: 'Electric Pressure Washer',
      category: 'Cleaning',
      condition: 'Good',
      description:
          '2000 PSI pressure washer great for driveways, patios, decks, and bikes. Includes 25 ft hose.',
      distanceKm: 1.1,
      isAvailable: false,
      maxBorrowDays: 2,
      icon: Icons.water_drop_rounded,
      accentColor: Color(0xFF2563EB),
      owner: priya,
    ),
    ToolItem(
      id: 't4',
      name: 'Hedge Trimmer & Shears',
      category: 'Garden',
      condition: 'Like New',
      description:
          'Lightweight cordless hedge trimmer with 22-inch dual-action blade and bonus manual pruning shears.',
      distanceKm: 0.5,
      isAvailable: true,
      maxBorrowDays: 3,
      icon: Icons.grass_rounded,
      accentColor: Color(0xFF16A34A),
      owner: priya,
    ),
    ToolItem(
      id: 't5',
      name: 'Socket & Wrench Set (68 pc)',
      category: 'Hand Tools',
      condition: 'Good',
      description:
          'Metric and SAE sockets, ratchets, and combination wrenches organized in a durable carrying case.',
      distanceKm: 0.9,
      isAvailable: true,
      maxBorrowDays: 5,
      icon: Icons.handyman_rounded,
      accentColor: Color(0xFF7C3AED),
      owner: maya,
    ),
    ToolItem(
      id: 't6',
      name: 'Car Jump Starter & Inflator',
      category: 'Automotive',
      condition: 'Like New',
      description:
          'Portable lithium battery jump starter with built-in digital tire inflator and emergency LED light.',
      distanceKm: 1.4,
      isAvailable: true,
      maxBorrowDays: 2,
      icon: Icons.directions_car_rounded,
      accentColor: Color(0xFFDC2626),
      owner: david,
    ),
  ];

  static final List<BorrowRequest> requests = [
    BorrowRequest(
      id: 'r1',
      tool: tools[0],
      borrowerName: 'You',
      dateRange: 'Jan 3 – Jan 5',
      isIncoming: false,
      status: RequestStatus.pending,
    ),
    BorrowRequest(
      id: 'r2',
      tool: tools[3],
      borrowerName: 'David Brooks',
      dateRange: 'Jan 2 – Jan 4',
      isIncoming: true,
      status: RequestStatus.approved,
    ),
    BorrowRequest(
      id: 'r3',
      tool: tools[4],
      borrowerName: 'You',
      dateRange: 'Dec 20 – Dec 22',
      isIncoming: false,
      status: RequestStatus.completed,
    ),
  ];
}
