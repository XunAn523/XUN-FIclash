import 'dart:math' as math;

import 'package:fl_clash/views/dashboard/style.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/shapes/shapes.dart' show MaterialShapes;

import 'card.dart';
import 'current_outbound_toggle.dart';

const _decorationGrowth = 0.12;
const _decorationTurn = 2 * math.pi / 12;

/// The classic style's twelve lobed shape behind the start button, which turns
/// and takes the primary tint as the tunnel starts.
class CookieBackdrop extends StatelessWidget {
  const CookieBackdrop({
    super.key,
    required this.running,
    required this.size,
    required this.end,
    required this.top,
  });

  final bool running;
  final double size;
  final double end;
  final double top;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final colors = DashboardColors.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        PositionedDirectional(
          end: end,
          top: top,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: running ? 1 : 0),
            duration: context.motionDuration(outboundMorphDuration),
            curve: Curves.easeOutBack,
            builder: (_, progress, _) => Transform.rotate(
              angle: _decorationTurn * progress,
              child: Transform.scale(
                scale: 1 + _decorationGrowth * progress,
                child: ShapeBadge(
                  shape: MaterialShapes.cookie12Sided,
                  color: Color.lerp(
                    colors.tone,
                    Color.alphaBlend(
                      colorScheme.primary.withValues(alpha: 0.1),
                      colors.card,
                    ),
                    progress.clamp(0, 1),
                  )!,
                  size: size,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

const _glowSpan = Duration(milliseconds: 220);
const _glowClose = Duration(milliseconds: 180);
const _restRing = 8.0;

class GlowBackdrop extends StatefulWidget {
  const GlowBackdrop({
    super.key,
    required this.running,
    required this.centerFromEnd,
    required this.buttonSize,
  });

  final bool running;
  final double buttonSize;

  /// How far the button's center stands from the card's end edge.
  final double centerFromEnd;

  @override
  State<GlowBackdrop> createState() => _GlowBackdropState();
}

class _GlowBackdropState extends State<GlowBackdrop>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    value: widget.running ? 1 : 0,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller
      ..duration = context.motionDuration(_glowSpan)
      ..reverseDuration = context.motionDuration(_glowClose);
  }

  @override
  void didUpdateWidget(GlowBackdrop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.running != widget.running) {
      widget.running ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _GlowPainter(
          time: _controller,
          color: colorScheme.marker,
          centerFromEnd: widget.centerFromEnd,
          rest:
              widget.buttonSize * BloomStartToggle.closedShare + 2 * _restRing,
          textDirection: Directionality.of(context),
        ),
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter({
    required this.time,
    required this.color,
    required this.centerFromEnd,
    required this.rest,
    required this.textDirection,
  }) : super(repaint: time);

  final Animation<double> time;
  final Color color;
  final double centerFromEnd;
  final double rest;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final t = Curves.easeOutCubic.transform(time.value);
    final rtl = textDirection == TextDirection.rtl;
    final radius = rest / 2 + 6 * t;
    final center = Offset(
      rtl ? centerFromEnd : size.width - centerFromEnd,
      size.height / 2,
    );
    final paint = Paint()..color = color.withValues(alpha: 0.105);
    canvas.drawCircle(center, radius, paint);
    if (t == 0) return;
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..scale(rtl ? -1 : 1, 1);
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 7; i++) {
      final r = radius + (i + 1) * (3 + 5 * t);
      paint.color = color.withValues(alpha: (0.28 - i * 0.034) * t);
      canvas.drawCircle(Offset.zero, r, paint);
    }
    final orbit = radius + (3 + 5 * t) * 3;
    final angle = -1.55 + t * 0.58;
    paint
      ..style = PaintingStyle.fill
      ..color = color.withValues(alpha: t);
    canvas
      ..drawCircle(Offset.fromDirection(angle, orbit), 3.5, paint)
      ..restore();
  }

  @override
  bool shouldRepaint(_GlowPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.centerFromEnd != centerFromEnd ||
      oldDelegate.rest != rest ||
      oldDelegate.textDirection != textDirection;
}
