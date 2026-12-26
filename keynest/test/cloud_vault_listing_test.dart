import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source_cloud_storage.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/onedrive/onedrive_provider.dart';
import 'package:keynest/cloud_storage/webdav/webdav_models.dart';
import 'package:keynest/cloud_storage/webdav/webdav_provider.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/ui/screens/keynest_cloud_vault_browser_screen.dart';
import 'package:mockito/mockito.dart';
import 'package:oauth2/oauth2.dart' as oauth2;
import 'package:provider/provider.dart';

import 'util/test_util.dart';
import 'util/test_util.mocks.dart';

/// A listing the way Apache writes it: indented, so that the resource type of
/// a file is not an empty element but one with a line break in it.
String _multiStatus(Map<String, bool> hrefs) =>
    '''
<?xml version="1.0" encoding="utf-8"?>
<D:multistatus xmlns:D="DAV:">
${hrefs.entries.map((e) => '''
  <D:response>
    <D:href>${e.key}</D:href>
    <D:propstat>
      <D:prop>
        <D:getlastmodified>Tue, 15 Nov 1994 08:12:31 GMT</D:getlastmodified>
        ${e.value ? '' : '<D:getcontentlength>2048</D:getcontentlength>'}
        <D:resourcetype>
          ${e.value ? '<D:collection/>' : ''}
        </D:resourcetype>
      </D:prop>
      <D:status>HTTP/1.1 200 OK</D:status>
    </D:propstat>
  </D:response>''').join('\n')}
</D:multistatus>''';

class _FakeAppDataBloc extends Fake implements AppDataBloc {}

class _FakeProvider extends CloudStorageProvider {
  _FakeProvider(this.entities) : super(helper: CloudStorageHelperMock());

  final List<CloudStorageEntity> entities;
  final deleted = <String>[];

  @override
  String get id => 'FakeProvider';

  @override
  String get displayName => 'Fake Cloud';

  @override
  Future<List<CloudStorageEntity>> listVaults() async => [
    for (final e in entities)
      if (!deleted.contains(e.id)) e,
  ];

  @override
  Future<void> deleteEntity(CloudStorageEntity entity) async =>
      deleted.add(entity.id);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

CloudStorageEntity _file(String id, String name) => CloudStorageEntity(
  (b) => b
    ..id = id
    ..name = name
    ..type = CloudStorageEntityType.file
    ..sizeBytes = 2048
    ..modified = DateTime.utc(2026, 5, 4),
);

void main() {
  group('WebDAV', () {
    late HttpServer server;
    late WebDavProvider provider;
    late List<String> requests;
    late Map<String, String> listings;
    var deleteStatus = 204;

    setUp(() async {
      // The binding of the widget test below blocks real connections.
      final overrides = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = overrides);
      requests = [];
      deleteStatus = 204;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        await request.drain<void>();
        requests.add('${request.method} ${request.uri.path}');
        final response = request.response;
        if (request.method == 'PROPFIND') {
          response
            ..statusCode = 207
            ..write(listings[request.uri.path]);
        } else {
          response.statusCode = deleteStatus;
        }
        await response.close();
      });
      provider = WebDavProvider(helper: CloudStorageHelperMock())
        ..client = WebDavClient(
          UserNamePasswordCredentials(
            baseUrl: 'http://127.0.0.1:${server.port}/dav/',
            username: 'u',
            password: 'p',
          ),
        );
    });
    tearDown(() => server.close(force: true));

    test('lists the vaults of the KeyNest folder and the root', () async {
      listings = {
        '/dav/': _multiStatus({
          '/dav/': true,
          '/dav/KeyNest/': true,
          '/dav/other/': true,
          '/dav/root%20vault.kdbx': false,
          '/dav/notes.txt': false,
        }),
        '/dav/KeyNest/': _multiStatus({
          '/dav/KeyNest/': true,
          '/dav/KeyNest/main.kdbx': false,
        }),
      };
      final vaults = await provider.listVaults();
      expect(vaults.map((v) => v.name), ['main.kdbx', 'root vault.kdbx']);
      expect(vaults.first.sizeBytes, 2048);
      expect(vaults.first.modified, DateTime.utc(1994, 11, 15, 8, 12, 31));
    });

