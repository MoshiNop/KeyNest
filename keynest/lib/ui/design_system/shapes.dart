import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';

/// Corner treatment of a row within a segmented group.
enum KeyNestSegment {
  first,
  middle,
  last,
  single;

  static KeyNestSegment of(int index, int count) {
    if (count <= 1) {
      return single;
    }
    if (index == 0) {
      return first;
    }
    return index == count - 1 ? last : middle;
  }

  BorderRadius radius([double outer = KeyNestTokens.radiusCard]) {
    const inner = Radius.circular(KeyNestTokens.radiusSegment);
    final round = Radius.circular(outer);
    return BorderRadius.vertical(
      top: this == first || this == single ? round : inner,
      bottom: this == last || this == single ? round : inner,
    );
  }
}

/// A circle with soft waves around its edge ("cookie" in Material 3
/// Expressive). [lobes] and [depth] can be animated between two borders.
class KeyNestCookieBorder extends OutlinedBorder {
  const KeyNestCookieBorder({
    this.lobes = 8,
    this.depth = 0.07,
    this.rotation = 0,
    super.side,
  });

  final int lobes;

  /// Height of a wave relative to the radius.
  final double depth;

  /// In radians.
  final double rotation;

  static final _unitPaths = <(int, double, double), Path>{};

  /// Outline for the unit circle. Built once per shape and then only scaled.
  static Path unitPath(int lobes, double depth, double rotation) {
    Path build() {
      const steps = 144;
      final path = Path();
      for (var i = 0; i <= steps; i++) {
        final angle = i / steps * 2 * math.pi;
        final radius = 1 - depth + depth * math.cos(lobes * angle);
        final at = angle + rotation - math.pi / 2;
        final x = math.cos(at) * radius;
        final y = math.sin(at) * radius;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      return path..close();
    }

    if (_unitPaths.length > 64) {
      _unitPaths.clear();
    }
    return _unitPaths.putIfAbsent((lobes, depth, rotation), build);
  }

  Path _path(Rect rect) {
    final radius = rect.shortestSide / 2;
    final transform = Matrix4.translationValues(
      rect.center.dx,
      rect.center.dy,
      0,
    )..scaleByDouble(radius, radius, 1, 1);
    return unitPath(lobes, depth, rotation).transform(transform.storage);
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect.deflate(side.strokeInset));

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.solid) {
      canvas.drawPath(_path(rect), side.toPaint());
    }
  }

  @override
  KeyNestCookieBorder copyWith({BorderSide? side}) => KeyNestCookieBorder(
    lobes: lobes,
    depth: depth,
    rotation: rotation,
    side: side ?? this.side,
  );

  @override
  ShapeBorder scale(double t) => copyWith(side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is KeyNestCookieBorder &&
      other.lobes == lobes &&
      other.depth == depth &&
      other.rotation == rotation &&
      other.side == side;

  @override
  int get hashCode => Object.hash(lobes, depth, rotation, side);
}

/// Color pair for one kind of item. The hue tells item types apart at a
/// glance; the tones are the same for all, so none of them shouts.
@immutable
class KeyNestHue {
  const KeyNestHue._({
    required this.light,
    required this.onLight,
    required this.dark,
    required this.onDark,
  });

  final Color light;
  final Color onLight;
  final Color dark;
  final Color onDark;

  Color container(bool isDark) => isDark ? dark : light;
  Color content(bool isDark) => isDark ? onDark : onLight;

  static const indigo = KeyNestHue._(
    light: Color(0xFFDEE1FF),
    onLight: Color(0xFF203AAB),
    dark: Color(0xFF313C82),
    onDark: Color(0xFFDEE1FF),
  );
  static const teal = KeyNestHue._(
    light: Color(0xFFC2EFF1),
    onLight: Color(0xFF004F52),
    dark: Color(0xFF0B4A4D),
    onDark: Color(0xFFB4F1F4),
  );
  static const coral = KeyNestHue._(
    light: Color(0xFFFFDBCF),
    onLight: Color(0xFF812800),
    dark: Color(0xFF6B2D14),
    onDark: Color(0xFFFFDBCF),
  );
  static const amber = KeyNestHue._(
    light: Color(0xFFFFE3AE),
    onLight: Color(0xFF5C4300),
    dark: Color(0xFF574106),
    onDark: Color(0xFFFFE3AE),
  );
  static const green = KeyNestHue._(
    light: Color(0xFFC4F0C8),
    onLight: Color(0xFF00531F),
    dark: Color(0xFF104D24),
    onDark: Color(0xFFC0F3C5),
  );
  static const orchid = KeyNestHue._(
    light: Color(0xFFFFD7F5),
    onLight: Color(0xFF73286E),
    dark: Color(0xFF632B5F),
    onDark: Color(0xFFFFD7F5),
  );
  static const neutral = KeyNestHue._(
    light: Color(0xFFE5E2F0),
    onLight: Color(0xFF464554),
    dark: Color(0xFF383846),
    onDark: Color(0xFFD5D2E4),
  );

  static const secrets = indigo;
  static const records = teal;
  static const cards = coral;
  static const notes = amber;
  static const twoFactor = green;

