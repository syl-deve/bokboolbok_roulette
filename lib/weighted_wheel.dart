import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

/// One slice of a [WeightedWheel].
class WheelSlice {
  final String label;

  /// Relative size of the slice. Slices are drawn in proportion to their
  /// weights; when every weight is zero all slices get the same size.
  final double weight;
  final Color color;
  final Color textColor;

  const WheelSlice({
    required this.label,
    required this.weight,
    required this.color,
    required this.textColor,
  });
}

/// A roulette wheel whose slice sizes follow each slice's [WheelSlice.weight],
/// so the picture matches the real odds.
///
/// Each index added to [selected] spins the wheel until the pointer at the
/// top stops at a random point inside that slice, then calls
/// [onAnimationEnd]. A new index while spinning starts a new spin from where
/// the wheel is.
class WeightedWheel extends StatefulWidget {
  final List<WheelSlice> slices;
  final Stream<int> selected;
  final Duration duration;

  /// Label size before it is shrunk to fit its slice.
  final double fontSize;
  final VoidCallback? onAnimationEnd;

  const WeightedWheel({
    super.key,
    required this.slices,
    required this.selected,
    required this.duration,
    required this.fontSize,
    this.onAnimationEnd,
  });

  @override
  State<WeightedWheel> createState() => _WeightedWheelState();
}

class _WeightedWheelState extends State<WeightedWheel>
    with TickerProviderStateMixin {
  /// Full turns before stopping, with the same front-loaded curve the app
  /// used with flutter_fortune_wheel, so a spin feels the same as before.
  static const int _turns = 100;
  static const Curve _curve = Cubic(0, 1.0, 0, 1.0);

  final Random _random = Random();
  late final AnimationController _spin;
  late final AnimationController _pointer;
  StreamSubscription<int>? _sub;

  /// Clockwise rotation of the wheel in radians.
  double _angle = 0;
  double _from = 0;
  double _to = 0;
  int? _pointerSlice;

  /// Until the first spin, the first slice rests centered under the pointer
  /// (and stays centered while participants change).
  bool _hasSpun = false;

  @override
  void initState() {
    super.initState();
    _angle = _restAngle();
    _spin =
        AnimationController(vsync: this)
          ..addListener(_onTick)
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              widget.onAnimationEnd?.call();
            }
          });
    // Pointer kick each time a slice border passes under it.
    _pointer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    )..addStatusListener((status) {
      if (status == AnimationStatus.completed) _pointer.reverse();
    });
    _sub = widget.selected.listen(_spinTo);
  }

  @override
  void didUpdateWidget(WeightedWheel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _sub?.cancel();
      _sub = widget.selected.listen(_spinTo);
    }
    if (!_hasSpun) _angle = _restAngle();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _spin.dispose();
    _pointer.dispose();
    super.dispose();
  }

  List<double> get _fractions => sliceFractions(widget.slices);

  double _restAngle() => widget.slices.isEmpty ? 0 : -_fractions.first * pi;

  void _spinTo(int index) {
    if (index < 0 || index >= widget.slices.length) return;
    _hasSpun = true;
    final fractions = _fractions;
    var start = 0.0;
    for (var i = 0; i < index; i++) {
      start += fractions[i];
    }
    // Stop somewhere inside the slice, away from its borders.
    final sweep = fractions[index] * 2 * pi;
    final target = start * 2 * pi + sweep * (0.15 + 0.7 * _random.nextDouble());

    // The pointer is at the top, so the wheel must end turned by -target.
    _from = _angle % (2 * pi);
    final offset = (-target - _from) % (2 * pi);
    _to = _from + _turns * 2 * pi + offset;

    if (widget.duration == Duration.zero) {
      _spin.stop();
      setState(() => _angle = _to % (2 * pi));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onAnimationEnd?.call();
      });
      return;
    }
    _spin.duration = widget.duration;
    _spin.forward(from: 0);
  }

  void _onTick() {
    final t = _curve.transform(_spin.value);
    setState(() => _angle = _from + (_to - _from) * t);
    final under = _sliceAtPointer();
    if (under != _pointerSlice) {
      if (_pointerSlice != null) _pointer.forward(from: 0);
      _pointerSlice = under;
    }
  }

  int _sliceAtPointer() {
    final at = ((-_angle) % (2 * pi)) / (2 * pi);
    var edge = 0.0;
    final fractions = _fractions;
    for (var i = 0; i < fractions.length; i++) {
      edge += fractions[i];
      if (at < edge) return i;
    }
    return fractions.length - 1;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _WheelPainter(
              slices: widget.slices,
              fractions: _fractions,
              angle: _angle,
              fontSize: widget.fontSize,
              textDirection: Directionality.of(context),
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: AnimatedBuilder(
            animation: _pointer,
            builder:
                (context, child) => Transform.translate(
                  offset: Offset(
                    0,
                    -8 * Curves.easeOut.transform(_pointer.value),
                  ),
                  child: child,
                ),
            child: const SizedBox(
              width: 28,
              height: 28,
              child: CustomPaint(painter: _PointerPainter()),
            ),
          ),
        ),
      ],
    );
  }
}

