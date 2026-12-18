import 'package:flutter/material.dart';

import 'package:vehicle_companion/theme/app_theme.dart';

/// Refined dark glass-like container with subtle border and optional ambient glow.
class LuxuryGlassCard extends StatelessWidget {
  const LuxuryGlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = 22,
    this.highlightBorder = false,
    this.enableGlow = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool highlightBorder;
  final bool enableGlow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final palette = theme.extension<AutomotivePalette>();

    final borderColor = highlightBorder
        ? colorScheme.primary.withValues(alpha: 0.65)
        : (palette?.subtleBorder ?? colorScheme.outlineVariant);

    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          palette?.elevatedSurface.withValues(alpha: 0.92) ??
              colorScheme.surface,
          palette?.glassSurface ?? colorScheme.surface,
        ],
      ),
      border: Border.all(
        color: borderColor,
        width: highlightBorder ? 1.4 : 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
        if (enableGlow && palette != null)
          BoxShadow(
            color: palette.accentGlow.withValues(alpha: 0.16),
            blurRadius: 28,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
      ],
    );

    final content = Padding(
      padding: padding,
      child: child,
    );

    if (onTap == null) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: decoration,
        child: content,
      );
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      decoration: decoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: content,
        ),
      ),
    );
  }
}
