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
  final _locationController = TextEditingController(text: 'Oakridge Commons');

  String _category = AppConstants.categories[1];
  String _condition = AppConstants.conditions[0];
  int _maxDays = 3;
  bool _hasSelectedImage = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _pickImage() {
    setState(() => _hasSelectedImage = !_hasSelectedImage);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '"${_nameController.text.trim()}" added at ${_locationController.text.trim()}!',
        ),
      ),
    );
    _nameController.clear();
    _descriptionController.clear();
    setState(() {
      _category = AppConstants.categories[1];
      _condition = AppConstants.conditions[0];
      _maxDays = 3;
      _hasSelectedImage = false;
    });
    widget.onToolShared();
  }

  @override
  Widget build(BuildContext context) {
    final shareCategories = AppConstants.categories.skip(1).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Tool')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Image upload area
            InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 148,
                decoration: BoxDecoration(
                  color: _hasSelectedImage
                      ? AppColors.availableBg
                      : AppColors.primaryLight.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _hasSelectedImage
                        ? AppColors.available
                        : AppColors.primary.withOpacity(0.35),
                    width: 1.2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _hasSelectedImage
                          ? Icons.check_circle_rounded
                          : Icons.add_a_photo_outlined,
                      size: 36,
                      color: _hasSelectedImage
                          ? AppColors.available
                          : AppColors.primaryDark,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _hasSelectedImage
                          ? 'Tool photo attached (tap to change)'
                          : 'Upload Tool Image',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _hasSelectedImage
                            ? AppColors.available
                            : AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Tap to select from gallery or camera',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Tool Name',
                hintText: 'e.g. Cordless Jigsaw',
                prefixIcon: Icon(Icons.handyman_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a tool name';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Include accessories, safety tips, or usage notes...',
              ),
              validator: (value) {
                if (value == null || value.trim().length < 10) {
                  return 'Please add a short description (at least 10 characters)';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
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
              decoration: const InputDecoration(
                labelText: 'Condition',
                prefixIcon: Icon(Icons.verified_outlined),
              ),
              items: AppConstants.conditions
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _condition = value);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location / Neighborhood',
                hintText: 'e.g. Oakridge Commons',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a pickup location';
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
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.publish_rounded),
                label: const Text('Submit Tool'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
