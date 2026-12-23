import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/utils/platform.dart';

/// Reusable interactive widget providing tactile spring-scaled press physics
/// and light haptic feedback on touch events.
class KeyNestPressScale extends StatefulWidget {
  const KeyNestPressScale({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.pressedScale = KeyNestTokens.pressedScale,
    this.haptic = true,
    this.behavior = HitTestBehavior.opaque,
    this.animateOnly = false,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final double pressedScale;
  final bool haptic;
  final HitTestBehavior behavior;
  final bool animateOnly;
  final String? semanticLabel;

  @override
  State<KeyNestPressScale> createState() => _KeyNestPressScaleState();
}

class _KeyNestPressScaleState extends State<KeyNestPressScale>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _hasFocusRing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 150),
    );
    _scaleAnimation =
        Tween<double>(
          begin: 1.0,
          end: widget.pressedScale,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeOutBack,
          ),
        );
  }

  @override
  void didUpdateWidget(covariant KeyNestPressScale oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pressedScale != widget.pressedScale) {
      _scaleAnimation =
          Tween<double>(
            begin: 1.0,
            end: widget.pressedScale,
          ).animate(
            CurvedAnimation(
              parent: _controller,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeOutBack,
            ),
          );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (!widget.enabled) {
      return;
    }
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    if (!widget.enabled) {
      return;
    }
    _controller.reverse();
  }

  void _handleTapCancel() {
    if (!widget.enabled) {
      return;
    }
    _controller.reverse();
  }

  void _handleTap() {
    if (!widget.enabled || widget.onTap == null) {
      return;
    }
    if (widget.haptic) {
      HapticFeedback.lightImpact();
    }
    widget.onTap!();
  }

  void _handleLongPress() {
    if (!widget.enabled || widget.onLongPress == null) {
      return;
    }
    if (widget.haptic) {
      HapticFeedback.mediumImpact();
    }
    widget.onLongPress!();
  }

  @override
  Widget build(BuildContext context) {
    // Shrinking on press is a touch idiom; a mouse gets hover fills instead.
    if (KeyNestPlatform.isDesktopOrWeb) {
      return _wrapDetectors(widget.child);
    }
    return _wrapDetectors(
      AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) => Transform.scale(
        scale: _scaleAnimation.value,
        alignment: Alignment.center,
        child: child,
        ),
        child: widget.child,
      ),
    );
  }

  Widget _wrapDetectors(Widget child) {
    var content = child;
    if (widget.animateOnly) {
      if (widget.enabled && (widget.onTap != null || widget.onLongPress != null)) {
        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) {
            if (widget.enabled) {
              _controller.forward();
            }
          },
          onPointerUp: (_) {
            if (widget.enabled) {
              _controller.reverse();
            }
          },
          onPointerCancel: (_) {
            if (widget.enabled) {
              _controller.reverse();
            }
          },
          child: content,
        );
      }
      return content;
    }

    if (widget.onTap != null || widget.onLongPress != null) {
      content = Semantics(
        button: true,
        enabled: widget.enabled,
        label: widget.semanticLabel,
        child: FocusableActionDetector(
          enabled: widget.enabled && widget.onTap != null,
          mouseCursor: widget.enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          onShowFocusHighlight: (value) =>
              setState(() => _hasFocusRing = value),
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) {
                _handleTap();
                return null;
              },
            ),
          },
          child: GestureDetector(
            behavior: widget.behavior,
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            onTap: _handleTap,
            onLongPress: _handleLongPress,
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
                border: _hasFocusRing
                    ? Border.all(
                        color: Theme.of(context).colorScheme.primary,
                        width: 2,
                      )
                    : null,
              ),
              child: content,
            ),
          ),
        ),
      );
    }

    return content;
  }
}

/// Forward navigation: the new page fades in while it slides into place on a
/// spring, and the page below moves away a little.
class KeyNestPageTransitionsBuilder extends PageTransitionsBuilder {
  const KeyNestPageTransitionsBuilder({this.axis = Axis.horizontal});

  final Axis axis;

  // Pointer users click through pages quickly, so the distance and the time
  // are shorter on the desktop.
  static bool get _isShort => KeyNestPlatform.isDesktopOrWeb;

  @override
  Duration get transitionDuration =>
      Duration(milliseconds: _isShort ? 240 : 420);

  @override
  Duration get reverseTransitionDuration =>
      Duration(milliseconds: _isShort ? 140 : 260);

