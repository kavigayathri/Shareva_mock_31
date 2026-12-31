import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/tool_item.dart';

class BorrowRequestScreen extends StatefulWidget {
  final ToolItem? initialTool;

  const BorrowRequestScreen({super.key, this.initialTool});

  @override
  State<BorrowRequestScreen> createState() => _BorrowRequestScreenState();
}

class _BorrowRequestScreenState extends State<BorrowRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();

  late ToolItem _selectedTool;
  DateTimeRange? _dateRange;

  @override
  void initState() {
    super.initState();
    _selectedTool = widget.initialTool ?? MockData.tools.first;
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
      initialDateRange: _dateRange ??
          DateTimeRange(
            start: now.add(const Duration(days: 1)),
            end: now.add(const Duration(days: 3)),
          ),
    );
    if (picked != null) {
      setState(() => _dateRange = picked);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _submitRequest() {
    if (!_formKey.currentState!.validate()) return;
    if (_dateRange == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your borrowing dates.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Request sent to ${_selectedTool.owner.name} for "${_selectedTool.name}"!',
        ),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final availableTools = MockData.tools;

    return Scaffold(
      appBar: AppBar(title: const Text('Borrow Tool Request')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Select Tool',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<ToolItem>(
              value: _selectedTool,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.handyman_outlined),
              ),
              items: availableTools
                  .map(
                    (tool) => DropdownMenuItem(
                      value: tool,
                      child: Text(
                        tool.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedTool = value);
              },
            ),
            const SizedBox(height: 18),
            const Text(
              'Borrowing Dates',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pickDateRange,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.date_range_rounded,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _dateRange == null
                            ? 'Select start and return dates'
                            : '${_formatDate(_dateRange!.start)}  →  ${_formatDate(_dateRange!.end)}',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: _dateRange == null
                              ? FontWeight.w400
                              : FontWeight.w600,
                          color: _dateRange == null
                              ? AppColors.textMuted
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Message to Owner',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Share when you can pick it up and what you need it for...',
              ),
              validator: (value) {
                if (value == null || value.trim().length < 5) {
                  return 'Please add a short message for the owner';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Owner summary
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.primaryDark),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'This request will be sent to ${_selectedTool.owner.name} (${_selectedTool.owner.neighborhood}).',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitRequest,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Submit Borrow Request'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
