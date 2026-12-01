import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.showCopyIcon = false,
    this.showDivider = false,
  });

  final IconData? icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool showCopyIcon;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.control)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppDimens.touchTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    Icon(icon, size: AppDimens.icon, color: AppColors.textTertiary),
                    const SizedBox(width: AppSpacing.md),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(title, style: AppTextStyles.bodyStrong),
                        if (subtitle != null) ...<Widget>[
                          const SizedBox(height: AppSpacing.xs),
                          Text(subtitle!, style: AppTextStyles.caption),
                        ],
                      ],
                    ),
                  ),
                  if (showCopyIcon) ...<Widget>[
                    const SizedBox(width: AppSpacing.md),
                    const Icon(
                      Icons.copy,
                      size: AppDimens.icon,
                      color: AppColors.textTertiary,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (showDivider) const Divider(),
      ],
    );
  }
}
