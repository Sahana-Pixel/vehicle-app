import 'package:flutter/material.dart';

import 'package:vehicle_companion/widgets/automotive_scaffold_background.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';

/// Navigation tab / placeholder screen for future route guidance.
class NavigationPlaceholderScreen extends StatelessWidget {
  const NavigationPlaceholderScreen({
    super.key,
    this.onBackToHome,
  });

  final VoidCallback? onBackToHome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AutomotiveScaffoldBackground(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'ROUTE GUIDANCE',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.primary,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Navigation',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  LuxuryGlassCard(
                    enableGlow: true,
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            color: colorScheme.primary.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colorScheme.primary.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Icon(
                            Icons.navigation_rounded,
                            size: 36,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'Navigation Ready in Next Phase',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Turn-by-turn cockpit guidance, live route telemetry, and map integration will be enabled once the UI is approved.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (onBackToHome != null) ...[
                          const SizedBox(height: 24),
                          FilledButton.icon(
                            onPressed: onBackToHome,
                            icon: const Icon(Icons.space_dashboard_rounded),
                            label: const Text('Return to Home'),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
