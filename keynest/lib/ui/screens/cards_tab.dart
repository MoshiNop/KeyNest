import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/card_details.dart';
import 'package:keynest/ui/widgets/keynest_chips.dart';
import 'package:keynest/ui/widgets/keynest_empty_state.dart';
import 'package:keynest/ui/widgets/keynest_entry_count_header.dart';
import 'package:keynest/ui/widgets/keynest_payment_card.dart';
import 'package:keynest/ui/widgets/keynest_search_highlight.dart';
import 'package:keynest/ui/widgets/keynest_tab_navigation_handler.dart';
import 'package:keynest/ui/widgets/keynest_top_chips_bar.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class CardsTab extends StatefulWidget {
  const CardsTab({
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
  State<CardsTab> createState() => _CardsTabState();
}

class _CardsTabState extends State<CardsTab> with WidgetsBindingObserver {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _chipsScrollController = ScrollController();

  bool _isSearchExpanded = false;
  String? _cardTypeFilter;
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
    final scope = KeyNestVaultScope.instance;

    // Find all entries in the open vault/folder that are Payment Cards
    final candidateEntries = scope.getScopedEntries(
      kdbxBloc,
      tab: KeyNestTab.cards,
    );
    final currentFolder = scope.getCurrentFolder(kdbxBloc, KeyNestTab.cards);
    final isInsideTrash = KeyNestItemTypeHelper.isTrashOrRecycleBin(
      currentFolder,
    );

    var allCardEntries = candidateEntries.where((e) {
      if (!isInsideTrash && KeyNestItemTypeHelper.isEntryInTrash(e)) {
        return false;
      }
      return KeyNestItemTypeHelper.getItemType(e) == KeyNestItemType.card;
    }).toList();

    // Favorites filtering
    if (scope.favoritesOnly) {
      allCardEntries = allCardEntries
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

    final displayedCardEntries = allCardEntries.where((entry) {
      if (effectiveQuery.isNotEmpty) {
        final query = effectiveQuery.toLowerCase();
        final title = entry.label?.toLowerCase() ?? '';
        final holder =
            entry.getString(KdbxKey('Cardholder'))?.getText()?.toLowerCase() ??
            '';
        final network =
            entry.getString(KdbxKey('Network'))?.getText()?.toLowerCase() ?? '';
        final cardType =
            entry.getString(KdbxKey('CardType'))?.getText()?.toLowerCase() ??
            '';
        final number = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        final last4 = number.replaceAll(RegExp(r'\s+'), '');
        final matches =
            title.contains(query) ||
            holder.contains(query) ||
            network.contains(query) ||
            cardType.contains(query) ||
            (last4.length >= 4 && last4.endsWith(query));
        if (!matches) {
          return false;
        }
      }

      if (_cardTypeFilter == 'Credit') {
        final cardType =
            entry.getString(KdbxKey('CardType'))?.getText()?.toLowerCase() ??
            '';
        final network =
            entry.getString(KdbxKey('Network'))?.getText()?.toLowerCase() ?? '';
        final title = entry.label?.toLowerCase() ?? '';
        return cardType == 'credit' ||
            title.contains('credit') ||
            network.contains('credit');
      } else if (_cardTypeFilter == 'Debit') {
        final cardType =
            entry.getString(KdbxKey('CardType'))?.getText()?.toLowerCase() ??
            '';
        final network =
            entry.getString(KdbxKey('Network'))?.getText()?.toLowerCase() ?? '';
        final title = entry.label?.toLowerCase() ?? '';
        return cardType == 'debit' ||
            title.contains('debit') ||
            network.contains('debit');
      }
      return true;
    }).toList();

    // Sort entries according to active VaultSortMode
    KeyNestTopChipsBar.sortEntries(
      displayedCardEntries,
      scope.getSortMode(KeyNestTab.cards),
    );

    if (widget.onCountChanged != null &&
        _lastReportedCount != displayedCardEntries.length) {
      _lastReportedCount = displayedCardEntries.length;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onCountChanged!(displayedCardEntries.length);
        }
      });
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
              tab: KeyNestTab.cards,
              searchController: _searchController,
              searchFocusNode: _searchFocusNode,
              isSearchExpanded: _isSearchExpanded,
              scrollController: _chipsScrollController,
              searchHintText: loc.cardsTabSearchHint,
              showCategoryChip: false,
              extraChips: [
                const SizedBox(width: 8),
                KeyNestChip(
                  label: loc.cardsTabCredit,
                  isSelected: _cardTypeFilter == 'Credit',
                  onTap: () {
                    setState(() {
                      _cardTypeFilter = _cardTypeFilter == 'Credit'
                          ? null
                          : 'Credit';
                    });
                  },
                ),
                const SizedBox(width: 8),
                KeyNestChip(
                  label: loc.cardsTabDebit,
                  isSelected: _cardTypeFilter == 'Debit',
                  onTap: () {
                    setState(() {
                      _cardTypeFilter = _cardTypeFilter == 'Debit'
                          ? null
                          : 'Debit';
                    });
                  },
                ),
              ],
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

          if (KeyNestPlatform.isDesktopOrWeb &&
              (allCardEntries.isNotEmpty || _cardTypeFilter != null))
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  KeyNestChip(
                    label: loc.cardsTabCredit,
                    isSelected: _cardTypeFilter == 'Credit',
                    onTap: () {
                      setState(() {
                        _cardTypeFilter = _cardTypeFilter == 'Credit'
                            ? null
                            : 'Credit';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  KeyNestChip(
                    label: loc.cardsTabDebit,
                    isSelected: _cardTypeFilter == 'Debit',
                    onTap: () {
                      setState(() {
                        _cardTypeFilter = _cardTypeFilter == 'Debit'
                            ? null
                            : 'Debit';
                      });
                    },
                  ),
                ],
              ),
            ),

          // List of Cards or Empty State
          Expanded(
            child:
                allCardEntries.isEmpty &&
                    effectiveQuery.isEmpty &&
                    !scope.favoritesOnly &&
                    _cardTypeFilter == null
                ? KeyNestEmptyState(
                    type: EmptyStateType.cards,
                    actionLabel: loc.mainEmptyAddCard,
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
                        KeyNestTab.cards,
                      );
                      Navigator.of(context).push(
                        AddPaymentCardScreen.route(
                          initialFile: activeVault,
                          initialGroup: activeFolder,
                          onSaved: widget.onEntrySelected,
                        ),
                      );
                    },
                  )
                : displayedCardEntries.isEmpty
                ? KeyNestListMessage(
                    effectiveQuery.isNotEmpty
                        ? loc.cardsTabNoMatch(effectiveQuery)
                        : (scope.favoritesOnly
                              ? loc.cardsTabNoFavorites
                              : loc.cardsTabNoCards),
                  )
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: KeyNestTokens.contentMaxWidth,
                      ),
                      child: ListView.builder(
                        padding: KeyNestPlatform.isDesktopOrWeb
                            ? const EdgeInsets.only(bottom: 24)
                            : const EdgeInsets.fromLTRB(12, 0, 12, 96),
                        itemCount: displayedCardEntries.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return KeyNestEntryCountHeader(
                              count: displayedCardEntries.length,
                              customText: loc.cardsTabCount(
                                displayedCardEntries.length,
                              ),
                              padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                            );
                          }
                          final entry = displayedCardEntries[index - 1];
                          final holder =
                              entry
                                  .getString(KdbxKey('Cardholder'))
                                  ?.getText() ??
                              '';
                          final number =
                              entry
                                  .getString(KdbxKeyCommon.PASSWORD)
                                  ?.getText() ??
                              '';
                          final expiry =
                              entry.getString(KdbxKey('Expiry'))?.getText() ??
                              '';
                          final network =
                              entry.getString(KdbxKey('Network'))?.getText() ??
                              'Auto';
                          final colorHex = entry
                              .getString(KdbxKey('CardColorHex'))
                              ?.getText();
                          final color = KeyNestPaymentCardView.parseCardColor(
                            colorHex,
                            KeyNestPaymentCardView.defaultColorFor(
                              network,
                              number,
                            ),
                          );
                          final title = entry.label?.trim() ?? '';
                          final showCustomTitle =
                              title.isNotEmpty &&
                              title.toLowerCase() != 'payment card' &&
                              title.toLowerCase() != holder.toLowerCase();

                          final isSelected = widget.selectedEntry == entry;

                          if (KeyNestPlatform.isDesktopOrWeb) {
                            final cleanNumber = number.replaceAll(
                              RegExp(r'\D'),
                              '',
                            );
                            final last4 = cleanNumber.length >= 4
                                ? cleanNumber.substring(cleanNumber.length - 4)
                                : (cleanNumber.isNotEmpty
                                      ? cleanNumber
                                      : '••••');
                            final hasHolder =
                                holder.isNotEmpty &&
                                holder.toLowerCase() != 'cardholder name';
                            final effectiveTitle = title.isNotEmpty
                                ? title
                                : (hasHolder
                                      ? holder
                                      : loc.vaultHealthPaymentCardFallback);
                            final subtitle = [
                              if (network != 'Auto') network,
                              '•••• $last4',
                              if (expiry.isNotEmpty && expiry != 'MM/YY')
                                expiry,
                            ].join('  ');

                            return KeyNestListRow(
                              segment: KeyNestSegment.of(
                                index - 1,
                                displayedCardEntries.length,
                              ),
                              isSelected: isSelected,
                              leading: _MiniCard(color: color),
                              title: KeyNestSearchHighlight.text(
                                text: effectiveTitle,
                                query: effectiveQuery,
                                isDark: isDark,
                              ),
                              subtitle: Text(subtitle),
                              onTap: () {
                                if (widget.onEntrySelected != null) {
                                  widget.onEntrySelected!(entry);
                                } else {
                                  Navigator.of(context).push(
                                    CardDetailsScreen.route(entry: entry),
                                  );
                                }
                              },
                            );
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: KeyNestPressScale(
                              onTap: () {
                                if (widget.onEntrySelected != null) {
                                  widget.onEntrySelected!(entry);
                                } else {
                                  Navigator.of(context).push(
                                    CardDetailsScreen.route(entry: entry),
                                  );
                                }
                              },
                              child: Center(
                                child: Container(
                                  constraints: const BoxConstraints(
                                    maxWidth: 408,
                                  ),
                                  padding: const EdgeInsets.all(4),
                                  decoration: isSelected
                                      ? BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            KeyNestTokens.radiusPane + 4,
                                          ),
                                          border: Border.all(
                                            color: theme.colorScheme.primary,
                                            width: 2,
                                          ),
                                        )
                                      : null,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (showCustomTitle)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 8,
                                            left: 4,
                                          ),
                                          child: KeyNestSearchHighlight.text(
                                            text: title,
                                            query: effectiveQuery,
                                            isDark: isDark,
                                            style: theme.textTheme.titleSmall,
                                          ),
                                        ),
                                      FittedBox(
                                        fit: BoxFit.fitWidth,
                                        child: KeyNestPaymentCardView(
                                          cardholderName: holder,
                                          cardNumber: number,
                                          expiry: expiry,
                                          cardNetwork: network,
                                          cardColor: color,
                                          searchQuery: effectiveQuery,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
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

/// The card's own color, so cards can be told apart at a glance.
class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 29,
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color,
        // The corners of a real card at this size.
        borderRadius: BorderRadius.circular(6),
      ),
      child: Container(
        width: 11,
        height: 2,
        color: Colors.white.withValues(alpha: 0.7),
      ),
    );
  }
}
