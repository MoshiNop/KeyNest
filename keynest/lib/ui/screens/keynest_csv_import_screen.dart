// ignore_for_file: always_put_control_body_on_new_line, deprecated_member_use, use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/models/keynest_csv_mapping.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_card.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

enum KeyNestCsvImportMode {
  quick,
  custom,
}

class KeyNestCsvImportScreen extends StatefulWidget {
  const KeyNestCsvImportScreen({
    super.key,
    required this.fileName,
    required this.csvText,
    required this.parsedRows,
    required this.initialDestination,
  });

  static Route<KeyNestImportExportResult> route({
    required String fileName,
    required String csvText,
    required List<List<String>> parsedRows,
    required KeyNestDestination initialDestination,
  }) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<KeyNestImportExportResult>(
        settings: const RouteSettings(name: '/import/csv'),
        maxWidth: 560,
        maxHeight: 640,
        builder: (context) => KeyNestCsvImportScreen(
          fileName: fileName,
          csvText: csvText,
          parsedRows: parsedRows,
          initialDestination: initialDestination,
        ),
      );
    }
    return MaterialPageRoute<KeyNestImportExportResult>(
      settings: const RouteSettings(name: '/import/csv'),
      builder: (context) => KeyNestCsvImportScreen(
        fileName: fileName,
        csvText: csvText,
        parsedRows: parsedRows,
        initialDestination: initialDestination,
      ),
    );
  }

  final String fileName;
  final String csvText;
  final List<List<String>> parsedRows;
  final KeyNestDestination initialDestination;

  @override
  State<KeyNestCsvImportScreen> createState() => _KeyNestCsvImportScreenState();
}

class _KeyNestCsvImportScreenState extends State<KeyNestCsvImportScreen> {
  late KeyNestDestination _destination;
  KeyNestCsvImportMode _mode = KeyNestCsvImportMode.quick;
  KeyNestImportDuplicateStrategy _duplicateStrategy =
      KeyNestImportDuplicateStrategy.skip;

  late List<String> _headers;
  late List<List<String>> _dataRows;
  late List<KeyNestColumnMapping> _quickMappings;
  late List<KeyNestColumnMapping> _customMappings;

  bool _isImporting = false;
  bool _showSensitive = false;

  @override
  void initState() {
    super.initState();
    _destination = widget.initialDestination;
    _headers = widget.parsedRows.isNotEmpty
        ? widget.parsedRows.first.map((e) => e.trim()).toList()
        : [];
    _dataRows = widget.parsedRows.length > 1
        ? widget.parsedRows.sublist(1)
        : [];

    _quickMappings = KeyNestCsvMappingHelper.autoDetectMappings(_headers);
    // Deep copy for custom mappings so user edits don't mutate quick defaults
    _customMappings = _quickMappings
        .map(
          (m) => KeyNestColumnMapping(
            sourceColumnIndex: m.sourceColumnIndex,
            sourceColumnName: m.sourceColumnName,
            destinationType: m.destinationType,
            standardField: m.standardField,
            customFieldName: m.customFieldName,
          ),
        )
        .toList();
  }

  List<KeyNestColumnMapping> get _activeMappings =>
      _mode == KeyNestCsvImportMode.quick ? _quickMappings : _customMappings;

  String _sampleValueForColumn(int colIdx) {
    for (final row in _dataRows) {
      if (colIdx < row.length && row[colIdx].trim().isNotEmpty) {
        return row[colIdx].trim();
      }
    }
    return '';
  }

  /// Whether the values of the column behind [mapping] must be masked: it
  /// is mapped to a sensitive field, or its header / custom name says so.
  bool _isSensitiveColumn(KeyNestColumnMapping mapping) {
    if (mapping.destinationType == KeyNestMappingDestinationType.standard &&
        (mapping.standardField?.isSensitive ?? false)) {
      return true;
    }
    if (_sensitiveStandardHeaders.contains(
      mapping.sourceColumnName.toLowerCase().replaceAll(
        RegExp(r'[\s_\-]+'),
        '',
      ),
    )) {
      return true;
    }
    return KeyNestItemTypeHelper.isSensitiveFieldKey(
          mapping.sourceColumnName,
        ) ||
        KeyNestItemTypeHelper.isSensitiveFieldKey(
          mapping.customFieldName ?? '',
        );
  }

