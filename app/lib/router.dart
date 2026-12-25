// Purpose: List of the app screens and their addresses.
import 'package:go_router/go_router.dart';

import 'screens/my_alerts_screen.dart';
import 'screens/start_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const StartScreen()),
    GoRoute(
      path: '/alerts',
      builder: (context, state) => const MyAlertsScreen(),
    ),
  ],
);
