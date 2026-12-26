import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/note_details.dart';
import 'package:keynest/ui/widgets/keynest_empty_state.dart';
import 'package:keynest/ui/widgets/keynest_entry_count_header.dart';
import 'package:keynest/ui/widgets/keynest_search_highlight.dart';
import 'package:keynest/ui/widgets/keynest_tab_navigation_handler.dart';
import 'package:keynest/ui/widgets/keynest_top_chips_bar.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class NotesTab extends StatefulWidget {
  const NotesTab({
    super.key,
    this.onEntrySelected,
    this.onAddNewItem,
    this.onCountChanged,
    this.onRegisterNavigationHandler,
    this.selectedEntry,
  });

  final void Function(KdbxEntry entry)? onEntrySelected;
  final VoidCallback? onAddNewItem;
  final void Function(int count)? onCountChanged;
  final ValueChanged<KeyNestTabNavigationHandler>? onRegisterNavigationHandler;
  final KdbxEntry? selectedEntry;

  @override
  State<NotesTab> createState() => _NotesTabState();
}

class _NotesTabState extends State<NotesTab> with WidgetsBindingObserver {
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

    // Find all entries in the open vault/folder that are Notes
    final candidateEntries = scope.getScopedEntries(
      kdbxBloc,
      tab: KeyNestTab.notes,
    );
    final currentFolder = scope.getCurrentFolder(kdbxBloc, KeyNestTab.notes);
    final isInsideTrash = KeyNestItemTypeHelper.isTrashOrRecycleBin(
      currentFolder,
    );

    var allNoteEntries = candidateEntries.where((e) {
      if (!isInsideTrash && KeyNestItemTypeHelper.isEntryInTrash(e)) {
        return false;
      }
      return KeyNestItemTypeHelper.getItemType(e) == KeyNestItemType.note;
    }).toList();

    // Favorites filtering
    if (scope.favoritesOnly) {
      allNoteEntries = allNoteEntries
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

    final displayedNoteEntries = allNoteEntries.where((entry) {
      if (effectiveQuery.isNotEmpty) {
        final query = effectiveQuery.toLowerCase();
        final title = entry.label?.toLowerCase() ?? '';
        final notes =
            entry.getString(KdbxKey('Notes'))?.getText()?.toLowerCase() ?? '';
        if (!title.contains(query) && !notes.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList();

    // Sort entries according to active VaultSortMode
    KeyNestTopChipsBar.sortEntries(
      displayedNoteEntries,
      scope.getSortMode(KeyNestTab.notes),
    );

    if (widget.onCountChanged != null &&
        _lastReportedCount != displayedNoteEntries.length) {
      _lastReportedCount = displayedNoteEntries.length;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onCountChanged!(displayedNoteEntries.length);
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
            tab: KeyNestTab.notes,
            searchController: _searchController,
            searchFocusNode: _searchFocusNode,
            isSearchExpanded: _isSearchExpanded,
            scrollController: _chipsScrollController,
            searchHintText: loc.notesTabSearchHint,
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

          // List of Notes or Empty State
          Expanded(
            child: allNoteEntries.isEmpty && effectiveQuery.isEmpty && !scope.favoritesOnly
                ? KeyNestEmptyState(
                    type: EmptyStateType.notes,
                    actionLabel: loc.mainEmptyAddNote,
                    onAction: () {
                      if (widget.onAddNewItem != null) {
                        widget.onAddNewItem!();
                        return;
                      }
                      final activeVault =
                          scope.getSelectedVault(kdbxBloc) ??
                          kdbxBloc.openedFilesKdbx.firstOrNull;
                      final activeFolder = scope.getCurrentFolder(
                        kdbxBloc,
                        KeyNestTab.notes,
                      );
                      Navigator.of(context).push(
                        NoteDetailsScreen.route(
                          isEditing: true,
                          initialFile: activeVault,
                          initialGroup: activeFolder,
                          onSaved: widget.onEntrySelected,
                        ),
                      );
                    },
                  )
                : displayedNoteEntries.isEmpty
                ? KeyNestListMessage(
                      effectiveQuery.isNotEmpty
                          ? loc.notesTabNoMatch(effectiveQuery)
                          : (scope.favoritesOnly
                                ? loc.notesTabNoFavorites
                                : loc.notesTabNoNotes),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 96),
                        itemCount: displayedNoteEntries.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return KeyNestEntryCountHeader(
                              count: displayedNoteEntries.length,
                              customText: loc.notesTabCount(
                                displayedNoteEntries.length,
                              ),
                            );
                          }
                          final entry = displayedNoteEntries[index - 1];
                          final title = entry.label?.trim().isNotEmpty == true
                              ? entry.label!
                              : loc.notesTabUntitled;
                          final body =
                              entry
                                  .getString(KdbxKey('Notes'))
                                  ?.getText()
                                  ?.trim() ??
                              '';
                          String snippet = loc.notesTabNoContent;
                          if (body.isNotEmpty) {
                            if (effectiveQuery.isNotEmpty) {
                              final lines = body.split('\n');
                              final matchingLine = lines.firstWhere(
                                (l) => l.toLowerCase().contains(
                                  effectiveQuery.toLowerCase(),
                                ),
                                orElse: () => lines.first,
                              );
                              snippet = matchingLine.trim();
                            } else {
                              snippet = body.split('\n').first.trim();
                            }
                          }

                          return KeyNestListRow(
                            segment: KeyNestSegment.of(
                              index - 1,
                              displayedNoteEntries.length,
                            ),
                            isSelected: widget.selectedEntry == entry,
                            leading: const KeyNestItemAvatar(
                              icon: KeyNestSymbols.stickyNote2,
                              hue: KeyNestHue.notes,
                            ),
                            title: KeyNestSearchHighlight.text(
                              text: title,
                              query: effectiveQuery,
                              isDark: isDark,
                            ),
                            subtitle: KeyNestSearchHighlight.text(
                              text: snippet,
                              query: effectiveQuery,
                              isDark: isDark,
                            ),
                            onTap: () {
                              if (widget.onEntrySelected != null) {
                                widget.onEntrySelected!(entry);
                              } else {
                                Navigator.of(context).push(
                                  NoteDetailsScreen.route(entry: entry),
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
