import 'package:go_router/go_router.dart';

import 'screens/notifications_screen.dart';
import 'screens/start_screen.dart';

final router = GoRouter(
  initialLocation: '/notifications',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const StartScreen()),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
  ],
);