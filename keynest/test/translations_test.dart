import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/widgets/keynest_item_detail.dart';
import 'package:keynest/utils/app_languages.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';

/// Terms that every language writes as in English.
const _unchanged = [
  'KeyNest',
  'KeePass',
  'KDBX',
  'TOTP',
  'OTP',
  'PIN',
  'CVV',
  'URL',
  'QR',
  'CSV',
  'JSON',
  'XML',
  'SSH',
  'API',
  'OAuth',
  'WebDAV',
  'OneDrive',
  'Dropbox',
  'Google Drive',
  'GitHub',
  'Client ID',
];

Map<String, String> _texts(File file) => {
  for (final entry
      in (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>).entries)
    if (!entry.key.startsWith('@')) entry.key: entry.value as String,
};

/// Names of the placeholders and ICU arguments in [text].
Set<String> _placeholders(String text) => {
  for (final match in RegExp(r'\{\s*(\w+)\s*(?:\}|,)').allMatches(text))
    match[1]!,
};

/// `{x, select, ...}` branches: a missing one would silently show `other`.
Set<String> _selectBranches(String text) => {
  if (text.contains(RegExp(r',\s*select\s*,')))
    for (final match in RegExp(r'(\w+)\s*\{').allMatches(text)) match[1]!,
};

void main() {
  final folder = Directory('lib/l10n');
  final english = _texts(File('lib/l10n/app_en.arb'));
  final files = {
    for (final file in folder.listSync().whereType<File>())
      RegExp(r'app_(\w+)\.arb$').firstMatch(file.path)![1]!: file,
  };

  test('every language has a name and is declared on each platform', () {
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
      files.keys.toSet(),
    );
    expect(appLanguageNames.keys.toSet(), files.keys.toSet());
    final android = File(
      'android/app/src/main/res/xml/locales_config.xml',
    ).readAsStringSync();
    final ios = File('ios/Runner/Info.plist').readAsStringSync();
    final macos = File('macos/Runner/Info.plist').readAsStringSync();
    for (final code in files.keys) {
      expect(android, contains(RegExp('android:name="$code["-]')));
      expect(ios, contains(RegExp('<string>$code[<-]')));
      expect(macos, contains(RegExp('<string>$code[<-]')));
    }
  });

  for (final MapEntry(key: code, value: file) in files.entries) {
    if (code == 'en') {
      continue;
    }
    test('$code is complete and keeps placeholders and technical terms', () {
      final translated = _texts(file);
      expect(translated.keys.toSet(), english.keys.toSet());
      final problems = <String>[];
      for (final MapEntry(:key, value: source) in english.entries) {
        final text = translated[key]!;
        if (text.trim().isEmpty) {
          problems.add('$key is empty');
        }
        if (!_equal(_placeholders(source), _placeholders(text))) {
          problems.add('$key has other placeholders');
        }
        // Their singular also covers 0, so a fixed number would be wrong.
        if (const ['bn', 'fr', 'hi', 'pt'].contains(code) &&
            text.contains(RegExp(r'(=1|one)\s*\{[^{}]*\b1(?!\d)[^{}]*\}'))) {
          problems.add('$key has a fixed 1 in the singular');
        }
        if (!_equal(_selectBranches(source), _selectBranches(text))) {
          problems.add('$key has other select branches');
        }
        for (final term in _unchanged) {
          if (source.contains(RegExp('(?<!\\w)$term(?!\\w)')) &&
              !text.contains(term)) {
            problems.add('$key does not keep $term');
          }
        }
      }
      expect(problems, isEmpty);
    });
  }

  test('an unknown or missing language setting follows the system', () {
    expect(localeFromSetting(null), isNull);
    expect(localeFromSetting('xx'), isNull);
    expect(localeFromSetting('en')?.languageCode, 'en');
    expect(localeFromSetting('en_US')?.languageCode, 'en');
  });

  test('built-in names are shown translated, names of the user are not', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final loc = lookupAppLocalizations(locale);
      expect(storedNameLabel(loc, 'Shopping'), loc.categoryShopping);
      expect(storedNameLabel(loc, 'My own'), 'My own');
    }
  });

  testWidgets('a translated label does not make a secret copy as plain text', (
    tester,
  ) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.keynest/misc'),
      (call) async {
        calls.add(call.method);
        return true;
      },
    );
    KeyNestPlatform.debugOverrideIsAndroid = true;
    addTearDown(() => KeyNestPlatform.debugOverrideIsAndroid = null);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: KeyNestDetailField(
            label: 'Contraseña',
            fieldKey: 'Password',
            value: 'secret',
          ),
        ),
      ),
    );
    await tester.tap(find.text('secret'));
    await tester.pump();
    expect(calls, contains('setSensitiveClipboard'));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 2));
  });
}

bool _equal(Set<String> a, Set<String> b) =>
    a.length == b.length && a.containsAll(b);
