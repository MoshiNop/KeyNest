import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/add_record_catalog.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/widgets/keynest_empty_state.dart';
import 'package:keynest/ui/widgets/keynest_entry_count_header.dart';
import 'package:keynest/ui/widgets/keynest_search_highlight.dart';
import 'package:keynest/ui/widgets/keynest_tab_navigation_handler.dart';
import 'package:keynest/ui/widgets/keynest_top_chips_bar.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class RecordsTab extends StatefulWidget {
  const RecordsTab({
    super.key,
    this.onEntrySelected,
    this.onCountChanged,
    this.onRegisterNavigationHandler,
    this.selectedEntry,
    this.onAddNewItem,
  });

  /// Desktop: opens the add form in the detail pane.
  final VoidCallback? onAddNewItem;

  final void Function(KdbxEntry entry)? onEntrySelected;
  final void Function(int count)? onCountChanged;
  final ValueChanged<KeyNestTabNavigationHandler>? onRegisterNavigationHandler;
  final KdbxEntry? selectedEntry;

  @override
  State<RecordsTab> createState() => _RecordsTabState();
}

class _RecordsTabState extends State<RecordsTab> with WidgetsBindingObserver {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _chipsScrollController = ScrollController();

  bool _isSearchExpanded = false;
  String _searchQuery = '';
  DateTime? _searchOpenedAt;
  bool _keyboardWasVisible = false;
  int? _lastReportedCount;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    KeyNestVaultScope.instance.addListener(_onVaultScopeChanged);
    widget.onRegisterNavigationHandler?.call(
      KeyNestTabNavigationHandler(
        isSelectionActive: () => false,
        exitSelection: () {},
        isSearchActive: () => _isSearchExpanded || _searchQuery.isNotEmpty,
        clearSearch: () {
          _searchController.clear();
          _searchFocusNode.unfocus();
          if (mounted) {
            setState(() {
              _isSearchExpanded = false;
              _searchQuery = '';
            });
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    KeyNestVaultScope.instance.removeListener(_onVaultScopeChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    _chipsScrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final bottomInset =
        WidgetsBinding
            .instance
            .platformDispatcher
            .views
            .firstOrNull
            ?.viewInsets
            .bottom ??
        0;

    if (bottomInset > 0) {
      _keyboardWasVisible = true;
    } else if (bottomInset == 0 && _isSearchExpanded && mounted) {
      final justOpened =
          _searchOpenedAt != null &&
          clock.now().difference(_searchOpenedAt!).inMilliseconds < 600;

      // Close only if the keyboard was previously visible and is now dismissed
      if (_keyboardWasVisible && !justOpened) {
        _keyboardWasVisible = false;
        if (_searchController.text.trim().isEmpty) {
          setState(() {
            _isSearchExpanded = false;
          });
          _searchFocusNode.unfocus();
        }
      }
    }
  }

  int _seenRevision = KeyNestVaultScope.instance.contentRevision;

  void _onVaultScopeChanged() {
    final revision = KeyNestVaultScope.instance.contentRevision;
    if (mounted && revision != _seenRevision) {
      _seenRevision = revision;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final scope = KeyNestVaultScope.instance;

    // Find all entries in the open vault/folder that are Records
    final candidateEntries = scope.getScopedEntries(
      kdbxBloc,
      tab: KeyNestTab.records,
    );
    final currentFolder = scope.getCurrentFolder(kdbxBloc, KeyNestTab.records);
    final isInsideTrash = KeyNestItemTypeHelper.isTrashOrRecycleBin(
      currentFolder,
    );

    var allRecordEntries = candidateEntries.where((e) {
      if (!isInsideTrash && KeyNestItemTypeHelper.isEntryInTrash(e)) {
        return false;
      }
      return KeyNestItemTypeHelper.getItemType(e) == KeyNestItemType.record;
    }).toList();

    // Favorites filtering
    if (scope.favoritesOnly) {
      allRecordEntries = allRecordEntries
          .where(
            (e) =>
                e.getString(KdbxKey('is_favorite'))?.getText() == 'true' ||
                e.getString(KdbxKey('IsFavorite'))?.getText() == 'true',
          )
          .toList();
    }

    final effectiveQuery = KeyNestPlatform.isDesktopOrWeb
        ? scope.searchQuery
        : _searchQuery;

    final displayedRecordEntries = allRecordEntries.where((entry) {
      if (effectiveQuery.isNotEmpty) {
        final query = effectiveQuery.toLowerCase();
        final title = entry.label?.toLowerCase() ?? '';
        final recordType =
            entry.getString(KdbxKey('RecordType'))?.getText()?.toLowerCase() ??
            '';
        final primaryVal =
            RecordTypeHelper.findPrimaryFieldValue(
              entry,
              recordType,
            )?.toLowerCase() ??
            '';
        if (!title.contains(query) &&
            !recordType.contains(query) &&
            !primaryVal.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList();

    // Sort entries according to active VaultSortMode
    KeyNestTopChipsBar.sortEntries(
      displayedRecordEntries,
      scope.getSortMode(KeyNestTab.records),
    );

    if (widget.onCountChanged != null &&
        _lastReportedCount != displayedRecordEntries.length) {
      _lastReportedCount = displayedRecordEntries.length;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onCountChanged!(displayedRecordEntries.length);
        }
      });
    }

    final childContent = NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.axis == Axis.vertical &&
            notification is UserScrollNotification) {
          if (_searchFocusNode.hasFocus) {
            _searchFocusNode.unfocus();
          }
        }
        return false;
      },
      child: Column(
        children: [
          // Consistent Top Chip Bar Across Tabs (No Category chip)
          if (!KeyNestPlatform.isDesktopOrWeb)
            KeyNestTopChipsBar(
            tab: KeyNestTab.records,
            searchController: _searchController,
            searchFocusNode: _searchFocusNode,
            isSearchExpanded: _isSearchExpanded,
            scrollController: _chipsScrollController,
            searchHintText: loc.recordsTabSearchHint,
            showCategoryChip: false,
            onSearchExpandedChanged: (expanded) {
              if (expanded) {
                _searchOpenedAt = clock.now();
                _keyboardWasVisible = false;
              }
              setState(() {
                _isSearchExpanded = expanded;
                if (!expanded) {
                  _searchQuery = '';
                  _searchController.clear();
                  _searchFocusNode.unfocus();
                }
              });
            },
            onSearchChanged: (val) {
              setState(() {
                _searchQuery = val.trim();
              });
            },
          ),

          Expanded(
            child: allRecordEntries.isEmpty && effectiveQuery.isEmpty && !scope.favoritesOnly
                ? KeyNestEmptyState(
                    type: EmptyStateType.records,
                    actionLabel: loc.mainEmptyAddRecord,
                    onAction: () async {
                      if (widget.onAddNewItem != null) {
                        widget.onAddNewItem!();
                        return;
                      }
                      final result = await Navigator.of(context).push<dynamic>(
                        AddRecordCatalogScreen.route(
                          initialFile: scope.getSelectedVault(kdbxBloc) ??
                              kdbxBloc.openedFilesKdbx.firstOrNull,
                          initialGroup: scope.getCurrentFolder(
                            kdbxBloc,
                            KeyNestTab.records,
                          ),
                        ),
                      );
                      if (result is KdbxEntry && widget.onEntrySelected != null) {
                        widget.onEntrySelected!(result);
                      }
                      if (mounted) {
                        setState(() {});
                      }
                    },
                  )
                : displayedRecordEntries.isEmpty
                ? KeyNestListMessage(
                      effectiveQuery.isNotEmpty
                          ? loc.recordsTabNoMatch(effectiveQuery)
                          : (scope.favoritesOnly
                                ? loc.recordsTabNoFavorites
                                : loc.recordsTabNoRecords),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 96),
                        itemCount: displayedRecordEntries.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return KeyNestEntryCountHeader(
                              count: displayedRecordEntries.length,
                              customText: loc.recordsTabCount(
                                displayedRecordEntries.length,
                              ),
                            );
                          }
                          final entry = displayedRecordEntries[index - 1];
                          final recordType =
                              entry
                                  .getString(KdbxKey('RecordType'))
                                  ?.getText() ??
                              'Record';
                          final rawTitle = entry.label?.trim();
                          final primaryVal =
                              RecordTypeHelper.findPrimaryFieldValue(
                                entry,
                                recordType,
                              );

                          final String title;
                          String subtitle;

                          if (rawTitle != null &&
                              rawTitle.isNotEmpty &&
                              rawTitle != 'Record') {
                            title = rawTitle;
                            subtitle =
                                (rawTitle == recordType &&
                                    primaryVal != null &&
                                    primaryVal.isNotEmpty)
                                ? primaryVal
                                : recordType;
                          } else {
                            title = primaryVal ?? recordType;
                            subtitle = recordType;
                          }

                          if (effectiveQuery.isNotEmpty &&
                              primaryVal != null &&
                              primaryVal.isNotEmpty &&
                              primaryVal.toLowerCase().contains(
                                effectiveQuery.toLowerCase(),
                              ) &&
                              !subtitle.toLowerCase().contains(
                                primaryVal.toLowerCase(),
                              )) {
                            subtitle = '$subtitle • $primaryVal';
                          }

                          final typeIcon = RecordTypeHelper.iconForType(
                            recordType,
                          );

                          return KeyNestListRow(
                            segment: KeyNestSegment.of(
                              index - 1,
                              displayedRecordEntries.length,
                            ),
                            isSelected: widget.selectedEntry == entry,
                            leading: KeyNestItemAvatar(
                              icon: typeIcon,
                              hue: KeyNestHue.records,
                            ),
                            title: KeyNestSearchHighlight.text(
                              text: title,
                              query: effectiveQuery,
                              isDark: isDark,
                            ),
                            subtitle: KeyNestSearchHighlight.text(
                              text: subtitle,
                              query: effectiveQuery,
                              isDark: isDark,
                            ),
                            onTap: () {
                              if (widget.onEntrySelected != null) {
                                widget.onEntrySelected!(entry);
                              } else {
                                Navigator.of(context).push(
                                  EntryDetailsScreen.route(entry: entry),
                                );
                              }
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );

    if (widget.onRegisterNavigationHandler != null) {
      return childContent;
    }

    return PopScope(
      canPop: !_isSearchExpanded && _searchQuery.isEmpty,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          return;
        }
        if (_isSearchExpanded || _searchQuery.isNotEmpty) {
          _searchController.clear();
          _searchFocusNode.unfocus();
          setState(() {
            _isSearchExpanded = false;
            _searchQuery = '';
          });
        }
      },
      child: childContent,
    );
  }
}
