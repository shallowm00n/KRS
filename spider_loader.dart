
import 'dart:math' as math;
import 'package:flutter/material.dart';

class SpiderLoader extends StatefulWidget {
  final double size;
  final Color color;
  final Widget? child;

  const SpiderLoader({
    super.key,
    this.size = 110,
    this.color = const Color(0xFFE62429),
    this.child,
  });

  @override
  State<SpiderLoader> createState() => _SpiderLoaderState();
}

class _SpiderLoaderState extends State<SpiderLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.size * 0.36;

    return SizedBox.square(
      dimension: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // OUTER GLOW
          Container(
            width: radius * 2.15,
            height: radius * 2.15,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.12),
                  blurRadius: 28,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),

          // ORBIT RING
          Container(
            width: radius * 2,
            height: radius * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.color.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
          ),

          // INNER RING
          Container(
            width: radius * 1.75,
            height: radius * 1.75,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.color.withValues(alpha: 0.07),
                width: 1,
              ),
            ),
          ),

          // CENTER CONTENT
          if (widget.child != null) widget.child!,

          // ORBITING SPIDER
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final angle = _controller.value * 2 * math.pi;

              return Transform.translate(
                offset: Offset(
                  math.cos(angle) * radius,
                  math.sin(angle) * radius,
                ),
                child: Transform.rotate(
                  angle: angle + math.pi / 2,
                  child: child,
                ),
              );
            },
            child: CustomPaint(
              size: const Size(32, 32),
              painter: _SpiderPainter(widget.color),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpiderPainter extends CustomPainter {
  final Color color;

  _SpiderPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    // LEG PAINT
    final legPaint = Paint()
      ..color = color
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // EIGHT DETAILED SPIDER LEGS
    for (int side in [-1, 1]) {
      for (int i = 0; i < 4; i++) {
        final y = center.dy - 8 + i * 5.3;

        final path = Path()
          ..moveTo(
            center.dx + side * 4,
            y,
          )
          ..lineTo(
            center.dx + side * 9,
            y - 5 + i * 2,
          )
          ..lineTo(
            center.dx + side * 14,
            y - 3 + i * 2.5,
          );

        canvas.drawPath(path, legPaint);
      }
    }

    // BODY GLOW
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        5,
      );

    canvas.drawCircle(
      Offset(center.dx, center.dy + 4),
      7,
      glowPaint,
    );

    // SPIDER BODY
    final bodyPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 4),
        width: 10,
        height: 13,
      ),
      bodyPaint,
    );

    // SPIDER HEAD
    canvas.drawCircle(
      Offset(center.dx, center.dy - 5),
      4,
      bodyPaint,
    );

    // EYES
    final eyePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(center.dx - 1.5, center.dy - 5.5),
      0.9,
      eyePaint,
    );

    canvas.drawCircle(
      Offset(center.dx + 1.5, center.dy - 5.5),
      0.9,
      eyePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SpiderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