/// Each slice's share of the circle (adds up to 1).
List<double> sliceFractions(List<WheelSlice> slices) {
  final total = slices.fold<double>(0, (sum, s) => sum + max(0, s.weight));
  if (total <= 0) {
    return List.filled(slices.length, slices.isEmpty ? 0 : 1 / slices.length);
  }
  return [for (final s in slices) max(0, s.weight) / total];
}

class _WheelPainter extends CustomPainter {
  final List<WheelSlice> slices;
  final List<double> fractions;
  final double angle;
  final double fontSize;
  final TextDirection textDirection;

  /// Labels smaller than this are left out; the slice shows only its color.
  static const double _minLabelSize = 8;

  _WheelPainter({
    required this.slices,
    required this.fractions,
    required this.angle,
    required this.fontSize,
    required this.textDirection,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final radius = min(size.width, size.height) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: Offset.zero, radius: radius);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final border =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = Colors.white.withValues(alpha: 0.65);

    var start = -pi / 2; // slice 0 starts at the top
    for (var i = 0; i < slices.length; i++) {
      final sweep = fractions[i] * 2 * pi;
      if (sweep <= 0) continue;
      final path =
          Path()
            ..moveTo(0, 0)
            ..arcTo(rect, start, sweep, false)
            ..close();
      canvas.drawPath(path, Paint()..color = slices[i].color);
      canvas.drawPath(path, border);
      _paintLabel(canvas, slices[i], start + sweep / 2, sweep, radius);
      start += sweep;
    }
    canvas.restore();
  }

  /// Draws the label along the slice's middle line, reading outward from
  /// the center, shrunk to fit the slice.
  void _paintLabel(
    Canvas canvas,
    WheelSlice slice,
    double mid,
    double sweep,
    double radius,
  ) {
    final onLight = slice.textColor.computeLuminance() < 0.3;
    final painter = TextPainter(
      text: TextSpan(
        text: slice.label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          color: slice.textColor,
          shadows:
              onLight
                  ? const []
                  : const [
                    Shadow(
                      color: Colors.black87,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                    Shadow(color: Colors.black54, blurRadius: 14),
                  ],
        ),
      ),
      textDirection: textDirection,
      maxLines: 1,
    )..layout();

    // Room along the radius, and across the slice at the label's center.
    final maxLength = radius * 0.8;
    final centerDistance = radius * 0.55;
    final thickness =
        sweep >= pi ? radius : 2 * centerDistance * sin(sweep / 2) * 0.85;
    final scale = min(
      1.0,
      min(maxLength / painter.width, thickness / painter.height),
    );
    if (fontSize * scale < _minLabelSize) {
      painter.dispose();
      return;
    }

    canvas.save();
    canvas.rotate(mid);
    canvas.translate(centerDistance, 0);
    canvas.scale(scale);
    painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
    canvas.restore();
    painter.dispose();
  }

  @override
  bool shouldRepaint(_WheelPainter old) =>
      old.angle != angle ||
      old.fontSize != fontSize ||
      old.slices != slices ||
      old.textDirection != textDirection;
}

/// White triangle pointing down at the top of the wheel.
class _PointerPainter extends CustomPainter {
  const _PointerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path =
        Path()
          ..moveTo(0, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width / 2, size.height)
          ..close();
    canvas.drawShadow(path, Colors.black, 2, true);
    canvas.drawPath(path, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_PointerPainter old) => false;
}
