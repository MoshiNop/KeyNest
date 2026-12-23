import 'dart:async';
import 'dart:math' as math;

import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/centered_icon.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/extension_methods.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/predefined_icons.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as path;

part 'icon_selector.freezed.dart';

final _logger = Logger('keynest.icon_selector');

class IconSelectorDialog extends StatefulWidget {
  const IconSelectorDialog({super.key, this.initialSelection, this.kdbxFile});

  final SelectedIcon? initialSelection;
  final KdbxFile? kdbxFile;

  @override
  _IconSelectorDialogState createState() => _IconSelectorDialogState();

  static Future<SelectedIcon?> show(
    BuildContext context, {
    SelectedIcon? initialSelection,
    KdbxFile? kdbxFile,
  }) {
    return showDialog<SelectedIcon>(
      context: context,
      builder: (context) => IconSelectorDialog(
        initialSelection: initialSelection,
        kdbxFile: kdbxFile,
      ),
    );
  }
}

class _IconSelectorDialogState extends State<IconSelectorDialog> {
  final _selectorKey = GlobalKey<_IconSelectorState>();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final matLoc = MaterialLocalizations.of(context);
    return AlertDialog(
      content: IconSelector(
        key: _selectorKey,
        initialSelection: widget.initialSelection,
        kdbxFile: widget.kdbxFile,
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(matLoc.cancelButtonLabel),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(_selectorKey.currentState!._selection);
          },
          child: Text(loc.selectIconDialogAction),
        ),
      ],
    );
  }
}

class IconSelector extends StatefulWidget {
  const IconSelector({
    super.key,
    required this.initialSelection,
    required this.kdbxFile,
  });

  final SelectedIcon? initialSelection;
  final KdbxFile? kdbxFile;

  @override
  _IconSelectorState createState() => _IconSelectorState();
}

class _IconSelectorState extends State<IconSelector> {
  SelectedIcon? _selection;
  KdbxFile? _kdbxFile;

  @override
  void initState() {
    super.initState();
    _selection = widget.initialSelection;
    _kdbxFile = widget.kdbxFile;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 480,
      height: math.min(560, MediaQuery.sizeOf(context).height * 0.7),
      child: GridView.extent(
        maxCrossAxisExtent: 64,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        children: <Widget>[
          _IconCell(
            isSelected: false,
            onTap: _readFile,
            builder: (color) =>
                FaIcon(FontAwesomeIcons.plus, size: 20, color: color),
          ),
          ..._kdbxFile!.body.meta.customIcons.values.map(
            (value) => IconSelectorCustomIcon(
              iconData: value.data,
              isSelected: _checkSelected(_selection!, value),
              onTap: () {
                _logger.fine('Selected custom icon.');
                setState(() => _selection = SelectedIcon.custom(value));
              },
            ),
          ),
          ...KdbxIcon.values.map(
            (icon) => IconSelectorIcon(
              iconData: PredefinedIcons.iconFor(icon),
              isSelected: _checkSelected(_selection!, icon),
              onTap: () {
                _logger.fine('Selected icon $icon');
                setState(() => _selection = SelectedIcon.predefined(icon));
              },
            ),
          ),
        ],
      ),
    );
    //    });
  }

  bool _checkSelected(SelectedIcon selection, dynamic value) {
    final predefined = selection.map(
      predefined: (value) => value.icon,
      custom: (value) => null,
    );
    final custom = selection.map(
      predefined: (value) => null,
      custom: (value) => value.custom,
    );
    final selectedIconKdbx = custom ?? predefined;
    return value == selectedIconKdbx;
  }

  Future<void> _readFile() async {
    if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
      await FilePickerWritable().openFile((fileInfo, file) async {
        final fileName = fileInfo.fileName ?? file.path;
        final bytes = await file.readAsBytes();
        await _savePngFile(fileName, bytes);
        return fileInfo;
      });
    } else {
      final loc = AppLocalizations.of(context);
      final typeGroup = XTypeGroup(
        label: loc.fileTypePngs,
        // extensions: ['jpg', 'png', 'jpeg', 'gif'],
        extensions: const [AppConstants.pngExtensionNoDot],
      );
      final file = await openFile(acceptedTypeGroups: [typeGroup]);
      if (file != null) {
        final fileName = path.basename(file.path);
        final bytes = await file.readAsBytes();
        await _savePngFile(fileName, bytes);
      }
    }
  }

  Future<void> _savePngFile(String fileName, Uint8List bytes) async {
    final loc = AppLocalizations.of(context);
    if (!fileName.toLowerCase().endsWith(AppConstants.pngExtension)) {
      await DialogUtils.showSimpleAlertDialog(
        context,
        null,
        loc.notPngError,
        routeAppend: 'customIconPngError',
      );
      return;
    }
    if (bytes.lengthInBytes > 10 * 1024) {
      if (!await DialogUtils.showConfirmDialog(
        context: context,
        params: ConfirmDialogParams(
          content: loc.iconPngSizeWarning,
        ),
      )) {
        return;
      }
    }
    final newIcon = KdbxCustomIcon(uuid: KdbxUuid.random(), data: bytes);
    setState(() {
      _kdbxFile!.body.meta.addCustomIcon(newIcon);
      _selection = SelectedIcon.custom(newIcon);
    });
  }
}

