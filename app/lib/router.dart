// Purpose: List of the app screens and their addresses.
import 'package:go_router/go_router.dart';

import 'screens/rate_farmer_screen.dart';
import 'screens/record_delivery_screen.dart';
import 'screens/record_sale_screen.dart';
import 'screens/start_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const StartScreen()),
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
  ],
);
