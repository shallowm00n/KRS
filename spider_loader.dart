
import 'dart:math' as math;
import 'package:flutter/material.dart';

class SpiderLoader extends StatefulWidget {
  final double size;
  final Color color;
  final Widget? child;

  const SpiderLoader({
    super.key,
    this.size = 110,
    this.color = const Color(0xFF9B70FF),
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
          Container(
            width: radius * 2,
            height: radius * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: widget.color.withValues(alpha: 0.35),
                width: 2,
              ),
            ),
          ),

          if (widget.child != null) widget.child!,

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
              size: const Size(26, 26),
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
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);

    // Eight spider legs
    for (int side in [-1, 1]) {
      for (int i = 0; i < 4; i++) {
        final y = center.dy - 7 + i * 5;

        final path = Path()
          ..moveTo(center.dx + side * 3, y)
          ..lineTo(center.dx + side * 8, y - 4 + i * 2)
          ..lineTo(center.dx + side * 12, y - 2 + i * 3);

        canvas.drawPath(path, paint);
      }
    }

    // Spider body
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(center.dx, center.dy + 4),
      5,
      fill,
    );

    canvas.drawCircle(
      Offset(center.dx, center.dy - 4),
      3.5,
      fill,
    );
  }

  @override
  bool shouldRepaint(covariant _SpiderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
