// ignore_for_file: always_put_control_body_on_new_line
import 'package:kdbx/kdbx.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/totp_parser.dart';

enum DuplicateMatchType {
  exactMatch,
  sameCredentials,
  sameTitleAndUsername,
}

class DuplicateMatch {
  DuplicateMatch({
    required this.existingEntry,
    required this.matchType,
    required this.description,
  });

  final KdbxEntry existingEntry;
  final DuplicateMatchType matchType;
  final String description;
}

class DuplicateCluster {
  DuplicateCluster({
    required this.primaryEntry,
    required this.duplicates,
    required this.reason,
  });

  final KdbxEntry primaryEntry;
  final List<KdbxEntry> duplicates;
  final String reason;
}

/// Utility for detecting duplicate entries across KeyNest vaults,
/// during manual creation, and during CSV/JSON import.
class KeyNestDuplicateDetector {
  KeyNestDuplicateDetector._();

  /// System and UI metadata keys that should not prevent genuine duplicates from matching.
  static bool isSystemKey(String key) {
    if (key.startsWith('FieldType_')) return true;
    const systemKeys = {
      'IsDeleted',
      'is_favorite',
      'IsFavorite',
      'ItemCategory',
      'ItemType',
      'KeyNest_ItemType',
      'KeyNest.ItemType',
      'RecordType',
      'CardColorHex',
      'CardFinish',
      '_keynest_icon',
      'icon',
    };
    return systemKeys.contains(key);
  }

  /// Normalizes a URL for duplicate matching by extracting its host / domain
  /// and stripping protocols, www prefix, query strings, and trailing slashes.
  static String normalizeUrl(String? raw) {
    if (raw == null) return '';
    var text = raw.trim().toLowerCase();
    if (text.isEmpty) return '';

    // Strip protocol
    if (text.startsWith('https://')) {
      text = text.substring(8);
    } else if (text.startsWith('http://')) {
      text = text.substring(7);
    }

    // Strip www.
    if (text.startsWith('www.')) {
      text = text.substring(4);
    }

    // Strip path and query parameters
    final slashIdx = text.indexOf('/');
    if (slashIdx != -1) {
      text = text.substring(0, slashIdx);
    }
    final questionIdx = text.indexOf('?');
    if (questionIdx != -1) {
      text = text.substring(0, questionIdx);
    }

    return text.trim();
  }

  /// Normalizes a URL for complete-duplicate comparison by stripping protocol,
  /// leading `www.`, and trailing slashes while preserving path & query string
  /// so distinct sub-paths (e.g. `github.com/orgA` vs `github.com/orgB`) do not
  /// collide as 100% duplicates.
  static String normalizeUrlPreservingPath(String? raw) {
    if (raw == null) return '';
    var text = raw.trim();
    if (text.isEmpty) return '';

    final lower = text.toLowerCase();
    if (lower.startsWith('https://')) {
      text = text.substring(8);
    } else if (lower.startsWith('http://')) {
      text = text.substring(7);
    }

    if (text.toLowerCase().startsWith('www.')) {
      text = text.substring(4);
    }

    while (text.endsWith('/')) {
      text = text.substring(0, text.length - 1);
    }

    return text.trim().toLowerCase();
  }

  /// Normalizes generic text strings (lowercase and trimmed).
  static String normalize(String? text) {
    return text?.trim().toLowerCase() ?? '';
  }

  /// Normalizes notes body across different line ending styles (CRLF vs LF).
  static String normalizeNotes(String? text) {
    if (text == null) return '';
    return text.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim();
  }

  /// Normalizes card numbers by removing spaces and hyphens.
  static String normalizeCardNumber(String? text) {
    if (text == null) return '';
    return text.replaceAll(RegExp(r'[\s\-]'), '').trim();
  }

  /// Normalizes TOTP secrets (removing spaces and converting to uppercase Base32).
  static String normalizeTotpSecret(String? text) {
    if (text == null) return '';
    return text.replaceAll(RegExp(r'\s+'), '').toUpperCase().trim();
  }

