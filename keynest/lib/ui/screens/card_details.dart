import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/add_payment_card.dart';
import 'package:keynest/ui/screens/group_list.dart';
import 'package:keynest/ui/widgets/keynest_item_detail.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
import 'package:keynest/ui/widgets/keynest_payment_card.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:provider/provider.dart';

class CardDetailsScreen extends StatefulWidget {
  const CardDetailsScreen({super.key, required this.entry});

  static Route<void> route({required KdbxEntry entry}) => KeyNestPageRoute(
    settings: const RouteSettings(name: '/cardDetails'),
    builder: (context) => CardDetailsScreen(
      key: ValueKey(entry.uuid),
      entry: entry,
    ),
  );

  final KdbxEntry entry;

  @override
  State<CardDetailsScreen> createState() => _CardDetailsScreenState();
}

class _CardDetailsScreenState extends State<CardDetailsScreen> {
  bool _showNumber = false;
  bool _showCvv = false;
  bool _showPin = false;
  final Set<String> _revealedCustomFields = <String>{};

  Future<KdbxGroup?> _showMoveToGroup(KdbxEntry entry) async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final newGroup = (await Navigator.of(context).push(
      GroupListFlat.route(
        {if (entry.parent != null) entry.parent!},
        groupListMode: GroupListMode.singleSelect,
      ),
    ))?.firstOrNull;
    if (newGroup != null && newGroup != entry.parent) {
      if (!mounted) {
        return null;
      }
      final isCrossVault = newGroup.file != entry.file;
      final moved = await KeyNestItemTypeHelper.promptAndMoveOrCopyEntry(
        context: context,
        entry: entry,
        targetGroup: newGroup,
        kdbxBloc: kdbxBloc,
      );
      if (mounted) {
        if (moved && isCrossVault) {
          Navigator.of(context).pop();
        } else {
          setState(() {});
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  loc.itemDetailPlacedIn(
                    newGroup.name.get() ?? loc.commonFolder,
                  ),
                ),
                duration: const Duration(milliseconds: 2000),
              ),
            );
        }
      }
    }
    return newGroup;
  }

  Future<void> _showDuplicateToGroup(KdbxEntry entry) async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final targetGroup = (await Navigator.of(context).push(
      GroupListFlat.route(
        {if (entry.parent != null) entry.parent!},
        groupListMode: GroupListMode.singleSelect,
      ),
    ))?.firstOrNull;
    if (targetGroup != null && mounted) {
      final cloned = await KeyNestItemTypeHelper.copyEntryToGroup(
        sourceEntry: entry,
        targetGroup: targetGroup,
        kdbxBloc: kdbxBloc,
      );
      if (mounted) {
        final targetVaultName = KeyNestVaultScope.cleanVaultName(
          kdbxBloc,
          targetGroup.file,
        );
        final targetFolderName = targetGroup.name.get() ?? loc.commonFolder;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                loc.itemDetailDuplicatedInto(
                  cloned.label ?? loc.cardDetailsFallbackName,
                  targetVaultName,
                  targetFolderName,
                ),
              ),
              duration: const Duration(milliseconds: 2000),
            ),
          );
      }
    }
  }

  void _copyToClipboard(String label, String value) {
    if (value.isEmpty) {
      return;
    }
    HapticFeedback.lightImpact();
    SecurityService.copySensitive(context, value, label: label);
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final entry = widget.entry;

    final title = entry.label?.isNotEmpty == true
        ? entry.label!
        : loc.cardDetailsUntitled;
    final holder = entry.getString(KdbxKey('Cardholder'))?.getText() ?? '';
    final pwNumber = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
    final number = pwNumber.isNotEmpty
        ? pwNumber
        : (entry.getString(KdbxKey('CardNumber'))?.getText() ?? '');
    final expiry = entry.getString(KdbxKey('Expiry'))?.getText() ?? '';
    final cvv = entry.getString(KdbxKey('CVV'))?.getText() ?? '';
    final pin = entry.getString(KdbxKey('PIN'))?.getText() ?? '';
    final notes = entry.getString(KdbxKey('Notes'))?.getText()?.trim() ?? '';
    final network = entry.getString(KdbxKey('Network'))?.getText() ?? 'Auto';

    final colorHex = entry.getString(KdbxKey('CardColorHex'))?.getText();
    final cardColor = KeyNestPaymentCardView.parseCardColor(
      colorHex,
      KeyNestPaymentCardView.defaultColorFor(network, number),
    );

    final finishStr = entry.getString(KdbxKey('CardFinish'))?.getText();
    final finish = CardFinish.values.firstWhere(
      (f) => f.name == finishStr,
      orElse: () => CardFinish.matte,
    );

    final secColorHex = entry
        .getString(KdbxKey('CardSecondaryColorHex'))
        ?.getText();
    final defaultSec =
        Color.lerp(cardColor, Colors.black, 0.35) ?? const Color(0xFF0F172A);
    final secondaryColor = secColorHex != null && secColorHex.isNotEmpty
        ? KeyNestPaymentCardView.parseCardColor(secColorHex, defaultSec)
        : defaultSec;

    final gradientStr = entry.getString(KdbxKey('CardGradient'))?.getText();
    final gradientDirection = GradientDirection.values.firstWhere(
      (g) => g.name == gradientStr,
      orElse: () => GradientDirection.diagonal,
    );

    final orientationStr = entry
        .getString(KdbxKey('CardOrientation'))
        ?.getText();
    final orientation = CardOrientation.values.firstWhere(
      (o) => o.name == orientationStr,
      orElse: () => CardOrientation.landscape,
    );

    final namePosStr = entry.getString(KdbxKey('CardNamePos'))?.getText();
    final namePosition = NamePosition.values.firstWhere(
      (p) => p.name == namePosStr,
      orElse: () => NamePosition.left,
    );

    final tags = keyNestTagsOf(entry);

    // Format card number for display
    final cleanNumber = number.replaceAll(RegExp(r'\D'), '');
    final formattedNumber = cleanNumber
        .replaceAllMapped(
          RegExp(r'.{4}'),
          (match) => '${match.group(0)} ',
        )
        .trim();

    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: keyNestDetailAppBar(
        context: context,
        entry: entry,
        onBack: () => Navigator.of(context).maybePop(),
        onMove: () => _showMoveToGroup(entry),
        actions: [
          KeyNestFavoriteAction(
            entry: entry,
            onChanged: () {
              if (mounted) {
                setState(() {});
              }
            },
          ),
          KeyNestActionPillButton(
            icon: const Icon(KeyNestSymbols.edit, size: 16),
            label: loc.editAction,
            onClick: () async {
              final navigator = Navigator.of(context);
              final saved = await navigator.push(
                AddPaymentCardScreen.route(existingEntry: widget.entry),
              );
              if (!mounted) {
                return;
              }
              if (saved != null && saved != widget.entry) {
                // Moved to another vault: this entry no longer exists.
                await navigator.pushReplacement(
                  CardDetailsScreen.route(entry: saved),
                );
              } else {
                setState(() {});
              }
            },
          ),
          KeyNestPopupMenuButton<String>(
            icon: const Icon(KeyNestSymbols.moreVert),
            onSelected: (val) async {
              if (val == 'move') {
                await _showMoveToGroup(widget.entry);
              } else if (val == 'duplicate') {
                await _showDuplicateToGroup(widget.entry);
              } else if (val == 'delete') {
                final kdbxBloc = context.read<KdbxBloc>();
                final navigator = Navigator.of(context);
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                final isTrash = KeyNestItemTypeHelper.isEntryInTrash(
                  widget.entry,
                );
                final confirm = await DialogUtils.showConfirmDialog(
                  context: context,
                  params: ConfirmDialogParams(
                    title: isTrash
                        ? loc.deletePermanentlyAction
                        : loc.cardDetailsDeleteTitle,
                    content: isTrash
                        ? loc.cardDetailsDeletePermanentlyConfirm
                        : loc.cardDetailsDeleteConfirm,
                    positiveButtonText: isTrash
                        ? loc.deletePermanentlyAction
                        : loc.deleteAction,
                    destructive: true,
                  ),
                );
                if (confirm == true && mounted) {
                  if (isTrash) {
                    widget.entry.file.deletePermanently(widget.entry);
                  } else {
                    widget.entry.file.deleteEntry(widget.entry);
                  }
                  KeyNestItemTypeHelper.invalidateCache(widget.entry);
                  await kdbxBloc.saveFile(widget.entry.file);
                  KeyNestVaultScope.instance.notifyScopeChanged();
                  if (mounted) {
                    navigator.pop();
                    scaffoldMessenger.clearSnackBars();
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          isTrash
                              ? loc.cardDetailsDeletedPermanently
                              : loc.cardDetailsDeleted,
                        ),
                        duration: const Duration(milliseconds: 1800),
                      ),
                    );
                  }
                }
              } else if (val == 'history') {
                await KeyNestPasswordHistorySheet.show(context, widget.entry);
                if (mounted) {
                  setState(() {});
                }
              }
            },
            itemBuilder: (ctx) => [
              PopupMenuItem(
                value: 'move',
                child: Row(
                  children: [
                    const Icon(KeyNestSymbols.driveFileMove, size: 20),
                    const SizedBox(width: 12),
                    Text(loc.itemDetailMoveToFolder),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'duplicate',
                child: Row(
                  children: [
                    const Icon(KeyNestSymbols.contentCopy, size: 20),
                    const SizedBox(width: 12),
                    Text(loc.itemDetailDuplicate),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(
                      KeyNestSymbols.delete,
                      color: Theme.of(context).colorScheme.error,
                      size: 20,
                    ),
                    SizedBox(width: 12),
                    Text(
                      loc.deleteAction,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'history',
                child: Row(
                  children: [
                    const Icon(KeyNestSymbols.history, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      widget.entry.history.isNotEmpty
                          ? loc.itemDetailHistoryCount(
                              widget.entry.history.length,
                            )
                          : loc.itemDetailHistory,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: KeyNestDetailBody(
        children: [
          KeyNestDetailHeader(
            entry: entry,
            title: title,
            kind: loc.cardDetailsKind,
          ),
          Center(
            child: KeyNestPaymentCardView(
              cardholderName: holder,
              cardNumber: _showNumber
                  ? (formattedNumber.isNotEmpty
                        ? formattedNumber
                        : '•••• •••• •••• ••••')
                  : (cleanNumber.length >= 4
                        ? '•••• •••• •••• ${cleanNumber.substring(cleanNumber.length - 4)}'
                        : '•••• •••• •••• ••••'),
              expiry: expiry,
              cardNetwork: network,
              cardColor: cardColor,
              secondaryColor: secondaryColor,
              finish: finish,
              gradientDirection: gradientDirection,
              orientation: orientation,
              namePosition: namePosition,
              isMasked: !_showNumber,
              onToggleMask: () => setState(() => _showNumber = !_showNumber),
            ),
          ),
          const SizedBox(height: 24),
          KeyNestFieldGroup(
            children: [
              KeyNestDetailField(
                label: loc.cardDetailsCardholder,
                icon: KeyNestSymbols.person,
                value: holder,
                displayValue: holder.isEmpty
                    ? loc.cardDetailsNotSpecified
                    : null,
              ),
              KeyNestDetailField(
                label: loc.cardDetailsNumber,
                icon: KeyNestSymbols.creditCard,
                value: cleanNumber,
                isMonospace: true,
                isMasked: !_showNumber,
                displayValue: _showNumber
                    ? formattedNumber
                    : (cleanNumber.length >= 4
                          ? '•••• •••• •••• ${cleanNumber.substring(cleanNumber.length - 4)}'
                          : '•••• •••• •••• ••••'),
                onToggleMask: () => setState(() => _showNumber = !_showNumber),
                onCopy: () => _copyToClipboard(
                  loc.paymentCardNumber,
                  cleanNumber,
                ),
              ),
              if (expiry.isNotEmpty)
                KeyNestDetailField(
                  label: loc.cardDetailsExpires,
                  icon: KeyNestSymbols.event,
                  value: expiry,
                  isMonospace: true,
                ),
              if (cvv.isNotEmpty)
                KeyNestDetailField(
                  label: loc.cardDetailsSecurityCode,
                  icon: KeyNestSymbols.pin,
                  value: cvv,
                  isMonospace: true,
                  maskLength: cvv.length,
                  isMasked: !_showCvv,
                  onToggleMask: () => setState(() => _showCvv = !_showCvv),
                  onCopy: () => _copyToClipboard(loc.cardDetailsCvv, cvv),
                ),
              if (pin.isNotEmpty)
                KeyNestDetailField(
                  label: loc.cardDetailsPin,
                  icon: KeyNestSymbols.pin,
                  value: pin,
                  isMonospace: true,
                  maskLength: 4,
                  isMasked: !_showPin,
                  onToggleMask: () => setState(() => _showPin = !_showPin),
                  onCopy: () => _copyToClipboard(loc.cardDetailsPin, pin),
                ),
              if (entry.getString(KdbxKey('CardType'))?.getText()?.trim()
                  case final type? when type.isNotEmpty)
                KeyNestDetailField(
                  label: loc.paymentCardType,
                  icon: KeyNestSymbols.creditCard,
                  value: storedNameLabel(loc, type),
                ),
              if (network != 'Auto')
                KeyNestDetailField(
                  label: loc.paymentCardNetwork,
                  icon: KeyNestSymbols.contactless,
                  value: network,
                  canCopy: false,
                ),
            ],
          ),
          KeyNestCustomFieldsGroup(
            entry: entry,
            title: loc.itemDetailMoreDetails,
            fields: entry.stringEntries.where(
              (s) =>
                  !AddPaymentCardScreen.isCardSystemKey(s.key.key) &&
                  s.value?.getText()?.isNotEmpty == true,
            ),
            isRevealed: _revealedCustomFields.contains,
            onToggle: (key) => setState(() {
              if (!_revealedCustomFields.remove(key)) {
                _revealedCustomFields.add(key);
              }
            }),
          ),
          if (notes.isNotEmpty)
            KeyNestFieldGroup(
              children: [
                KeyNestDetailField(
                  label: loc.commonNotes,
                  icon: KeyNestSymbols.notes,
                  value: notes,
                  maxLines: null,
                ),
              ],
            ),
          if (tags.isNotEmpty)
            KeyNestFieldGroup(children: [KeyNestTagsRow(tags: tags)]),
          KeyNestDetailFooter(entry: entry),
        ],
      ),
    );
  }
}
