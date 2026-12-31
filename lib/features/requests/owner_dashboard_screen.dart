import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/borrow_request.dart';

enum _OwnerDecision { pending, accepted, rejected }

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key});

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  late final List<BorrowRequest> _incomingRequests;
  final Map<String, _OwnerDecision> _decisions = {};

  @override
  void initState() {
    super.initState();
    _incomingRequests =
        MockData.requests.where((r) => r.isIncoming).toList();
    for (final req in _incomingRequests) {
      _decisions[req.id] = req.status == RequestStatus.approved
          ? _OwnerDecision.accepted
          : _OwnerDecision.pending;
    }
  }

  void _updateDecision(BorrowRequest req, _OwnerDecision decision) {
    setState(() => _decisions[req.id] = decision);
    final label = decision == _OwnerDecision.accepted ? 'accepted' : 'rejected';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Request from ${req.borrowerName} for "${req.tool.name}" $label.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount =
        _decisions.values.where((d) => d == _OwnerDecision.pending).length;
    final acceptedCount =
        _decisions.values.where((d) => d == _OwnerDecision.accepted).length;
    final rejectedCount =
        _decisions.values.where((d) => d == _OwnerDecision.rejected).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Owner Dashboard')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: _SummaryTile(
                  count: pendingCount,
                  label: 'Pending',
                  color: AppColors.pending,
                  bg: AppColors.pendingBg,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SummaryTile(
                  count: acceptedCount,
                  label: 'Accepted',
                  color: AppColors.available,
                  bg: AppColors.availableBg,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SummaryTile(
                  count: rejectedCount,
                  label: 'Rejected',
                  color: AppColors.error,
                  bg: const Color(0xFFFEE2E2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Incoming Borrow Requests',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (_incomingRequests.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No incoming requests yet.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            )
          else
            ..._incomingRequests.map((req) {
              final decision = _decisions[req.id] ?? _OwnerDecision.pending;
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
                          child: Icon(
                            req.tool.icon,
                            color: req.tool.accentColor,
                          ),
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
                                'Requested by ${req.borrowerName}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _DecisionBadge(decision: decision),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.date_range_rounded,
                          size: 15,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          req.dateRange,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    if (decision == _OwnerDecision.pending) ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  _updateDecision(req, _OwnerDecision.rejected),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.error,
                                side: const BorderSide(color: AppColors.error),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Text('Reject'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  _updateDecision(req, _OwnerDecision.accepted),
                              child: const Text('Accept'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final int count;
  final String label;
  final Color color;
  final Color bg;

  const _SummaryTile({
    required this.count,
    required this.label,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _DecisionBadge extends StatelessWidget {
  final _OwnerDecision decision;

  const _DecisionBadge({required this.decision});

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (decision) {
      _OwnerDecision.pending => ('Pending', AppColors.pendingBg, AppColors.pending),
      _OwnerDecision.accepted => ('Accepted', AppColors.availableBg, AppColors.available),
      _OwnerDecision.rejected => ('Rejected', const Color(0xFFFEE2E2), AppColors.error),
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
