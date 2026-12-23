import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Response of a damped spring, as a [Curve].
///
/// Material 3 Expressive describes movement by stiffness and damping instead
/// of by easing. Expressing the same response as a curve lets every implicit
/// animation and route use it. [response] is the undamped frequency times the
/// duration the spring is played over.
class KeyNestSpringCurve extends Curve {
  const KeyNestSpringCurve({required this.damping, required this.response});

  final double damping;
  final double response;

  @override
  double transformInternal(double t) {
    final decay = math.exp(-damping * response * t);
    final damped = math.sqrt(1 - damping * damping);
    final phase = response * damped * t;
    return 1 - decay * (math.cos(phase) + damping / damped * math.sin(phase));
  }
}

/// A spring curve together with the time it takes to settle.
@immutable
class KeyNestSpring {
  const KeyNestSpring(this.duration, this.curve);

  final Duration duration;
  final Curve curve;
}

/// Motion tokens. "Spatial" springs move or resize things and may overshoot a
/// little; "effects" fade colors and opacity and never do.
abstract final class KeyNestMotion {
  /// Small parts: chips, switches, selection markers.
  static const spatialFast = KeyNestSpring(
    Duration(milliseconds: 260),
    KeyNestSpringCurve(damping: 0.72, response: 9.2),
  );

  /// Navigation pill, cards, popovers.
  static const spatial = KeyNestSpring(
    Duration(milliseconds: 360),
    KeyNestSpringCurve(damping: 0.8, response: 7.6),
  );

  /// Whole pages and sheets.
  static const spatialSlow = KeyNestSpring(
    Duration(milliseconds: 460),
    KeyNestSpringCurve(damping: 0.88, response: 7.4),
  );

  static const effects = KeyNestSpring(
    Duration(milliseconds: 150),
    Curves.easeOutCubic,
  );

  /// Whether the system asks for less motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [spring]'s duration, or none at all with reduced motion.
  static Duration duration(BuildContext context, KeyNestSpring spring) =>
      reduced(context) ? Duration.zero : spring.duration;
}

/// Fades its child in while it rises into place, once, when first shown.
///
/// The child is painted into the fade only until the animation ends, so there
/// is nothing left to pay for afterwards.
class KeyNestEntrance extends StatefulWidget {
  const KeyNestEntrance({
    super.key,
    required this.child,
    this.offset = 14,
    this.index = 0,
  });

  final Widget child;

  /// Distance travelled, in logical pixels.
  final double offset;

  /// Position within a group. Later items start slightly later.
  final int index;

  @override
  State<KeyNestEntrance> createState() => _KeyNestEntranceState();
}

class _KeyNestEntranceState extends State<KeyNestEntrance>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null || KeyNestMotion.reduced(context)) {
      return;
    }
    final delay = 35 * widget.index.clamp(0, 6);
    final total = KeyNestMotion.spatial.duration.inMilliseconds + delay;
    _delay = delay / total;
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: total),
    )..forward();
  }

  double _delay = 0;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      return widget.child;
    }
    final fade = CurvedAnimation(
      parent: controller,
      curve: Interval(_delay, _delay + (1 - _delay) * 0.6),
    );
    final move = CurvedAnimation(
      parent: controller,
      curve: Interval(_delay, 1, curve: KeyNestMotion.spatial.curve),
    );
    return FadeTransition(
      opacity: fade,
      child: AnimatedBuilder(
        animation: move,
        child: widget.child,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, (1 - move.value) * widget.offset),
          child: child,
        ),
      ),
    );
  }
}
