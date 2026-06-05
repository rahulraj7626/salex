import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salex/core/domain/entities/listing.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/create/presentation/pages/create.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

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
                    'No Listings Yet',
                    style: AppTextStyle.titleLarge.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppSpacing.spacing8.height,
                  Text(
                    'Your active classified ads will appear here.\nTap the Create tab to publish your first ad.',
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
                    label: const Text('Create Listing'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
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
            padding: const EdgeInsets.all(AppSpacing.spacing16),
            itemCount: state.listings.length,
            separatorBuilder: (context, index) => AppSpacing.spacing16.height,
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
        return const Color(0xFFA855F7); // Purple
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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showDetailsDialog(context),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.spacing16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left icon container
            Container(
              padding: const EdgeInsets.all(AppSpacing.spacing12),
              decoration: BoxDecoration(
                color: _getIconColor().withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_getIcon(), color: _getIconColor(), size: 28),
            ),
            AppSpacing.spacing16.width,

            // Text contents
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          listing.title,
                          style: AppTextStyle.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (listing.price != null)
                        Text(
                          '₹${listing.price!.toStringAsFixed(0)}',
                          style: AppTextStyle.titleMedium.copyWith(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  AppSpacing.spacing4.height,
                  Text(
                    listing.description,
                    style: AppTextStyle.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.spacing12.height,

                  // Attribute chips
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _buildChip(_getCategoryText(), Colors.grey),
                      if (listing.kms != null)
                        _buildChip('${listing.kms} km', Colors.indigo),
                      if (listing.year != null)
                        _buildChip(listing.year.toString(), Colors.blue),
                      if (listing.storage != null &&
                          listing.storage!.isNotEmpty)
                        _buildChip(listing.storage!, Colors.teal),
                      if (listing.condition != null &&
                          listing.condition!.isNotEmpty)
                        _buildChip(listing.condition!, Colors.amber),
                      if (listing.brand != null && listing.brand!.isNotEmpty)
                        _buildChip(
                          listing.brand!
                              .replaceAll(RegExp(r'.*_'), '')
                              .toUpperCase(),
                          Colors.purple,
                        ),
                      if (listing.model != null && listing.model!.isNotEmpty)
                        _buildChip(
                          listing.model!.replaceAll('_', ' ').toUpperCase(),
                          Colors.cyan,
                        ),
                      if (listing.transmission != null &&
                          listing.transmission!.isNotEmpty)
                        _buildChip(
                          listing.transmission!.toUpperCase(),
                          Colors.orange,
                        ),
                      if (listing.fuel != null && listing.fuel!.isNotEmpty)
                        _buildChip(listing.fuel!.toUpperCase(), Colors.red),
                      if (listing.size != null && listing.size!.isNotEmpty)
                        _buildChip(
                          'Size: ${listing.size!.toUpperCase()}',
                          Colors.pink,
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Delete button
            IconButton(
              onPressed: () => _confirmDelete(context),
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: AppColors.error,
                size: 20,
              ),
              splashRadius: 20,
              tooltip: 'Delete Listing',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: AppTextStyle.bodySmall.copyWith(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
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
          title: Text('Delete Listing', style: AppTextStyle.titleLarge),
          content: Text(
            'Are you sure you want to delete "${listing.title}"? This action cannot be undone.',
            style: AppTextStyle.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<HomeBloc>().add(DeleteListingEvent(listing.id));
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Listing deleted successfully'),
                    backgroundColor: AppColors.error,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(AppSpacing.spacing24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        listing.title,
                        style: AppTextStyle.displayMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                AppSpacing.spacing16.height,

                // Metadata cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getCategoryText(),
                      style: AppTextStyle.titleSmall.copyWith(
                        color: _getIconColor(),
                      ),
                    ),
                    if (listing.price != null)
                      Text(
                        '₹${listing.price!.toStringAsFixed(0)}',
                        style: AppTextStyle.titleLarge.copyWith(
                          color: AppColors.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
                const Divider(color: AppColors.border, height: 32),

                // Description
                Text('Description', style: AppTextStyle.titleSmall),
                AppSpacing.spacing8.height,
                Text(listing.description, style: AppTextStyle.bodyMedium),
                const Divider(color: AppColors.border, height: 32),

                // Specifications
                Text('Specifications', style: AppTextStyle.titleSmall),
                AppSpacing.spacing8.height,
                _buildSpecRow(
                  'Sub Category',
                  listing.subCategory.toUpperCase(),
                ),
                if (listing.brand != null && listing.brand!.isNotEmpty)
                  _buildSpecRow(
                    'Brand',
                    listing.brand!.replaceAll(RegExp(r'.*_'), '').toUpperCase(),
                  ),
                if (listing.model != null && listing.model!.isNotEmpty)
                  _buildSpecRow(
                    'Model',
                    listing.model!.replaceAll('_', ' ').toUpperCase(),
                  ),
                if (listing.transmission != null &&
                    listing.transmission!.isNotEmpty)
                  _buildSpecRow(
                    'Transmission',
                    listing.transmission!.toUpperCase(),
                  ),
                if (listing.fuel != null && listing.fuel!.isNotEmpty)
                  _buildSpecRow('Fuel Type', listing.fuel!.toUpperCase()),
                if (listing.purpose != null && listing.purpose!.isNotEmpty)
                  _buildSpecRow('Purpose', listing.purpose!.toUpperCase()),
                if (listing.bhk != null && listing.bhk!.isNotEmpty)
                  _buildSpecRow('BHK', '${listing.bhk} BHK'),
                if (listing.cent != null)
                  _buildSpecRow('Area (Cents)', '${listing.cent} Cents'),
                if (listing.sqft != null)
                  _buildSpecRow('Area (Sq Ft)', '${listing.sqft} Sq Ft'),
                if (listing.meals != null && listing.meals!.isNotEmpty)
                  _buildSpecRow('Meals Included', listing.meals!.toUpperCase()),
                if (listing.size != null && listing.size!.isNotEmpty)
                  _buildSpecRow('Size', listing.size!.toUpperCase()),
                if (listing.kms != null)
                  _buildSpecRow('KMs Driven', '${listing.kms} km'),
                if (listing.year != null)
                  _buildSpecRow('Year', listing.year.toString()),
                if (listing.storage != null && listing.storage!.isNotEmpty)
                  _buildSpecRow('Storage / RAM', listing.storage!),
                if (listing.condition != null && listing.condition!.isNotEmpty)
                  _buildSpecRow('Condition', listing.condition!),
                if (listing.product != null && listing.product!.isNotEmpty)
                  _buildSpecRow(
                    'Product (Legacy)',
                    listing.product!.toUpperCase().replaceAll('_', ' '),
                  ),

                AppSpacing.spacing16.height,
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(dialogContext).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
