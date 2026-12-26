import 'package:flutter/material.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_source_cloud_storage.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/cloud_storage_ui_auth.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/create_file.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/extension_methods.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

final _logger = Logger('keynest.cloud_storage_ui');

const _maxWidth = 640.0;

class CloudStorageSelector extends StatefulWidget {
  const CloudStorageSelector({
    super.key,
    required this.provider,
    this.browserConfig,
  });

  final CloudStorageProvider provider;
  final CloudStorageSelectorConfig? browserConfig;

  @override
  _CloudStorageSelectorState createState() => _CloudStorageSelectorState();

  static Route<T> route<T extends CloudStorageSelectorResult>(
    CloudStorageProvider provider, [
    CloudStorageSelectorConfig<T>? browserConfig,
  ]) => MaterialPageRoute<T>(
    settings: RouteSettings(name: '/cloudStorage/selector/${provider.id}'),
    builder: (context) => CloudStorageSelector(
      provider: provider,
      browserConfig: browserConfig,
    ),
  );
}

class _CloudStorageSelectorState extends State<CloudStorageSelector> {
  late bool _isSearch;
  CloudStorageEntity? _folder;

  @override
  void initState() {
    super.initState();
    widget.provider.loadSavedAuth().then((_) {
      if (mounted) {
        setState(() {});
      }
    });
    if (widget.browserConfig is CloudStorageBrowserConfig ||
        !(widget.provider.supportSearch)) {
      _isSearch = false;
    } else {
      _isSearch = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = widget.browserConfig;
    final analytics = context.watch<Analytics>();
    final loc = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.cloudStorageAppBarTitle(widget.provider.displayName)),
        actions: widget.provider.isAuthenticated != true
            ? null
            : <Widget>[
                if (widget.browserConfig is CloudStorageOpenConfig) ...[
                  IconButton(
                    tooltip: loc.createNewFile,
                    onPressed: () async {
                      analytics.events.trackCreateFileAt(
                        cloudStorageId: widget.provider.id,
                        category: 'appbar',
                      );
                      await Navigator.of(context).push(
                        CreateFile.route(
                          target: CloudStorageSaveTarget(
                            provider: widget.provider,
                            parent: _folder,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(KeyNestSymbols.add),
                  ),
                ],
                if (widget.provider.supportSearch) ...[
                  IconButton(
                    tooltip: _isSearch
                        ? loc.cloudStorageBrowseFolders
                        : loc.cloudStorageSearchFiles,
                    icon: Icon(
                      _isSearch
                          ? KeyNestSymbols.folderOpen
                          : KeyNestSymbols.search,
                    ),
                    onPressed: () {
                      setState(() {
                        _isSearch = !_isSearch;
                      });
                    },
                  ),
                ],
                IconButton(
                  tooltip: loc.logoutTooltip,
                  onPressed: () async {
                    await widget.provider.logout();
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  icon: const Icon(KeyNestSymbols.linkOff),
                ),
              ],
      ),
      floatingActionButton:
          widget.browserConfig is CloudStorageOpenConfig &&
              widget.provider.isAuthenticated
          ? FloatingActionButton(
              onPressed: () async {
                analytics.events.trackCreateFileAt(
                  cloudStorageId: widget.provider.id,
                  category: 'fab',
                );
                await Navigator.of(context).push(
                  CreateFile.route(
                    target: CloudStorageSaveTarget(
                      provider: widget.provider,
                      parent: _folder,
                    ),
                  ),
                );
              },
              tooltip: loc.createNewFile,
              child: const Icon(KeyNestSymbols.add),
            )
          : null,
      body: widget.provider.isAuthenticated != true
          ? Center(
              child: CloudStorageAuthentication(
                provider: widget.provider,
                onSuccess: () => setState(() {}),
              ),
            )
          : Center(
              child: !_isSearch
                  ? CloudStorageBrowser(
                      onFolderChanged: (folder) => _folder = folder,
                      provider: widget.provider,
                      config: config is CloudStorageBrowserConfig
                          ? config
                          : CloudStorageBrowserConfig(isSave: false),
                    )
                  : CloudStorageSearch(
                      provider: widget.provider,
                      onDirectorySelected: (folder) {
                        setState(() {
                          _folder = folder;
                          _isSearch = false;
                        });
                      },
                    ),
            ),
    );
  }
}

class CloudStorageSearch extends StatefulWidget {
  const CloudStorageSearch({
    super.key,
    required this.provider,
    this.onDirectorySelected,
  });

  final CloudStorageProvider provider;
  final void Function(CloudStorageEntity folder)? onDirectorySelected;

  @override
  _CloudStorageSearchState createState() => _CloudStorageSearchState();
}

class _CloudStorageSearchState extends State<CloudStorageSearch>
    with TaskStateMixin {
  final _searchController = TextEditingController(text: Env.KeePassExtension);
  SearchResponse? _searchResponse;
  Object? _searchError;

  @override
  void initState() {
    super.initState();
    _search();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final searchResponse = _searchResponse;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _maxWidth),
      child: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(
              keyNestPageInset,
              8,
              keyNestPageInset,
              16,
            ),
            child: TextField(
              decoration: InputDecoration(
                labelText: loc.cloudStorageSearchBoxLabel,
                suffixIcon: IconButton(
                  icon: const Icon(KeyNestSymbols.search),
                  onPressed: () => _search(),
                ),
              ),
              controller: _searchController,
              onEditingComplete: _search,
            ),
          ),
          task != null
              ? const Expanded(child: Center(child: KeyNestLoader(size: 56)))
              : _searchError != null
              ? Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: keyNestPageInset,
                    ),
                    child: KeyNestNotice(
                      icon: KeyNestSymbols.cloudOff,
                      tone: KeyNestSemanticTone.error,
                      message: loc.cloudStorageLoadFailed(
                        widget.provider.displayName,
                        _searchError!,
                      ),
                    ),
                  ),
                )
              : searchResponse == null
              ? Container()
              : Expanded(
                  child: SearchResultListView(
                    response: searchResponse,
                    onTap: (entity) {
                      if (entity.type == CloudStorageEntityType.directory) {
                        widget.onDirectorySelected?.call(entity);
                        return;
                      }
                      final source = FileSourceCloudStorage(
                        provider: widget.provider,
                        fileInfo: entity.toSimpleFileInfo(),
                        uuid: AppDataBloc.createUuid(),
                      );
                      Navigator.of(
                        context,
                      ).pop(CloudStorageSelectorLoadResult(source));
                    },
                  ),
                ),
        ],
      ),
    );
  }

  Future<void> _search() => asyncRunTask(
    () async {
      try {
        final results = await widget.provider.search(
          name: _searchController.text,
        );
        _logger.fine('Got results:');
        for (final result in results.results) {
          _logger.fine('${result!.name} (${result.id}');
        }
        if (!mounted) {
          return;
        }
        setState(() {
          _searchResponse = results;
          _searchError = null;
        });
      } catch (e, stackTrace) {
        // A failed listing must not look like an empty account: that invites
        // uploading a duplicate of a vault that already exists remotely.
        _logger.warning('Cloud storage search failed.', e, stackTrace);
        if (!mounted) {
          return;
        }
        setState(() {
          _searchResponse = null;
          _searchError = e;
        });
      }
    },
  );
}

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({
    super.key,
    required this.response,
    required this.onTap,
    this.provider,
  });

  final SearchResponse response;
  final void Function(CloudStorageEntity entity) onTap;
  final CloudStorageProvider? provider;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final length = response.results.length;
    final theme = Theme.of(context);
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(keyNestPageInset, 0, keyNestPageInset, 96),
      itemBuilder: (context, itemId) {
        if (itemId >= length) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
            child: Text(
              loc.cloudStorageItemsInFolder(length),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          );
        }
        final entity = response.results[itemId]!;
        final isDirectory = entity.type == CloudStorageEntityType.directory;
        return KeyNestListSegment(
          index: itemId,
          count: length,
          child: KeyNestSettingsTile(
            icon: KeyNestTileIcon(
              icon: entity.type == CloudStorageEntityType.file
                  ? KeyNestSymbols.description
                  : KeyNestSymbols.folder,
              hue: entity.type == CloudStorageEntityType.file
                  ? KeyNestHue.neutral
                  : KeyNestHue.indigo,
            ),
            title: entity.name!,
            subtitle: entity.path,
            trailing:
                _createMenu(loc, entity) ??
                (isDirectory
                    ? const KeyNestTileChevron()
                    : const SizedBox.shrink()),
            onTap: () => onTap(entity),
          ),
        );
      },
      itemCount: length + 1,
    );
  }

  Widget? _createMenu(AppLocalizations loc, CloudStorageEntity entity) {
    return null;
  }
}

