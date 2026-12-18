import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/theme/app_theme.dart';
import 'package:vehicle_companion/widgets/automotive_scaffold_background.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';

/// BLE-ready Device Connection screen with simulated Raspberry Pi link controls.
class DeviceConnectionScreen extends StatelessWidget {
  const DeviceConnectionScreen({
    super.key,
    required this.vehicleDataService,
  });

  final VehicleDataService vehicleDataService;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final palette = theme.extension<AutomotivePalette>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Device Connection'),
      ),
      body: AutomotiveScaffoldBackground(
        child: SafeArea(
          child: StreamBuilder<VehicleSnapshot>(
            stream: vehicleDataService.vehicleStream,
            initialData: vehicleDataService.currentSnapshot,
            builder: (context, snapshot) {
              final data = snapshot.data ?? vehicleDataService.currentSnapshot;
              final isConnected = data.connectionStatus.isConnected;
              final statusColor = isConnected
                  ? (palette?.positiveStatus ?? const Color(0xFF22C55E))
                  : colorScheme.error;

              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        LuxuryGlassCard(
                          enableGlow: isConnected,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.14),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: statusColor.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Icon(
                                  isConnected
                                      ? Icons.bluetooth_connected_rounded
                                      : Icons.bluetooth_disabled_rounded,
                                  size: 32,
                                  color: statusColor,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Raspberry Pi BLE Link',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Status: ${data.connectionStatus.label} (Simulated)',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: statusColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Hardware BLE scanning and GATT telemetry streaming will connect through VehicleDataService in a future phase.',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.45,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 22),
                              FilledButton.icon(
                                onPressed: () {
                                  if (isConnected) {
                                    vehicleDataService.disconnect();
                                  } else {
                                    vehicleDataService.connect();
                                  }
                                },
                                icon: Icon(
                                  isConnected
                                      ? Icons.link_off_rounded
                                      : Icons.bluetooth_searching_rounded,
                                ),
                                label: Text(
                                  isConnected
                                      ? 'Disconnect Simulated Link'
                                      : 'Simulate Vehicle Connection',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
