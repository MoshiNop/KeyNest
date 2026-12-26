import 'package:flutter/material.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/deps.dart';
import 'package:keynest/bloc/kdbx/file_source_ui.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_support_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_duplicates_screen.dart';
import 'package:keynest/ui/screens/keynest_import_export.dart';
import 'package:keynest/ui/screens/keynest_vault_health_screen.dart';
import 'package:keynest/ui/screens/manage_file.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_vault_sync.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/logging_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';

final _logger = Logger('app_bar_menu');

class AppBarMenu {
  static Future<void> _showThemeSelectionDialog(BuildContext context) async {
    final loc = context.loc;
    final deps = context.read<Deps>();
    final appData = await deps.appDataBloc.store.load();
    if (!context.mounted) {
      return;
    }
    final currentTheme = appData.theme;

    await showDialog<void>(
      context: context,
      builder: (ctx) {
        Widget choice(IconData icon, String label, AppDataTheme? value) =>
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  KeyNestTokens.radiusCompact,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              horizontalTitleGap: 12,
              leading: Icon(icon, size: 22),
              title: Text(label),
              selected: currentTheme == value,
              trailing: currentTheme == value
                  ? Icon(
                      KeyNestSymbols.check,
                      size: 20,
                      color: Theme.of(ctx).colorScheme.primary,
                    )
                  : null,
              onTap: () async {
                Navigator.of(ctx).pop();
                await deps.appDataBloc.update((b, _) => b.theme = value);
              },
            );
        return AlertDialog(
          title: Text(loc.appBarMenuThemeSelection),
          contentPadding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              choice(
                KeyNestSymbols.brightnessAuto,
                loc.preferenceSystemDefault,
                null,
              ),
              choice(
                KeyNestSymbols.lightMode,
                loc.appBarMenuLightTheme,
                AppDataTheme.light,
              ),
              choice(
                KeyNestSymbols.darkMode,
                loc.appBarMenuDarkTheme,
                AppDataTheme.dark,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(loc.cancel),
            ),
          ],
        );
      },
    );
  }

  static Iterable<PopupMenuEntry<VoidCallback>> createDefaultPopupMenuItems(
    BuildContext context,
    OpenedKdbxFiles openedKdbxFiles, {
    List<PopupMenuItem<VoidCallback>> Function(BuildContext context)?
    secondaryBuilder,
    bool isOnOpenFileScreen = false,
  }) {
    final deps = context.read<Deps>();
    final openedFiles = openedKdbxFiles.values;
    final analytics = Provider.of<Analytics>(context, listen: false);
    final loc = AppLocalizations.of(context);

    if (isOnOpenFileScreen) {
      return [
        PopupMenuItem(
          value: () async {
            analytics.events.trackActionPressed(action: 'themeSelection');
            await _showThemeSelectionDialog(context);
          },
          child: _menuTile(
            leading: const Icon(KeyNestSymbols.palette),
            title: Text(loc.appBarMenuThemeSelection),
          ),
        ),
        PopupMenuItem(
          value: () {
            KeyNestSupportService.sendLogs(context);
          },
          child: _menuTile(
            leading: const Icon(KeyNestSymbols.description),
            title: Text(loc.appBarMenuSendLogs),
          ),
        ),
        PopupMenuItem(
          value: () {
            KeyNestSupportService.openAbout(context);
          },
          child: _menuTile(
            leading: const ImageIcon(AssetImage('assets/images/logo_mark.png')),
            title: Text(loc.menuItemAbout),
          ),
        ),
      ];
    }
    return [
      PopupMenuItem(
        value: () {
          analytics.events.trackActionPressed(action: 'generatePassword');
          Navigator.of(context).push(
            PasswordGeneratorScreen.route(finishButton: FinishButtonStyle.save),
          );
        },
        child: _menuTile(
          key: const ValueKey('openPasswordGenerator'),
          leading: const Icon(KeyNestSymbols.password),
          title: Text(loc.menuItemGeneratePassword),
        ),
      ),
      PopupMenuItem(
        value: () {
          analytics.events.trackActionPressed(action: 'preferences');
          Navigator.of(context).push(PreferencesScreen.route());
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.settings),
          title: Text(loc.menuItemPreferences),
        ),
      ),
      PopupMenuItem(
        value: () {
          analytics.events.trackActionPressed(action: 'importExport');
          Navigator.of(context).push(KeyNestImportExportScreen.route());
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.swapVert),
          title: Text(loc.importExportTitle),
        ),
      ),
      PopupMenuItem(
        value: () {
          analytics.events.trackActionPressed(action: 'vaultHealth');
          Navigator.of(context).push(KeyNestVaultHealthScreen.route());
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.healthAndSafety),
          title: Text(loc.appBarMenuVaultHealth),
        ),
      ),
      PopupMenuItem(
        value: () {
          analytics.events.trackActionPressed(action: 'findDuplicates');
          Navigator.of(context).push(KeyNestDuplicatesScreen.route());
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.copyAll),
          title: Text(loc.appBarMenuFindDuplicates),
        ),
      ),
      if (openedFiles.isNotEmpty)
        PopupMenuItem(
          value: () async {
            final kdbxBloc = context.read<KdbxBloc>();
            await keyNestSyncOpenVaults(context, kdbxBloc);
          },
          child: _menuTile(
            leading: const Icon(KeyNestSymbols.sync),
            title: Text(loc.appBarMenuSyncOpenVaults),
          ),
        ),
      ...?(openedFiles.isNotEmpty != true
          ? null
          : (<PopupMenuEntry<VoidCallback>>[
              const PopupMenuDivider(),
            ]).followedBy(
              openedFiles.map(
                (file) => PopupMenuItem(
                  value: () {
                    analytics.events.trackActionPressed(action: 'manageFile');
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).push(ManageFileScreen.route(file.fileSource));
                  },
                  child: _menuTile(
                    leading: file.fileSource.displayIcon.iconData.widget(
                      color: file.openedFile.color,
                    ),
                    title: Text(file.fileSource.displayName),
                    subtitle: Text(
                      file.fileSource.displayPath,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                      maxLines: 1,
                    ),
                  ),
                ),
              ),
            )),
      if (!isOnOpenFileScreen) ...[
        PopupMenuItem(
          value: () {
            analytics.events.trackActionPressed(action: 'openFile');
            Navigator.of(
              context,
              rootNavigator: true,
            ).push(SelectFileScreen.route());
          },
          child: _menuTile(
            key: const ValueKey('openAnotherFile'),
            leading: const Icon(KeyNestSymbols.createNewFolder),
            title: Text(loc.menuItemOpenAnotherFile),
          ),
        ),
      ],
      if (secondaryBuilder != null) ...secondaryBuilder(context),
      const PopupMenuDivider(),
      PopupMenuItem(
        value: () {
          KeyNestSupportService.sendLogs(context);
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.description),
          title: Text(loc.menuItemSupport),
          subtitle: Text(loc.appBarMenuSendLogsSubtitle),
        ),
      ),
      PopupMenuItem(
        onTap: () async {
          analytics.events.trackActionPressed(action: 'forum');
          final url = deps.env.forumUrlNewTopic(
            body: nonNls(
              '\n\n\n'
              'OS: ${KeyNestPlatform.operatingSystem} '
              '${KeyNestPlatform.operatingSystemVersion}\n'
              'App: ${(await deps.env.getAppInfo()).longString}\n'
              '${await LoggingUtils.getDebugDeviceInfo()}',
            ),
            tags: [nonNls('fromapp')],
          );
          _logger.finer('opening url (${url.length}): $url');
          await DialogUtils.openUrl(url);
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.support),
          title: Text(loc.menuItemForum),
          subtitle: Text(loc.menuItemForumSubtitle),
        ),
      ),
      PopupMenuItem(
        value: () {
          KeyNestSupportService.openUserGuide(context);
        },
        child: _menuTile(
          leading: const Icon(KeyNestSymbols.help),
          title: Text(loc.menuItemHelp),
          subtitle: Text(loc.menuItemHelpSubtitle),
        ),
      ),
      PopupMenuItem(
        value: () {
          KeyNestSupportService.openAbout(context);
        },
        child: _menuTile(
          leading: const ImageIcon(AssetImage('assets/images/logo_mark.png')),
          title: Text(loc.menuItemAbout),
        ),
      ),
    ];
  }

  static Widget createOverflowMenuButton(
    BuildContext context, {
    List<PopupMenuItem<VoidCallback>> Function(BuildContext context)? builder,
    List<PopupMenuItem<VoidCallback>> Function(BuildContext context)?
    secondaryBuilder,
    bool isOnOpenFileScreen = false,
  }) {
    final openedFiles = Provider.of<OpenedKdbxFiles>(context);
    return KeyNestPopupMenuButton<VoidCallback>(
      key: const ValueKey('appBarOverflowMenu'),
      onSelected: (val) => val(),
      itemBuilder: (context) => [
        ...?(builder == null ? null : builder(context)),
        ...AppBarMenu.createDefaultPopupMenuItems(
          context,
          openedFiles,
          secondaryBuilder: secondaryBuilder,
          isOnOpenFileScreen: isOnOpenFileScreen,
        ),
      ],
    );
  }
}

/// Menu entries bring their own inset, so the tile inside needs hardly any.
ListTile _menuTile({
  Key? key,
  required Widget leading,
  required Widget title,
  Widget? subtitle,
}) => ListTile(
  key: key,
  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
  horizontalTitleGap: 12,
  minLeadingWidth: 24,
  leading: IconTheme.merge(
    data: const IconThemeData(size: 20),
    child: leading,
  ),
  title: title,
  subtitle: subtitle,
);
