import 'package:flutter/material.dart';
import 'package:salex/core/domain/entities/listing.dart';
import 'package:salex/core/utils/app_colors.dart';
import 'package:salex/core/utils/app_spacing.dart';
import 'package:salex/core/utils/app_strings.dart';
import 'package:salex/core/utils/app_text_style.dart';
import 'package:salex/core/utils/category_images.dart';
import 'package:salex/core/utils/size_extension.dart';
import 'package:salex/features/home/presentation/bloc/home_bloc.dart';

class DetailsScreen extends StatefulWidget {
  final Listing listing;
  final HomeBloc homeBloc;

  const DetailsScreen({
    super.key,
    required this.listing,
    required this.homeBloc,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late final PageController _pageController;
  int _currentPage = 0;
  late final List<String> _images;
  double _dragStartX = 0.0;
  double _dragOffset = 0.0;
  late final ScrollController _scrollController;
  bool _isCollapsed = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    _images = CategoryImages.getImagesList(
      category: widget.listing.category,
      subCategory: widget.listing.subCategory,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.hasClients) {
      final collapsedOffset = 200.0;
      if (_scrollController.offset > collapsedOffset && !_isCollapsed) {
        setState(() {
          _isCollapsed = true;
        });
      } else if (_scrollController.offset <= collapsedOffset && _isCollapsed) {
        setState(() {
          _isCollapsed = false;
        });
      }
    }
  }

  IconData _getIcon() {
    switch (widget.listing.category) {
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
    switch (widget.listing.category) {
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
    final cat = widget.listing.category.replaceAll('_', ' ');
    return cat[0].toUpperCase() + cat.substring(1);
  }

  void _openFullScreenView(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            FullScreenImageViewer(images: _images, initialIndex: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = _getIconColor();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Slivers Collapsing Image Header with Carousel
          SliverAppBar(
            expandedHeight: 280.0,
            pinned: true,
            stretch: true,
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: _isCollapsed ? AppColors.textPrimary : AppColors.white,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: AnimatedOpacity(
              opacity: _isCollapsed ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.listing.title,
                    style: AppTextStyle.bodyMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (widget.listing.price != null)
                    Text(
                      '₹${widget.listing.price!.toStringAsFixed(0)}',
                      style: AppTextStyle.bodyMedium.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onHorizontalDragStart: (details) {
                      _dragStartX = details.globalPosition.dx;
                    },
                    onHorizontalDragUpdate: (details) {
                      _dragOffset = details.globalPosition.dx - _dragStartX;
                    },
                    onHorizontalDragEnd: (details) {
                      if (_images.length <= 1) return;
                      if (_dragOffset.abs() > 40.0) {
                        if (_dragOffset < 0) {
                          if (_currentPage < _images.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        } else {
                          if (_currentPage > 0) {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        }
                      }
                      _dragOffset = 0.0;
                    },
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemCount: _images.length,
                      itemBuilder: (context, index) {
                        final imageWidget = Image.network(
                          _images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: themeColor,
                                child: Center(
                                  child: Icon(
                                    _getIcon(),
                                    color: AppColors.white,
                                    size: 80.0,
                                  ),
                                ),
                              ),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: themeColor.withValues(alpha: 0.1),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                              ),
                            );
                          },
                        );

                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTapUp: (details) {
                            final screenWidth = MediaQuery.of(
                              context,
                            ).size.width;
                            final tapX = details.localPosition.dx;

                            if (tapX < screenWidth * 0.3) {
                              // Left 30% -> Previous Page
                              if (_currentPage > 0) {
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOutCubic,
                                );
                              }
                            } else if (tapX > screenWidth * 0.7) {
                              // Right 30% -> Next Page
                              if (_currentPage < _images.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOutCubic,
                                );
                              }
                            } else {
                              // Middle 40% -> Open Full Screen Viewer
                              _openFullScreenView(index);
                            }
                          },
                          child: index == 0
                              ? Hero(
                                  tag: 'listing_image_${widget.listing.id}',
                                  child: Material(
                                    type: MaterialType.transparency,
                                    child: imageWidget,
                                  ),
                                )
                              : imageWidget,
                        );
                      },
                    ),
                  ),
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.black.withValues(alpha: 0.45),
                            AppColors.black.withValues(alpha: 0.0),
                            AppColors.black.withValues(alpha: 0.55),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Dynamic indicator dots at the bottom
                  if (_images.length > 1)
                    Positioned(
                      bottom: AppSpacing.spacing16,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _images.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentPage == index ? 12 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _currentPage == index
                                    ? AppColors.white
                                    : AppColors.white.withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Details Body List
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.spacing16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Title and Price Tag Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getCategoryText().toUpperCase(),
                            style: AppTextStyle.bodySmall.copyWith(
                              color: themeColor,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.listing.title,
                            style: AppTextStyle.displayMedium,
                          ),
                        ],
                      ),
                    ),
                    if (widget.listing.price != null) ...[
                      const SizedBox(width: AppSpacing.spacing16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.spacing12,
                          vertical: AppSpacing.spacing4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.12),
                          borderRadius: AppSpacing.borderRadius8,
                          border: Border.all(
                            color: AppColors.accent.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Text(
                          '₹${widget.listing.price!.toStringAsFixed(0)}',
                          style: AppTextStyle.titleLarge.copyWith(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const Divider(color: AppColors.border, height: 32),

                // Description
                Text(
                  AppStrings.description,
                  style: AppTextStyle.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppSpacing.spacing8.height,
                Text(
                  widget.listing.description,
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const Divider(color: AppColors.border, height: 32),

                // Specifications
                Text(
                  AppStrings.specifications,
                  style: AppTextStyle.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppSpacing.spacing12.height,

                // Specs list in a premium Container Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.spacing12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceAccent,
                    borderRadius: AppSpacing.borderRadius12,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      _buildSpecRow(
                        AppStrings.subCategory,
                        widget.listing.subCategory.toUpperCase(),
                      ),
                      if (widget.listing.brand != null &&
                          widget.listing.brand!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.brand,
                          widget.listing.brand!
                              .replaceAll(RegExp(r'.*_'), '')
                              .toUpperCase(),
                        ),
                      if (widget.listing.model != null &&
                          widget.listing.model!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.model,
                          widget.listing.model!
                              .replaceAll('_', ' ')
                              .toUpperCase(),
                        ),
                      if (widget.listing.transmission != null &&
                          widget.listing.transmission!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.transmission,
                          widget.listing.transmission!.toUpperCase(),
                        ),
                      if (widget.listing.fuel != null &&
                          widget.listing.fuel!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.fuelType,
                          widget.listing.fuel!.toUpperCase(),
                        ),
                      if (widget.listing.purpose != null &&
                          widget.listing.purpose!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.purpose,
                          widget.listing.purpose!.toUpperCase(),
                        ),
                      if (widget.listing.bhk != null &&
                          widget.listing.bhk!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.bhk,
                          AppStrings.bhkLabel(widget.listing.bhk!),
                        ),
                      if (widget.listing.cent != null)
                        _buildSpecRow(
                          AppStrings.areaCents,
                          AppStrings.centLabel(widget.listing.cent!.toString()),
                        ),
                      if (widget.listing.sqft != null)
                        _buildSpecRow(
                          AppStrings.areaSqFt,
                          AppStrings.sqftLabel(widget.listing.sqft!.toString()),
                        ),
                      if (widget.listing.meals != null &&
                          widget.listing.meals!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.mealsIncluded,
                          widget.listing.meals!.toUpperCase(),
                        ),
                      if (widget.listing.size != null &&
                          widget.listing.size!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.size,
                          widget.listing.size!.toUpperCase(),
                        ),
                      if (widget.listing.kms != null)
                        _buildSpecRow(
                          AppStrings.kmsDriven,
                          AppStrings.kmsLabel(widget.listing.kms!.toString()),
                        ),
                      if (widget.listing.year != null)
                        _buildSpecRow(
                          AppStrings.year,
                          widget.listing.year.toString(),
                        ),
                      if (widget.listing.storage != null &&
                          widget.listing.storage!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.storageRam,
                          widget.listing.storage!,
                        ),
                      if (widget.listing.condition != null &&
                          widget.listing.condition!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.condition,
                          widget.listing.condition!,
                        ),
                      if (widget.listing.product != null &&
                          widget.listing.product!.isNotEmpty)
                        _buildSpecRow(
                          AppStrings.productLegacy,
                          widget.listing.product!.toUpperCase().replaceAll(
                            '_',
                            ' ',
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.spacing24),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.spacing8),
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
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class FullScreenImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const FullScreenImageViewer({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late final PageController _pageController;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Full Screen PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              return InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Center(
                  child: Image.network(
                    widget.images[index],
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.white,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),

          // Safe Area Close Button
          Positioned(
            top: MediaQuery.of(context).padding.top + AppSpacing.spacing12,
            right: AppSpacing.spacing16,
            child: ClipOval(
              child: Material(
                color: AppColors.white.withValues(alpha: 0.2),
                child: IconButton(
                  icon: const Icon(Icons.close_rounded, color: AppColors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          ),

          // Dynamic bottom index counter badge
          Positioned(
            bottom:
                MediaQuery.of(context).padding.bottom + AppSpacing.spacing24,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spacing16,
                  vertical: AppSpacing.spacing8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.black.withValues(alpha: 0.6),
                  borderRadius: AppSpacing.borderRadius16,
                ),
                child: Text(
                  '${_currentPage + 1} / ${widget.images.length}',
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
