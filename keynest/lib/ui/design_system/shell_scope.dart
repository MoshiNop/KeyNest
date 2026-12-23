import 'package:flutter/widgets.dart';

/// Tells the widgets below it which parts of the desktop window are already on
/// screen, so a list or detail page does not repeat what the shell shows.
class KeyNestShellScope extends InheritedWidget {
  const KeyNestShellScope({
    super.key,
    required this.hasDetailPane,
    required this.sidebarShowsFolders,
    required this.toolbarShowsCount,
    required super.child,
  });

  /// The detail page sits beside the list, so it needs no back button.
  final bool hasDetailPane;

  /// Top-level folders are listed in the sidebar.
  final bool sidebarShowsFolders;

  /// The list toolbar already shows how many items are listed.
  final bool toolbarShowsCount;

  static KeyNestShellScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<KeyNestShellScope>();

  @override
  bool updateShouldNotify(KeyNestShellScope oldWidget) =>
      hasDetailPane != oldWidget.hasDetailPane ||
      sidebarShowsFolders != oldWidget.sidebarShowsFolders ||
      toolbarShowsCount != oldWidget.toolbarShowsCount;
}
