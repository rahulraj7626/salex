import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/constants/listing/create_form_fields.dart';
import 'package:salex/core/constants/listing/main_listing.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/create/presentation/bloc/create_bloc.dart';
import 'package:salex/features/create/presentation/widgets/category_card.dart';
import 'package:salex/features/create/presentation/widgets/dynamic_listing_form.dart';
import 'package:salex/features/create/presentation/widgets/sub_category_list_tile.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => CreateBloc(), child: const CreateView());
  }
}

class CreateView extends StatelessWidget {
  const CreateView({super.key});

  String _getTitle(int step) {
    switch (step) {
      case 1:
        return 'Create Listing';
      case 2:
        return 'Select Subcategory';
      case 3:
        return 'Fill Details';
      default:
        return 'Create Listing';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CreateBloc, CreateState>(
      listener: (context, state) {
        if (state.saveSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Listing published successfully!'),
              backgroundColor: AppColors.accent,
            ),
          );
          Navigator.of(
            context,
          ).pop(true); // Return to home and indicate success
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(_getTitle(state.step), style: AppTextStyle.titleLarge),
            leading: state.step > 1
                ? IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.textPrimary,
                    ),
                    onPressed: () {
                      context.read<CreateBloc>().add(const GoBackEvent());
                    },
                  )
                : IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.textPrimary,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
            backgroundColor: AppColors.background,
            elevation: 0,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.spacing16),
              child: _buildStepContent(context, state),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContent(BuildContext context, CreateState state) {
    switch (state.step) {
      case 1:
        return _buildCategorySelection(context, state);
      case 2:
        return _buildSubCategorySelection(context, state);
      case 3:
        return _buildFormFields(context, state);
      default:
        return _buildCategorySelection(context, state);
    }
  }

  Widget _buildCategorySelection(BuildContext context, CreateState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Select Category', style: AppTextStyle.displayMedium),
        AppSpacing.spacing8.height,
        Text(
          'What kind of item are you listing today?',
          style: AppTextStyle.bodyMedium,
        ),
        AppSpacing.spacing24.height,
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: mainListing.length,
          itemBuilder: (context, index) {
            final cat = mainListing[index];
            return CategoryCard(
              name: cat['name'] as String,
              icon: cat['icon'] as IconData,
              onTap: () {
                context.read<CreateBloc>().add(
                  SelectCategoryEvent(cat['id'] as String),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildSubCategorySelection(BuildContext context, CreateState state) {
    final categoryData = createFormFields[state.selectedCategory!];
    if (categoryData == null) return const SizedBox.shrink();
    final subs = categoryData['sub'] as List;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Select Subcategory', style: AppTextStyle.displayMedium),
        AppSpacing.spacing8.height,
        Text(
          'Choose the specific subcategory for your listing.',
          style: AppTextStyle.bodyMedium,
        ),
        AppSpacing.spacing24.height,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: subs.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final sub = subs[index];
            return SubCategoryListTile(
              name: sub['name'] as String,
              onTap: () {
                context.read<CreateBloc>().add(
                  SelectSubCategoryEvent(sub['id'] as String),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildFormFields(BuildContext context, CreateState state) {
    final categoryData = createFormFields[state.selectedCategory!];
    if (categoryData == null) return const SizedBox.shrink();
    final subs = categoryData['sub'] as List;
    final matches = subs.where((s) => s['id'] == state.selectedSubCategory);
    if (matches.isEmpty) return const SizedBox.shrink();
    final subData = matches.first;

    final fields = subData['fields'] as List;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Listing Details', style: AppTextStyle.displayMedium),
        AppSpacing.spacing4.height,
        Text(
          'Category: ${categoryData['name'] ?? state.selectedCategory} > ${subData['name']}',
          style: AppTextStyle.bodySmall.copyWith(color: AppColors.primaryLight),
        ),
        AppSpacing.spacing24.height,
        DynamicListingForm(state: state, fields: fields),
      ],
    );
  }
}
