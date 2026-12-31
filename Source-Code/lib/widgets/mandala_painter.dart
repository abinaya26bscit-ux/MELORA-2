import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Paints an intricate Indian mandala / lotus rosette inspired by classical motifs.
class MandalaPainter extends CustomPainter {
  const MandalaPainter({
    required this.color,
    this.secondaryColor,
    this.petals = 12,
    this.opacity = 0.22,
    this.strokeWidth = 1.2,
  });

  final Color color;
  final Color? secondaryColor;
  final int petals;
  final double opacity;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final primaryPaint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final accentColor = secondaryColor ?? color;
    final fillPaint = Paint()
      ..color = accentColor.withValues(alpha: opacity * 0.45)
      ..style = PaintingStyle.fill;

    // Concentric delicate rings
    for (final factor in [0.96, 0.84, 0.68, 0.46, 0.24]) {
      canvas.drawCircle(center, radius * factor, primaryPaint);
    }

    // Outer lotus petals
    for (var i = 0; i < petals; i++) {
      final angle = (2 * math.pi / petals) * i;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);

      final path = Path()
        ..moveTo(0, -radius * 0.46)
        ..quadraticBezierTo(radius * 0.14, -radius * 0.70, 0, -radius * 0.92)
        ..quadraticBezierTo(-radius * 0.14, -radius * 0.70, 0, -radius * 0.46);
      canvas.drawPath(path, primaryPaint);

      // Inner scalloped petal
      final innerPath = Path()
        ..moveTo(0, -radius * 0.24)
        ..quadraticBezierTo(radius * 0.09, -radius * 0.36, 0, -radius * 0.45)
        ..quadraticBezierTo(-radius * 0.09, -radius * 0.36, 0, -radius * 0.24);
      canvas.drawPath(innerPath, fillPaint);

      // Decorative dot on outer rim
      final dotOffset = Offset(0, -radius * 0.96);
      canvas.drawCircle(dotOffset, strokeWidth * 1.4, fillPaint);

      canvas.restore();
    }

    // Offset diamond dots between petals
    for (var i = 0; i < petals; i++) {
      final angle = (2 * math.pi / petals) * (i + 0.5);
      final dx = center.dx + math.sin(angle) * radius * 0.76;
      final dy = center.dy - math.cos(angle) * radius * 0.76;
      canvas.drawCircle(Offset(dx, dy), strokeWidth * 1.7, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant MandalaPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.petals != petals ||
        oldDelegate.opacity != opacity ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
