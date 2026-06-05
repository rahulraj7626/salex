import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/domain/entities/listing.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_strings.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/category_images.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/create/presentation/pages/create.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import 'details.dart';

class ListingsListView extends StatelessWidget {
  const ListingsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (state is HomeError) {
          return Center(
            child: Text(
              state.message,
              style: AppTextStyle.bodyMedium.copyWith(color: AppColors.error),
            ),
          );
        }

        if (state is HomeLoaded && state.listings.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.spacing24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.spacing24),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.assignment_turned_in_rounded,
                      size: 64,
                      color: AppColors.primaryLight,
                    ),
                  ),
                  AppSpacing.spacing24.height,
                  Text(
                    AppStrings.noListingsYet,
                    style: AppTextStyle.titleLarge.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppSpacing.spacing8.height,
                  Text(
                    AppStrings.noListingsSubtitle,
                    style: AppTextStyle.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.spacing24.height,
                  ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Create()),
                      );
                      if (result == true && context.mounted) {
                        context.read<HomeBloc>().add(const LoadListingsEvent());
                      }
                    },
                    icon: const Icon(Icons.add_rounded),
                    label: Text(AppStrings.createListing),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.spacing24,
                        vertical: AppSpacing.spacing12,
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: AppSpacing.borderRadius12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is HomeLoaded) {
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.spacing12),
            itemCount: state.listings.length,
            separatorBuilder: (context, index) => AppSpacing.spacing12.height,
            itemBuilder: (context, index) {
              final listing = state.listings[index];
              return _ListingCard(listing: listing);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _ListingCard extends StatelessWidget {
  final Listing listing;

  const _ListingCard({required this.listing});

  IconData _getIcon() {
    switch (listing.category) {
      case 'cars':
        return Icons.directions_car_rounded;
      case 'two_wheelers':
        return Icons.motorcycle_rounded;
      case 'mobiles':
        return Icons.smartphone_rounded;
      case 'laptops':
        return Icons.laptop_mac_rounded;
      default:
        return Icons.shopping_bag_rounded;
    }
  }

  Color _getIconColor() {
    switch (listing.category) {
      case 'cars':
        return AppColors.primaryLight;
      case 'two_wheelers':
        return AppColors.tagPurple;
      case 'mobiles':
        return AppColors.secondary;
      case 'laptops':
        return AppColors.warning;
      default:
        return AppColors.accent;
    }
  }

  String _getCategoryText() {
    final cat = listing.category.replaceAll('_', ' ');
    return cat[0].toUpperCase() + cat.substring(1);
  }

  List<String> _getRelevantPoints() {
    final List<String> points = [];

    switch (listing.category) {
      case 'cars':
      case 'two_wheelers':
        if (listing.brand != null && listing.brand!.isNotEmpty) {
          points.add(
            listing.brand!.replaceAll(RegExp(r'.*_'), '').toUpperCase(),
          );
        }
        if (listing.model != null && listing.model!.isNotEmpty) {
          points.add(listing.model!.replaceAll('_', ' ').toUpperCase());
        }
        if (listing.year != null) {
          points.add(listing.year.toString());
        }
        if (listing.kms != null) {
          points.add(AppStrings.kmsLabel(listing.kms.toString()));
        }
        break;

      case 'mobiles':
      case 'laptops':
      case 'cameras':
        if (listing.brand != null && listing.brand!.isNotEmpty) {
          points.add(
            listing.brand!.replaceAll(RegExp(r'.*_'), '').toUpperCase(),
          );
        }
        if (listing.storage != null && listing.storage!.isNotEmpty) {
          points.add(listing.storage!);
        }
        if (listing.condition != null && listing.condition!.isNotEmpty) {
          points.add(listing.condition!);
        }
        break;

      case 'properties':
        if (listing.purpose != null && listing.purpose!.isNotEmpty) {
          points.add(listing.purpose!.toUpperCase());
        }
        if (listing.bhk != null && listing.bhk!.isNotEmpty) {
          points.add(AppStrings.bhkLabel(listing.bhk!));
        }
        if (listing.cent != null) {
          points.add(AppStrings.centLabel(listing.cent!.toString()));
        }
        if (listing.sqft != null) {
          points.add(AppStrings.sqftLabel(listing.sqft!.toString()));
        }
        break;

      case 'fashion':
        if (listing.brand != null && listing.brand!.isNotEmpty) {
          points.add(
            listing.brand!.replaceAll(RegExp(r'.*_'), '').toUpperCase(),
          );
        }
        if (listing.size != null && listing.size!.isNotEmpty) {
          points.add(AppStrings.sizeLabel(listing.size!.toUpperCase()));
        }
        if (listing.condition != null && listing.condition!.isNotEmpty) {
          points.add(listing.condition!);
        }
        break;

      default:
        if (listing.brand != null && listing.brand!.isNotEmpty) {
          points.add(
            listing.brand!.replaceAll(RegExp(r'.*_'), '').toUpperCase(),
          );
        }
    }

    return points;
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = _getIconColor();
    final points = _getRelevantPoints();

    return InkWell(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailsScreen(
              listing: listing,
              homeBloc: context.read<HomeBloc>(),
            ),
          ),
        );
        if (result == true && context.mounted) {
          context.read<HomeBloc>().add(const LoadListingsEvent());
        }
      },
      borderRadius: AppSpacing.borderRadius16,
      child: Container(
        height: 112.0,
        padding: const EdgeInsets.all(AppSpacing.spacing12),
        decoration: BoxDecoration(
          color: themeColor.withValues(alpha: 0.07),
          borderRadius: AppSpacing.borderRadius16,
          border: Border.all(
            color: themeColor.withValues(alpha: 0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: 'listing_image_${listing.id}',
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: AppSpacing.borderRadius12,
                  boxShadow: [
                    BoxShadow(
                      color: themeColor.withValues(alpha: 0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: AppSpacing.borderRadius12,
                  child: Image.network(
                    CategoryImages.getImagesList(
                      category: listing.category,
                      subCategory: listing.subCategory,
                    ).first,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: themeColor,
                      child: Center(
                        child: Icon(
                          _getIcon(),
                          color: AppColors.white,
                          size: AppSpacing.spacing32,
                        ),
                      ),
                    ),
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: themeColor.withValues(alpha: 0.1),
                        child: const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            AppSpacing.spacing12.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _getCategoryText().toUpperCase(),
                    style: AppTextStyle.bodySmall.copyWith(
                      color: themeColor.withValues(alpha: 0.85),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    listing.title,
                    style: AppTextStyle.titleMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    listing.description,
                    style: AppTextStyle.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.25,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.spacing8.height,
                  Row(
                    children: [
                      if (listing.price != null) ...[
                        Text(
                          '₹${listing.price!.toStringAsFixed(0)}',
                          style: AppTextStyle.titleSmall.copyWith(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (points.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Text(
                            '•',
                            style: AppTextStyle.bodySmall.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                      if (points.isNotEmpty)
                        Expanded(
                          child: Text(
                            points.join('  •  '),
                            style: AppTextStyle.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.spacing8.width,
            InkWell(
              onTap: () => _confirmDelete(context),
              borderRadius: AppSpacing.borderRadius8,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: AppSpacing.borderRadius8,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow.withValues(alpha: 0.12),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.error,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text(
            AppStrings.deleteListing,
            style: AppTextStyle.titleLarge,
          ),
          content: Text(
            AppStrings.deleteListingConfirm(listing.title),
            style: AppTextStyle.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                AppStrings.cancel,
                style: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<HomeBloc>().add(DeleteListingEvent(listing.id));
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(AppStrings.listingDeletedSuccess),
                    backgroundColor: AppColors.error,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              child: Text(
                AppStrings.delete,
                style: AppTextStyle.labelLarge.copyWith(color: AppColors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
