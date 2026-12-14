import 'dart:io';

import 'package:flowin/core/design_system/flowin_theme.dart';
import 'package:flowin/data/dummy_cart.dart';
import 'package:flowin/data/dummy_notifications.dart';
import 'package:flowin/data/dummy_orders.dart';
import 'package:flowin/data/dummy_products.dart';
import 'package:flowin/screens/home/home_screen.dart';
import 'package:flowin/screens/profile/profile_screen.dart';
import 'package:flowin/screens/subscription/subscription_checkout_screen.dart';
import 'package:flowin/screens/support/help_support_screen.dart';
import 'package:flowin/state/flowin_app_state.dart';
import 'package:flowin/widgets/filter_bottom_sheet.dart';
import 'package:flowin/widgets/flowin_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget wrapApp(FlowinAppState state, Widget home) {
    return FlowinScope(
      state: state,
      child: MaterialApp(
        theme: FlowinTheme.light,
        home: home,
        routes: {'/help-support': (_) => const HelpSupportScreen()},
      ),
    );
  }

  group('Expanded Mock Data & Asset Integrity (~50+ SKUs)', () {
    test('dummyProducts has 50+ items and every asset file exists on disk', () {
      expect(dummyProducts.length, greaterThanOrEqualTo(50));
      for (final product in dummyProducts) {
        expect(product.price, greaterThan(0));
        expect(product.liters, greaterThan(0));
        expect(
          File(product.image).existsSync(),
          isTrue,
          reason: 'Missing product asset: ${product.image}',
        );
      }

      for (final order in dummyOrders) {
        expect(
          File(order.image).existsSync(),
          isTrue,
          reason: 'Missing order asset: ${order.image}',
        );
      }

      for (final item in dummyCartItems) {
        expect(
          File(item.image).existsSync(),
          isTrue,
          reason: 'Missing cart asset: ${item.image}',
        );
      }

      for (final scenePath in const [
        'assets/images/scenes/onboarding_1_purity.png',
        'assets/images/scenes/onboarding_2_delivery.png',
        'assets/images/scenes/onboarding_3_autorefill.png',
        'assets/images/scenes/login_hydration_hero.png',
        'assets/images/scenes/jakarta_tracking_map.png',
        'assets/icons/flowin_icon_master.png',
        'assets/icons/flowin_icon_foreground.png',
        'assets/icons/flowin_brand_mark.png',
      ]) {
        expect(
          File(scenePath).existsSync(),
          isTrue,
          reason: 'Missing scene/icon asset: $scenePath',
        );
      }

      expect(dummyOrders.length, greaterThanOrEqualTo(10));
      expect(dummyNotifications.length, greaterThanOrEqualTo(8));
    });

    test('FlowinAppState default catalog shows all 50+ products incl. bundles',
        () {
      final state = FlowinAppState();
      expect(state.catalog.length, dummyProducts.length);
      expect(state.filteredProducts.length, dummyProducts.length);
      expect(state.hasActiveFilters, isFalse);
      expect(state.catalogMaxPrice, greaterThanOrEqualTo(200000));

      // Filter low-price refills (<= 25,000)
      state.applyFilters(maxPrice: 25000);
      expect(state.filteredProducts, isNotEmpty);
      expect(
        state.filteredProducts.every((p) => p.price <= 25000),
        isTrue,
      );

      state.resetFilters();
      expect(state.filteredProducts.length, dummyProducts.length);
    });

    testWidgets('FilterBottomSheet supports expanded brands and dynamic price',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final state = FlowinAppState();
      await tester.pumpWidget(
        wrapApp(
          state,
          const Scaffold(body: FilterBottomSheet()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Cleo'), findsOneWidget);
      expect(find.text('Flowin'), findsOneWidget);
      await tester.tap(find.text('Cleo'));
      await tester.pump();
      await tester.ensureVisible(find.text('Apply Filters'));
      await tester.tap(find.text('Apply Filters'));
      await tester.pump();

      expect(state.selectedBrands, contains('Cleo'));
      expect(
        state.filteredProducts.every((p) => p.name.contains('Cleo')),
        isTrue,
      );
    });

    testWidgets(
        'HomeScreen renders products progressively in batches of 10',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final state = FlowinAppState();
      await tester.pumpWidget(wrapApp(state, const Scaffold(body: HomeScreen())));
      await tester.pump(const Duration(milliseconds: 500));

      // Grid builds lazily; initial SliverGrid childCount is 10 (not all 55)
      final sliverGrid = tester.widget<SliverGrid>(find.byType(SliverGrid));
      final delegate = sliverGrid.delegate as SliverChildBuilderDelegate;
      expect(delegate.childCount, 10);

      // Drag down CustomScrollView to trigger progressive batch loading
      final scrollView = find.byType(CustomScrollView);
      for (var i = 0; i < 6; i++) {
        await tester.drag(scrollView, const Offset(0, -450));
        await tester.pump(const Duration(milliseconds: 400));
      }

      final updatedGrid = tester.widget<SliverGrid>(find.byType(SliverGrid));
      final updatedDelegate = updatedGrid.delegate as SliverChildBuilderDelegate;
      expect(updatedDelegate.childCount, greaterThan(10));
      expect(updatedDelegate.childCount, lessThan(dummyProducts.length));

      // Back-to-top button appears after scrolling down and returns to top on tap
      final backToTopFinder = find.byTooltip('Back to top');
      expect(backToTopFinder, findsOneWidget);
      await tester.tap(backToTopFinder);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));

      final customScroll =
          tester.widget<CustomScrollView>(find.byType(CustomScrollView));
      expect(customScroll.controller!.offset, 0.0);
    });
  });

  group('Help & Support Screen (PR #13 Redesigned Integration)', () {
    testWidgets(
        'HelpSupportScreen uses Ocean Mist FlowinHeader, FAQ search & Live Chat',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final state = FlowinAppState();
      await tester.pumpWidget(wrapApp(state, const HelpSupportScreen()));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(FlowinHeader), findsOneWidget);
      expect(find.text('Help & Support'), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      // Filter FAQ by search keyword
      await tester.enterText(find.byType(TextField), 'refill');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.textContaining('Refill'), findsWidgets);

      // Expand first FAQ item
      final faqFinder =
          find.text('How does empty gallon swap (Refill) work?');
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -250));
      await tester.pumpAndSettle();
      await tester.tap(faqFinder);
      await tester.pumpAndSettle();
      expect(find.textContaining('hand over your clean'), findsOneWidget);

      // Open Live Chat Concierge sheet and send quick topic
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 250));
      await tester.pumpAndSettle();
      final chatFinder = find.text('Live Chat Concierge');
      await tester.tap(chatFinder);
      await tester.pumpAndSettle();
      expect(find.text('Flowin Live Concierge'), findsOneWidget);
      await tester.tap(find.text('Check courier ETA'));
      await tester.pumpAndSettle();
      expect(find.textContaining('South Jakarta dispatch team'), findsOneWidget);

      // Tap more templates and verify chat list auto-scrolls to the bottom
      await tester.tap(find.text('Gallon swap policy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change delivery slot'));
      await tester.pumpAndSettle();

      final chatScroll = tester.widget<SingleChildScrollView>(
        find.byKey(const ValueKey('live_chat_scroll')),
      );
      final ctrl = chatScroll.controller!;
      expect(ctrl.offset, greaterThan(0));
      expect(ctrl.offset, closeTo(ctrl.position.maxScrollExtent, 1.0));
    });

    testWidgets(
        'ProfileScreen and SubscriptionCheckoutScreen navigate to Help & Support',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final state = FlowinAppState();
      await tester.pumpWidget(
        wrapApp(state, const Scaffold(body: ProfileScreen())),
      );
      await tester.pump(const Duration(milliseconds: 600));

      await tester.ensureVisible(find.text('Help & Support'));
      await tester.tap(find.text('Help & Support'));
      await tester.pumpAndSettle();
      expect(find.byType(HelpSupportScreen), findsOneWidget);

      // Also verify SubscriptionCheckoutScreen '?' icon opens HelpSupportScreen
      await tester.pumpWidget(
        FlowinScope(
          state: state,
          child: MaterialApp(
            key: UniqueKey(),
            theme: FlowinTheme.light,
            home: SubscriptionCheckoutScreen(
              plan: state.subscriptionPlans.first,
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.byIcon(Icons.help_outline_rounded));
      await tester.pumpAndSettle();
      expect(find.byType(HelpSupportScreen), findsOneWidget);
    });
  });
}