    test('deletes a file, and one that is gone is no error', () async {
      final entity = _file('/dav/KeyNest/main.kdbx', 'main.kdbx');
      await provider.deleteEntity(entity);
      expect(requests, ['DELETE /dav/KeyNest/main.kdbx']);
      deleteStatus = 404;
      await provider.deleteEntity(entity);
      deleteStatus = 403;
      await expectLater(provider.deleteEntity(entity), throwsA(anything));
    });

    test('unknown date formats are ignored', () {
      expect(WebDavProvider.parseHttpDate('yesterday'), isNull);
      expect(WebDavProvider.parseHttpDate(null), isNull);
    });
  });

  test('OneDrive lists and deletes vaults', () async {
    final requests = <String>[];
    Map<String, dynamic> item(String id, String name, {bool folder = false}) =>
        <String, dynamic>{
          'id': id,
          'name': name,
          'size': 4096,
          'lastModifiedDateTime': '2026-05-04T03:02:01Z',
          'parentReference': {'path': '/drive/root:'},
          if (folder) 'folder': {'childCount': 1} else 'file': <String, dynamic>{},
        };
    final provider =
        OneDriveProvider(
            env: TestEnv(EnvSecrets.nullSecrets),
            helper: CloudStorageHelperMock(),
          )
          ..client = oauth2.Client(
            oauth2.Credentials('token'),
            httpClient: MockClient((request) async {
              requests.add('${request.method} ${request.url.path}');
              if (request.method == 'DELETE') {
                return http.Response('', 204);
              }
              return http.Response(
                json.encode({
                  'value': request.url.path.contains('folder1')
                      ? [item('f1', 'main.kdbx')]
                      : [
                          item('folder1', 'KeyNest', folder: true),
                          item('f2', 'Old.KDBX'),
                          item('f3', 'photo.jpg'),
                        ],
                }),
                200,
              );
            }),
          );
    final vaults = await provider.listVaults();
    expect(vaults.map((v) => v.id), ['f1', 'f2']);
    expect(vaults.first.sizeBytes, 4096);
    expect(vaults.first.modified, DateTime.utc(2026, 5, 4, 3, 2, 1));

    await provider.deleteEntity(vaults.first);
    expect(requests.last, startsWith('DELETE '));
    expect(requests.last, endsWith('/items/f1'));
  });

  testWidgets('browser deletes the chosen file, not an open one of that name', (
    tester,
  ) async {
    final provider = _FakeProvider([
      _file('a', 'same.kdbx'),
      _file('b', 'same.kdbx'),
    ]);
    final file = TestUtil().createFile();
    final openSource = FileSourceCloudStorage(
      provider: provider,
      fileInfo: const {'id': 'b', 'name': 'same.kdbx', 'path': '/same.kdbx'},
      uuid: 'open-b',
      initialCachedContent: null,
    );
    final bloc = MockKdbxBloc();
    final files = OpenedKdbxFiles({
      openSource: KdbxOpenedFile(
        fileSource: openSource,
        openedFile: OpenedFile(
          (b) => b
            ..uuid = 'open-b'
            ..name = 'same'
            ..sourceType = OpenedFilesSourceType.CloudStorage
            ..sourcePath = '',
        ),
        kdbxFile: file,
        kdbxFileContent: FileContent(Uint8List(0)),
      ),
    });
    when(bloc.openedFiles).thenReturn(files);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KdbxBloc>.value(value: bloc),
          Provider<AppDataBloc>.value(value: _FakeAppDataBloc()),
        ],
        child: MaterialApp(
          home: KeyNestCloudVaultBrowserScreen(provider: provider),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Available Vaults (2)'), findsOneWidget);
    expect(find.textContaining('2.0 KB'), findsNWidgets(2));
    expect(find.text('Linked / Open'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete from Cloud').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete from Cloud'));
    await tester.pumpAndSettle();

    expect(provider.deleted, ['a']);
    expect(find.text('Available Vaults (1)'), findsOneWidget);
    verifyNever(bloc.close(any));
  });
}
