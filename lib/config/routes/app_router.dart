// lib/config/routes/app_router.dart
import 'package:blu_app/config/routes/app_route_names.dart';
import 'package:blu_app/screens/main/home/home_screen.dart';
import 'package:blu_app/screens/main/services/services_screen.dart';
import 'package:blu_app/screens/main/main_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        GoRoute(
          name: AppRouteNames.home,
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          name: AppRouteNames.services,
          path: '/services',
          builder: (context, state) => const ServicesScreen(),
        ),
      ],
    ),
  ],
);
