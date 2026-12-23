import 'package:flutter/widgets.dart';

/// Disposes [disposables] once [child] leaves the tree.
///
/// For controllers created by a function which then opens a dialog: wrapped
/// around the dialog's content, they are released only after the route's exit
/// animation is over, while the text fields using them are still being built
/// throughout it. Disposing right after `await showDialog` would be too early.
class KeyNestDisposeScope extends StatefulWidget {
  const KeyNestDisposeScope({
    super.key,
    required this.disposables,
    required this.child,
  });

  final List<ChangeNotifier> disposables;
  final Widget child;

  @override
  State<KeyNestDisposeScope> createState() => _KeyNestDisposeScopeState();
}

class _KeyNestDisposeScopeState extends State<KeyNestDisposeScope> {
  @override
  void dispose() {
    for (final disposable in widget.disposables) {
      disposable.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
