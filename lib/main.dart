import 'package:flutter/material.dart';

import 'screens/cv_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const CvApp());

/// Root application. Light mode only, tokens from [AppTheme.light].
class CvApp extends StatelessWidget {
  const CvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Justin Curby P. Esguerra CV',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: AppTheme.light,
      home: const CvScreen(),
    );
  }
}