  static const _enter = KeyNestSpringCurve(damping: 0.9, response: 7.4);
  static const _fadeIn = Interval(0, 0.45, curve: Curves.easeOut);
  static const _fadeOut = Interval(0.35, 1, curve: Curves.easeIn);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (KeyNestMotion.reduced(context)) {
      return FadeTransition(opacity: animation, child: child);
    }
    Offset along(double distance) => axis == Axis.horizontal
        ? Offset(distance, 0)
        : Offset(0, distance);
    final distance = _isShort ? 0.03 : 0.16;
    final outgoing = _isShort || axis == Axis.vertical ? 0.0 : -0.06;
    return SlideTransition(
      position: Tween(begin: Offset.zero, end: along(outgoing)).animate(
        CurvedAnimation(
          parent: secondaryAnimation,
          curve: _enter,
          reverseCurve: Curves.easeInCubic,
        ),
      ),
      child: SlideTransition(
        position: Tween(begin: along(distance), end: Offset.zero).animate(
          CurvedAnimation(
            parent: animation,
            curve: _enter,
            reverseCurve: Curves.easeInCubic,
          ),
        ),
        child: FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: _fadeIn,
            reverseCurve: _fadeOut,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Page reached by going deeper. Uses the transition of the theme.
class KeyNestPageRoute<T> extends MaterialPageRoute<T> {
  KeyNestPageRoute({
    required super.builder,
    super.settings,
    super.fullscreenDialog,
  });
}

/// Page for a task of its own, such as adding an item: rises from below.
class KeyNestPushPageRoute<T> extends MaterialPageRoute<T> {
  KeyNestPushPageRoute({
    required super.builder,
    super.settings,
    super.fullscreenDialog,
  });

  static const _transitions = KeyNestPageTransitionsBuilder(
    axis: Axis.vertical,
  );

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => Theme.of(context).platform == TargetPlatform.iOS
      ? super.buildTransitions(context, animation, secondaryAnimation, child)
      : _transitions.buildTransitions(
          this,
          context,
          animation,
          secondaryAnimation,
          child,
        );
}

/// Modal floating dialog route for desktop and web screens (Settings, Vault Manager, etc.)
class KeyNestDesktopDialogRoute<T> extends PageRouteBuilder<T> {
  KeyNestDesktopDialogRoute({
    required WidgetBuilder builder,
    super.settings,
    double maxWidth = 600,
    double maxHeight = 680,
    Offset? origin,
    super.barrierDismissible = true,
  }) : super(
         opaque: false,
         barrierColor: const Color(0x73101018),
         pageBuilder: (context, animation, secondaryAnimation) {
           return Center(
             child: Dialog(
               backgroundColor: Colors.transparent,
               elevation: 0,
               insetPadding: const EdgeInsets.symmetric(
                 horizontal: 24,
                 vertical: 20,
               ),
               child: ConstrainedBox(
                 constraints: BoxConstraints(
                   maxWidth: maxWidth,
                   maxHeight: maxHeight,
                 ),
                 child: ClipRRect(
                   borderRadius: BorderRadius.circular(
                     KeyNestTokens.radiusDialog,
                   ),
                   child: ScaffoldMessenger(
                     child: builder(context),
                   ),
                 ),
               ),
             ),
           );
         },
         transitionDuration: const Duration(milliseconds: 280),
         reverseTransitionDuration: const Duration(milliseconds: 130),
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           final size = MediaQuery.maybeSizeOf(context);
           // Grows out of the control that opened it.
           final alignment = origin == null || size == null || size.isEmpty
               ? Alignment.center
               : Alignment(
                   ((origin.dx / size.width) * 2 - 1).clamp(-1.0, 1.0),
                   ((origin.dy / size.height) * 2 - 1).clamp(-1.0, 1.0),
                 );
           return keyNestPopIn(
             context,
             animation,
             child,
             alignment: alignment,
             begin: 0.94,
           );
         },
       );
}

/// Shared entrance of dialogs, menus and popovers: a quick fade while the
/// surface grows to size on a spring.
Widget keyNestPopIn(
  BuildContext context,
  Animation<double> animation,
  Widget child, {
  Alignment alignment = Alignment.center,
  double begin = 0.92,
}) {
  final fade = FadeTransition(
    opacity: CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.5, curve: Curves.easeOut),
      reverseCurve: Curves.easeIn,
    ),
    child: child,
  );
  if (KeyNestMotion.reduced(context)) {
    return fade;
  }
  return ScaleTransition(
    alignment: alignment,
    scale: Tween<double>(begin: begin, end: 1).animate(
      CurvedAnimation(
        parent: animation,
        curve: KeyNestMotion.spatial.curve,
        reverseCurve: Curves.easeInCubic,
      ),
    ),
    child: fade,
  );
}

/// Transition widget for AnimatedSwitcher that implements reference screenEnter / screenExit physics:
/// Enter: 320ms, scale 0.95 -> 1.0 + fade in, fastOutSlowIn curve.
/// Exit: 220ms, scale 1.0 -> 0.95 + fade out.
class KeyNestScreenTransition extends StatelessWidget {
  const KeyNestScreenTransition({
    super.key,
    required this.animation,
    required this.child,
    this.initialScale = KeyNestTokens.dialogInitialScale,
    this.verticalOffset = 0.04,
  });

  final Animation<double> animation;
  final Widget child;
  final double initialScale;
  final double verticalOffset;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: KeyNestTokens.fastOutSlowIn,
      reverseCurve: Curves.easeInCubic,
    );

    final scale = Tween<double>(
      begin: initialScale,
      end: 1.0,
    ).animate(curved);

    final slide = Tween<Offset>(
      begin: Offset(0, verticalOffset),
      end: Offset.zero,
    ).animate(curved);

    return SlideTransition(
      position: slide,
      child: FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: scale,
          child: child,
        ),
      ),
    );
  }
}
