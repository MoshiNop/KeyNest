import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/utils/loc.dart';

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
        // Four discs around the center, blended where they meet.
        const distance = 0.52;
        const radius = 0.44;
        double edge(double angle) {
          final across = distance * math.sin(angle);
          final inside = radius * radius - across * across;
          final along = distance * math.cos(angle);
          return inside <= 0 || along <= 0 ? 0 : along + math.sqrt(inside);
        }
        const sharpness = 12.0;
        return _polar((a) {
          var sum = 0.0;
          for (var i = 0; i < 4; i++) {
            sum += math
                .pow(edge(a - math.pi / 4 - i * math.pi / 2), sharpness)
                .toDouble();
          }
          return math.pow(sum, 1 / sharpness).toDouble();
        });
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
    light: Color(0xFFE1E0F9),
    onLight: Color(0xFF3C4279),
    dark: Color(0xFF33354C),
    onDark: Color(0xFFD9DAF6),
  );
  static const teal = KeyNestHue._(
    light: Color(0xFFDBF0F0),
    onLight: Color(0xFF0B5457),
    dark: Color(0xFF17393B),
    onDark: Color(0xFFB5E3E4),
  );
  static const coral = KeyNestHue._(
    light: Color(0xFFFBE6DE),
    onLight: Color(0xFF8A3413),
    dark: Color(0xFF452A20),
    onDark: Color(0xFFF6CDBD),
  );
  static const amber = KeyNestHue._(
    light: Color(0xFFFAECCD),
    onLight: Color(0xFF66490A),
    dark: Color(0xFF3D3218),
    onDark: Color(0xFFF2D9A2),
  );
  static const green = KeyNestHue._(
    light: Color(0xFFDEF2E1),
    onLight: Color(0xFF1C5A2C),
    dark: Color(0xFF1C3A24),
    onDark: Color(0xFFBDE5C3),
  );
  static const orchid = KeyNestHue._(
    light: Color(0xFFF7E4F3),
    onLight: Color(0xFF74316F),
    dark: Color(0xFF41263E),
    onDark: Color(0xFFF2CDEB),
  );
  static const neutral = KeyNestHue._(
    light: Color(0xFFEBEBF1),
    onLight: Color(0xFF4A4A56),
    dark: Color(0xFF2C2C34),
    onDark: Color(0xFFCDCDD9),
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
    // The shape, with a hairline of the same outline around it.
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.085),
      decoration: ShapeDecoration(
        shape: KeyNestShapeBorder(
          shape,
          side: BorderSide(
            color: hue.content(isDark).withValues(alpha: isDark ? 0.22 : 0.16),
          ),
        ),
      ),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: hue.container(isDark),
          shape: KeyNestShapeBorder(shape),
        ),
        child: Center(
          child:
              child ?? Icon(icon, size: size * 0.4, color: hue.content(isDark)),
        ),
      ),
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
    label: context.loc.loading,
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

/// Seconds left of a one-time code, inside a ring that runs down with them.
/// The ring is waved so slightly that it is felt more than seen.
class KeyNestCountdown extends StatelessWidget {
  const KeyNestCountdown({
    super.key,
    required this.remaining,
    required this.period,
    this.size = 34,
  });

  final int remaining;
  final int period;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnding = remaining <= 5;
    final color = isEnding
        ? KeyNestTokens.errorColorFor(isDark)
        : KeyNestTokens.primaryColorFor(isDark);
    return Semantics(
      label: context.loc.countdownSecondsLeft(remaining),
      excludeSemantics: true,
      child: KeyNestWavyRing(
        value: period <= 0 ? 0 : remaining / period,
        color: color,
        trackColor: color.withValues(alpha: isDark ? 0.2 : 0.14),
        size: size,
        strokeWidth: 2.4,
        amplitude: 0.4,
        waves: 8,
        child: Text(
          '$remaining',
          textScaler: TextScaler.noScaling,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: size * 0.35,
            height: 1,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
            color: isEnding ? color : KeyNestTokens.textPrimaryFor(isDark),
          ),
        ),
      ),
    );
  }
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
    this.amplitude,
    this.child,
  });

  /// From 0 to 1.
  final double value;
  final Color color;
  final Color trackColor;
  final double size;
  final double strokeWidth;
  final int waves;

  /// Height of the waves, by default in proportion to the stroke.
  final double? amplitude;
  final Widget? child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: value.clamp(0, 1)),
    duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
    curve: Curves.easeOutCubic,
    child: child,
    builder: (context, shown, child) => CustomPaint(
      painter: _WavyRingPainter(
        shown,
        color,
        trackColor,
        strokeWidth,
        waves,
        amplitude ?? strokeWidth * 0.42,
      ),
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
    this.amplitude,
  );

  final double value;
  final Color color;
  final Color trackColor;
  final double strokeWidth;
  final int waves;
  final double amplitude;

  @override
  void paint(Canvas canvas, Size size) {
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
