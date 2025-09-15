import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:blu_app/providers/theme_provider.dart';

class ThemeToggleSwitch extends StatelessWidget {
  const ThemeToggleSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.light_mode,
              color: themeProvider.isDarkMode
                  ? Colors.grey[400]
                  : Colors.orange[600],
              size: 20,
            ),
            const SizedBox(width: 8),
            Switch(
              value: themeProvider.isDarkMode,
              onChanged: (value) => themeProvider.toggleTheme(),
              activeColor: Theme.of(context).primaryColor,
              activeTrackColor: Theme.of(context).primaryColor.withValues(alpha: 0.3),
              inactiveThumbColor: Colors.grey[300],
              inactiveTrackColor: Colors.grey[200],
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.dark_mode,
              color: themeProvider.isDarkMode
                  ? Colors.blue[400]
                  : Colors.grey[400],
              size: 20,
            ),
          ],
        );
      },
    );
  }
}
