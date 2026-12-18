import 'package:flutter/material.dart';

import 'package:vehicle_companion/models/vehicle_data.dart';
import 'package:vehicle_companion/theme/app_theme.dart';
import 'package:vehicle_companion/widgets/luxury_glass_card.dart';

/// Luxury automotive showcase card with ambient studio lighting and vehicle illustration.
class VehicleInfoCard extends StatelessWidget {
  const VehicleInfoCard({
    super.key,
    required this.vehicleInfo,
    required this.connectionStatus,
    this.onTap,
  });

  final VehicleInfo vehicleInfo;
  final ConnectionStatus connectionStatus;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final palette = theme.extension<AutomotivePalette>();
    final isConnected = connectionStatus.isConnected;
    final statusColor = isConnected
        ? (palette?.positiveStatus ?? const Color(0xFF22C55E))
        : colorScheme.onSurfaceVariant;

    return LuxuryGlassCard(
      enableGlow: true,
      padding: const EdgeInsets.all(20),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GARAGE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      vehicleInfo.model,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_gas_station_rounded,
                      size: 13,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      vehicleInfo.fuelType,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 158,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: RadialGradient(
                center: const Alignment(0, 0.25),
                radius: 0.95,
                colors: [
                  colorScheme.primary.withValues(alpha: 0.18),
                  Colors.black.withValues(alpha: 0.35),
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            child: CustomPaint(
              painter: _LuxuryCoupePainter(
                accentColor: colorScheme.primary,
                isConnected: isConnected,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatusDotPill(
                label: '${connectionStatus.label} • ${vehicleInfo.status.label}',
                color: statusColor,
              ),
              const Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Vehicle Details',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusDotPill extends StatelessWidget {
  const _StatusDotPill({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.65),
                blurRadius: 8,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _LuxuryCoupePainter extends CustomPainter {
  _LuxuryCoupePainter({
    required this.accentColor,
    required this.isConnected,
  });

  final Color accentColor;
  final bool isConnected;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final groundY = size.height * 0.77;

    // Studio floor ambient glow
    final glowRect = Rect.fromCenter(
      center: Offset(cx, groundY + 4),
      width: 240,
      height: 22,
    );
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          accentColor.withValues(alpha: isConnected ? 0.36 : 0.16),
          Colors.transparent,
        ],
      ).createShader(glowRect);
    canvas.drawOval(glowRect, glowPaint);

    // Subtle ground horizon line
    final horizonPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          accentColor.withValues(alpha: 0.45),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(cx - 135, groundY, 270, 2))
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(cx - 135, groundY),
      Offset(cx + 135, groundY),
      horizonPaint,
    );

    // Sculpted sports-coupe silhouette
    final bodyPath = Path()
      ..moveTo(cx - 114, groundY - 12)
      ..lineTo(cx - 116, groundY - 26)
      ..quadraticBezierTo(cx - 112, groundY - 37, cx - 80, groundY - 40)
      ..lineTo(cx - 42, groundY - 64)
      ..quadraticBezierTo(cx - 6, groundY - 72, cx + 30, groundY - 64)
      ..lineTo(cx + 68, groundY - 42)
      ..quadraticBezierTo(cx + 108, groundY - 37, cx + 116, groundY - 22)
      ..lineTo(cx + 112, groundY - 12)
      ..close();

    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [
          Color(0xFF475569),
          Color(0xFF1E293B),
          Color(0xFF0F172A),
        ],
      ).createShader(Rect.fromLTWH(cx - 120, groundY - 74, 240, 64));
    canvas.drawPath(bodyPath, bodyPaint);

    // Metallic body outline highlight
    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.15),
          accentColor.withValues(alpha: 0.7),
          Colors.white.withValues(alpha: 0.2),
        ],
      ).createShader(Rect.fromLTWH(cx - 120, groundY - 74, 240, 64));
    canvas.drawPath(bodyPath, outlinePaint);

    // Sleek greenhouse / cabin glass
    final glassPath = Path()
      ..moveTo(cx - 64, groundY - 41)
      ..lineTo(cx - 36, groundY - 59)
      ..quadraticBezierTo(cx - 4, groundY - 64, cx + 26, groundY - 59)
      ..lineTo(cx + 56, groundY - 41)
      ..close();

    final glassPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          accentColor.withValues(alpha: 0.35),
          const Color(0xFF090D16),
        ],
      ).createShader(Rect.fromLTWH(cx - 65, groundY - 64, 125, 25));
    canvas.drawPath(glassPath, glassPaint);

    // Sculpted shoulder crease line
    final creasePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx - 88, groundY - 32),
      Offset(cx + 82, groundY - 30),
      creasePaint,
    );

    // Front LED daytime running light & rear lightbar
    final headlightPaint = Paint()
      ..color = isConnected ? accentColor : const Color(0xFFCBD5E1);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + 96, groundY - 28, 16, 4.5),
        const Radius.circular(3),
      ),
      headlightPaint,
    );

    final taillightPaint = Paint()..color = const Color(0xFFEF4444);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 114, groundY - 31, 13, 3.5),
        const Radius.circular(2),
      ),
      taillightPaint,
    );

    // Alloy wheels
    _drawAlloyWheel(canvas, Offset(cx - 68, groundY - 11));
    _drawAlloyWheel(canvas, Offset(cx + 68, groundY - 11));
  }

  void _drawAlloyWheel(Canvas canvas, Offset center) {
    final tirePaint = Paint()..color = const Color(0xFF090B10);
    final rimRingPaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final spokePaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 1.2;
    final hubPaint = Paint()..color = accentColor;

    canvas.drawCircle(center, 16.5, tirePaint);
    canvas.drawCircle(center, 11.5, rimRingPaint);

    // Five-spoke alloy geometry
    for (var i = 0; i < 5; i++) {
      final angle = (i * 72) * 3.14159265 / 180;
      final dx = center.dx + 10.5 * _cos(angle);
      final dy = center.dy + 10.5 * _sin(angle);
      canvas.drawLine(center, Offset(dx, dy), spokePaint);
    }
    canvas.drawCircle(center, 3.2, hubPaint);
  }

  double _cos(double rad) {
    // Taylor-free exact lookup via dart:math would be fine, using simple helper:
    return _trigCos(rad);
  }

  double _sin(double rad) {
    return _trigSin(rad);
  }

  static double _trigCos(double x) {
    // Reduce to [-pi, pi]
    const pi = 3.141592653589793;
    while (x > pi) {
      x -= 2 * pi;
    }
    while (x < -pi) {
      x += 2 * pi;
    }
    final x2 = x * x;
    return 1 - x2 / 2 + (x2 * x2) / 24 - (x2 * x2 * x2) / 720;
  }

  static double _trigSin(double x) {
    return _trigCos(x - 1.5707963267948966);
  }

  @override
  bool shouldRepaint(covariant _LuxuryCoupePainter oldDelegate) {
    return oldDelegate.accentColor != accentColor ||
        oldDelegate.isConnected != isConnected;
  }
}
