import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/add_record_catalog.dart';
import 'package:keynest/ui/screens/authenticator_tab.dart';
import 'package:keynest/ui/screens/card_details.dart';
import 'package:keynest/ui/screens/cards_tab.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/note_details.dart';
import 'package:keynest/ui/screens/notes_tab.dart';
import 'package:keynest/ui/screens/password_list.dart';
import 'package:keynest/ui/screens/records_tab.dart';
import 'package:keynest/ui/widgets/keynest_header.dart';
import 'package:keynest/ui/widgets/keynest_nav_bar.dart';
import 'package:keynest/ui/widgets/keynest_tab_navigation_handler.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:provider/provider.dart';

class KeyNestHomeShell extends StatefulWidget {
  const KeyNestHomeShell({
    super.key,
    this.onEntrySelected,
    this.selectedEntry,
    this.isDesktopMaster = false,
    this.onAddNewItem,
    this.onTabCountChanged,
  });

  static const routeSettings = RouteSettings(name: '/home');

  static Future<void> openEntry(
    BuildContext context,
    KdbxEntry entry, {
    bool isNew = false,
  }) async {
    if (isNew) {
      await Navigator.of(context).push(
        EntryDetailsScreen.route(entry: entry, isNew: true, isEditing: true),
      );
    } else {
      final itemType = KeyNestItemTypeHelper.getItemType(entry);
      if (itemType == KeyNestItemType.card) {
        await Navigator.of(context).push(CardDetailsScreen.route(entry: entry));
      } else if (itemType == KeyNestItemType.note) {
        await Navigator.of(context).push(NoteDetailsScreen.route(entry: entry));
      } else {
        await Navigator.of(context).push(
          EntryDetailsScreen.route(entry: entry, isEditing: false),
        );
      }
    }
    KeyNestVaultScope.instance.notifyScopeChanged();
  }

  static Widget phoneHomeShell(BuildContext context) {
    return KeyNestHomeShell(
      onEntrySelected: (entry, type) {
        if (type == EntrySelectionType.passiveHighlight) {
          return;
        }
        openEntry(
          context,
          entry,
          isNew: type == EntrySelectionType.newEntry,
        );
      },
    );
  }

  static Route<void> route({
    OnEntrySelected? onEntrySelected,
    KdbxEntry? selectedEntry,
    bool isDesktopMaster = false,
  }) => KeyNestPageRoute(
    settings: routeSettings,
    builder: (context) => onEntrySelected != null
        ? KeyNestHomeShell(
            onEntrySelected: onEntrySelected,
            selectedEntry: selectedEntry,
            isDesktopMaster: isDesktopMaster,
          )
        : phoneHomeShell(context),
  );

  final OnEntrySelected? onEntrySelected;
  final KdbxEntry? selectedEntry;
  final bool isDesktopMaster;
  final VoidCallback? onAddNewItem;

  /// Reports how many items the visible tab lists.
  final ValueChanged<int>? onTabCountChanged;

  @override
  State<KeyNestHomeShell> createState() => _KeyNestHomeShellState();
}

