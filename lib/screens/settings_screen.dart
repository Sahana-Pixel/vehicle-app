import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/screens/device_connection_screen.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';
import 'package:vehicle_companion/widgets/automotive_scaffold_background.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';
import 'package:vehicle_companion/widgets/theme_selector_card.dart';

/// Settings tab featuring cockpit theme customization and device connection.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeController,
    required this.vehicleDataService,
  });

  final ThemeController themeController;
  final VehicleDataService vehicleDataService;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AutomotiveScaffoldBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'PREFERENCES',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.primary,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Settings',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ListenableBuilder(
                    listenable: themeController,
                    builder: (context, _) {
                      return ThemeSelectorCard(
                        selectedTheme: themeController.selectedTheme,
                        onThemeSelected: themeController.selectTheme,
                      );
                    },
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'HARDWARE & CONNECTIVITY',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  StreamBuilder<VehicleSnapshot>(
                    stream: vehicleDataService.vehicleStream,
                    initialData: vehicleDataService.currentSnapshot,
                    builder: (context, snapshot) {
                      final data =
                          snapshot.data ?? vehicleDataService.currentSnapshot;
                      return LuxuryGlassCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        borderRadius: 18,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DeviceConnectionScreen(
                                vehicleDataService: vehicleDataService,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.bluetooth_searching_rounded,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Device Connection',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Bluetooth: ${data.connectionStatus.label} • BLE Ready',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
