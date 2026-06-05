import 'package:flutter/material.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/size_extension.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const CategoryCard({
    super.key,
    required this.name,
    required this.icon,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppSpacing.borderRadius12,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppSpacing.borderRadius12,
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowHeavy,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: AppSpacing.all12,
              decoration: BoxDecoration(
                color: (color ?? AppColors.primaryLight).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color ?? AppColors.primaryLight,
                size: AppSpacing.spacing28,
              ),
            ),
            AppSpacing.spacing8.height,
            Text(
              name,
              style: AppTextStyle.titleSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
