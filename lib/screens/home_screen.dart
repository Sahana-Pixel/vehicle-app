import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/screens/device_connection_screen.dart';
import 'package:vehicle_companion/screens/theme_customization_screen.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';
import 'package:vehicle_companion/widgets/app_header.dart';
import 'package:vehicle_companion/widgets/automotive_scaffold_background.dart';
import 'package:vehicle_companion/widgets/live_telemetry_section.dart';
import 'package:vehicle_companion/widgets/quick_actions_grid.dart';
import 'package:vehicle_companion/widgets/vehicle_info_card.dart';

/// Luxury automotive Home Dashboard screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.vehicleDataService,
    required this.themeController,
    required this.onSelectTab,
  });

  final VehicleDataService vehicleDataService;
  final ThemeController themeController;
  final ValueChanged<int> onSelectTab;

  void _toggleConnection(ConnectionStatus current) {
    if (current.isConnected) {
      vehicleDataService.disconnect();
    } else {
      vehicleDataService.connect();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AutomotiveScaffoldBackground(
      child: SafeArea(
        child: StreamBuilder<VehicleSnapshot>(
          stream: vehicleDataService.vehicleStream,
          initialData: vehicleDataService.currentSnapshot,
          builder: (context, snapshot) {
            final data = snapshot.data ?? vehicleDataService.currentSnapshot;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppHeader(
                        connectionStatus: data.connectionStatus,
                        onToggleConnection: () =>
                            _toggleConnection(data.connectionStatus),
                        onOpenSettings: () => onSelectTab(3),
                      ),
                      const SizedBox(height: 22),
                      VehicleInfoCard(
                        vehicleInfo: data.vehicleInfo,
                        connectionStatus: data.connectionStatus,
                        onTap: () => onSelectTab(1),
                      ),
                      const SizedBox(height: 24),
                      LiveTelemetrySection(telemetry: data.telemetry),
                      const SizedBox(height: 24),
                      QuickActionsGrid(
                        actions: [
                          QuickActionItem(
                            title: 'Vehicle Details',
                            subtitle: 'Specs & status',
                            icon: Icons.directions_car_outlined,
                            onTap: () => onSelectTab(1),
                          ),
                          QuickActionItem(
                            title: 'Start Navigation',
                            subtitle: 'Route cockpit',
                            icon: Icons.navigation_rounded,
                            onTap: () => onSelectTab(2),
                          ),
                          QuickActionItem(
                            title: 'Theme Customization',
                            subtitle: themeController.selectedTheme.label,
                            icon: Icons.palette_outlined,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ThemeCustomizationScreen(
                                    themeController: themeController,
                                  ),
                                ),
                              );
                            },
                          ),
                          QuickActionItem(
                            title: 'Device Connection',
                            subtitle: data.connectionStatus.label,
                            icon: Icons.bluetooth_searching_rounded,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => DeviceConnectionScreen(
                                    vehicleDataService: vehicleDataService,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