abstract class CloudStorageSelectorConfig<
  T extends CloudStorageSelectorResult
> {}

class CloudStorageOpenConfig
    extends CloudStorageSelectorConfig<CloudStorageSelectorLoadResult> {}

class CloudStorageBrowserConfig
    extends CloudStorageSelectorConfig<CloudStorageSelectorSaveResult> {
  CloudStorageBrowserConfig({this.defaultFileName, this.isSave = true});
  final String? defaultFileName;
  final bool isSave;
}

class CloudStorageBrowser extends StatefulWidget {
  const CloudStorageBrowser({
    super.key,
    required this.provider,
    required this.config,
    required this.onFolderChanged,
  });
  final CloudStorageProvider provider;
  final CloudStorageBrowserConfig config;
  final void Function(CloudStorageEntity? folder) onFolderChanged;

  @override
  _CloudStorageBrowserState createState() => _CloudStorageBrowserState();
}

class _CloudStorageBrowserState extends State<CloudStorageBrowser>
    with FutureTaskStateMixin {
  final List<CloudStorageEntity> _folderBreadcrumbs = [];
  final TextEditingController _fileNameController = TextEditingController();
  SearchResponse? _response;
  CloudStorageEntity? get _folder =>
      _folderBreadcrumbs.isEmpty ? null : _folderBreadcrumbs.last;

  @override
  void initState() {
    super.initState();
    _fileNameController.text =
        widget.config.defaultFileName ?? CharConstants.empty;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (task == null && _response == null) {
      _listFolder();
    }
  }

  Future<void> _listFolder() async {
    final loc = AppLocalizations.of(context);
    widget.onFolderChanged(_folder);
    await asyncRunTask((progress) async {
      final response = await widget.provider.list(parent: _folder);
      setState(() {
        _response = response.rebuild(
          (b) => b.results
            ..where((c) => c!.type != CloudStorageEntityType.unknown)
            ..sort(_compare),
        );
      });
    }, label: loc.loading);
  }

  int _compare(CloudStorageEntity? a, CloudStorageEntity? b) {
    if (a!.type != b!.type) {
      return a.type!.index - b.type!.index;
    }
    return a.name!.toLowerCase().compareTo(b.name!.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final response = _response;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _maxWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextButton.icon(
                  onPressed: () {
                    _folderBreadcrumbs.clear();
                    _listFolder();
                  },
                  icon: const Icon(KeyNestSymbols.folderOpen, size: 20),
                  label: const Text(CharConstants.slash),
                ),
                ..._folderBreadcrumbs.expand(
                  (f) => [
                    Text(
                      CharConstants.chevronRight,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextButton.icon(
                      icon: const Icon(KeyNestSymbols.folderOpen, size: 20),
                      label: Text(f.name!),
                      onPressed: () {
                        _folderBreadcrumbs.removeRange(
                          _folderBreadcrumbs.indexOf(f) + 1,
                          _folderBreadcrumbs.length,
                        );
                        _listFolder();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ProgressOverlay(
              task: task,
              child: task == null && response != null
                  ? SearchResultListView(
                      response: response,
                      provider: widget.provider.takeAs(),
                      onTap: (item) {
                        _logger.fine('Tapped on $item');
                        if (item.type == CloudStorageEntityType.directory) {
                          setState(() {
                            _folderBreadcrumbs.add(item);
                            _listFolder();
                          });
                        } else if (!widget.config.isSave) {
                          final source = FileSourceCloudStorage(
                            provider: widget.provider,
                            fileInfo: item.toSimpleFileInfo(),
                            uuid: AppDataBloc.createUuid(),
                          );
                          Navigator.of(
                            context,
                          ).pop(CloudStorageSelectorLoadResult(source));
                        }
                      },
                    )
                  : const SizedBox.expand(),
            ),
          ),
          if (widget.config.isSave) ...[
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Theme.of(context).dividerColor),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: keyNestPageInset,
                    vertical: 12,
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: TextField(controller: _fileNameController),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        icon: const Icon(KeyNestSymbols.save, size: 20),
                        onPressed: () {
                          Navigator.of(context).pop(
                            CloudStorageSelectorSaveResult(
                              _folder,
                              _fileNameController.text,
                            ),
                          );
                        },
                        label: Text(loc.saveButtonLabel),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