  /// Extracts normalized TOTP secret from an entry.
  static String extractTotpSecret(KdbxEntry entry) {
    final rawOtp =
        entry.getString(KdbxKey('OTPAuth'))?.getText() ??
        entry.getString(KdbxKey('otp'))?.getText() ??
        entry.getString(KdbxKey('TOTP Seed'))?.getText() ??
        entry.getString(KdbxKeyCommon.PASSWORD)?.getText();
    if (rawOtp == null || rawOtp.isEmpty) return '';
    final parsed = TotpQrData.parse(rawOtp);
    if (parsed != null && parsed.secret.isNotEmpty) {
      return normalizeTotpSecret(parsed.secret);
    }
    return normalizeTotpSecret(rawOtp);
  }

  /// Strips trailing duplicate suffixes like " - Copy", " (Copy)", " - Copy 2".
  ///
  /// Anchored to the end of the title: an unanchored pattern also ate the
  /// middle of unrelated titles ("Acme - Copyright" became "acmeright").
  static String cleanTitle(String? text) {
    if (text == null) return '';
    return text
        .trim()
        .replaceAll(
          RegExp(
            r'(?:\s*-\s*copy(?:\s*\d+)?|\s*\(copy(?:\s*\d+)?\))+$',
            caseSensitive: false,
          ),
          '',
        )
        .trim()
        .toLowerCase();
  }

  /// Checks if two entries are exact duplicates across all fields:
  /// Title, Username, Password, URL, Notes, all custom fields, protected status, and attachments.
  static bool areExactDuplicates(KdbxEntry a, KdbxEntry b) =>
      areCompleteDuplicates(a, b);

