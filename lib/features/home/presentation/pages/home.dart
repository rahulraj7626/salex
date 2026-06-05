import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_strings.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/create/presentation/pages/create.dart';
import 'package:salex/features/home/presentation/bloc/home_bloc.dart';
import 'package:salex/features/home/presentation/bloc/home_event.dart';
import 'package:salex/features/home/presentation/widgets/listings_list_view.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc()..add(const LoadListingsEvent()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: AppSpacing.all8,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: AppSpacing.borderRadius8,
              ),
              child: const Icon(
                Icons.storefront_rounded,
                color: AppColors.primaryLight,
                size: AppSpacing.spacing20,
              ),
            ),
            const SizedBox(width: AppSpacing.spacing12),
            Text(
              AppStrings.homeTitle,
              style: AppTextStyle.titleLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.spacing12),
            child: InkWell(
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Create()),
                );
                if (result == true && context.mounted) {
                  context.read<HomeBloc>().add(const LoadListingsEvent());
                }
              },
              borderRadius: AppSpacing.borderRadius16,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.spacing12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppSpacing.borderRadius16,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.sellYourItems,
                            style: AppTextStyle.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          AppSpacing.spacing4.height,
                          Text(
                            AppStrings.sellYourItemsSubtitle,
                            style: AppTextStyle.bodyMedium.copyWith(
                              color: AppColors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.spacing12.width,
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.spacing8),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.24),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add_photo_alternate_rounded,
                        color: AppColors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Expanded(child: ListingsListView()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Create()),
          );
          if (result == true && context.mounted) {
            context.read<HomeBloc>().add(const LoadListingsEvent());
          }
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
