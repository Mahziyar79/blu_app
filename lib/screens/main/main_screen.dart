// lib/screens/main/main_screen.dart
import 'package:blu_app/config/routes/app_route_names.dart';
import 'package:blu_app/widgets/theme_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key, required this.child});
  final Widget child;

  static List<TabSpec> tabs = [
    TabSpec(
      label: 'خانه',
      icon: Icons.home,
      routeName: AppRouteNames.home,
      matches: (loc) => loc.startsWith('/home'),
    ),
    TabSpec(
      label: 'سرویس‌ها',
      icon: Icons.home_repair_service,
      routeName: AppRouteNames.services,
      matches: (loc) => loc.startsWith('/services'),
    ),
  ];

  int _indexFromLocation(String location) {
    final idx = tabs.indexWhere((t) => t.matches(location));
    return idx;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _indexFromLocation(location);

    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text('Blu Bank'),
        actions: const [ThemeToggleSwitch(), SizedBox(width: 16)],
      ),
      body: child,
      bottomNavigationBar: currentIndex == -1
          ? null
          : BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (i) => context.goNamed(tabs[i].routeName),
              items: tabs
                  .map(
                    (t) => BottomNavigationBarItem(
                      icon: Icon(t.icon),
                      label: t.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class TabSpec {
  final String label;
  final IconData icon;
  final String routeName;
  final bool Function(String loc) matches;
  const TabSpec({
    required this.label,
    required this.icon,
    required this.routeName,
    required this.matches,
  });
}