  /// Checks if two entries are complete duplicates across all relevant fields:
  /// Title, Username, Password, URL, Notes, all custom fields, protected values,
  /// and binary attachments, normalized appropriately by item archetype.
  static bool areCompleteDuplicates(KdbxEntry a, KdbxEntry b) {
    // 0. Check Archetype
    final typeA = KeyNestItemTypeHelper.getItemType(a);
    final typeB = KeyNestItemTypeHelper.getItemType(b);
    if (typeA != typeB) return false;

    // 1. Title Matching
    final titleA = normalize(a.getString(KdbxKeyCommon.TITLE)?.getText());
    final titleB = normalize(b.getString(KdbxKeyCommon.TITLE)?.getText());
    final cTitleA = cleanTitle(titleA);
    final cTitleB = cleanTitle(titleB);
    final titleMatches =
        (titleA.isNotEmpty && titleA == titleB) ||
        (cTitleA.isNotEmpty && cTitleA == cTitleB);
    if (!titleMatches) return false;

    // 2. Archetype-Specific Credential & Field Matching
    switch (typeA) {
      case KeyNestItemType.login:
        final userA = normalize(
          a.getString(KdbxKeyCommon.USER_NAME)?.getText(),
        );
        final userB = normalize(
          b.getString(KdbxKeyCommon.USER_NAME)?.getText(),
        );
        if (userA != userB) return false;

        final passA = a.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        final passB = b.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        if (passA != passB) return false;

        final urlA = normalizeUrlPreservingPath(
          a.getString(KdbxKeyCommon.URL)?.getText(),
        );
        final urlB = normalizeUrlPreservingPath(
          b.getString(KdbxKeyCommon.URL)?.getText(),
        );
        if (urlA != urlB) return false;

        final notesA = normalizeNotes(a.getString(KdbxKey('Notes'))?.getText());
        final notesB = normalizeNotes(b.getString(KdbxKey('Notes'))?.getText());
        if (notesA != notesB) return false;
        break;

      case KeyNestItemType.note:
        final notesA = normalizeNotes(a.getString(KdbxKey('Notes'))?.getText());
        final notesB = normalizeNotes(b.getString(KdbxKey('Notes'))?.getText());
        if (notesA != notesB) return false;
        break;

      case KeyNestItemType.card:
        final numA = normalizeCardNumber(
          a.getString(KdbxKey('CardNumber'))?.getText() ??
              a.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        );
        final numB = normalizeCardNumber(
          b.getString(KdbxKey('CardNumber'))?.getText() ??
              b.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        );
        if (numA != numB) return false;

        final holderA = normalize(
          a.getString(KdbxKey('Cardholder'))?.getText(),
        );
        final holderB = normalize(
          b.getString(KdbxKey('Cardholder'))?.getText(),
        );
        if (holderA != holderB) return false;

        final expA = normalize(a.getString(KdbxKey('Expiry'))?.getText());
        final expB = normalize(b.getString(KdbxKey('Expiry'))?.getText());
        if (expA != expB) return false;

        final cvvA = normalize(a.getString(KdbxKey('CVV'))?.getText());
        final cvvB = normalize(b.getString(KdbxKey('CVV'))?.getText());
        if (cvvA != cvvB) return false;
        break;

      case KeyNestItemType.twoFactor:
        final secA = extractTotpSecret(a);
        final secB = extractTotpSecret(b);
        if (secA != secB) return false;

        final userA = normalize(
          a.getString(KdbxKeyCommon.USER_NAME)?.getText(),
        );
        final userB = normalize(
          b.getString(KdbxKeyCommon.USER_NAME)?.getText(),
        );
        if (userA != userB) return false;
        break;

      case KeyNestItemType.record:
        final recTypeA = KeyNestItemTypeHelper.getRecordType(a);
        final recTypeB = KeyNestItemTypeHelper.getRecordType(b);
        if (recTypeA != recTypeB) return false;

        final passA = a.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        final passB = b.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        if (passA != passB) return false;

        final notesA = normalizeNotes(a.getString(KdbxKey('Notes'))?.getText());
        final notesB = normalizeNotes(b.getString(KdbxKey('Notes'))?.getText());
        if (notesA != notesB) return false;
        break;
    }

    // 3. Compare every remaining string field (ignoring metadata / system
    // keys and the fields already compared with archetype-specific
    // normalization above). This deliberately includes TOTP secrets, PINs,
    // card data stored on non-card entries, etc.: two entries that differ in
    // any of them are NOT duplicates, and the duplicates screen offers
    // deletion.
    final handledKeys = _archetypeHandledKeys(typeA);
    final mapA = <String, StringValue?>{
      for (final e in a.stringEntries)
        if (!isSystemKey(e.key.key) && !handledKeys.contains(e.key.key))
          e.key.key: e.value,
    };
    final mapB = <String, StringValue?>{
      for (final e in b.stringEntries)
        if (!isSystemKey(e.key.key) && !handledKeys.contains(e.key.key))
          e.key.key: e.value,
    };

    final remainingKeys = <String>{...mapA.keys, ...mapB.keys};

    for (final key in remainingKeys) {
      final valA = mapA[key];
      final valB = mapB[key];
      if (valA == null && valB == null) continue;
      if (valA == null || valB == null) return false;

      final textA = valA.getText()?.trim() ?? '';
      final textB = valB.getText()?.trim() ?? '';
      if (textA != textB) return false;
    }

    // 4. Binary Attachments (compare filename, byte length, and exact byte content)
    final aBinaries = a.binaryEntries.toList();
    final bBinaries = b.binaryEntries.toList();
    if (aBinaries.length != bBinaries.length) return false;
    for (final bEntry in aBinaries) {
      final matching = b.getBinary(bEntry.key);
      if (matching == null) return false;
      final bytesA = bEntry.value.value;
      final bytesB = matching.value;
      if (bytesA.length != bytesB.length) return false;
      for (int i = 0; i < bytesA.length; i++) {
        if (bytesA[i] != bytesB[i]) return false;
      }
    }

    return true;
  }

  /// String keys that [areCompleteDuplicates] already compares with
  /// archetype-specific normalization; everything else is compared verbatim.
  static Set<String> _archetypeHandledKeys(KeyNestItemType type) {
    switch (type) {
      case KeyNestItemType.login:
        return const {'Title', 'UserName', 'Password', 'URL', 'Notes'};
      case KeyNestItemType.note:
        return const {'Title', 'Notes'};
      case KeyNestItemType.card:
        return const {
          'Title',
          'CardNumber',
          'Password',
          'Cardholder',
          'Expiry',
          'CVV',
        };
      case KeyNestItemType.twoFactor:
        return const {
          'Title',
          'UserName',
          'Password',
          'OTPAuth',
          'otp',
          'TOTP Seed',
        };
      case KeyNestItemType.record:
        return const {'Title', 'Password', 'Notes'};
    }
  }

