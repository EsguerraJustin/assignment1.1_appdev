import 'package:flutter/material.dart';
import '../data/cv_data.dart';
import '../theme/app_tokens.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.size = AppDimens.avatar,
    this.assetPath = CvData.profileAsset,
  });

  final double size;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.background,
      child: SizedBox(
        width: size,
        height: size,
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
          errorBuilder: (BuildContext context, Object error,
              StackTrace? stackTrace) {
            return Center(
              child: Text(
                CvData.initials,
                style: AppTextStyles.bodyStrong.copyWith(
                  fontSize: AppDimens.avatarInitials,
                  color: AppColors.textSecondary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