class _KeyNestHomeShellState extends State<KeyNestHomeShell>
    with TickerProviderStateMixin {
  int _currentTabIndex = 0;
  int? _animatingFromIndex;
  late final AnimationController _tabAnimationController;
  late final AnimationController _tabFadeController;
  late Animation<Offset> _incomingSlideAnimation;
  late Animation<Offset> _outgoingSlideAnimation;
  bool _isSelectionMode = false;
  final Map<int, int> _tabCounts = {};
  final Map<int, Widget> _tabPages = {};
  final Map<int, KeyNestTabNavigationHandler> _tabHandlers = {};
  late final Set<int> _activatedTabs;

  @override
  void initState() {
    super.initState();
    final initialTab = KeyNestVaultScope.instance.activeTabIndex ?? 0;
    _currentTabIndex = initialTab;
    _activatedTabs = {initialTab};
    _tabAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    );
    _tabFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 160),
      value: 1,
    );
    _incomingSlideAnimation = const AlwaysStoppedAnimation(Offset.zero);
    _outgoingSlideAnimation = const AlwaysStoppedAnimation(Offset.zero);
    _tabAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (mounted) {
          setState(() {
            _animatingFromIndex = null;
          });
        }
      }
    });
    KeyNestVaultScope.instance.addListener(_onVaultScopeChanged);
  }

  @override
  void dispose() {
    KeyNestVaultScope.instance.removeListener(_onVaultScopeChanged);
    _tabAnimationController.dispose();
    _tabFadeController.dispose();
    super.dispose();
  }

  void _onVaultScopeChanged() {
    if (mounted) {
      final scope = KeyNestVaultScope.instance;
      final targetTab = scope.activeTabIndex;

      if (targetTab != null) {
        _activatedTabs.add(targetTab);
        if (targetTab != _currentTabIndex) {
          _animateToTab(targetTab);
        }
      }
      setState(() {});
    }
  }

  void _updateTabCount(int tabIndex, int count) {
    _tabCounts[tabIndex] = count;
    if (tabIndex == _currentTabIndex) {
      widget.onTabCountChanged?.call(count);
    }
  }

  void _handleEntrySelected(KdbxEntry entry, EntrySelectionType type) {
    if (widget.onEntrySelected != null) {
      widget.onEntrySelected!(entry, type);
      return;
    }
    if (type == EntrySelectionType.passiveHighlight) {
      return;
    }
    KeyNestHomeShell.openEntry(
      context,
      entry,
      isNew: type == EntrySelectionType.newEntry,
    );
  }

  Future<void> _onFabPressed() async {
    if (widget.onAddNewItem != null) {
      widget.onAddNewItem!();
      return;
    }
    final kdbxBloc = context.read<KdbxBloc>();
    final scope = KeyNestVaultScope.instance;
    final t = switch (_currentTabIndex) {
      1 => KeyNestTab.records,
      2 => KeyNestTab.cards,
      3 => KeyNestTab.notes,
      4 => KeyNestTab.twoFactor,
      _ => KeyNestTab.secrets,
    };
    final activeVault =
        scope.getSelectedVault(kdbxBloc, t) ??
        kdbxBloc.openedFilesKdbx.firstOrNull;
    final activeFolder = (activeVault != null)
        ? KeyNestItemTypeHelper.folderForNewItem(
            scope.getCurrentFolder(kdbxBloc, t) ?? activeVault.body.rootGroup,
          )
        : null;

    switch (_currentTabIndex) {
      case 0: // Secrets
        final entry = kdbxBloc.createEntry(
          file: activeVault,
          group: activeFolder,
        );
        if (widget.onEntrySelected != null) {
          widget.onEntrySelected!(entry, EntrySelectionType.newEntry);
        } else {
          await Navigator.of(context).push(
            EntryDetailsScreen.route(entry: entry, isNew: true),
          );
        }
        break;
      case 1: // Records
        await Navigator.of(context).push(
          AddRecordCatalogScreen.route(
            initialFile: activeVault,
            initialGroup: activeFolder,
          ),
        );
        break;
      case 2: // Cards
        await Navigator.of(context).push(
          AddPaymentCardScreen.route(
            initialFile: activeVault,
            initialGroup: activeFolder,
          ),
        );
        break;
      case 3: // Notes
        await Navigator.of(context).push(
          NoteDetailsScreen.route(
            isEditing: true,
            initialFile: activeVault,
            initialGroup: activeFolder,
          ),
        );
        break;
      case 4: // 2FA
        await AuthenticatorTab.showAddOptions(
          context,
          initialFile: activeVault,
          initialGroup: activeFolder,
        );
        break;
    }
    if (mounted) {
      KeyNestVaultScope.instance.notifyScopeChanged();
      setState(() {});
    }
  }

  String _tabTitle() {
    final loc = context.loc;
    switch (_currentTabIndex) {
      case 0:
        return loc.homeTabSecrets;
      case 1:
        return loc.homeTabRecords;
      case 2:
        return loc.homeTabCards;
      case 3:
        return loc.homeTabNotes;
      case 4:
        return loc.homeTab2fa;
      default:
        return loc.homeTabSecrets;
    }
  }

  void _switchToTab(int index) {
    if (_currentTabIndex != index) {
      if (_isSelectionMode) {
        _isSelectionMode = false;
      }
      _animateToTab(index);
      KeyNestVaultScope.instance.setActiveTab(index);
    }
  }

  void _animateToTab(int targetIndex) {
    if (targetIndex == _currentTabIndex && _animatingFromIndex == null) {
      return;
    }
    final fromIndex = _currentTabIndex;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    // On a desktop, sliding whole panes on every tab click reads as lag.
    if (reduceMotion || widget.isDesktopMaster) {
      _tabAnimationController.stop();
      setState(() {
        _activatedTabs.add(targetIndex);
        _currentTabIndex = targetIndex;
        _animatingFromIndex = null;
      });
      // A short fade instead, so that the new list does not just pop in.
      if (!reduceMotion) {
        _tabFadeController.forward(from: 0.35);
      }
      final count = _tabCounts[targetIndex];
      if (count != null) {
        widget.onTabCountChanged?.call(count);
      }
      return;
    }

    final slideFromRight = targetIndex > fromIndex;
    _tabAnimationController.stop();

    final curvedAnimation = CurvedAnimation(
      parent: _tabAnimationController,
      curve: KeyNestTokens.fastOutSlowIn,
    );

    _outgoingSlideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(slideFromRight ? -1.0 : 1.0, 0.0),
    ).animate(curvedAnimation);

    _incomingSlideAnimation = Tween<Offset>(
      begin: Offset(slideFromRight ? 1.0 : -1.0, 0.0),
      end: Offset.zero,
    ).animate(curvedAnimation);

    _activatedTabs.add(targetIndex);

    setState(() {
      _animatingFromIndex = fromIndex;
      _currentTabIndex = targetIndex;
    });

    _tabAnimationController.forward(from: 0.0);
  }

  Widget _buildTabItem(int index, Widget child) {
    if (!_activatedTabs.contains(index)) {
      return const SizedBox.shrink();
    }
    final isCurrent = index == _currentTabIndex;
    final isOutgoing = index == _animatingFromIndex;
    final isVisible = isCurrent || isOutgoing;

    // A hidden tab keeps its last widget. It listens to the vault itself, so
    // it stays current without rebuilding along with the shell. Only the 2FA
    // tab must be told that it is no longer active, to stop its timer.
    final last = _tabPages[index];
    final mustDeactivate =
        last is AuthenticatorTab &&
        (last.isActive ?? false) &&
        index != _currentTabIndex;
    final page = isVisible || last == null || mustDeactivate ? child : last;
    _tabPages[index] = page;

    // Always the same wrappers: adding them only while a tab slides would
    // throw the page away and build it again at both ends of the animation.
    const atRest = AlwaysStoppedAnimation(Offset.zero);
    final content = SlideTransition(
      position: isOutgoing
          ? _outgoingSlideAnimation
          : isCurrent && _animatingFromIndex != null
          ? _incomingSlideAnimation
          : atRest,
      child: FadeTransition(
        opacity: isCurrent && widget.isDesktopMaster
            ? _tabFadeController
            : kAlwaysCompleteAnimation,
        child: _KeepAlivePage(
          key: PageStorageKey<String>('keynest_tab_page_$index'),
          child: page,
        ),
      ),
    );

    return Offstage(
      offstage: !isVisible,
      child: TickerMode(
        enabled: isVisible,
        child: content,
      ),
    );
  }

  bool _canShellPop(KdbxBloc kdbxBloc) {
    final handler = _tabHandlers[_currentTabIndex];
    // (1) Exit multi-selection
    if (handler?.isSelectionActive() == true) {
      return false;
    }
    // (2) Clear active search
    if (handler?.isSearchActive() == true) {
      return false;
    }
    // (3) Clear folder / Trash / category / favorites filter
    final scope = KeyNestVaultScope.instance;
    final selectedVault = scope.getSelectedVault(kdbxBloc);
    final currentFolder = (selectedVault != null)
        ? scope.getCurrentFolder(kdbxBloc)
        : null;
    final isInsideSubfolder =
        selectedVault != null &&
        currentFolder != null &&
        currentFolder != selectedVault.body.rootGroup;
    final isInsideTrash =
        currentFolder != null &&
        KeyNestItemTypeHelper.isTrashOrRecycleBin(currentFolder);
    final hasCategoryFilter = scope.selectedCategory != null;
    final hasFavoritesFilter = scope.favoritesOnly;

    if (isInsideSubfolder ||
        isInsideTrash ||
        hasCategoryFilter ||
        hasFavoritesFilter) {
      return false;
    }
    // (4) Switch from Cards/Notes/Authenticator to Records, and from Records to Secrets
    if (_currentTabIndex != 0) {
      return false;
    }
    // (5) Only then lock/exit
    return true;
  }

  void _handleShellBack(KdbxBloc kdbxBloc) {
    final handler = _tabHandlers[_currentTabIndex];

    // (1) Exit multi-selection
    if (handler?.isSelectionActive() == true) {
      handler!.exitSelection();
      return;
    }

    // (2) Clear active search
    if (handler?.isSearchActive() == true) {
      handler!.clearSearch();
      return;
    }

    // (3) Clear folder / Trash / category / favorites filter
    final scope = KeyNestVaultScope.instance;
    final selectedVault = scope.getSelectedVault(kdbxBloc);
    final currentFolder = (selectedVault != null)
        ? scope.getCurrentFolder(kdbxBloc)
        : null;
    final isInsideSubfolder =
        selectedVault != null &&
        currentFolder != null &&
        currentFolder != selectedVault.body.rootGroup;
    final isInsideTrash =
        currentFolder != null &&
        KeyNestItemTypeHelper.isTrashOrRecycleBin(currentFolder);
    final hasCategoryFilter = scope.selectedCategory != null;
    final hasFavoritesFilter = scope.favoritesOnly;

    if (isInsideSubfolder) {
      final parent = currentFolder.parent ?? selectedVault.body.rootGroup;
      scope.setCurrentFolder(parent);
      return;
    }
    if (isInsideTrash) {
      if (selectedVault != null) {
        scope.setCurrentFolder(selectedVault.body.rootGroup);
      }
      return;
    }
    if (hasCategoryFilter) {
      scope.setSelectedCategory(null);
      return;
    }
    if (hasFavoritesFilter) {
      scope.setFavoritesOnly(false);
      return;
    }

    // (4) Switch from any secondary tab back to Secrets (home tab 0)
    if (_currentTabIndex != 0) {
      _switchToTab(0); // Secrets
      return;
    }

    // (5) Only then lock/exit
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();

    return PopScope(
      canPop: _canShellPop(kdbxBloc),
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          return;
        }
        _handleShellBack(kdbxBloc);
      },
      child: Scaffold(
        backgroundColor: KeyNestTokens.listPane(isDark),
        body: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Top Header: User avatar/tab icon, Title, Subtitle, Lock, Settings
                  if (!widget.isDesktopMaster)
                    KeyNestHeader(
                      title: _tabTitle(),
                      onAdd: null,
                    ),

                  // Tab Content with smooth direct slide transitions without flashing
                  Expanded(
                    child: ClipRect(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Tab 0: Secrets (Passwords)
                          _buildTabItem(
                            0,
                            _activatedTabs.contains(0)
                                ? PasswordList(
                                    selectedEntry: widget.selectedEntry,
                                    onEntrySelected: _handleEntrySelected,
                                    embedded: true,
                                    onCountChanged: (count) =>
                                        _updateTabCount(0, count),
                                    onSelectionModeChanged: (isSelecting) {
                                      if (_isSelectionMode != isSelecting) {
                                        setState(() {
                                          _isSelectionMode = isSelecting;
                                        });
                                      }
                                    },
                                    onRegisterNavigationHandler: (h) =>
                                        _tabHandlers[0] = h,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          // Tab 1: Records
                          _buildTabItem(
                            1,
                            _activatedTabs.contains(1)
                                ? RecordsTab(
                                    selectedEntry: widget.selectedEntry,
                                    onAddNewItem: widget.onAddNewItem,
                                    onEntrySelected:
                                        widget.onEntrySelected != null
                                        ? (entry) => _handleEntrySelected(
                                            entry,
                                            EntrySelectionType.activeOpen,
                                          )
                                        : null,
                                    onCountChanged: (count) =>
                                        _updateTabCount(1, count),
                                    onRegisterNavigationHandler: (h) =>
                                        _tabHandlers[1] = h,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          // Tab 2: Cards
                          _buildTabItem(
                            2,
                            _activatedTabs.contains(2)
                                ? CardsTab(
                                    selectedEntry: widget.selectedEntry,
                                    onAddNewItem: widget.onAddNewItem,
                                    onEntrySelected:
                                        widget.onEntrySelected != null
                                        ? (entry) => _handleEntrySelected(
                                            entry,
                                            EntrySelectionType.activeOpen,
                                          )
                                        : null,
                                    onCountChanged: (count) =>
                                        _updateTabCount(2, count),
                                    onRegisterNavigationHandler: (h) =>
                                        _tabHandlers[2] = h,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          // Tab 3: Notes
                          _buildTabItem(
                            3,
                            _activatedTabs.contains(3)
                                ? NotesTab(
                                    selectedEntry: widget.selectedEntry,
                                    onAddNewItem: widget.onAddNewItem,
                                    onEntrySelected:
                                        widget.onEntrySelected != null
                                        ? (entry) => _handleEntrySelected(
                                            entry,
                                            EntrySelectionType.activeOpen,
                                          )
                                        : null,
                                    onCountChanged: (count) =>
                                        _updateTabCount(3, count),
                                    onRegisterNavigationHandler: (h) =>
                                        _tabHandlers[3] = h,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          // Tab 4: 2FA
                          _buildTabItem(
                            4,
                            _activatedTabs.contains(4)
                                ? AuthenticatorTab(
                                    isActive: _currentTabIndex == 4,
                                    selectedEntry: widget.selectedEntry,
                                    onAddNewItem: widget.onAddNewItem,
                                    onEntrySelected:
                                        widget.onEntrySelected != null
                                        ? (entry) => _handleEntrySelected(
                                            entry,
                                            EntrySelectionType.activeOpen,
                                          )
                                        : null,
                                    onCountChanged: (count) =>
                                        _updateTabCount(4, count),
                                    onRegisterNavigationHandler: (h) =>
                                        _tabHandlers[4] = h,
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton:
            (widget.isDesktopMaster ||
                (_currentTabIndex == 0 && _isSelectionMode))
            ? null
            : FloatingActionButton(
                tooltip: context.loc.homeAddItem,
                onPressed: _onFabPressed,
                child: const Icon(KeyNestSymbols.add, size: 28),
              ),
        bottomNavigationBar: widget.isDesktopMaster
            ? null
            : ColoredBox(
                // Shows at the rounded corners of the bar, which join the
                // selection toolbar when that is open.
                color: _currentTabIndex == 0 && _isSelectionMode
                    ? KeyNestTokens.segment(isDark)
                    : KeyNestTokens.listPane(isDark),
                child: KeyNestBottomNav(
                  currentIndex: _currentTabIndex,
                  counts: _tabCounts,
                  onTap: _switchToTab,
                ),
              ),
      ),
    );
  }
}

class _KeepAlivePage extends StatefulWidget {
  const _KeepAlivePage({super.key, required this.child});
  final Widget child;

  @override
  State<_KeepAlivePage> createState() => _KeepAlivePageState();
}

class _KeepAlivePageState extends State<_KeepAlivePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
