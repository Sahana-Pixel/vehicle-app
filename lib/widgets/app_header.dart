import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/theme/app_theme.dart';

/// Top cockpit header with greeting, branding, Bluetooth status, and settings trigger.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.connectionStatus,
    this.onToggleConnection,
    this.onOpenSettings,
  });

  final ConnectionStatus connectionStatus;
  final VoidCallback? onToggleConnection;
  final VoidCallback? onOpenSettings;

  String _greetingForHour(int hour) {
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final palette = theme.extension<AutomotivePalette>();
    final isConnected = connectionStatus.isConnected;
    final statusColor = isConnected
        ? (palette?.positiveStatus ?? const Color(0xFF22C55E))
        : colorScheme.error;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greetingForHour(DateTime.now().hour).toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Vehicle Companion',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onToggleConnection,
            borderRadius: BorderRadius.circular(999),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: statusColor.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: statusColor.withValues(alpha: 0.6),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    isConnected
                        ? Icons.bluetooth_connected_rounded
                        : Icons.bluetooth_disabled_rounded,
                    size: 14,
                    color: statusColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    connectionStatus.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: palette?.glassSurface ?? colorScheme.surface,
          shape: CircleBorder(
            side: BorderSide(
              color: palette?.subtleBorder ?? colorScheme.outlineVariant,
            ),
          ),
          child: InkWell(
            onTap: onOpenSettings,
            customBorder: const CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(
                Icons.person_outline_rounded,
                size: 20,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
