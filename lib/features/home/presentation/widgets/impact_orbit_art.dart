import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/widgets/ax_logo.dart';

/// Hero artwork: the logo at the centre of three slowly turning orbits, each
/// carrying a node for one criterion the lab ships against — technical merit,
/// social benefit, ecological footprint.
class ImpactOrbitArt extends StatefulWidget {
  const ImpactOrbitArt({super.key});

  @override
  State<ImpactOrbitArt> createState() => _ImpactOrbitArtState();
}

class _ImpactOrbitArtState extends State<ImpactOrbitArt> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 18))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return LayoutBuilder(
      builder: (context, c) {
        final side = math.min(c.maxWidth, c.maxHeight);
        return Stack(
          alignment: Alignment.center,
          children: [
            RepaintBoundary(
              child: CustomPaint(painter: _OrbitPainter(_c, [ax.primary, ax.accent, ax.plum], ax.border), size: Size.infinite),
            ),
            AxLogo(size: side * 0.36),
          ],
        );
      },
    );
  }
}

class _OrbitPainter extends CustomPainter {
  _OrbitPainter(this.t, this.colors, this.ring) : super(repaint: t);

  final Animation<double> t;
  final List<Color> colors;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r = math.min(size.width, size.height) / 2;

    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(colors: [colors[0].withValues(alpha: 0.22), Colors.transparent])
            .createShader(Rect.fromCircle(center: center, radius: r)),
    );

    for (var i = 0; i < 3; i++) {
      final radius = r * (0.48 + i * 0.16);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = ring,
      );
      final dir = i.isEven ? 1 : -1;
      final angle = dir * t.value * 2 * math.pi * (1 + i * 0.35) + i * 2.1;
      final node = center + Offset(math.cos(angle), math.sin(angle)) * radius;
      canvas.drawCircle(node, 16, Paint()..color = colors[i].withValues(alpha: 0.18));
      canvas.drawCircle(node, 7, Paint()..color = colors[i]);
    }
  }

  @override
  bool shouldRepaint(_OrbitPainter old) => old.colors != colors || old.ring != ring;
}
