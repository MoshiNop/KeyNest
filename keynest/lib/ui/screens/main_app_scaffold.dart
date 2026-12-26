import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/main.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/add_record_catalog.dart';
import 'package:keynest/ui/screens/authenticator_tab.dart';
import 'package:keynest/ui/screens/card_details.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/keynest_home_shell.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/note_details.dart';
import 'package:keynest/ui/screens/password_list.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:keynest/ui/widgets/keyboard_handler.dart';
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_desktop_nav_rail.dart';
import 'package:keynest/ui/widgets/keynest_lock.dart';
import 'package:keynest/ui/widgets/keynest_nav_bar.dart';
import 'package:keynest/ui/widgets/keynest_search_bar.dart';
import 'package:keynest/ui/widgets/keynest_top_chips_bar.dart';
import 'package:keynest/ui/widgets/utils/back_button_navigator_delegate.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

final _logger = Logger('main_app_scaffold');

class MainAppScaffold extends StatelessWidget {
  static Route<void> route() => PageRouteBuilder<void>(
    settings: const RouteSettings(name: '/main'),
    pageBuilder: (context, animation, secondaryAnimation) => MainAppScaffold(),
    transitionDuration: const Duration(milliseconds: 180),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );

  @override
  Widget build(BuildContext context) {
    final systemWideShortcuts = context.select<AppData, bool>(
      (appData) => appData.systemWideShortcuts,
    );
    // By the shortest side: rotating a phone must not swap the navigator and
    // with it throw away the open form.
    if (KeyNestPlatform.isDesktopOrWeb ||
        MediaQuery.sizeOf(context).shortestSide >= Breakpoints.TABLET_WIDTH) {
      return KeyboardHandler(
        systemWideShortcuts: systemWideShortcuts,
        child: MainAppTabletScaffold(),
      );
    }
    return KeyboardHandler(
      systemWideShortcuts: systemWideShortcuts,
      child: BackButtonNavigatorDelegate(
        observers: [
          AnalyticsNavigatorObserver(Provider.of<Analytics>(context)),
        ],
        onGenerateRoute: null,
        onGenerateInitialRoutes: (navigator, initialRoute) => [
          KeyNestHomeShell.route(),
        ],
      ),
    );
  }
}

class MainAppTabletScaffold extends StatefulWidget {
  @override
  _MainAppTabletScaffoldState createState() => _MainAppTabletScaffoldState();
}

/// Workaround for the search text field losing focus when pushing
/// a second route.
/// https://github.com/flutter/flutter/issues/53441
class FocusWorkaroundPageRoute<T> extends MaterialPageRoute<T> {
  FocusWorkaroundPageRoute({
    super.settings,
    required super.builder,
    this.focusNode,
  });

  final FocusNode? focusNode;

  @override
  void install() {
    super.install();
    _logger.fine('focusNode: $focusNode');
    focusNode!.addListener(_changedFocus);
  }

  void _changedFocus() {
    _logger.finest(
      'Changed focus. ${focusNode!.hasFocus} --- isCurrent:$isCurrent',
    );
    if (!focusNode!.hasFocus) {
      focusNode!.requestFocus();
    }
  }

  @override
  TickerFuture didPush() {
    final ret = super.didPush();
    ret.then((value) {
      focusNode!.removeListener(_changedFocus);
    });
    return ret;
  }
}

class _DetailPaneRouteObserver extends NavigatorObserver {
  _DetailPaneRouteObserver({required this.onPoppedToRoot});
  final VoidCallback onPoppedToRoot;

  /// Pages on top of the empty state.
  int depth = 0;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (!route.isFirst) {
      depth++;
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    depth--;
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    depth--;
    if (previousRoute?.isFirst == true) {
      onPoppedToRoot();
    }
  }
}

