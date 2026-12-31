import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/borrow_request.dart';

enum _ReturnStage { borrowed, markedReturned, confirmedAvailable }

class ToolReturnScreen extends StatefulWidget {
  const ToolReturnScreen({super.key});

  @override
  State<ToolReturnScreen> createState() => _ToolReturnScreenState();
}

class _ToolReturnScreenState extends State<ToolReturnScreen> {
  final Map<String, _ReturnStage> _stages = {};

  @override
  void initState() {
    super.initState();
    for (final req in MockData.requests) {
      _stages[req.id] = req.status == RequestStatus.completed
          ? _ReturnStage.confirmedAvailable
          : _ReturnStage.borrowed;
    }
  }

  void _markReturned(BorrowRequest req) {
    setState(() => _stages[req.id] = _ReturnStage.markedReturned);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Marked "${req.tool.name}" as returned. Awaiting owner confirmation.'),
      ),
    );
  }

  void _confirmReturn(BorrowRequest req) {
    setState(() => _stages[req.id] = _ReturnStage.confirmedAvailable);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${req.tool.name}" return confirmed and now marked Available!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = MockData.requests;

    return Scaffold(
      appBar: AppBar(title: const Text('Tool Returns')),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final req = items[index];
          final stage = _stages[req.id] ?? _ReturnStage.borrowed;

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
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: req.tool.accentColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(req.tool.icon, color: req.tool.accentColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            req.tool.name,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${req.borrowerName} • ${req.dateRange}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _ReturnBadge(stage: stage),
                  ],
                ),
                const SizedBox(height: 14),
                if (stage == _ReturnStage.borrowed)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _markReturned(req),
                      icon: const Icon(Icons.assignment_return_outlined, size: 18),
                      label: const Text('Mark as Returned'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryDark,
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  )
                else if (stage == _ReturnStage.markedReturned)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _confirmReturn(req),
                      icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                      label: const Text('Confirm Return & Mark Available'),
                    ),
                  )
                else
                  const Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 16,
                        color: AppColors.available,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Return confirmed • Tool is now available',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.available,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ReturnBadge extends StatelessWidget {
  final _ReturnStage stage;

  const _ReturnBadge({required this.stage});

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (stage) {
      _ReturnStage.borrowed => ('Borrowed', AppColors.borrowedBg, AppColors.borrowed),
      _ReturnStage.markedReturned => ('Returned', AppColors.pendingBg, AppColors.pending),
      _ReturnStage.confirmedAvailable => ('Available', AppColors.availableBg, AppColors.available),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