  /// Cheap bucketing key: entries that are complete duplicates always share
  /// it, so only entries inside one bucket need the full pairwise comparison.
  /// Keeps large vaults with many same-titled entries away from O(n^2).
  static String _duplicateBucketKey(KdbxEntry entry) {
    final type = KeyNestItemTypeHelper.getItemType(entry);
    final cTitle = cleanTitle(entry.getString(KdbxKeyCommon.TITLE)?.getText());
    final int signature;
    switch (type) {
      case KeyNestItemType.login:
        signature = Object.hash(
          normalize(entry.getString(KdbxKeyCommon.USER_NAME)?.getText()),
          entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '',
          normalizeUrlPreservingPath(
            entry.getString(KdbxKeyCommon.URL)?.getText(),
          ),
        );
        break;
      case KeyNestItemType.note:
        signature = normalizeNotes(
          entry.getString(KdbxKey('Notes'))?.getText(),
        ).hashCode;
        break;
      case KeyNestItemType.card:
        signature = normalizeCardNumber(
          entry.getString(KdbxKey('CardNumber'))?.getText() ??
              entry.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        ).hashCode;
        break;
      case KeyNestItemType.twoFactor:
        signature = Object.hash(
          extractTotpSecret(entry),
          normalize(entry.getString(KdbxKeyCommon.USER_NAME)?.getText()),
        );
        break;
      case KeyNestItemType.record:
        signature =
            (entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '').hashCode;
        break;
    }
    return '${type.name}__${cTitle}__$signature';
  }

  /// Entries eligible for duplicate detection: everything that is not in the
  /// Recycle Bin, a trash folder, or flagged as deleted. A trashed copy must
  /// never be paired with a live entry, otherwise the live one can end up
  /// being offered for deletion as the "duplicate".
  static List<KdbxEntry> _liveEntries(KdbxFile file) => file.body.rootGroup
      .getAllEntries()
      .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
      .toList();

  static void _collectClusters(
    List<KdbxEntry> bucket,
    List<DuplicateCluster> clusters,
  ) {
    final visited = Set<KdbxEntry>.identity();
    for (int i = 0; i < bucket.length; i++) {
      final a = bucket[i];
      if (visited.contains(a)) continue;

      final dupes = <KdbxEntry>[];
      for (int j = i + 1; j < bucket.length; j++) {
        final b = bucket[j];
        if (visited.contains(b)) continue;

        if (areCompleteDuplicates(a, b)) {
          dupes.add(b);
          visited.add(b);
        }
      }

      if (dupes.isNotEmpty) {
        visited.add(a);
        clusters.add(
          DuplicateCluster(
            primaryEntry: a,
            duplicates: dupes,
            reason: appLoc.duplicateReasonIdentical,
          ),
        );
      }
    }
  }

  /// Finds potential duplicates in [file] for a given [entry] (excluding itself).
  static List<DuplicateMatch> findPotentialDuplicates({
    required KdbxFile file,
    required KdbxEntry entry,
  }) {
    final targetTitle = normalize(
      entry.getString(KdbxKeyCommon.TITLE)?.getText(),
    );
    final targetUser = normalize(
      entry.getString(KdbxKeyCommon.USER_NAME)?.getText(),
    );
    final targetUrl = normalizeUrl(
      entry.getString(KdbxKeyCommon.URL)?.getText(),
    );
    final targetPass = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';

    return findMatchesForCredential(
      file: file,
      title: targetTitle,
      username: targetUser,
      url: targetUrl,
      password: targetPass,
      ignoreUuid: entry.uuid,
    );
  }

