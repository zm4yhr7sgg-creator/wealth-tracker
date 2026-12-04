import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class WealthScoreGauge extends StatelessWidget {
  final int score;

  const WealthScoreGauge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: score.clamp(0, 100) / 100),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, progress, _) => CustomPaint(
        size: const Size(double.infinity, 250),
        painter: _WealthScoreGaugePainter(progress: progress),
      ),
    );
  }
}

class _WealthScoreGaugePainter extends CustomPainter {
  final double progress;

  const _WealthScoreGaugePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * .84);
    final radius = math.min(size.width * .38, size.height * .58);
    final rect = Rect.fromCircle(center: center, radius: radius);
    const startAngle = math.pi;
    const sweepAngle = math.pi / 3;
    const gap = .025;
    const strokeWidth = 25.0;

    canvas.drawArc(
      rect,
      startAngle,
      math.pi,
      false,
      Paint()
        ..color = Colors.white24
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    const colors = [
      Color(0xFFE53935),
      AppColors.accentYellow,
      Color(0xFF43A047),
    ];
    for (var index = 0; index < colors.length; index++) {
      canvas.drawArc(
        rect,
        startAngle + index * sweepAngle + gap / 2,
        sweepAngle - gap,
        false,
        Paint()
          ..color = colors[index]
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }

    _drawLabel(canvas, '0', center, radius + 24, math.pi);
    _drawLabel(canvas, '33', center, radius + 24, math.pi + math.pi / 3);
    _drawLabel(canvas, '66', center, radius + 24, math.pi + 2 * math.pi / 3);
    _drawLabel(canvas, '100', center, radius + 24, 2 * math.pi);

    final needleAngle = math.pi + math.pi * progress;
    final needleEnd = Offset(
      center.dx + math.cos(needleAngle) * (radius - 8),
      center.dy + math.sin(needleAngle) * (radius - 8),
    );
    canvas.drawLine(
      center,
      needleEnd,
      Paint()
        ..color = AppColors.accentYellow
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      center,
      13,
      Paint()..color = AppColors.accentYellow,
    );
    canvas.drawCircle(center, 5, Paint()..color = AppColors.cardBlue);
  }

  void _drawLabel(
    Canvas canvas,
    String label,
    Offset center,
    double labelRadius,
    double angle,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final position = Offset(
      center.dx + math.cos(angle) * labelRadius - painter.width / 2,
      center.dy + math.sin(angle) * labelRadius - painter.height / 2,
    );
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant _WealthScoreGaugePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
