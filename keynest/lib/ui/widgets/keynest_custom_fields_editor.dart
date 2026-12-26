import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';

/// Editable list of custom fields shared by the note and card forms.
///
/// [onChange] receives the mutation of [fields] to run; the owner applies it
/// inside its own `setState` together with its dirty tracking.
class KeyNestCustomFieldsEditor extends StatelessWidget {
  const KeyNestCustomFieldsEditor({
    super.key,
    required this.fields,
    required this.onChange,
    this.reservedKeys = const {},
  });

  final List<CustomFieldModel> fields;
  final void Function(VoidCallback mutation) onChange;

  /// Names the item itself uses. A custom field must not overwrite them.
  final Set<String> reservedKeys;

  Future<void> _add(BuildContext context) async {
    final field = await KeyNestCustomFieldSheet.promptAddField(
      context,
      existingKeys: {for (final f in fields) f.key},
      reservedKeys: reservedKeys,
    );
    if (field != null && context.mounted) {
      onChange(() => fields.add(field));
    }
  }

  Future<void> _edit(BuildContext context, CustomFieldModel field) async {
    final updated = await KeyNestCustomFieldSheet.promptAddField(
      context,
      existing: field,
      existingKeys: {
        for (final f in fields)
          if (f != field) f.key,
      },
      reservedKeys: reservedKeys,
    );
    final index = fields.indexOf(field);
    if (updated != null && index >= 0 && context.mounted) {
      onChange(() => fields[index] = updated);
    }
  }

  Future<void> _remove(BuildContext context, CustomFieldModel field) async {
    final loc = context.loc;
    final confirmed = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: loc.customFieldsDeleteTitle,
        content: loc.customFieldsDeleteMessage(field.key),
        positiveButtonText: loc.deleteAction,
        negativeButtonText: loc.cancel,
        destructive: true,
      ),
    );
    if (confirmed && context.mounted) {
      onChange(() => fields.remove(field));
    }
  }

  Widget _row(BuildContext context, CustomFieldModel field) {
    final loc = context.loc;
    final isYesNo = field.kind == CustomFieldKind.yesNo;
    final isOn = isYesNo && KeyNestCustomFieldSheet.isTruthy(field.value);
    final isSecret =
        field.kind == CustomFieldKind.hidden ||
        field.kind == CustomFieldKind.pin;
    return KeyNestFieldRow(
      label: field.key,
      icon: keyNestFieldIcon(field.key),
      value: Text(
        isYesNo
            ? (isOn ? loc.customFieldsValueYes : loc.customFieldsValueNo)
            : isSecret
            ? '•' * (field.kind == CustomFieldKind.pin ? 4 : 12)
            : field.value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: isSecret ? const TextStyle(letterSpacing: 2.5) : null,
      ),
      showCopyHint: false,
      onTap: () => _edit(context, field),
      actions: [
        if (isYesNo)
          Switch.adaptive(
            value: isOn,
            onChanged: (value) => onChange(
              () => field.value = KeyNestCustomFieldSheet.boolToString(
                value,
                originalValue: field.value,
              ),
            ),
          ),
        KeyNestRowAction(
          icon: KeyNestSymbols.delete,
          tooltip: loc.customFieldsRemoveTooltip,
          onPressed: () => _remove(context, field),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    return KeyNestFieldGroup(
      title: loc.customFieldsTitle,
      children: [
        for (final field in fields) _row(context, field),
        KeyNestAddRow(
          label: loc.entryAddField,
          onPressed: () => _add(context),
        ),
      ],
    );
  }
}
