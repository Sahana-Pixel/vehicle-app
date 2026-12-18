import 'package:flutter/material.dart';

import 'package:vehicle_companion/theme/app_theme.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';

/// Allows users to preview and apply the three luxury automotive themes.
class ThemeSelectorCard extends StatelessWidget {
  const ThemeSelectorCard({
    super.key,
    required this.selectedTheme,
    required this.onThemeSelected,
  });

  final AppThemeOption selectedTheme;
  final ValueChanged<AppThemeOption> onThemeSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'COCKPIT THEME',
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < AppThemeOption.values.length; i++) ...[
          _ThemeOptionCard(
            option: AppThemeOption.values[i],
            isSelected: AppThemeOption.values[i] == selectedTheme,
            onTap: () => onThemeSelected(AppThemeOption.values[i]),
          ),
          if (i < AppThemeOption.values.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _ThemeOptionCard extends StatelessWidget {
  const _ThemeOptionCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final AppThemeOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return LuxuryGlassCard(
      highlightBorder: isSelected,
      enableGlow: isSelected,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      borderRadius: 18,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: option.previewSurface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: option.previewPrimary.withValues(alpha: 0.7),
                width: 1.5,
              ),
            ),
            child: Center(
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: option.previewPrimary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: option.previewPrimary.withValues(alpha: 0.55),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  option.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  option.subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: isSelected
                ? Icon(
                    Icons.check_circle_rounded,
                    key: const ValueKey('selected'),
                    color: colorScheme.primary,
                  )
                : Icon(
                    Icons.radio_button_unchecked_rounded,
                    key: const ValueKey('unselected'),
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                  ),
          ),
        ],
      ),
    );
  }
}