  /// Checks for matching credentials in [file] given raw fields.
  static List<DuplicateMatch> findMatchesForCredential({
    required KdbxFile file,
    required String title,
    required String username,
    required String url,
    String? password,
    KdbxUuid? ignoreUuid,
  }) {
    return _matchCandidates(
      file.body.rootGroup.getAllEntries(),
      title: title,
      username: username,
      url: url,
      password: password,
      ignoreUuid: ignoreUuid,
    );
  }

  static List<DuplicateMatch> _matchCandidates(
    Iterable<KdbxEntry> candidates, {
    required String title,
    required String username,
    required String url,
    String? password,
    KdbxUuid? ignoreUuid,
  }) {
    final matches = <DuplicateMatch>[];
    final normTitle = normalize(title);
    final cTitle = cleanTitle(title);
    final normUser = normalize(username);
    final normUrl = normalizeUrl(url);
    final pass = password ?? '';

    for (final other in candidates) {
      if (KeyNestItemTypeHelper.isEntryInTrash(other)) continue;
      if (ignoreUuid != null && other.uuid == ignoreUuid) continue;

      final otherTitle = normalize(
        other.getString(KdbxKeyCommon.TITLE)?.getText(),
      );
      final otherCTitle = cleanTitle(otherTitle);
      final otherUser = normalize(
        other.getString(KdbxKeyCommon.USER_NAME)?.getText(),
      );
      final otherUrl = normalizeUrl(
        other.getString(KdbxKeyCommon.URL)?.getText(),
      );
      final otherPass =
          other.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';

      // Exact Match across all standard fields
      if (normTitle.isNotEmpty &&
          (normTitle == otherTitle ||
              (cTitle.isNotEmpty && cTitle == otherCTitle)) &&
          normUser == otherUser &&
          pass == otherPass &&
          normUrl == otherUrl) {
        matches.add(
          DuplicateMatch(
            existingEntry: other,
            matchType: DuplicateMatchType.exactMatch,
            description: 'Identical title, username, password, and URL',
          ),
        );
      }
    }

    return matches;
  }

  /// Scans the entire vault and groups duplicate entries into clusters.
  /// An item is considered a duplicate ONLY IF all of its fields match.
  /// Entries are pre-bucketed by archetype, clean title and a signature of
  /// their identifying fields, so the pairwise comparison only runs between
  /// plausible candidates.
  static List<DuplicateCluster> findDuplicatesInVault(KdbxFile file) {
    final clusters = <DuplicateCluster>[];
    final buckets = <String, List<KdbxEntry>>{};
    for (final entry in _liveEntries(file)) {
      (buckets[_duplicateBucketKey(entry)] ??= []).add(entry);
    }
    for (final bucket in buckets.values) {
      if (bucket.length < 2) continue;
      _collectClusters(bucket, clusters);
    }
    return clusters;
  }

  /// Progressively scans the vault in non-blocking chunks, periodically yielding
  /// to the UI event loop to preserve responsiveness on large vaults.
  static Future<List<DuplicateCluster>> findDuplicatesInVaultAsync(
    KdbxFile file, {
    void Function(double progress)? onProgress,
  }) async {
    final clusters = <DuplicateCluster>[];
    final allEntries = _liveEntries(file);

    if (allEntries.isEmpty) {
      onProgress?.call(1.0);
      return clusters;
    }

    final buckets = <String, List<KdbxEntry>>{};
    for (int i = 0; i < allEntries.length; i++) {
      final entry = allEntries[i];
      (buckets[_duplicateBucketKey(entry)] ??= []).add(entry);

      if (i % 200 == 0) {
        onProgress?.call((i / allEntries.length) * 0.4);
        await Future<void>.delayed(Duration.zero);
      }
    }

    final candidateBuckets = buckets.values.where((b) => b.length > 1).toList();
    final totalBuckets = candidateBuckets.length;

    // Yield by amount of work done rather than by bucket count, so one very
    // large bucket cannot starve the UI either.
    var processedSinceYield = 0;
    for (int b = 0; b < totalBuckets; b++) {
      final bucket = candidateBuckets[b];
      _collectClusters(bucket, clusters);

      processedSinceYield += bucket.length;
      if (processedSinceYield >= 200 || b % 5 == 0) {
        processedSinceYield = 0;
        final prog = 0.4 + (((b + 1) / totalBuckets) * 0.6);
        onProgress?.call(prog);
        await Future<void>.delayed(Duration.zero);
      }
    }

    onProgress?.call(1.0);
    return clusters;
  }
}

