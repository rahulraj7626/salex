import 'package:flutter/material.dart';
import 'package:salex/core/domain/entities/dropdown_option.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_text_style.dart';

class CustomDropdownField extends StatelessWidget {
  final String label;
  final List<DropdownOption> options;
  final String? selectedValue;
  final String placeholder;
  final bool isEnabled;
  final String? errorText;
  final Function(String?) onChanged;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.options,
    this.selectedValue,
    required this.placeholder,
    this.isEnabled = true,
    this.errorText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: AppTextStyle.labelLarge),
            const SizedBox(width: AppSpacing.spacing4),
            Text(
              '*',
              style: AppTextStyle.bodyLarge.copyWith(color: AppColors.error),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.spacing4),
        DropdownButtonFormField<String>(
          initialValue: selectedValue,
          hint: Text(
            placeholder,
            style: AppTextStyle.bodyMedium.copyWith(color: AppColors.textMuted),
          ),
          disabledHint: Text(
            placeholder,
            style: AppTextStyle.bodyMedium.copyWith(color: AppColors.textMuted),
          ),
          items: options.map((opt) {
            return DropdownMenuItem<String>(
              value: opt.value,
              child: Text(opt.label, style: AppTextStyle.bodyLarge),
            );
          }).toList(),
          onChanged: isEnabled ? onChanged : null,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
            filled: true,
            fillColor: isEnabled ? AppColors.surface : AppColors.surfaceAccent,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing12,
              vertical: AppSpacing.spacing8,
            ),
            border: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: const BorderSide(color: AppColors.border),
            ),
            errorText: errorText,
            errorStyle: AppTextStyle.bodySmall.copyWith(color: AppColors.error),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: isEnabled ? AppColors.textSecondary : AppColors.textMuted,
          ),
          dropdownColor: AppColors.surface,
          borderRadius: AppSpacing.borderRadius12,
        ),
      ],
    );
  }
}
