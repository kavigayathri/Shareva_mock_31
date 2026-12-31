import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailUpdates = false;
  bool _locationSharing = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border, width: 0.8),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Push Notifications'),
                  subtitle: const Text('Borrow requests and return reminders'),
                  value: _pushNotifications,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _pushNotifications = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Email Updates'),
                  subtitle: const Text('Weekly community tool summary'),
                  value: _emailUpdates,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _emailUpdates = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Neighborhood Location'),
                  subtitle: const Text('Show approximate distance to neighbors'),
                  value: _locationSharing,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _locationSharing = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