  /// Normalized headers of well-known exports that carry secrets.
  static const Set<String> _sensitiveStandardHeaders = {
    'password',
    'loginpassword',
    'pass',
    'totp',
    'logintotp',
    'otpauth',
    'otp',
    '2fa',
    'cardnumber',
    'creditcardnumber',
    'number',
    'cvv',
    'cvc',
    'securitycode',
    'verificationcode',
    'pin',
  };

  Future<void> _changeDestination() async {
    final newDest = await KeyNestDestinationPickerSheet.show(
      context,
      initialFile: _destination.file,
      initialGroup: _destination.group,
    );
    if (newDest != null && mounted) {
      setState(() {
        _destination = newDest;
      });
    }
  }

  Future<void> _executeImport() async {
    if (_isImporting) return;
    final loc = context.loc;

    final validation = KeyNestCsvMappingHelper.validateMappings(
      _activeMappings,
    );
    if (!validation.isValid) {
      _showSnack(validation.errors.first, isError: true);
      return;
    }

    final kdbxBloc = context.read<KdbxBloc>();
    if (!kdbxBloc.openedFilesKdbx.contains(_destination.file)) {
      _showSnack(loc.csvImportVaultUnavailable, isError: true);
      return;
    }

    setState(() => _isImporting = true);

    try {
      final result = await KeyNestImportExportService.importMappedCsv(
        kdbxBloc: kdbxBloc,
        targetFile: _destination.file,
        targetGroup: _destination.group,
        rows: widget.parsedRows,
        mappings: _activeMappings,
        duplicateStrategy: _duplicateStrategy,
      );

      if (!mounted) return;

      if (result.success) {
        KeyNestVaultScope.instance.setSelectedVault(
          kdbxBloc,
          _destination.file,
        );
        KeyNestVaultScope.instance.notifyScopeChanged();
        Navigator.of(context).pop(result);
      } else {
        _showSnack(result.message ?? loc.csvImportFailed, isError: true);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(loc.importExportImportError('$e'), isError: true);
      }
    } finally {
      if (mounted) setState(() => _isImporting = false);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        keyNestStatusSnackBar(
          message,
          isError: isError,
          duration: const Duration(seconds: 4),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final loc = context.loc;

    final vaultName = KeyNestVaultScope.cleanVaultName(
      kdbxBloc,
      _destination.file,
    );
    final folderName =
        _destination.group.name.get() ?? loc.importExportRootFolder;

    final validation = KeyNestCsvMappingHelper.validateMappings(
      _activeMappings,
    );
    final previews = KeyNestCsvMappingHelper.previewRows(
      dataRows: _dataRows,
      mappings: _activeMappings,
      maxPreviewCount: 8,
    );

    final readyCount = previews.where((p) => p.isValid).length;
    final issueCount = previews.where((p) => !p.isValid).length;

    final scaffold = Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(loc.csvImportTitle, style: theme.textTheme.titleLarge),
            Text(
              loc.csvImportFileSummary(widget.fileName, _dataRows.length),
              style: theme.textTheme.bodySmall?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ],
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            children: [
              _buildDestinationCard(isDark, vaultName, folderName),
              const SizedBox(height: 16),

              _buildModeSelector(),
              const SizedBox(height: 16),

              if (_mode == KeyNestCsvImportMode.quick)
                _buildQuickImportView(isDark, validation)
              else
                _buildCustomImportView(isDark, validation),

              const SizedBox(height: 24),

              _buildDuplicateStrategySelector(isDark),
              const SizedBox(height: 24),

              _buildPreviewSection(isDark, previews, readyCount, issueCount),
              // Clear of the bar at the bottom.
              const SizedBox(height: 100),
            ],
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomBar(isDark, validation),
          ),

          if (_isImporting)
            Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: KeyNestCard(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const KeyNestLoader(),
                    const SizedBox(height: 20),
                    Text(
                      loc.csvImportImporting,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );

    // Back must not abandon an in-flight import.
    return PopScope(canPop: !_isImporting, child: scaffold);
  }

  Widget _buildDestinationCard(
    bool isDark,
    String vaultName,
    String folderName,
  ) {
    final loc = context.loc;
    final theme = Theme.of(context);
    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: [
              Icon(
                KeyNestSymbols.folderShared,
                color: KeyNestTokens.textSecondaryFor(isDark),
                size: 22,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.csvImportDestination,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                    Text(
                      '$vaultName  •  $folderName',
                      style: theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: _isImporting ? null : _changeDestination,
                child: Text(loc.csvImportChangeDestination),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildModeSelector() => KeyNestSegmentedControl<KeyNestCsvImportMode>(
    options: [
      (
        value: KeyNestCsvImportMode.quick,
        label: context.loc.csvImportModeQuick,
        icon: KeyNestSymbols.autoAwesome,
      ),
      (
        value: KeyNestCsvImportMode.custom,
        label: context.loc.csvImportModeCustom,
        icon: KeyNestSymbols.tune,
      ),
    ],
    selected: _mode,
    onChanged: _isImporting ? null : (mode) => setState(() => _mode = mode),
  );

  /// What the chosen mode does.
  Widget _buildModeHint(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(6, 0, 6, 24),
    child: Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: KeyNestTokens.textSecondaryFor(
          Theme.of(context).brightness == Brightness.dark,
        ),
      ),
    ),
  );

  Widget _buildQuickImportView(
    bool isDark,
    KeyNestCsvMappingValidation validation,
  ) {
    final loc = context.loc;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildModeHint(loc.csvImportModeQuickHint),
        if (!validation.isValid) ...[
          _buildMappingErrors(isDark, validation),
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 0, 6, 24),
            child: Text(
              loc.csvImportSwitchToCustom,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
        KeyNestFieldGroup(
          title: loc.csvImportDetectedColumns(_quickMappings.length),
          margin: EdgeInsets.zero,
          children: [
            for (final m in _quickMappings)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        m.sourceColumnName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ),
                    Icon(
                      KeyNestSymbols.arrowForward,
                      size: 16,
                      color: KeyNestTokens.textTertiaryFor(isDark),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        m.destinationLabel(loc),
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: m.isSkipped
                              ? KeyNestTokens.textSecondaryFor(isDark)
                              : m.isCustomField
                              ? theme.colorScheme.primary
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () =>
                setState(() => _mode = KeyNestCsvImportMode.custom),
            icon: const Icon(KeyNestSymbols.editNote, size: 18),
            label: Text(loc.csvImportCustomize),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomImportView(
    bool isDark,
    KeyNestCsvMappingValidation validation,
  ) {
    final loc = context.loc;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildModeHint(loc.csvImportModeCustomHint),
        if (!validation.isValid) _buildMappingErrors(isDark, validation),
        if (validation.isValid && validation.warnings.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: KeyNestNotice(
              message: validation.warnings.join('\n'),
              tone: KeyNestSemanticTone.warning,
            ),
          ),
        KeyNestFieldGroup(
          title: loc.csvImportColumnAssignments(_customMappings.length),
          margin: EdgeInsets.zero,
          children: [
            for (int i = 0; i < _customMappings.length; i++)
              _buildColumnMappingCard(i, isDark),
          ],
        ),
      ],
    );
  }

  Widget _buildColumnMappingCard(int index, bool isDark) {
    final loc = context.loc;
    final mapping = _customMappings[index];
    final rawSample = _sampleValueForColumn(mapping.sourceColumnIndex);
    // The sample is a real value from the file: never show a password, TOTP
    // seed or card secret in clear text unless the user asked to reveal them.
    final sampleVal =
        (rawSample.isNotEmpty && !_showSensitive && _isSensitiveColumn(mapping))
        ? '\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022'
        : rawSample;

    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(isDark);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                loc.csvImportColumnNumber(index + 1),
                style: theme.textTheme.labelSmall?.copyWith(color: secondary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  mapping.sourceColumnName,
                  style: theme.textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (sampleVal.isNotEmpty) ...[
                const SizedBox(width: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 160),
                  child: Text(
                    loc.csvImportSample(sampleVal),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              Text(
                loc.csvImportMapTo,
                style: theme.textTheme.bodySmall?.copyWith(color: secondary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: KeyNestTokens.hover(isDark),
                    borderRadius: BorderRadius.circular(
                      KeyNestTokens.radiusCompact,
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: _getDropdownKey(mapping),
                      icon: const Icon(KeyNestSymbols.expandMore, size: 20),
                      borderRadius: BorderRadius.circular(
                        KeyNestTokens.radiusCompact,
                      ),
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: KeyNestTokens.textPrimaryFor(isDark),
                      ),
                      dropdownColor: theme.popupMenuTheme.color,
                      items: _buildDestinationDropdownItems(),
                      onChanged: (val) {
                        if (val == null) return;
                        _applyDropdownSelection(mapping, val);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (mapping.isCustomField) ...[
            const SizedBox(height: 12),
            TextFormField(
              key: ValueKey('custom_field_${mapping.sourceColumnIndex}'),
              initialValue: mapping.customFieldName ?? mapping.sourceColumnName,
              decoration: InputDecoration(
                labelText: loc.csvImportCustomFieldName,
                suffixIcon: const Icon(KeyNestSymbols.edit, size: 18),
              ),
              onChanged: (val) {
                setState(() {
                  mapping.customFieldName = val;
                });
              },
            ),
          ],
        ],
      ),
    );
  }

  String _getDropdownKey(KeyNestColumnMapping m) {
    if (m.isSkipped) return '__skip__';
    if (m.isCustomField) return '__custom__';
    if (m.standardField != null) return 'std_${m.standardField!.name}';
    return '__skip__';
  }

  void _applyDropdownSelection(KeyNestColumnMapping mapping, String key) {
    setState(() {
      if (key == '__skip__') {
        mapping.destinationType = KeyNestMappingDestinationType.skip;
        mapping.standardField = null;
      } else if (key == '__custom__') {
        mapping.destinationType = KeyNestMappingDestinationType.customField;
        mapping.standardField = null;
        mapping.customFieldName ??= mapping.sourceColumnName;
      } else if (key.startsWith('std_')) {
        final fieldName = key.substring(4);
        final field = KeyNestStandardField.values.firstWhere(
          (f) => f.name == fieldName,
          orElse: () => KeyNestStandardField.title,
        );
        mapping.destinationType = KeyNestMappingDestinationType.standard;
        mapping.standardField = field;
      }
    });
  }

  List<DropdownMenuItem<String>> _buildDestinationDropdownItems() {
    final loc = context.loc;
    final items = <DropdownMenuItem<String>>[];
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    for (final field in KeyNestStandardField.values) {
      items.add(
        DropdownMenuItem(
          value: 'std_${field.name}',
          child: Text(field.localizedLabel(loc)),
        ),
      );
    }

    items.add(
      DropdownMenuItem(
        value: '__custom__',
        child: Row(
          children: [
            Icon(
              KeyNestSymbols.addCircle,
              size: 18,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                loc.csvImportMapToCustom,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );

    items.add(
      DropdownMenuItem(
        value: '__skip__',
        child: Row(
          children: [
            Icon(KeyNestSymbols.block, size: 18, color: muted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                loc.csvImportMapToSkip,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: muted),
              ),
            ),
          ],
        ),
      ),
    );

    return items;
  }

  Widget _buildDuplicateStrategySelector(bool isDark) {
    final loc = context.loc;
    final theme = Theme.of(context);
    return KeyNestFieldGroup(
      title: loc.csvImportDuplicatesHeader,
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          child: DropdownButtonFormField<KeyNestImportDuplicateStrategy>(
            value: _duplicateStrategy,
            // The longest choice is wider than a small phone.
            isExpanded: true,
            isDense: false,
            icon: const Icon(KeyNestSymbols.expandMore, size: 20),
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
            decoration: keyNestInlineInput(''),
            style: theme.textTheme.titleSmall?.copyWith(
              color: KeyNestTokens.textPrimaryFor(isDark),
            ),
            dropdownColor: theme.popupMenuTheme.color,
            items: [
              DropdownMenuItem(
                value: KeyNestImportDuplicateStrategy.skip,
                child: Text(loc.csvImportDuplicatesSkip),
              ),
              DropdownMenuItem(
                value: KeyNestImportDuplicateStrategy.update,
                child: Text(loc.csvImportDuplicatesUpdate),
              ),
              DropdownMenuItem(
                value: KeyNestImportDuplicateStrategy.keepBoth,
                child: Text(loc.csvImportDuplicatesKeepBoth),
              ),
            ],
            onChanged: (val) {
              if (val != null) setState(() => _duplicateStrategy = val);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewSection(
    bool isDark,
    List<KeyNestCsvRowPreview> previews,
    int readyCount,
    int issueCount,
  ) {
    final loc = context.loc;
    final theme = Theme.of(context);
    Widget count(String text, IconData icon, Color color) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: theme.textTheme.labelMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyNestSectionLabel(
          loc.csvImportPreviewHeader,
          trailing: Tooltip(
            message: _showSensitive
                ? loc.csvImportHideSecrets
                : loc.csvImportRevealSecrets,
            child: TextButton.icon(
              icon: Icon(
                _showSensitive
                    ? KeyNestSymbols.visibilityOff
                    : KeyNestSymbols.visibility,
                size: 18,
              ),
              label: Text(
                _showSensitive ? loc.csvImportHide : loc.csvImportReveal,
              ),
              onPressed: () => setState(() => _showSensitive = !_showSensitive),
            ),
          ),
        ),
        KeyNestFieldGroup(
          margin: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Wrap(
                spacing: 16,
                runSpacing: 6,
                children: [
                  count(
                    loc.csvImportValidCount(readyCount),
                    KeyNestSymbols.checkCircle,
                    KeyNestTokens.successColorFor(isDark),
                  ),
                  if (issueCount > 0)
                    count(
                      loc.csvImportIssueCount(issueCount),
                      KeyNestSymbols.warning,
                      KeyNestTokens.warningColorFor(isDark),
                    ),
                ],
              ),
            ),
            if (previews.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  loc.csvImportNoRecords,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            for (final p in previews) _buildRowPreviewCard(p, isDark),
          ],
        ),
      ],
    );
  }

  Widget _buildRowPreviewCard(KeyNestCsvRowPreview preview, bool isDark) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    final rowNumber = Text(
      loc.csvImportRowNumber(preview.rowIndex),
      style: theme.textTheme.labelSmall?.copyWith(color: secondary),
    );
    final title = Text(
      preview.title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.titleSmall,
    );
    final status = Text(
      preview.isValid ? loc.csvImportRowValid : loc.csvImportRowInvalid,
      style: theme.textTheme.labelSmall?.copyWith(
        color: preview.isValid
            ? KeyNestTokens.successColorFor(isDark)
            : theme.colorScheme.error,
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Large text needs the whole line for the title.
          if (MediaQuery.textScalerOf(context).scale(10) > 14) ...[
            Wrap(spacing: 12, children: [rowNumber, status]),
            title,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                rowNumber,
                const SizedBox(width: 10),
                Expanded(child: title),
                const SizedBox(width: 12),
                status,
              ],
            ),
          if (preview.issueReason != null) ...[
            const SizedBox(height: 4),
            Text(
              preview.issueReason!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: KeyNestTokens.warningColorFor(isDark),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 4,
            children: preview.mappedValues.entries.map((e) {
              final field = KeyNestStandardField.values
                  .where((f) => f.label == e.key)
                  .firstOrNull;
              final isSensitive =
                  (field?.isSensitive ?? false) ||
                  KeyNestItemTypeHelper.isSensitiveFieldKey(
                    e.key.startsWith('[Custom] ')
                        ? e.key.substring('[Custom] '.length)
                        : e.key,
                  );
              final displayVal = (isSensitive && !_showSensitive)
                  ? '••••••••'
                  : e.value;

              return Text.rich(
                TextSpan(
                  style: theme.textTheme.bodySmall,
                  children: [
                    TextSpan(
                      text: '${field?.localizedLabel(loc) ?? e.key}: ',
                      style: TextStyle(color: secondary),
                    ),
                    TextSpan(
                      text: displayVal.isNotEmpty
                          ? displayVal
                          : loc.csvImportEmptyValue,
                      style: displayVal.isEmpty
                          ? TextStyle(color: secondary)
                          : null,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMappingErrors(
    bool isDark,
    KeyNestCsvMappingValidation validation,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: KeyNestNotice(
        title: context.loc.csvImportMappingErrorTitle,
        message: validation.errors.map((err) => '• $err').join('\n'),
        tone: KeyNestSemanticTone.error,
        icon: KeyNestSymbols.warning,
      ),
    );
  }

  Widget _buildBottomBar(
    bool isDark,
    KeyNestCsvMappingValidation validation,
  ) {
    final loc = context.loc;
    final canImport = validation.isValid && !_isImporting;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: KeyNestTokens.segment(isDark),
        border: Border(
          top: BorderSide(color: KeyNestTokens.hairline(isDark)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _isImporting
                    ? null
                    : () => Navigator.of(context).pop(),
                child: Text(loc.cancel),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: canImport ? _executeImport : null,
                icon: _isImporting
                    ? const KeyNestLoader(size: 18)
                    : const Icon(KeyNestSymbols.fileDownloadDone, size: 18),
                label: Text(
                  _isImporting
                      ? loc.csvImportButtonBusy
                      : loc.csvImportButton(_dataRows.length),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
