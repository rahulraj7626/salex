import 'package:flutter/material.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_text_style.dart';

class SubCategoryListTile extends StatelessWidget {
  final String name;
  final IconData? icon;
  final VoidCallback onTap;

  const SubCategoryListTile({
    super.key,
    required this.name,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppSpacing.borderRadius12,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacing16,
          vertical: AppSpacing.spacing16,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppSpacing.borderRadius12,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: AppColors.primaryLight,
                    size: AppSpacing.spacing24,
                  ),
                  const SizedBox(width: AppSpacing.spacing12),
                ],
                Text(name, style: AppTextStyle.titleMedium),
              ],
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textSecondary,
              size: AppSpacing.spacing16,
            ),
          ],
        ),
      ),
    );
  }
}
