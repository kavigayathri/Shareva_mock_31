import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class ShareToolScreen extends StatefulWidget {
  final VoidCallback onToolShared;

  const ShareToolScreen({super.key, required this.onToolShared});

  @override
  State<ShareToolScreen> createState() => _ShareToolScreenState();
}

class _ShareToolScreenState extends State<ShareToolScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _category = AppConstants.categories[1];
  String _condition = AppConstants.conditions[0];
  int _maxDays = 3;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${_nameController.text.trim()}" is now listed on Shareva!'),
      ),
    );
    _nameController.clear();
    _descriptionController.clear();
    setState(() {
      _category = AppConstants.categories[1];
      _condition = AppConstants.conditions[0];
      _maxDays = 3;
    });
    widget.onToolShared();
  }

  @override
  Widget build(BuildContext context) {
    final shareCategories = AppConstants.categories.skip(1).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Share a Tool')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 32,
                    color: AppColors.primaryDark,
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Add a photo (coming soon)',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Tool Name',
                hintText: 'e.g. Cordless Jigsaw',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a tool name';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: shareCategories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _category = value);
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _condition,
              decoration: const InputDecoration(labelText: 'Condition'),
              items: AppConstants.conditions
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _condition = value);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description & Pickup Notes',
                hintText: 'Include accessories, safety tips, or pickup times...',
              ),
              validator: (value) {
                if (value == null || value.trim().length < 10) {
                  return 'Please add a short description (at least 10 characters)';
                }
                return null;
              },
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Max borrow duration',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  '$_maxDays ${_maxDays == 1 ? 'day' : 'days'}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Slider(
              value: _maxDays.toDouble(),
              min: 1,
              max: 14,
              divisions: 13,
              activeColor: AppColors.primary,
              onChanged: (value) => setState(() => _maxDays = value.round()),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.publish_rounded),
              label: const Text('List Tool for Community'),
            ),
          ],
        ),
      ),
    );
  }
}
