import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class AppSection extends StatelessWidget {
  const AppSection({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Divider(),
        const SizedBox(height: AppSpacing.xl),
        Text(title.toUpperCase(), style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.md),
        ...children,
      ],
    );
  }
}
