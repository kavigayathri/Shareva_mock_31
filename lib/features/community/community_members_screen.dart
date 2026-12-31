import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/community_member.dart';

class CommunityMembersScreen extends StatefulWidget {
  const CommunityMembersScreen({super.key});

  @override
  State<CommunityMembersScreen> createState() => _CommunityMembersScreenState();
}

class _CommunityMembersScreenState extends State<CommunityMembersScreen> {
  final Set<String> _connectedIds = {};

  static const List<CommunityMember> _members = [
    MockData.maya,
    MockData.david,
    MockData.priya,
  ];

  void _toggleConnect(CommunityMember member) {
    final alreadyConnected = _connectedIds.contains(member.id);
    setState(() {
      if (alreadyConnected) {
        _connectedIds.remove(member.id);
      } else {
        _connectedIds.add(member.id);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          alreadyConnected
              ? 'Removed connection with ${member.name}.'
              : 'Connected with ${member.name}!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community Members')),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: _members.length,
        itemBuilder: (context, index) {
          final member = _members[index];
          final memberTools =
              MockData.tools.where((t) => t.owner.id == member.id).toList();
          final isConnected = _connectedIds.contains(member.id);

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border, width: 0.8),
              boxShadow: AppColors.softShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.primaryLight,
                      child: Text(
                        member.initials,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${member.neighborhood} • ⭐ ${member.rating}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    isConnected
                        ? OutlinedButton(
                            onPressed: () => _toggleConnect(member),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primaryDark,
                              side: const BorderSide(color: AppColors.primary),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Connected'),
                          )
                        : ElevatedButton(
                            onPressed: () => _toggleConnect(member),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                            ),
                            child: const Text('Connect'),
                          ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Shared tools (${memberTools.length})',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: memberTools
                      .map(
                        (tool) => Chip(
                          avatar: Icon(
                            tool.icon,
                            size: 15,
                            color: tool.accentColor,
                          ),
                          label: Text(
                            tool.name,
                            style: const TextStyle(fontSize: 12),
                          ),
                          backgroundColor: AppColors.surfaceMuted,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
