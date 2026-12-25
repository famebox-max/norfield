// Purpose: List of the app screens and their addresses.
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'screens/farm_form_screen.dart';
import 'screens/forecast_screen.dart';
import 'screens/my_farms_screen.dart';
import 'screens/start_screen.dart';
import 'theme/norfield_theme.dart';

// Gives a screen the Norfield styling without changing the app theme.
Widget _styled(Widget screen) => Theme(data: buildTheme(), child: screen);

final router = GoRouter(
  // To open the app on the dashboard while testing, remove the // below.
  initialLocation: '/dashboard',
  routes: [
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
  ],
);
