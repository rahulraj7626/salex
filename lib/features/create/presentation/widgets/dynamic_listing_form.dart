import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_strings.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/enums.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/create/presentation/bloc/create_bloc.dart';
import 'package:salex/features/create/presentation/widgets/custom_dropdown_field.dart';

class DynamicListingForm extends StatefulWidget {
  final CreateState state;
  final List<dynamic> fields;

  const DynamicListingForm({
    super.key,
    required this.state,
    required this.fields,
  });

  @override
  State<DynamicListingForm> createState() => _DynamicListingFormState();
}

class _DynamicListingFormState extends State<DynamicListingForm> {
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  void _initControllers() {
    for (final field in widget.fields) {
      final id = field['id'] as String;
      final type = field['type'] as String;
      if (type != 'dropdown') {
        _controllers[id] = TextEditingController(
          text: widget.state.selections[id]?.toString() ?? '',
        );
      }
    }
  }

  @override
  void didUpdateWidget(covariant DynamicListingForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.selections.isEmpty &&
        oldWidget.state.selections.isNotEmpty) {
      for (final controller in _controllers.values) {
        controller.clear();
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> formElements = [];

    for (final field in widget.fields) {
      final id = field['id'] as String;
      final name = field['name'] as String;
      final type = field['type'] as String;

      if (type == 'dropdown') {
        final categoryId = widget.state.selectedCategory!;
        final subCategoryId = widget.state.selectedSubCategory!;
        final selectedBrandId = widget.state.selections['brand']?.toString();

        // Model field depends on brand. Disable if brand not selected.
        final isEnabled =
            id != 'model' ||
            (selectedBrandId != null && selectedBrandId.isNotEmpty);

        final options = DropdownType.getOptionsForField(
          categoryId: categoryId,
          subCategoryId: subCategoryId,
          fieldId: id,
          selectedBrandId: selectedBrandId,
        );

        final selectedVal = widget.state.selections[id]?.toString();
        final errorText = widget.state.errors[id];

        formElements.add(
          CustomDropdownField(
            label: name,
            options: options,
            selectedValue: selectedVal,
            placeholder: AppStrings.selectField(name),
            isEnabled: isEnabled,
            errorText: errorText,
            onChanged: (val) {
              context.read<CreateBloc>().add(
                UpdateFieldValueEvent(fieldId: id, value: val),
              );
            },
          ),
        );
      } else {
        formElements.add(
          _buildTextField(
            id: id,
            label: name,
            controller: _controllers[id]!,
            type: type,
            errorText: widget.state.errors[id],
          ),
        );
      }

      formElements.add(AppSpacing.spacing12.height);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...formElements,
        AppSpacing.spacing12.height,
        Container(
          decoration: BoxDecoration(
            gradient: widget.state.isSaving
                ? null
                : const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
            color: widget.state.isSaving ? AppColors.surfaceAccent : null,
            borderRadius: AppSpacing.borderRadius12,
            boxShadow: widget.state.isSaving
                ? null
                : [
                    BoxShadow(
                      color: AppColors.primaryLight.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: ElevatedButton.icon(
            onPressed: widget.state.isSaving
                ? null
                : () {
                    context.read<CreateBloc>().add(const SubmitFormEvent());
                  },
            icon: widget.state.isSaving
                ? const SizedBox(
                    width: AppSpacing.spacing20,
                    height: AppSpacing.spacing20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary,
                    ),
                  )
                : const Icon(
                    Icons.publish_rounded,
                    color: AppColors.white,
                    size: AppSpacing.spacing20,
                  ),
            label: Text(
              widget.state.isSaving
                  ? AppStrings.publishing
                  : AppStrings.publishListing,
              style: AppTextStyle.titleMedium.copyWith(
                color: widget.state.isSaving
                    ? AppColors.textMuted
                    : AppColors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              foregroundColor: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: AppSpacing.spacing16),
              shape: const RoundedRectangleBorder(
                borderRadius: AppSpacing.borderRadius12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String id,
    required String label,
    required TextEditingController controller,
    required String type,
    String? errorText,
  }) {
    final maxLines = type == 'textarea' ? 3 : 1;
    final keyboardType = type == 'number'
        ? TextInputType.number
        : (type == 'textarea' ? TextInputType.multiline : TextInputType.text);

    final textInputAction = type == 'textarea'
        ? TextInputAction.newline
        : TextInputAction.next;

    final inputFormatters = type == 'number'
        ? <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(id == 'price' ? 10 : 6),
          ]
        : null;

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
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          maxLines: maxLines,
          style: AppTextStyle.bodyLarge,
          onChanged: (val) {
            context.read<CreateBloc>().add(
              UpdateFieldValueEvent(fieldId: id, value: val),
            );
          },
          decoration: InputDecoration(
            hintText: AppStrings.getFieldHint(
              categoryId: widget.state.selectedCategory ?? '',
              subCategoryId: widget.state.selectedSubCategory ?? '',
              fieldId: id,
              label: label,
            ),
            hintStyle: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
            filled: true,
            fillColor: AppColors.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing12,
              vertical: AppSpacing.spacing8,
            ),
            border: const OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: BorderSide(color: AppColors.border),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: BorderSide(color: AppColors.primary),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: AppSpacing.borderRadius12,
              borderSide: BorderSide(color: AppColors.border),
            ),
            errorText: errorText,
            errorStyle: AppTextStyle.bodySmall.copyWith(color: AppColors.error),
          ),
        ),
      ],
    );
  }
}
