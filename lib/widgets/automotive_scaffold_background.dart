import 'package:flutter/material.dart';

import 'package:vehicle_companion/theme/app_theme.dart';

/// Applies the luxury dark automotive background gradient across screens.
class AutomotiveScaffoldBackground extends StatelessWidget {
  const AutomotiveScaffoldBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AutomotivePalette>();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            palette?.backgroundGradientTop ?? theme.scaffoldBackgroundColor,
            palette?.backgroundGradientBottom ?? theme.scaffoldBackgroundColor,
          ],
        ),
      ),
      child: child,
    );
  }
}
