import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/navigation/main_shell.dart';

void main() {
  runApp(const SharevaApp());
}

class SharevaApp extends StatelessWidget {
  const SharevaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shareva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}