/// Title-keyed lookup over the live entries of a vault, giving the same
/// results as [KeyNestDuplicateDetector.findMatchesForCredential] without
/// walking the whole vault for every imported item (which made bulk imports
/// quadratic and froze the UI on large vaults).
class KeyNestCredentialIndex {
  KeyNestCredentialIndex.fromFile(KdbxFile file) {
    for (final entry in file.body.rootGroup.getAllEntries()) {
      if (!KeyNestItemTypeHelper.isEntryInTrash(entry)) {
        add(entry);
      }
    }
  }

  final Map<String, Set<KdbxEntry>> _byCleanTitle = {};

  /// Registers [entry] under its current title. Call again after the title of
  /// an indexed entry changed; matches are always verified against the live
  /// field values, so a stale registration can never produce a false match.
  void add(KdbxEntry entry) {
    final key = KeyNestDuplicateDetector.cleanTitle(
      entry.getString(KdbxKeyCommon.TITLE)?.getText(),
    );
    (_byCleanTitle[key] ??= Set<KdbxEntry>.identity()).add(entry);
  }

  List<DuplicateMatch> findMatches({
    required String title,
    required String username,
    required String url,
    String? password,
  }) {
    final candidates =
        _byCleanTitle[KeyNestDuplicateDetector.cleanTitle(
          title,
        )];
    if (candidates == null) return const [];
    return KeyNestDuplicateDetector._matchCandidates(
      candidates,
      title: title,
      username: username,
      url: url,
      password: password,
    );
  }
}

/// Takes over what only [duplicate] knows into [primary].
///
/// Empty fields are filled. Where both have a different value the one of
/// [primary] stays and the other one is kept as well: in the notes, or as an
/// extra protected field if it is a secret.
void mergeDuplicateStrings(KdbxEntry primary, KdbxEntry duplicate) {
  final notesKey = KdbxKey('Notes');
  final conflicts = <String>[];
  for (final s in duplicate.stringEntries.toList()) {
    if (s.key == notesKey) {
      continue;
    }
    final existing = primary.getString(s.key);
    final existingText = existing?.getText()?.trim() ?? '';
    final text = s.value?.getText()?.trim() ?? '';
    if (text.isEmpty || text == existingText) {
      continue;
    }
    if (existingText.isEmpty) {
      primary.setString(s.key, s.value);
    } else if (s.value is ProtectedValue ||
        existing is ProtectedValue ||
        KeyNestItemTypeHelper.isSensitiveFieldKey(s.key.key)) {
      var key = KdbxKey('${s.key.key} (duplicate)');
      for (var i = 2; primary.getString(key) != null; i++) {
        key = KdbxKey('${s.key.key} (duplicate $i)');
      }
      primary.setString(key, ProtectedValue.fromString(text));
    } else {
      conflicts.add('${s.key.key}: $text');
    }
  }

  final primaryNotes = primary.getString(notesKey);
  final duplicateNotes = duplicate.getString(notesKey);
  final before = primaryNotes?.getText()?.trim() ?? '';
  final other = duplicateNotes?.getText()?.trim() ?? '';
  final notes = [
    if (before.isNotEmpty) before,
    if (other.isNotEmpty && !before.contains(other))
      before.isEmpty ? other : '[Merged Notes]:\n$other',
    if (conflicts.isNotEmpty)
      '[Merged Alternative Values from Duplicate]:\n${conflicts.join('\n')}',
  ].join('\n\n');
  if (notes != before) {
    final isProtected =
        primaryNotes is ProtectedValue || duplicateNotes is ProtectedValue;
    primary.setString(
      notesKey,
      isProtected ? ProtectedValue.fromString(notes) : PlainValue(notes),
    );
  }
}