/// One choice of the grid. The chosen one is filled and rounder.
class _IconCell extends StatelessWidget {
  const _IconCell({
    required this.isSelected,
    required this.onTap,
    required this.builder,
  });

  final bool isSelected;
  final VoidCallback? onTap;
  final Widget Function(Color color) builder;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(
      isSelected ? KeyNestTokens.radiusCard : KeyNestTokens.radiusCompact,
    );
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected
            ? KeyNestTokens.selection(isDark)
            : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Center(
            child: builder(
              isSelected
                  ? KeyNestTokens.onSelection(isDark)
                  : KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
        ),
      ),
    );
  }
}

class IconSelectorIcon extends StatelessWidget {
  const IconSelectorIcon({
    super.key,
    this.iconData,
    this.isSelected,
    this.onTap,
  });

  final FaIconData? iconData;
  final bool? isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _IconCell(
      isSelected: isSelected ?? false,
      onTap: onTap,
      builder: (color) => FaIcon(iconData, size: 20, color: color),
    );
  }
}

class IconSelectorCustomIcon extends StatelessWidget {
  const IconSelectorCustomIcon({
    super.key,
    this.iconData,
    this.isSelected,
    this.onTap,
  });

  final Uint8List? iconData;
  final bool? isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const size = 28.0;
    return _IconCell(
      isSelected: isSelected ?? false,
      onTap: onTap,
      builder: (_) => Image.memory(
        iconData!,
        width: size,
        height: size,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
        fit: BoxFit.contain,
      ),
    );
  }
}

@freezed
sealed class SelectedIcon with _$SelectedIcon {
  const factory SelectedIcon.predefined(KdbxIcon icon) =
      _SelectedIconPredefined;

  const factory SelectedIcon.custom(KdbxCustomIcon custom) =
      _SelectedIconCustom;

  factory SelectedIcon.fromObject(KdbxObject object) =>
      (object.customIcon?.let((custom) => SelectedIcon.custom(custom)) ??
      object.icon.get()?.let((icon) => SelectedIcon.predefined(icon)))!;
}

class IconSelectorFormField extends StatelessWidget {
  const IconSelectorFormField({
    super.key,
    required this.initialValue,
    required this.onSaved,
    required this.kdbxFile,
    this.onChanged,
  });
  final SelectedIcon initialValue;
  final KdbxFile? kdbxFile;
  final void Function(SelectedIcon? icon) onSaved;
  final void Function(SelectedIcon icon)? onChanged;

  @override
  Widget build(BuildContext context) {
    return FormField<SelectedIcon>(
      builder: (formFieldState) {
        final theme = Theme.of(context);
        final value = formFieldState.value!;

        const iconSize = 26.0;
        return Tooltip(
          message: 'Change icon',
          child: InkWell(
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
            onTap: () async {
              final newIcon = await IconSelectorDialog.show(
                context,
                initialSelection: value,
                kdbxFile: kdbxFile,
              );
              if (newIcon != null) {
                final change = newIcon;
                formFieldState.didChange(change);
                onChanged?.call(change);
              }
            },
            child: KeyNestItemAvatar(
              size: 52,
              child: value.map(
                predefined: (predefined) => CenteredIcon(
                  icon: PredefinedIcons.iconFor(predefined.icon).data,
                  size: iconSize,
                  color: KeyNestTokens.textSecondaryFor(
                    theme.brightness == Brightness.dark,
                  ),
                ),
                custom: (custom) => Image.memory(
                  custom.custom.data,
                  width: iconSize,
                  height: iconSize,
                  cacheWidth:
                      (iconSize * MediaQuery.devicePixelRatioOf(context))
                          .round(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        );
      },
      initialValue: initialValue,
      onSaved: onSaved,
    );
  }
}
