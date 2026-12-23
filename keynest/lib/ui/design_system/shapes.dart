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

/// Outlines for icons. Each kind of thing keeps the same one, so that the shape
/// says what it is before the icon is read.
enum KeyNestShape {
  /// Waved disc, for the lock screen.
  cookie,
  squircle,
  arch,

  /// Two round and two tight corners across from each other.
  leaf,

  /// Hexagon with soft corners.
  gem,
  clover,
  circle;

  static const secrets = clover;
  static const records = arch;
  static const cards = squircle;
  static const notes = leaf;
  static const twoFactor = gem;

  static const _tabs = [secrets, records, cards, notes, twoFactor];

  static KeyNestShape forTab(int index) => _tabs[index.clamp(0, 4)];
}

/// Draws a [KeyNestShape] as large as fits.
class KeyNestShapeBorder extends OutlinedBorder {
  const KeyNestShapeBorder(this.shape, {super.side});

  final KeyNestShape shape;

  static final _unitPaths = <KeyNestShape, Path>{};

  static Path unitPath(KeyNestShape shape) =>
      _unitPaths.putIfAbsent(shape, () => _build(shape));

  static Path _polar(double Function(double angle) radiusAt) {
    const steps = 144;
    final path = Path();
    for (var i = 0; i < steps; i++) {
      final angle = i / steps * 2 * math.pi;
      final radius = radiusAt(angle);
      final x = math.cos(angle) * radius;
      final y = math.sin(angle) * radius;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    return path..close();
  }

  static Path _build(KeyNestShape shape) {
    switch (shape) {
      case KeyNestShape.cookie:
        return KeyNestCookieBorder.unitPath(9, 0.06, 0);
      case KeyNestShape.circle:
        return Path()..addOval(const Rect.fromLTRB(-1, -1, 1, 1));
      case KeyNestShape.squircle:
        const power = 4.0;
        return _polar(
          (a) =>
              0.93 /
              math
                  .pow(
                    math.pow(math.cos(a).abs(), power) +
                        math.pow(math.sin(a).abs(), power),
                    1 / power,
                  )
                  .toDouble(),
        );
      case KeyNestShape.clover:
        return [
          for (final x in const [-0.44, 0.44])
            for (final y in const [-0.44, 0.44])
              Path()..addOval(
                Rect.fromCircle(center: Offset(x, y), radius: 0.53),
              ),
        ].reduce((a, b) => Path.combine(PathOperation.union, a, b));
      case KeyNestShape.arch:
        return Path()..addRRect(
          RRect.fromLTRBAndCorners(
            -0.88,
            -0.95,
            0.88,
            0.95,
            topLeft: const Radius.circular(0.88),
            topRight: const Radius.circular(0.88),
            bottomLeft: const Radius.circular(0.36),
            bottomRight: const Radius.circular(0.36),
          ),
        );
      case KeyNestShape.leaf:
        return Path()..addRRect(
          RRect.fromLTRBAndCorners(
            -0.92,
            -0.92,
            0.92,
            0.92,
            topLeft: const Radius.circular(0.92),
            bottomRight: const Radius.circular(0.92),
            topRight: const Radius.circular(0.36),
            bottomLeft: const Radius.circular(0.36),
          ),
        );
      case KeyNestShape.gem:
        final corners = [
          for (var i = 0; i < 6; i++)
            Offset.fromDirection(-math.pi / 2 + i * math.pi / 3, 1.06),
        ];
        const cut = 0.3;
        final path = Path();
        for (var i = 0; i < 6; i++) {
          final at = corners[i];
          final from = Offset.lerp(at, corners[(i + 5) % 6], cut)!;
          final to = Offset.lerp(at, corners[(i + 1) % 6], cut)!;
          i == 0 ? path.moveTo(from.dx, from.dy) : path.lineTo(from.dx, from.dy);
          path.quadraticBezierTo(at.dx, at.dy, to.dx, to.dy);
        }
        return path..close();
    }
  }

  Path _path(Rect rect) {
    final radius = rect.shortestSide / 2;
    return unitPath(shape).transform(
      (Matrix4.translationValues(rect.center.dx, rect.center.dy, 0)
            ..scaleByDouble(radius, radius, 1, 1))
          .storage,
    );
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
  KeyNestShapeBorder copyWith({BorderSide? side}) =>
      KeyNestShapeBorder(shape, side: side ?? this.side);

  @override
  ShapeBorder scale(double t) => copyWith(side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is KeyNestShapeBorder && other.shape == shape && other.side == side;

  @override
  int get hashCode => Object.hash(shape, side);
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

/// Icon on a [KeyNestShape]: heading of a dialog or an empty screen.
class KeyNestShapeIcon extends StatelessWidget {
  const KeyNestShapeIcon({
    super.key,
    this.icon,
    this.child,
    this.hue = KeyNestHue.indigo,
    this.size = 72,
    this.shape = KeyNestShape.squircle,
  }) : assert(icon != null || child != null, 'needs something to show');

  final IconData? icon;
  final Widget? child;
  final KeyNestHue hue;
  final double size;
  final KeyNestShape shape;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: hue.container(isDark),
        shape: KeyNestShapeBorder(shape),
      ),
      child: child ?? Icon(icon, size: size * 0.46, color: hue.content(isDark)),
    );
  }
}

/// Indeterminate progress: a cookie that turns while its waves swell. Inside
/// buttons and fields, where that would only be a blob, a plain arc.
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
    if (size.shortestSide < 30) {
      final width = math.max(2.0, radius * 0.2);
      canvas.drawArc(
        Rect.fromCircle(
          center: size.center(Offset.zero),
          radius: radius - width / 2,
        ),
        t * 8 * math.pi,
        math.pi * (0.9 + 0.5 * math.sin(t * 4 * math.pi)),
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = width,
      );
      return;
    }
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

/// Seconds left of a one-time code, in a capsule that drains with them.
class KeyNestCountdown extends StatelessWidget {
  const KeyNestCountdown({
    super.key,
    required this.remaining,
    required this.period,
  });

  final int remaining;
  final int period;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnding = remaining <= 5;
    final content = isEnding
        ? KeyNestTokens.errorColorFor(isDark)
        : KeyNestTokens.onSelection(isDark);
    final left = period <= 0 ? 0.0 : (remaining / period).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
      child: SizedBox(
        width: 46,
        height: 24,
        child: ColoredBox(
          color: content.withValues(alpha: isDark ? 0.12 : 0.07),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: left),
            duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
            curve: Curves.easeOutCubic,
            builder: (context, shown, child) => CustomPaint(
              painter: _DrainPainter(
                shown,
                content.withValues(alpha: isDark ? 0.26 : 0.16),
              ),
              child: child,
            ),
            child: Center(
              child: Text(
                '${remaining}s',
                textScaler: TextScaler.noScaling,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 12,
                  height: 1,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: content,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DrainPainter extends CustomPainter {
  const _DrainPainter(this.value, this.color);

  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawRect(
    Rect.fromLTWH(0, 0, size.width * value, size.height),
    Paint()..color = color,
  );

  @override
  bool shouldRepaint(_DrainPainter old) =>
      old.value != value || old.color != color;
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
