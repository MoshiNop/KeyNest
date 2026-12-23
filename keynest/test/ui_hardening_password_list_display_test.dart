import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/ui/screens/password_list.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.dart';
import 'util/test_util.mocks.dart';

/// The password list derives what it shows once and uses that same list for
/// rendering, Up/Down navigation and auto-highlight. These tests pin down
/// what that list contains and in which order.
void main() {
  final testUtil = TestUtil();
  late KdbxFile file;
  late MockKdbxBloc kdbxBloc;

  EntryViewModel add(String title, {bool favorite = false}) {
    final entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
    if (favorite) {
      entry.setString(KdbxKey('is_favorite'), PlainValue('true'));
    }
    return EntryViewModel(entry, kdbxBloc);
  }

  List<String?> labels(List<EntryViewModel>? entries) =>
      entries!.map((e) => e.label).toList();

  setUp(() {
    file = testUtil.createFile();
    kdbxBloc = MockKdbxBloc();
    when(kdbxBloc.fileForKdbxFile(any)).thenReturn(
      KdbxOpenedFile(
        fileSource: FileSourceUrl(
          Uri.parse('https://keynest.app/'),
          uuid: AppDataBloc.createUuid(),
        ),
        openedFile: OpenedFile(
          (b) => b
            ..lastOpenedAt = clock.now().toUtc()
            ..uuid = AppDataBloc.createUuid()
            ..sourceType = OpenedFilesSourceType.Url
            ..sourcePath = 'foo'
            ..name = 'bar',
        ),
        kdbxFile: file,
        kdbxFileContent: FileContent(Uint8List(0)),
      ),
    );
  });

  test('unfiltered list is handed through untouched', () {
    final all = [add('alpha'), add('bravo'), add('charlie')];
    final display = PasswordListContent.displayEntriesFor(
      allEntries: all,
      filteredEntries: null,
      favoritesOnly: false,
      selectedCategory: null,
      sortMode: VaultSortMode.alphabeticalAsc,
    );
    expect(identical(display, all), isTrue);
  });

  test('null until the entries are loaded', () {
    expect(
      PasswordListContent.displayEntriesFor(
        allEntries: null,
        filteredEntries: null,
        favoritesOnly: true,
        selectedCategory: null,
        sortMode: VaultSortMode.alphabeticalAsc,
      ),
      isNull,
    );
  });

  test('favourites chip drops the other entries from navigation', () {
    final alpha = add('alpha');
    final bravo = add('bravo', favorite: true);
    final charlie = add('charlie');
    final delta = add('delta', favorite: true);
    final display = PasswordListContent.displayEntriesFor(
      allEntries: [alpha, bravo, charlie, delta],
      filteredEntries: null,
      favoritesOnly: true,
      selectedCategory: null,
      sortMode: VaultSortMode.alphabeticalAsc,
    );
    expect(labels(display), ['bravo', 'delta']);
  });

  test('search results are shown in sort order, not relevance order', () {
    final alpha = add('alpha');
    final bravo = add('bravo');
    final charlie = add('charlie');
    // the search hands its matches over best match first.
    final byRelevance = [charlie, alpha, bravo];

    expect(
      labels(
        PasswordListContent.displayEntriesFor(
          allEntries: [alpha, bravo, charlie],
          filteredEntries: byRelevance,
          favoritesOnly: false,
          selectedCategory: null,
          sortMode: VaultSortMode.alphabeticalAsc,
        ),
      ),
      ['alpha', 'bravo', 'charlie'],
    );
    expect(
      labels(
        PasswordListContent.displayEntriesFor(
          allEntries: [alpha, bravo, charlie],
          filteredEntries: byRelevance,
          favoritesOnly: false,
          selectedCategory: null,
          sortMode: VaultSortMode.alphabeticalDesc,
        ),
      ),
      ['charlie', 'bravo', 'alpha'],
    );
    // the search result itself is left alone.
    expect(labels(byRelevance), ['charlie', 'alpha', 'bravo']);
  });

  test('search and favourites combine', () {
    final alpha = add('alpha', favorite: true);
    final bravo = add('bravo');
    final charlie = add('charlie', favorite: true);
    final display = PasswordListContent.displayEntriesFor(
      allEntries: [alpha, bravo, charlie],
      filteredEntries: [charlie, bravo, alpha],
      favoritesOnly: true,
      selectedCategory: null,
      sortMode: VaultSortMode.alphabeticalAsc,
    );
    expect(labels(display), ['alpha', 'charlie']);
  });

  test('category chip matches case-insensitively', () {
    final alpha = add('alpha');
    final bravo = add('bravo');
    KeyNestItemTypeHelper.setCategory(bravo.entry, 'Work');
    final category = PasswordListContent.displayEntriesFor(
      allEntries: [alpha, bravo],
      filteredEntries: null,
      favoritesOnly: false,
      selectedCategory: 'work',
      sortMode: VaultSortMode.alphabeticalAsc,
    );
    expect(labels(category), ['bravo']);
  });
}
