import 'package:flutter/widgets.dart';
import 'package:keynest/ui/design_system/motion.dart';

class SlideHideWidget extends StatelessWidget {
  const SlideHideWidget({
    super.key,
    required this.hide,
    this.padding,
    required this.child,
  });

  final bool hide;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: KeyNestMotion.duration(context, KeyNestMotion.spatial),
    curve: Curves.easeOutCubic,
    alignment: Alignment.topCenter,
    child: hide
        ? const SizedBox(width: double.infinity)
        : Padding(padding: padding ?? EdgeInsets.zero, child: child),
  );
}
