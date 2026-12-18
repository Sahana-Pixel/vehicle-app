import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/services/vehicle_data_service.dart';
import 'package:vehicle_companion/widgets/automotive_scaffold_background.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';
import 'package:vehicle_companion/widgets/vehicle_info_card.dart';

/// Vehicle tab / Vehicle Details screen showing vehicle profile and sensor summary.
class VehicleDetailsScreen extends StatelessWidget {
  const VehicleDetailsScreen({
    super.key,
    required this.vehicleDataService,
  });

  final VehicleDataService vehicleDataService;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                      Text(
                        'VEHICLE',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Vehicle Details',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 18),
                      VehicleInfoCard(
                        vehicleInfo: data.vehicleInfo,
                        connectionStatus: data.connectionStatus,
                      ),
                      const SizedBox(height: 18),
                      LuxuryGlassCard(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SPECIFICATIONS & TELEMETRY',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                letterSpacing: 1.3,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _DetailRow(
                              label: 'Model',
                              value: data.vehicleInfo.model,
                            ),
                            const Divider(height: 22),
                            _DetailRow(
                              label: 'Powertrain',
                              value: data.vehicleInfo.fuelType,
                            ),
                            const Divider(height: 22),
                            _DetailRow(
                              label: 'Operating State',
                              value: data.vehicleInfo.status.label,
                            ),
                            const Divider(height: 22),
                            _DetailRow(
                              label: 'Fuel Level',
                              value:
                                  '${data.telemetry.fuelLevelPercent.toStringAsFixed(0)}%',
                            ),
                            const Divider(height: 22),
                            _DetailRow(
                              label: 'Battery Voltage',
                              value:
                                  '${data.telemetry.batteryVoltage.toStringAsFixed(1)} V',
                            ),
                            const Divider(height: 22),
                            _DetailRow(
                              label: 'Engine Temperature',
                              value:
                                  '${data.telemetry.engineTempCelsius.toStringAsFixed(0)} °C',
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
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
