// Purpose: List of the app screens and their addresses.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'data/fake_listing_data.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/farm_form_screen.dart';
import 'screens/forecast_screen.dart';
import 'screens/listing_detail_screen.dart';
import 'screens/listing_form_screen.dart';
import 'screens/my_listings_screen.dart';
import 'screens/marketplace_screen.dart';
import 'screens/my_alerts_screen.dart';
import 'screens/my_farms_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/rate_farmer_screen.dart';
import 'screens/record_delivery_screen.dart';
import 'screens/record_sale_screen.dart';
import 'screens/start_screen.dart';
import 'theme/app_theme.dart';

// Gives a screen the Norfield styling without changing the app theme.
Widget _styled(Widget screen) => Theme(data: buildTheme(), child: screen);

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
    GoRoute(path: '/', builder: (context, state) => const StartScreen()),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => _styled(const DashboardScreen()),
    ),
    GoRoute(
      path: '/farms',
      builder: (context, state) => _styled(const MyFarmsScreen()),
    ),
    GoRoute(
      path: '/farm-form',
      builder: (context, state) =>
          _styled(FarmFormScreen(farmId: state.extra as String?)),
    ),
    GoRoute(
      path: '/forecast',
      builder: (context, state) => _styled(const ForecastScreen()),
    ),
    GoRoute(
      path: '/record-sale',
      builder: (context, state) => const RecordSaleScreen(),
    ),
    GoRoute(
      path: '/record-delivery',
      builder: (context, state) => const RecordDeliveryScreen(),
    ),
    GoRoute(
      path: '/rate-farmer',
      builder: (context, state) => const RateFarmerScreen(),
    ),
    GoRoute(
      path: '/listing',
      builder: (context, state) => ListingDetailScreen(
        listing: state.extra as Listing? ?? fakeListing,
      ),
    ),
    GoRoute(
      path: '/listing-form',
      builder: (context, state) {
        final isEdit = state.uri.queryParameters['mode'] == 'edit';
        return _styled(
          ListingFormScreen(
            initialEditMode: isEdit,
            onSavedReturnToListings: (draft, {required publish}) {
              context.go('/my-listings', extra: draft);
            },
          ),
        );
      },
    ),
    GoRoute(
      path: '/my-listings',
      builder: (context, state) => _styled(const MyListingsScreen()),
    ),
    GoRoute(
      path: '/marketplace',
      builder: (context, state) => const MarketplaceScreen(),
    ),
    GoRoute(
      path: '/alerts',
      builder: (context, state) => _styled(const MyAlertsScreen()),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
  ],
);


