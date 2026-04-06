import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/spacing.dart';

class AuroraBackground extends StatefulWidget {
  const AuroraBackground({
    super.key,
    required this.child,
    this.animate = true,
  });

  final Widget child;
  final bool animate;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
    if (widget.animate) _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(color: kColorBackground),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value;
            return CustomPaint(
              painter: _AuroraPainter(t),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..blendMode = BlendMode.screen;

    // Primary indigo orb
    final cx1 = size.width * (0.3 + 0.1 * math.sin(2 * math.pi * t));
    final cy1 = size.height * (0.2 + 0.05 * math.cos(2 * math.pi * t));
    paint.shader = RadialGradient(
      colors: [
        kColorPrimary.withOpacity(0.35),
        Colors.transparent,
      ],
    ).createShader(Rect.fromCircle(
      center: Offset(cx1, cy1),
      radius: size.width * 0.55,
    ));
    canvas.drawCircle(Offset(cx1, cy1), size.width * 0.55, paint);

    // Secondary lavender orb
    final cx2 = size.width * (0.75 + 0.08 * math.cos(2 * math.pi * t + 1));
    final cy2 = size.height * (0.35 + 0.08 * math.sin(2 * math.pi * t + 1));
    paint.shader = RadialGradient(
      colors: [
        kColorPrimaryLight.withOpacity(0.2),
        Colors.transparent,
      ],
    ).createShader(Rect.fromCircle(
      center: Offset(cx2, cy2),
      radius: size.width * 0.45,
    ));
    canvas.drawCircle(Offset(cx2, cy2), size.width * 0.45, paint);

    // Gold accent orb (bottom)
    final cx3 = size.width * (0.5 + 0.12 * math.sin(2 * math.pi * t + 2));
    final cy3 = size.height * (0.85 + 0.04 * math.cos(2 * math.pi * t + 2));
    paint.shader = RadialGradient(
      colors: [
        kColorAccent.withOpacity(0.12),
        Colors.transparent,
      ],
    ).createShader(Rect.fromCircle(
      center: Offset(cx3, cy3),
      radius: size.width * 0.4,
    ));
    canvas.drawCircle(Offset(cx3, cy3), size.width * 0.4, paint);
  }

  @override
  bool shouldRepaint(_AuroraPainter old) => old.t != t;
}