class _MainAppTabletScaffoldState extends State<MainAppTabletScaffold> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  final GlobalKey<NavigatorState> _masterNavigatorKey = GlobalKey();
  final GlobalKey _masterPaneKey = GlobalKey();
  final GlobalKey _detailPaneKey = GlobalKey();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final List<KdbxEntry> _history = [];
  int _historyIndex = -1;
  KdbxEntry? _selectedEntry;

  /// The selected entry was opened from Trash, so being in there does not mean
  /// that it has just been deleted.
  bool _isTrashedSelection = false;
  final ValueNotifier<double> _listPaneWidth = ValueNotifier(340);
  Map<int, int>? _sidebarCounts;
  String _lastSearchQuery = '';
  int _listedCount = 0;
  int _activeRailIndex = 0;
  bool _isNarrowLayout = false;
  late final _DetailPaneRouteObserver _detailPaneObserver;

  Future<bool> _confirmDiscardActiveDetailIfNeeded() async {
    return KeyNestDetailPaneGuard.confirmDiscardInSubtree(
      _navigatorKey.currentContext,
    );
  }

  @override
  void initState() {
    super.initState();
    _detailPaneObserver = _DetailPaneRouteObserver(
      onPoppedToRoot: () {
        if (mounted) {
          setState(() => _selectedEntry = null);
        }
      },
    );
    _activeRailIndex = KeyNestVaultScope.instance.activeTabIndex ?? 0;
    _searchController.text = KeyNestVaultScope.instance.searchQuery;
    KeyNestVaultScope.instance.addListener(_onVaultScopeChanged);
  }

  @override
  void dispose() {
    KeyNestVaultScope.instance.removeListener(_onVaultScopeChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    _listPaneWidth.dispose();
    super.dispose();
  }

  void _onVaultScopeChanged() {
    final idx = KeyNestVaultScope.instance.activeTabIndex;
    if (idx != null && idx != _activeRailIndex) {
      _activeRailIndex = idx;
    }
    final q = KeyNestVaultScope.instance.searchQuery;
    if (_searchController.text != q) {
      _searchController.text = q;
    }
    // Typing in the search field does not change what the vault contains.
    if (q == _lastSearchQuery) {
      _sidebarCounts = null;
    }
    _lastSearchQuery = q;

    if (_selectedEntry != null &&
        ((!_isTrashedSelection &&
                KeyNestItemTypeHelper.isEntryInTrash(_selectedEntry!)) ||
            _selectedEntry!.parent == null)) {
      _selectedEntry = null;
      _dropDeletedHistory();
      _closeDetailPane();
    }

    if (mounted) {
      setState(() {});
    }
  }

  void _dropDeletedHistory() {
    for (var i = _history.length - 1; i >= 0; i--) {
      final entry = _history[i];
      if (entry.parent == null || KeyNestItemTypeHelper.isEntryInTrash(entry)) {
        _history.removeAt(i);
        if (i <= _historyIndex) {
          _historyIndex--;
        }
      }
    }
  }

  void _closeDetailPane() {
    _navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  void _select(KdbxEntry? entry) {
    _selectedEntry = entry;
    _isTrashedSelection =
        entry != null && KeyNestItemTypeHelper.isEntryInTrash(entry);
  }

  Future<void> _navigateToEntry(
    KdbxEntry? entry, {
    bool isNew = false,
    bool checkUnsaved = true,
  }) async {
    if (checkUnsaved) {
      final canDiscard = await _confirmDiscardActiveDetailIfNeeded();
      if (!canDiscard || !mounted) {
        return;
      }
    }
    if (entry != null &&
        (_historyIndex < 0 ||
            _historyIndex >= _history.length ||
            _history[_historyIndex] != entry)) {
      if (_historyIndex >= 0 && _historyIndex < _history.length - 1) {
        _history.removeRange(_historyIndex + 1, _history.length);
      }
      _history.add(entry);
      _historyIndex = _history.length - 1;
    }
    setState(() => _select(entry));

    if (entry != null) {
      _navigatorKey.currentState?.pushAndRemoveUntil(
        _routeForEntry(entry, isNew),
        (route) => route.isFirst,
      );
    } else {
      _closeDetailPane();
    }
  }

  bool get _canGoBack {
    if (_isNarrowLayout) {
      return Navigator.of(context).canPop();
    }
    return _detailPaneObserver.depth > 0 || _historyIndex >= 0;
  }

  bool get _canGoForward =>
      !_isNarrowLayout && _historyIndex < _history.length - 1;

  Future<void> _navigateBack() async {
    if (_isNarrowLayout) {
      // maybePop, so that a form can ask about unsaved changes.
      await Navigator.of(context).maybePop();
      return;
    }
    if (_detailPaneObserver.depth > 1) {
      await _navigatorKey.currentState?.maybePop();
      return;
    }
    // With nothing selected, the entry at the index was closed or a form for
    // a new item covers it: go back to it rather than past it.
    await _goToHistory(
      _selectedEntry == null ? _historyIndex : _historyIndex - 1,
    );
  }

  Future<void> _navigateForward() => _goToHistory(_historyIndex + 1);

  /// Shows the entry at [index] of the history, or the empty pane for -1.
  Future<void> _goToHistory(int index) async {
    if (index >= _history.length ||
        !await _confirmDiscardActiveDetailIfNeeded() ||
        !mounted) {
      return;
    }
    if (index < 0) {
      setState(() {
        _historyIndex = -1;
        _select(null);
      });
      _closeDetailPane();
      return;
    }
    setState(() {
      _historyIndex = index;
      _select(_history[index]);
    });
    await _navigatorKey.currentState?.pushAndRemoveUntil(
      _routeForEntry(_history[index], false),
      (route) => route.isFirst,
    );
  }

  Future<void> _handleAddNewItem() async {
    final kdbxBloc = context.read<KdbxBloc>();
    final scope = KeyNestVaultScope.instance;
    final activeVault =
        scope.getSelectedVault(kdbxBloc) ??
        kdbxBloc.openedFilesKdbx.firstOrNull;
    final activeFolder = (activeVault != null)
        ? KeyNestItemTypeHelper.folderForNewItem(
            scope.getCurrentFolder(kdbxBloc) ?? activeVault.body.rootGroup,
          )
        : null;

    final currentTab = scope.activeTabIndex ?? _activeRailIndex;

    if (_isNarrowLayout) {
      switch (currentTab) {
        case 2: // Cards tab
          Navigator.of(context).push(
            AddPaymentCardScreen.route(
              initialFile: activeVault,
              initialGroup: activeFolder,
            ),
          );
          break;
        case 3: // Notes tab
          Navigator.of(context).push(
            NoteDetailsScreen.route(
              isEditing: true,
              initialFile: activeVault,
              initialGroup: activeFolder,
            ),
          );
          break;
        case 1: // Records tab
          final result = await Navigator.of(context).push<dynamic>(
            AddRecordCatalogScreen.route(
              initialFile: activeVault,
              initialGroup: activeFolder,
            ),
          );
          if (result is KdbxEntry && mounted) {
            Navigator.of(context).push(
              EntryDetailsScreen.route(entry: result, isNew: true),
            );
          }
          break;
        case 4: // Authenticator tab
          await AuthenticatorTab.showAddOptions(
            context,
            initialFile: activeVault,
            initialGroup: activeFolder,
          );
          break;
        case 0: // Secrets tab
        default:
          final newEntry = kdbxBloc.createEntry(
            file: activeVault,
            group: activeFolder,
          );
          Navigator.of(context).push(
            EntryDetailsScreen.route(entry: newEntry, isNew: true),
          );
          break;
      }
      return;
    }

    final canDiscard = await _confirmDiscardActiveDetailIfNeeded();
    if (!canDiscard || !mounted) {
      return;
    }

    switch (currentTab) {
      case 2: // Cards tab
        _navigatorKey.currentState?.pushAndRemoveUntil(
          AddPaymentCardScreen.route(
            initialFile: activeVault,
            initialGroup: activeFolder,
            onSaved: (savedEntry) {
              _navigateToEntry(savedEntry, isNew: false, checkUnsaved: false);
            },
          ),
          (route) => route.isFirst,
        );
        setState(() {
          _selectedEntry = null;
        });
        break;
      case 3: // Notes tab
        _navigatorKey.currentState?.pushAndRemoveUntil(
          NoteDetailsScreen.route(
            isEditing: true,
            initialFile: activeVault,
            initialGroup: activeFolder,
            onSaved: (savedEntry) {
              _navigateToEntry(savedEntry, isNew: false, checkUnsaved: false);
            },
          ),
          (route) => route.isFirst,
        );
        setState(() {
          _selectedEntry = null;
        });
        break;
      case 1: // Records tab
        final result = await Navigator.of(context).push<dynamic>(
          AddRecordCatalogScreen.route(
            initialFile: activeVault,
            initialGroup: activeFolder,
          ),
        );
        if (result is KdbxEntry) {
          await _navigateToEntry(result, isNew: true, checkUnsaved: false);
        }
        break;
      case 4: // Authenticator tab
        await AuthenticatorTab.showAddOptions(
          context,
          initialFile: activeVault,
          initialGroup: activeFolder,
          onSaved: (savedEntry) {
            _navigateToEntry(savedEntry, isNew: false, checkUnsaved: false);
          },
        );
        break;
      case 0: // Secrets tab
      default:
        final newEntry = kdbxBloc.createEntry(
          file: activeVault,
          group: activeFolder,
        );
        await _navigateToEntry(newEntry, isNew: true, checkUnsaved: false);
        break;
    }
  }

  Route<void> _routeForEntry(KdbxEntry entry, bool isNew) {
    final type = KeyNestItemTypeHelper.getItemType(entry);
    switch (type) {
      case KeyNestItemType.card:
        return CardDetailsScreen.route(entry: entry);
      case KeyNestItemType.note:
        return NoteDetailsScreen.route(entry: entry, isEditing: isNew);
      case KeyNestItemType.record:
      case KeyNestItemType.login:
      case KeyNestItemType.twoFactor:
        return EntryDetailsScreen.route(entry: entry, isNew: isNew);
    }
  }

  Widget _buildSplitterHandle(bool isDark, double maxWidth) {
    return _SplitterHandle(
      isDark: isDark,
      onDrag: (delta) => _listPaneWidth.value = (_listPaneWidth.value + delta)
          .clamp(_minListWidth, maxWidth),
    );
  }

  static const double _minListWidth = 280;
  static const double _minDetailWidth = 380;

  /// Item totals per type for the sidebar. Recomputed only after the vault or
  /// its scope changed, not on every rebuild.
  Map<int, int> _countsFor(KdbxBloc kdbxBloc) {
    final cached = _sidebarCounts;
    if (cached != null) {
      return cached;
    }
    final scope = KeyNestVaultScope.instance;
    final perFile = <KdbxFile, List<int>>{};
    List<int> countFile(KdbxFile file) => perFile.putIfAbsent(file, () {
      final counts = List.filled(5, 0);
      for (final entry in file.body.rootGroup.getAllEntries()) {
        if (KeyNestItemTypeHelper.isEntryInTrash(entry)) {
          continue;
        }
        counts[0]++;
        switch (KeyNestItemTypeHelper.getItemType(entry)) {
          case KeyNestItemType.record:
            counts[1]++;
          case KeyNestItemType.card:
            counts[2]++;
          case KeyNestItemType.note:
            counts[3]++;
          case KeyNestItemType.login:
          case KeyNestItemType.twoFactor:
            break;
        }
        if (EntryTotpHelper.hasTotp(entry)) {
          counts[4]++;
        }
      }
      return counts;
    });
    const tabs = [
      KeyNestTab.secrets,
      KeyNestTab.records,
      KeyNestTab.cards,
      KeyNestTab.notes,
      KeyNestTab.twoFactor,
    ];
    final result = <int, int>{};
    for (var i = 0; i < tabs.length; i++) {
      final vault = scope.getSelectedVault(kdbxBloc, tabs[i]);
      final files = vault != null ? [vault] : kdbxBloc.openedFilesKdbx;
      // With one vault open, Secrets lists its root and leaves folders to the
      // folder list; the other types always span all folders.
      result[i] = i == 0 && vault != null
          ? vault.body.rootGroup.entries
                .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
                .length
          : files.fold(0, (sum, file) => sum + countFile(file)[i]);
    }
    return _sidebarCounts = result;
  }

  /// Vault whose folders the sidebar lists: the selected one, or the only one.
  KdbxFile? _sidebarVault(KdbxBloc kdbxBloc) {
    final selected = KeyNestVaultScope.instance.getSelectedVault(kdbxBloc);
    if (selected != null) {
      return selected;
    }
    final opened = kdbxBloc.openedFilesKdbx;
    return opened.length == 1 ? opened.first : null;
  }

  String _vaultLabel(KdbxBloc kdbxBloc) {
    final vault = _sidebarVault(kdbxBloc);
    return vault == null
        ? context.loc.mainAllVaults
        : KeyNestVaultScope.cleanVaultName(kdbxBloc, vault);
  }

  String _searchHint(KdbxBloc kdbxBloc) {
    final loc = context.loc;
    final vault = _sidebarVault(kdbxBloc);
    return vault == null
        ? loc.mainSearchAllVaultsHint
        : loc.mainSearchVaultHint(
            KeyNestVaultScope.cleanVaultName(kdbxBloc, vault),
          );
  }

  List<KeyNestSidebarFolder> _sidebarFolders(KdbxBloc kdbxBloc) {
    final loc = context.loc;
    final scope = KeyNestVaultScope.instance;
    final vault = _sidebarVault(kdbxBloc);
    if (vault == null) {
      return const [];
    }
    final root = vault.body.rootGroup;
    final current = scope.getCurrentFolder(kdbxBloc) ?? root;
    bool containsCurrent(KdbxGroup group) {
      for (KdbxGroup? g = current; g != null; g = g.parent) {
        if (g == group) {
          return true;
        }
      }
      return false;
    }

    final groups = KeyNestItemTypeHelper.sortGroupsWithTrashLast(
      root.groups.where(
        (g) =>
            g == vault.recycleBin ||
            !KeyNestItemTypeHelper.isTrashOrRecycleBin(g),
      ),
    );
    return [
      for (final group in groups)
        KeyNestSidebarFolder(
          name: group.name.get() ?? loc.commonFolder,
          isTrash: KeyNestItemTypeHelper.isTrashOrRecycleBin(group),
          isSelected: containsCurrent(group),
          // Clicking the open folder again returns to the vault root.
          onTap: () => scope.setSelectedVaultAndFolder(
            kdbxBloc,
            vault,
            current == group ? root : group,
            targetTab: scope.activeTabIndex ?? _activeRailIndex,
            tab: scope.currentActiveTab,
          ),
        ),
    ];
  }

  /// Leaves the open folder when the active item type is clicked again.
  void _resetFolder() {
    final scope = KeyNestVaultScope.instance;
    final kdbxBloc = context.read<KdbxBloc>();
    final vault = scope.getSelectedVault(kdbxBloc);
    final folder = scope.getCurrentFolder(kdbxBloc);
    if (vault != null && folder != null && folder != vault.body.rootGroup) {
      scope.setCurrentFolder(vault.body.rootGroup);
    }
  }

  void _onEntrySelected(KdbxEntry entry, EntrySelectionType type) {
    if (KeyNestPlatform.isDesktopOrWeb && _isNarrowLayout) {
      if (type == EntrySelectionType.passiveHighlight) {
        setState(() => _select(entry));
        return;
      }
      if (_historyIndex >= 0 && _historyIndex < _history.length - 1) {
        _history.removeRange(_historyIndex + 1, _history.length);
      }
      _history.add(entry);
      _historyIndex = _history.length - 1;
      setState(() => _select(entry));
      Navigator.of(context)
          .push(
            _routeForEntry(entry, type == EntrySelectionType.newEntry),
          )
          .then((_) {
            if (mounted) {
              setState(() => _selectedEntry = null);
            }
          });
      return;
    }

    if (type == EntrySelectionType.passiveHighlight) {
      // Highlighting a search result must not get in the way of an open form.
      if (_selectedEntry != entry &&
          KeyNestDetailPaneGuard.findActiveInSubtree(
                _navigatorKey.currentContext,
              ) ==
              null) {
        _navigateToEntry(entry, isNew: false);
      }
      return;
    }

    // Active user selection or new entry: always navigate so clicking a previously viewed entry reopens it
    _navigateToEntry(entry, isNew: type == EntrySelectionType.newEntry);
  }

  Widget _buildDesktopTopBar(
    BuildContext context,
    bool isDark, {
    bool isNarrow = false,
    bool isVeryNarrow = false,
  }) {
    final loc = context.loc;
    final canGoBack = _canGoBack;
    final canGoForward = _canGoForward;

    return Container(
      height: 64,
      padding: EdgeInsets.only(
        left: isNarrow ? 12 : 4,
        right: isNarrow ? 12 : KeyNestTokens.paneGap + 4,
      ),
      child: Row(
        children: [
          KeyNestRowAction(
            icon: KeyNestSymbols.arrowBack,
            tooltip: loc.commonBack,
            onPressed: canGoBack ? _navigateBack : null,
          ),
          KeyNestRowAction(
            icon: KeyNestSymbols.arrowForward,
            tooltip: loc.mainForward,
            onPressed: canGoForward ? _navigateForward : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: _DesktopSearchField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  hintText: _searchHint(context.watch<KdbxBloc>()),
                  isDark: isDark,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          if (isNarrow)
            IconButton.filled(
              onPressed: _handleAddNewItem,
              icon: const Icon(KeyNestSymbols.add, size: 22),
              tooltip: loc.mainNewItem,
              style: IconButton.styleFrom(
                backgroundColor: KeyNestTokens.primaryColorFor(isDark),
                foregroundColor: isDark
                    ? KeyNestPalette.onPrimaryDark
                    : Colors.white,
                fixedSize: const Size.square(44),
              ),
            )
          else
            Tooltip(
              message: loc.mainNewItemShortcut,
              child: FilledButton.icon(
                onPressed: _handleAddNewItem,
                icon: const Icon(KeyNestSymbols.add, size: 20),
                label: Text(loc.mainNewItemButton),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(64, 52),
                  padding: const EdgeInsets.fromLTRB(16, 0, 22, 0),
                ),
              ),
            ),
          if (isNarrow) ...[
            const SizedBox(width: 4),
            if (isVeryNarrow)
              PopupMenuButton<VoidCallback>(
                icon: const Icon(KeyNestSymbols.moreVert, size: 20),
                tooltip: loc.mainMoreActions,
                padding: EdgeInsets.zero,
                onSelected: (action) => action(),
                itemBuilder: (ctx) => [
                  _overflowItem(
                    KeyNestSymbols.inventory2,
                    loc.homeManageVaults,
                    () => Navigator.of(
                      context,
                    ).push(KeyNestVaultManagerScreen.route()),
                  ),
                  _overflowItem(
                    KeyNestSymbols.settings,
                    loc.preferenceTitle,
                    () => Navigator.of(context).push(PreferencesScreen.route()),
                  ),
                  _overflowItem(
                    KeyNestSymbols.lock,
                    loc.homeLockVault,
                    () => keyNestLockVaults(context),
                  ),
                ],
              )
            else ...[
              KeyNestRowAction(
                icon: KeyNestSymbols.inventory2,
                tooltip: loc.homeManageVaults,
                onPressed: () => Navigator.of(
                  context,
                ).push(KeyNestVaultManagerScreen.route()),
              ),
              KeyNestRowAction(
                icon: KeyNestSymbols.settings,
                tooltip: loc.preferenceTitle,
                onPressed: () =>
                    Navigator.of(context).push(PreferencesScreen.route()),
              ),
              KeyNestRowAction(
                icon: KeyNestSymbols.lock,
                tooltip: loc.homeLockVault,
                onPressed: () => keyNestLockVaults(context),
              ),
            ],
          ],
        ],
      ),
    );
  }

  PopupMenuItem<VoidCallback> _overflowItem(
    IconData icon,
    String label,
    VoidCallback action,
  ) => PopupMenuItem(
    value: action,
    height: 40,
    child: Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Text(label),
      ],
    ),
  );

  static List<String> _tabTitles(AppLocalizations loc) => [
    loc.homeTabSecrets,
    loc.homeTabRecords,
    loc.homeTabCards,
    loc.homeTabNotes,
    loc.homeTab2fa,
  ];

  /// Title, count and filters above the list.
  Widget _buildListToolbar(
    BuildContext context,
    bool isDark, {
    required bool showVaultPicker,
  }) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final scope = KeyNestVaultScope.instance;
    final currentTab = scope.activeTabIndex ?? _activeRailIndex;
    final theme = Theme.of(context);
    final category = scope.selectedCategory;
    final hasFilter = category != null || scope.favoritesOnly;

    return Padding(
      // Title and glyphs stand on the same lines as those of the rows below.
      padding: EdgeInsets.fromLTRB(showVaultPicker ? 12 : 24, 16, 18, 12),
      child: SizedBox(
        height: 36,
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: showVaultPicker
                        ? Builder(
                            builder: (chipCtx) => _ToolbarTextButton(
                              label: _vaultLabel(kdbxBloc),
                              tooltip: loc.homeSwitchVault,
                              isActive: false,
                              onTap: () => _showVaultPicker(chipCtx),
                            ),
                          )
                        : Text(
                            _tabTitles(loc)[currentTab.clamp(0, 4)],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.headlineSmall,
                          ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$_listedCount',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: KeyNestTokens.textTertiaryFor(isDark),
                    ),
                  ),
                ],
              ),
            ),
            if (currentTab == 0)
              Builder(
                builder: (chipCtx) => _ToolbarTextButton(
                  label: category == null
                      ? loc.commonCategory
                      : storedNameLabel(loc, category),
                  tooltip: loc.mainFilterByCategory,
                  isActive: category != null,
                  onTap: () async {
                    final cat = await KeyNestCategoryPicker.show(
                      chipCtx,
                      selectedCategory: scope.selectedCategory,
                    );
                    // Closing the menu without a choice keeps the filter.
                    if (cat != null) {
                      scope.setSelectedCategory(cat == 'All' ? null : cat);
                    }
                  },
                ),
              ),
            Builder(
              builder: (chipCtx) => KeyNestRowAction(
                icon: KeyNestSymbols.swapVert,
                tooltip: KeyNestTopChipsBar.sortLabel(loc, scope.sortMode),
                isActive: scope.sortMode != VaultSortMode.alphabeticalAsc,
                onPressed: () => _showDesktopSortDialog(chipCtx, scope),
              ),
            ),
            KeyNestRowAction(
              icon: scope.favoritesOnly
                  ? KeyNestSymbols.starFilled
                  : KeyNestSymbols.star,
              tooltip: scope.favoritesOnly
                  ? loc.mainShowAllItems
                  : loc.mainShowFavoritesOnly,
              isActive: scope.favoritesOnly,
              onPressed: () => scope.setFavoritesOnly(!scope.favoritesOnly),
            ),
            if (hasFilter)
              KeyNestRowAction(
                icon: KeyNestSymbols.close,
                tooltip: loc.mainClearFilter,
                onPressed: () {
                  scope.setSelectedCategory(null);
                  scope.setFavoritesOnly(false);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showVaultPicker(BuildContext anchorContext) {
    KeyNestTopChipsBar.showVaultSelectionSheet(
      anchorContext,
      context.read<KdbxBloc>(),
      tab: KeyNestVaultScope.instance.currentActiveTab,
    );
  }

  void _onListCountChanged(int count) {
    if (_listedCount != count && mounted) {
      setState(() {
        _listedCount = count;
        _sidebarCounts = null;
      });
    }
  }

  void _showDesktopSortDialog(
    BuildContext anchorContext,
    KeyNestVaultScope scope,
  ) {
    showAnchoredPopover<void>(
      anchorContext: anchorContext,
      width: 250,
      builder: (dialogContext) {
        final loc = dialogContext.loc;
        final theme = Theme.of(dialogContext);
        final isDark = theme.brightness == Brightness.dark;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text(
                  loc.mainSortEntriesBy,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
              ),
              ...VaultSortMode.values.map((mode) {
                final isSelected = scope.sortMode == mode;
                return InkWell(
                  onTap: () {
                    scope.setSortMode(mode);
                    Navigator.of(dialogContext).pop();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            KeyNestTopChipsBar.sortLabel(loc, mode),
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            KeyNestSymbols.check,
                            size: 20,
                            color: theme.colorScheme.primary,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktopOrWeb = KeyNestPlatform.isDesktopOrWeb;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDesktopOrWeb) {
      // Created outside the LayoutBuilder so that resizing the window lays the
      // panes out again without rebuilding what is in them.
      final masterPane = ScaffoldMessenger(
        key: _masterPaneKey,
        child: KeyNestHomeShell(
          selectedEntry: _selectedEntry,
          isDesktopMaster: true,
          onEntrySelected: _onEntrySelected,
          onAddNewItem: _handleAddNewItem,
          onTabCountChanged: _onListCountChanged,
        ),
      );

      final detailPane = ScaffoldMessenger(
        key: _detailPaneKey,
        child: Navigator(
          key: _navigatorKey,
          requestFocus: false,
          observers: [_detailPaneObserver],
          onGenerateRoute: (settings) {
            assert(settings.name == Navigator.defaultRouteName);
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (context) => EmptyStateInitialRoute(
                onAddNewItem: _handleAddNewItem,
              ),
            );
          },
        ),
      );

      return LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 780.0;
          final isVeryNarrow = constraints.maxWidth < 520.0;
          final isCompactSidebar = constraints.maxWidth < 1040.0;
          _isNarrowLayout = isNarrow;

          final sidebarWidth = isCompactSidebar
              ? KeyNestDesktopNavRail.compactWidth
              : KeyNestDesktopNavRail.width;
          final maxListWidth =
              (constraints.maxWidth - sidebarWidth - _minDetailWidth).clamp(
                _minListWidth,
                720.0,
              );

          void switchToTab(int index) {
            if (index == _activeRailIndex) {
              _resetFolder();
              return;
            }
            setState(() => _activeRailIndex = index);
            KeyNestVaultScope.instance.setActiveTab(index);
          }

          final paneShape = BorderRadius.circular(
            isNarrow ? 0 : KeyNestTokens.radiusPane,
          );
          // Rounded by the fill of the pane where possible; clipping is only
          // needed for rows scrolling under the corners.
          final listPane = Material(
            color: KeyNestTokens.listPane(isDark),
            borderRadius: paneShape,
            clipBehavior: isNarrow ? Clip.none : Clip.antiAlias,
            child: Column(
              children: [
                _buildListToolbar(context, isDark, showVaultPicker: isNarrow),
                Expanded(child: masterPane),
              ],
            ),
          );

          return CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(
                LogicalKeyboardKey.digit1,
                control: true,
              ): () =>
                  switchToTab(0),
              const SingleActivator(
                LogicalKeyboardKey.digit1,
                meta: true,
              ): () =>
                  switchToTab(0),
              const SingleActivator(
                LogicalKeyboardKey.digit2,
                control: true,
              ): () =>
                  switchToTab(1),
              const SingleActivator(
                LogicalKeyboardKey.digit2,
                meta: true,
              ): () =>
                  switchToTab(1),
              const SingleActivator(
                LogicalKeyboardKey.digit3,
                control: true,
              ): () =>
                  switchToTab(2),
              const SingleActivator(
                LogicalKeyboardKey.digit3,
                meta: true,
              ): () =>
                  switchToTab(2),
              const SingleActivator(
                LogicalKeyboardKey.digit4,
                control: true,
              ): () =>
                  switchToTab(3),
              const SingleActivator(
                LogicalKeyboardKey.digit4,
                meta: true,
              ): () =>
                  switchToTab(3),
              const SingleActivator(
                LogicalKeyboardKey.digit5,
                control: true,
              ): () =>
                  switchToTab(4),
              const SingleActivator(
                LogicalKeyboardKey.digit5,
                meta: true,
              ): () =>
                  switchToTab(4),
              const SingleActivator(
                LogicalKeyboardKey.keyF,
                control: true,
              ): () {
                _searchFocusNode.requestFocus();
              },
              const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () {
                _searchFocusNode.requestFocus();
              },
              const SingleActivator(
                LogicalKeyboardKey.keyN,
                control: true,
              ): () {
                _handleAddNewItem();
              },
              const SingleActivator(LogicalKeyboardKey.keyN, meta: true): () {
                _handleAddNewItem();
              },
            },
            child: KeyNestShellScope(
              hasDetailPane: !isNarrow,
              sidebarShowsFolders: !isNarrow && !isCompactSidebar,
              toolbarShowsCount: true,
              child: Scaffold(
                backgroundColor: KeyNestTokens.sidebar(isDark),
                body: Row(
                  children: <Widget>[
                    if (!isNarrow)
                      ListenableBuilder(
                        listenable: KeyNestVaultScope.instance,
                        builder: (context, _) {
                          final kdbxBloc = context.watch<KdbxBloc>();
                          return KeyNestDesktopNavRail(
                            currentIndex: _activeRailIndex,
                            onTap: switchToTab,
                            isCompact: isCompactSidebar,
                            counts: isCompactSidebar
                                ? const {}
                                : _countsFor(kdbxBloc),
                            vaultName: _vaultLabel(kdbxBloc),
                            onVaultTap: _showVaultPicker,
                            folders: isCompactSidebar
                                ? const []
                                : _sidebarFolders(kdbxBloc),
                          );
                        },
                      ),
                    Expanded(
                      child: Column(
                        children: [
                          _buildDesktopTopBar(
                            context,
                            isDark,
                            isNarrow: isNarrow,
                            isVeryNarrow: isVeryNarrow,
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                if (isNarrow)
                                  Expanded(child: listPane)
                                else
                                  ValueListenableBuilder<double>(
                                    valueListenable: _listPaneWidth,
                                    child: listPane,
                                    builder: (context, width, child) =>
                                        SizedBox(
                                          width: width.clamp(
                                            _minListWidth,
                                            maxListWidth,
                                          ),
                                          child: child,
                                        ),
                                  ),
                                if (!isNarrow)
                                  _buildSplitterHandle(isDark, maxListWidth),
                                if (isNarrow)
                                  Offstage(
                                    offstage: true,
                                    child: SizedBox(
                                      width: 340,
                                      child: detailPane,
                                    ),
                                  )
                                else
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        right: KeyNestTokens.paneGap,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: paneShape,
                                        child: detailPane,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (!isNarrow)
                            const SizedBox(height: KeyNestTokens.paneGap),
                        ],
                      ),
                    ),
                  ],
                ),
                bottomNavigationBar: isNarrow
                    ? KeyNestBottomNav(
                        currentIndex: _activeRailIndex,
                        onTap: switchToTab,
                      )
                    : null,
              ),
            ),
          );
        },
      );
    }

    // Touch Tablet Layout (iPad, Android Tablet)
    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      body: Row(
        children: <Widget>[
          SizedBox(
            width: 384,
            child: NavigatorPopHandler(
              onPopWithResult: (result) {
                if (_detailPaneObserver.depth == 0) {
                  _masterNavigatorKey.currentState?.maybePop(result);
                }
              },
              child: Navigator(
                key: _masterNavigatorKey,
                onGenerateRoute: (settings) {
                  assert(settings.name == Navigator.defaultRouteName);
                  return MaterialPageRoute<void>(
                    settings: settings,
                    builder: (context) => KeyNestHomeShell(
                      selectedEntry: _selectedEntry,
                      isDesktopMaster: false,
                      onEntrySelected: _onEntrySelected,
                      onAddNewItem: _handleAddNewItem,
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: NavigatorPopHandler(
              // The back button closes the open item before it goes up a
              // folder or leaves the app.
              onPopWithResult: (result) {
                if (_detailPaneObserver.depth > 0) {
                  _navigatorKey.currentState?.maybePop(result);
                }
              },
              child: Navigator(
                key: _navigatorKey,
                observers: [_detailPaneObserver],
                requestFocus: false,
                onGenerateRoute: (settings) {
                  assert(settings.name == Navigator.defaultRouteName);
                  return MaterialPageRoute<void>(
                    settings: settings,
                    builder: (context) => EmptyStateInitialRoute(
                      onAddNewItem: _handleAddNewItem,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateInitialRoute extends StatelessWidget {
  const EmptyStateInitialRoute({super.key, this.onAddNewItem});

  final VoidCallback? onAddNewItem;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: KeyNestVaultScope.instance,
      builder: (context, _) {
        final activeTab = KeyNestVaultScope.instance.activeTabIndex ?? 0;
        final String buttonLabel;
        final String typeDescription;
        switch (activeTab) {
          case 1:
            buttonLabel = loc.mainEmptyAddRecord;
            typeDescription = loc.mainEmptySelectRecord;
            break;
          case 2:
            buttonLabel = loc.mainEmptyAddCard;
            typeDescription = loc.mainEmptySelectCard;
            break;
          case 3:
            buttonLabel = loc.mainEmptyAddNote;
            typeDescription = loc.mainEmptySelectNote;
            break;
          case 4:
            buttonLabel = loc.mainEmptyAdd2fa;
            typeDescription = loc.mainEmptySelect2fa;
            break;
          case 0:
          default:
            buttonLabel = loc.addNewPasswordButtonLabel;
            typeDescription = loc.mainEmptySelectItem;
            break;
        }

        return Scaffold(
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  KeyNestShapeIcon(
                    icon: _emptyIcon(activeTab),
                    hue: KeyNestHue.forTab(activeTab),
                    shape: KeyNestShape.forTab(activeTab),
                    size: 88,
                  ),
                  const SizedBox(height: 20),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: Text(
                      typeDescription,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.tonalIcon(
                    style: KeyNestPlaceholder.actionStyle(context),
                    onPressed: onAddNewItem,
                    icon: const Icon(KeyNestSymbols.add, size: 20),
                    label: Text(buttonLabel),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static IconData _emptyIcon(int tab) => switch (tab) {
    1 => KeyNestSymbols.badge,
    2 => KeyNestSymbols.creditCard,
    3 => KeyNestSymbols.stickyNote2,
    4 => KeyNestSymbols.shield,
    _ => KeyNestSymbols.key,
  };
}

class _SplitterHandle extends StatefulWidget {
  const _SplitterHandle({required this.isDark, required this.onDrag});

  final bool isDark;
  final ValueChanged<double> onDrag;

  @override
  State<_SplitterHandle> createState() => _SplitterHandleState();
}

class _SplitterHandleState extends State<_SplitterHandle> {
  bool _active = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = _active || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.resizeColumn,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragStart: (_) => setState(() => _active = true),
        onHorizontalDragUpdate: (details) => widget.onDrag(details.delta.dx),
        onHorizontalDragEnd: (_) => setState(() => _active = false),
        onHorizontalDragCancel: () => setState(() => _active = false),
        child: SizedBox(
          width: KeyNestTokens.paneGap + 2,
          child: Center(
            child: AnimatedContainer(
              duration: KeyNestMotion.duration(
                context,
                KeyNestMotion.spatialFast,
              ),
              curve: Curves.easeOutCubic,
              width: 4,
              height: _active ? 72 : (highlighted ? 56 : 32),
              decoration: BoxDecoration(
                color: highlighted
                    ? KeyNestTokens.primaryColorFor(widget.isDark)
                    : KeyNestTokens.textTertiaryFor(
                        widget.isDark,
                      ).withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopSearchField extends StatelessWidget {
  const _DesktopSearchField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.isDark,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tertiary = KeyNestTokens.textTertiaryFor(isDark);
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
      borderSide: BorderSide(color: color, width: 2),
    );
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => SizedBox(
        height: 44,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: KeyNestVaultScope.instance.setSearchQuery,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.2),
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            isDense: true,
            visualDensity: VisualDensity.standard,
            constraints: const BoxConstraints.tightFor(height: 44),
            contentPadding: EdgeInsets.symmetric(
              vertical: KeyNestSearchBar.insetFor(
                context,
                height: 44,
                lineHeight: 17,
              ),
            ),
            fillColor: isDark
                ? KeyNestTokens.darkSurface
                : KeyNestTokens.lightSurface,
            hintText: hintText,
            hintMaxLines: 1,
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: tertiary,
              height: 1.2,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 16, right: 10),
              child: Icon(KeyNestSymbols.search, size: 20, color: tertiary),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 46),
            suffixIcon: controller.text.isEmpty
                ? null
                : KeyNestRowAction(
                    icon: KeyNestSymbols.close,
                    tooltip: context.loc.mainClearSearch,
                    size: 32,
                    onPressed: () {
                      controller.clear();
                      KeyNestVaultScope.instance.setSearchQuery('');
                    },
                  ),
            suffixIconConstraints: const BoxConstraints(minWidth: 44),
            enabledBorder: border(Colors.transparent),
            focusedBorder: border(KeyNestTokens.primaryColorFor(isDark)),
          ),
        ),
      ),
    );
  }
}

class _ToolbarTextButton extends StatelessWidget {
  const _ToolbarTextButton({
    required this.label,
    required this.tooltip,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final String tooltip;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = isActive
        ? KeyNestTokens.primaryColorFor(isDark)
        : KeyNestTokens.textSecondaryFor(isDark);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: isActive ? KeyNestTokens.selection(isDark) : Colors.transparent,
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
        child: InkWell(
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
          onTap: onTap,
          child: Container(
            height: 32,
            constraints: const BoxConstraints(maxWidth: 170),
            padding: const EdgeInsets.fromLTRB(12, 0, 8, 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(color: color),
                  ),
                ),
                const SizedBox(width: 2),
                Icon(KeyNestSymbols.expandMore, size: 18, color: color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