  static const _tabs = [secrets, records, cards, notes, twoFactor];

  static KeyNestHue forTab(int index) => _tabs[index.clamp(0, 4)];

  static const _monograms = [indigo, coral, teal, orchid, amber, green];

  /// A stable color for a name, so the same login always looks the same.
  static KeyNestHue forName(String name) {
    // FNV-1a, folded: neighbours in an alphabetical list should differ.
    var hash = 0x811C9DC5;
    for (final unit in name.trim().toLowerCase().codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
    }
    return _monograms[(hash ^ (hash >> 15)) % _monograms.length];
  }
}

/// Icon in a softly waved disc: heading of an item, a dialog or an empty
/// screen.
class KeyNestShapeIcon extends StatelessWidget {
  const KeyNestShapeIcon({
    super.key,
    this.icon,
    this.child,
    this.hue = KeyNestHue.indigo,
    this.size = 72,
    this.lobes = 8,
  }) : assert(icon != null || child != null, 'needs something to show');

  final IconData? icon;
  final Widget? child;
  final KeyNestHue hue;
  final double size;
  final int lobes;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: hue.container(isDark),
        shape: KeyNestCookieBorder(lobes: lobes),
      ),
      child: child ?? Icon(icon, size: size * 0.46, color: hue.content(isDark)),
    );
  }
}

/// Indeterminate progress: a cookie that turns while its waves swell.
class KeyNestLoader extends StatefulWidget {
  const KeyNestLoader({super.key, this.size = 44, this.color});

  final double size;
  final Color? color;

  @override
  State<KeyNestLoader> createState() => _KeyNestLoaderState();
}

class _KeyNestLoaderState extends State<KeyNestLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Keeps turning with reduced motion too, only slower: a still shape would
    // not say that something is going on.
    _controller.duration = Duration(
      milliseconds: KeyNestMotion.reduced(context) ? 9000 : 2800,
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Loading',
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _LoaderPainter(
          _controller,
          widget.color ?? Theme.of(context).colorScheme.primary,
        ),
      ),
    ),
  );
}

class _LoaderPainter extends CustomPainter {
  _LoaderPainter(this.animation, this.color) : super(repaint: animation);

  final Animation<double> animation;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final radius = size.shortestSide / 2;
    final swell = 0.055 + 0.035 * math.sin(t * 6 * math.pi);
    final path = Path();
    const steps = 96;
    for (var i = 0; i <= steps; i++) {
      final angle = i / steps * 2 * math.pi;
      final r = radius * (1 - swell + swell * math.cos(8 * angle));
      final at = angle + t * 2 * math.pi;
      final x = radius + math.cos(at) * r;
      final y = radius + math.sin(at) * r;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_LoaderPainter oldDelegate) => oldDelegate.color != color;
}

/// Circular progress whose filled part is waved and whose track is plain.
class KeyNestWavyRing extends StatelessWidget {
  const KeyNestWavyRing({
    super.key,
    required this.value,
    required this.color,
    required this.trackColor,
    this.size = 40,
    this.strokeWidth = 4,
    this.waves = 9,
    this.child,
  });

  /// From 0 to 1.
  final double value;
  final Color color;
  final Color trackColor;
  final double size;
  final double strokeWidth;
  final int waves;
  final Widget? child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: value.clamp(0, 1)),
    duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
    curve: Curves.easeOutCubic,
    child: child,
    builder: (context, shown, child) => CustomPaint(
      painter: _WavyRingPainter(shown, color, trackColor, strokeWidth, waves),
      child: SizedBox.square(
        dimension: size,
        child: child == null ? null : Center(child: child),
      ),
    ),
  );
}

class _WavyRingPainter extends CustomPainter {
  _WavyRingPainter(
    this.value,
    this.color,
    this.trackColor,
    this.strokeWidth,
    this.waves,
  );

  final double value;
  final Color color;
  final Color trackColor;
  final double strokeWidth;
  final int waves;

  @override
  void paint(Canvas canvas, Size size) {
    final amplitude = strokeWidth * 0.42;
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - strokeWidth / 2 - amplitude;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    const top = -math.pi / 2;
    final sweep = value * 2 * math.pi;
    // Room between the two ends, so that they read as separate strokes.
    final gap = value > 0 && value < 1 ? strokeWidth * 1.7 / radius : 0.0;
    final rest = 2 * math.pi - sweep - 2 * gap;
    if (rest > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        top + sweep + gap,
        rest,
        false,
        stroke..color = trackColor,
      );
    }
    if (value <= 0) {
      return;
    }
    final path = Path();
    final steps = (120 * value).ceil().clamp(2, 120);
    for (var i = 0; i <= steps; i++) {
      final angle = sweep * i / steps;
      final r = radius + amplitude * math.sin(waves * angle);
      final at = center + Offset.fromDirection(top + angle, r);
      i == 0 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
    }
    canvas.drawPath(path, stroke..color = color);
  }

  @override
  bool shouldRepaint(_WavyRingPainter old) =>
      old.value != value ||
      old.color != color ||
      old.trackColor != trackColor ||
      old.strokeWidth != strokeWidth;
}
