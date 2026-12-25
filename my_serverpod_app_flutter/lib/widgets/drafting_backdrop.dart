import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Full-bleed architectural grid backdrop with subtle warm radial wash.
class DraftingBackdrop extends StatelessWidget {
  const DraftingBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.75, -0.85),
                radius: 1.45,
                colors: [Color(0xFFFAF8F3), AppColors.paper, Color(0xFFECE6D8)],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
          ),
        ),
        const Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(painter: _DraftingGridPainter()),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _DraftingGridPainter extends CustomPainter {
  const _DraftingGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const step = 48.0;
    final linePaint = Paint()
      ..color = const Color(0xFF141518).withValues(alpha: 0.035)
      ..strokeWidth = 1;

    final crossPaint = Paint()
      ..color = const Color(0xFF103A34).withValues(alpha: 0.09)
      ..strokeWidth = 1;

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Subtle registration ticks at major intersections.
    for (double x = step * 2; x < size.width; x += step * 4) {
      for (double y = step * 2; y < size.height; y += step * 4) {
        canvas.drawLine(Offset(x - 4, y), Offset(x + 4, y), crossPaint);
        canvas.drawLine(Offset(x, y - 4), Offset(x, y + 4), crossPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Compact geometric emblem used across screens.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.spruce,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: AppColors.spruce.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 0.44,
            height: size * 0.44,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.paperElevated, width: 2),
              borderRadius: BorderRadius.circular(size * 0.08),
            ),
          ),
          Positioned(
            right: size * 0.16,
            top: size * 0.16,
            child: Container(
              width: size * 0.18,
              height: size * 0.18,
              decoration: const BoxDecoration(
                color: AppColors.signalCoral,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable crisp editorial frame card.
class EditorialCard extends StatelessWidget {
  const EditorialCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.backgroundColor = AppColors.paperElevated,
    this.borderColor = AppColors.hairline,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: padding,
      child: child,
    );
  }
}
