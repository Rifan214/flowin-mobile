import 'package:flutter/material.dart';

import '../../core/animations/app_haptics.dart';
import '../../core/animations/flowin_page_routes.dart';
import '../../core/animations/staggered_reveal.dart';
import '../../core/design_system/flowin_colors.dart';
import '../../core/design_system/flowin_motion.dart';
import '../../core/design_system/flowin_spacing.dart';
import '../../core/design_system/flowin_typography.dart';
import '../../shared/widgets/flowin_button.dart';
import '../../state/flowin_app_state.dart';
import '../../widgets/filter_bottom_sheet.dart';
import '../../widgets/filter_chip.dart';
import '../../widgets/flowin_header.dart';
import '../../widgets/product_card.dart';
import '../../widgets/search_box.dart';
import '../../widgets/subscription_banner.dart';
import '../detail/product_detail_screen.dart';
import '../main_navigation_screen.dart';
import '../tracking/live_delivery_tracking_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _pageSize = 10;

  final ScrollController _scrollController = ScrollController();
  int _visibleLimit = _pageSize;
  int _totalProducts = 0;
  String _lastFilterSignature = '';
  DateTime _lastLoadAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;

    final shouldShowTop = position.pixels > 360;
    if (shouldShowTop != _showScrollToTop) {
      setState(() => _showScrollToTop = shouldShowTop);
    }

    if (_visibleLimit >= _totalProducts) return;
    final now = DateTime.now();
    if (now.difference(_lastLoadAt).inMilliseconds < 350) return;
    if (position.pixels >= position.maxScrollExtent - 120) {
      _loadMore();
    }
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    AppHaptics.light();
    if (FlowinMotion.isReduced(context)) {
      _scrollController.jumpTo(0);
    } else {
      _scrollController.animateTo(
        0,
        duration: FlowinDurations.slow,
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _loadMore() {
    if (_visibleLimit >= _totalProducts) return;
    _lastLoadAt = DateTime.now();
    setState(() {
      _visibleLimit = (_visibleLimit + _pageSize).clamp(0, _totalProducts);
    });
  }

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = FlowinScope.of(context);
    final firstName = appState.userName.split(' ').first;
    final products = appState.filteredProducts;
    _totalProducts = products.length;

    final filterSignature =
        '${appState.searchQuery}|${appState.selectedBrands.join(',')}|${appState.selectedLiters}|${appState.maxPrice}|${appState.sortOption.index}';
    if (_lastFilterSignature != filterSignature) {
      _lastFilterSignature = filterSignature;
      _visibleLimit = _pageSize;
    }

    final visibleCount =
        products.length < _visibleLimit ? products.length : _visibleLimit;
    final hasMore = visibleCount < products.length;
    final hasInProgress =
        appState.orders.any((o) => o.status == 'In Progress');

    final animDuration = FlowinMotion.resolve(context, FlowinDurations.fast);

    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          Column(
            children: [
              const FlowinHeader(showBrandLogo: true, showNotification: true),
              Expanded(
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                // Hero Greeting & Active Delivery Strip
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                  sliver: SliverToBoxAdapter(
                    child: StaggeredReveal(
                index: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Good Morning, $firstName',
                                style: FlowinTypography.headlineLarge.copyWith(
                                  fontSize: 23,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_rounded,
                                    size: 14,
                                    color: FlowinColors.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      appState.deliveryTitle,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FlowinTypography.caption.copyWith(
                                        color: FlowinColors.inkSecondary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (hasInProgress)
                          Material(
                            color: FlowinColors.cyanMist,
                            borderRadius: FlowinRadii.fullPill,
                            child: InkWell(
                              borderRadius: FlowinRadii.fullPill,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  FlowinPageRoute.modalSlide(
                                    const LiveDeliveryTrackingScreen(),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 7,
                                      height: 7,
                                      decoration: const BoxDecoration(
                                        color: FlowinColors.success,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Live Order',
                                      style: FlowinTypography.caption.copyWith(
                                        color: FlowinColors.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SearchBox(
                      query: appState.searchQuery,
                      hasActiveFilters: appState.hasActiveFilters,
                      onChanged: appState.setSearchQuery,
                      onFilterTap: () => _openFilterSheet(context),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Quick interactive filter strip
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
              child: Row(
                children: [
                  FilterChipWidget(
                    title: 'All',
                    icon: Icons.water_drop_outlined,
                    selected: !appState.hasActiveFilters,
                    onTap: appState.resetFilters,
                  ),
                  const SizedBox(width: 8),
                  for (final brand in const [
                    'Aqua',
                    'Vit',
                    'Pristine',
                    'Le Minerale',
                    'Cleo',
                    'Amidis',
                    'Club',
                    'Flowin',
                  ]) ...[
                    FilterChipWidget(
                      title: brand,
                      selected: appState.selectedBrands.contains(brand),
                      onTap: () => appState.toggleQuickFilterBrand(brand),
                    ),
                    const SizedBox(width: 8),
                  ],
                  FilterChipWidget(
                    title: 'Low Price',
                    icon: Icons.arrow_downward_rounded,
                    selected:
                        appState.sortOption == ProductSortOption.priceLowToHigh,
                    onTap: () {
                      final next = appState.sortOption ==
                              ProductSortOption.priceLowToHigh
                          ? ProductSortOption.recommended
                          : ProductSortOption.priceLowToHigh;
                      appState.applyFilters(sortOption: next);
                    },
                  ),
                ],
              ),
            ),
          ),

          // Subscription Spotlight Banner (placed above long catalog for easy discovery)
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 2),
            sliver: SliverToBoxAdapter(
              child: SubscriptionBanner(),
            ),
          ),

          // Catalog heading
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Fresh Gallon Catalog',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FlowinTypography.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    hasMore
                        ? '$visibleCount / ${products.length} items'
                        : '${products.length} items',
                    style: FlowinTypography.caption.copyWith(
                      color: FlowinColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Responsive Grid or Empty State
          if (products.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: FlowinColors.surface,
                    borderRadius: FlowinRadii.card,
                    border: Border.all(color: FlowinColors.border),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.search_off_rounded,
                        size: 40,
                        color: FlowinColors.inkMuted,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'No water gallons match your filters',
                        style: FlowinTypography.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Try clearing active brand or price filters.',
                        style: FlowinTypography.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      FlowinButton(
                        label: 'Reset Filters',
                        variant: FlowinButtonVariant.tinted,
                        expand: false,
                        height: 44,
                        onPressed: appState.resetFilters,
                      ),
                    ],
                  ),
                ),
              ),
            )
          else ...[
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                hasMore ? 14 : FlowinSpacing.navBarClearance,
              ),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.crossAxisExtent;
                  final crossAxisCount =
                      width >= 960 ? 4 : (width >= 600 ? 3 : 2);
                  return SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      mainAxisExtent: 288,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = products[index];
                        return RepaintBoundary(
                          child: StaggeredReveal(
                            index: index,
                            child: ProductCard(
                              product: product,
                              onGoToCart: () =>
                                  MainNavigationScreen.goToTab(context, 2),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  FlowinPageRoute.fadeScale(
                                    ProductDetailScreen(product: product),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                      childCount: visibleCount,
                    ),
                  );
                },
              ),
            ),
            if (hasMore)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  4,
                  20,
                  FlowinSpacing.navBarClearance,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Text(
                        'Showing $visibleCount of ${products.length} products',
                        style: FlowinTypography.caption,
                      ),
                      const SizedBox(height: 10),
                      FlowinButton(
                        label:
                            'Load More (${(products.length - visibleCount).clamp(1, _pageSize)})',
                        icon: Icons.expand_more_rounded,
                        variant: FlowinButtonVariant.tinted,
                        expand: false,
                        height: 42,
                        onPressed: _loadMore,
                      ),
                    ],
                  ),
                ),
              ),
          ],
            ],
          ),
        ),
      ],
    ),
          Positioned(
            right: 20,
            bottom: FlowinSpacing.navBarClearance + 14,
            child: IgnorePointer(
              ignoring: !_showScrollToTop,
              child: AnimatedOpacity(
                opacity: _showScrollToTop ? 1.0 : 0.0,
                duration: animDuration,
                child: AnimatedScale(
                  scale: _showScrollToTop ? 1.0 : 0.8,
                  duration: animDuration,
                  curve: FlowinCurves.spring,
                  child: Tooltip(
                    message: 'Back to top',
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      elevation: 0,
                      child: InkWell(
                        onTap: _scrollToTop,
                        customBorder: const CircleBorder(),
                        child: Ink(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            gradient: FlowinColors.oceanGradient,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.7),
                              width: 1.5,
                            ),
                            boxShadow: FlowinShadows.primaryGlow,
                          ),
                          child: const Icon(
                            Icons.arrow_upward_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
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
