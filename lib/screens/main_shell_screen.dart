import 'package:flutter/material.dart';

import 'package:vehicle_companion/screens/home_screen.dart';
import 'package:vehicle_companion/screens/navigation_placeholder_screen.dart';
import 'package:vehicle_companion/screens/settings_screen.dart';
import 'package:vehicle_companion/screens/vehicle_details_screen.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';

/// Top-level navigation shell with luxury automotive bottom navigation bar.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    required this.vehicleDataService,
    required this.themeController,
  });

  final VehicleDataService vehicleDataService;
  final ThemeController themeController;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final palette = theme.extension<AutomotivePalette>();

    final screens = [
      HomeScreen(
        vehicleDataService: widget.vehicleDataService,
        themeController: widget.themeController,
        onSelectTab: _selectTab,
      ),
      VehicleDetailsScreen(
        vehicleDataService: widget.vehicleDataService,
      ),
      NavigationPlaceholderScreen(
        onBackToHome: () => _selectTab(0),
      ),
      SettingsScreen(
        themeController: widget.themeController,
        vehicleDataService: widget.vehicleDataService,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: palette?.glassSurface ?? colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: palette?.subtleBorder ?? colorScheme.outlineVariant,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
              height: 68,
              indicatorColor: colorScheme.primary.withValues(alpha: 0.16),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return theme.textTheme.labelSmall?.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                );
              }),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return IconThemeData(
                  size: 22,
                  color: selected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _selectTab,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.space_dashboard_outlined),
                  selectedIcon: Icon(Icons.space_dashboard_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.directions_car_outlined),
                  selectedIcon: Icon(Icons.directions_car_filled_rounded),
                  label: 'Vehicle',
                ),
                NavigationDestination(
                  icon: Icon(Icons.navigation_outlined),
                  selectedIcon: Icon(Icons.navigation_rounded),
                  label: 'Navigation',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings_rounded),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
