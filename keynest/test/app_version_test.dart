import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/env/production.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// `version` in pubspec.yaml is the only place that holds the app version.
void main() {
  final version = RegExp(
    r'^version: (\S+)$',
    multiLine: true,
  ).firstMatch(File('pubspec.yaml').readAsStringSync())![1]!;

  test('pubspec.yaml holds a version Android can number', () {
    // android/app/build.gradle turns it into the build number.
    expect(version, matches(RegExp(r'^\d+\.\d{1,2}\.\d{1,2}$')));
  });

  test('no other file repeats the version', () {
    final files = [
      for (final dir in ['lib', 'windows/runner', '_tools/windows'])
        ...Directory(dir).listSync(recursive: true).whereType<File>(),
      File('android/app/build.gradle'),
      File('web/index.html'),
      File('web/manifest.json'),
    ].where((f) => RegExp(r'\.(dart|rc|iss|gradle|html|json)$').hasMatch(f.path));
    final copy = RegExp('(?<![\\d.])v?${RegExp.escape(version)}(?![\\d.])');
    final found = [
      for (final file in files)
        for (final line in file.readAsLinesSync())
          // Versions of libraries follow a colon: `group:name:1.0.1`.
          if (copy.hasMatch(line) && !line.contains(':$version"'))
            '${file.path}: ${line.trim()}',
    ];
    expect(found, isEmpty);
  });

  test('the app reports what the build wrote into it', () async {
    PackageInfo.setMockInitialValues(
      appName: 'KeyNest',
      packageName: 'com.moshinop.keynest',
      version: '1.2.0',
      buildNumber: '10200',
      buildSignature: '',
    );
    final android = await Production().getAppInfo();
    expect(android.versionLabel, '1.2.0+10200');

    // Windows, Linux and web have no build number.
    PackageInfo.setMockInitialValues(
      appName: 'KeyNest',
      packageName: 'KeyNest',
      version: '1.2.0',
      buildNumber: '',
      buildSignature: '',
    );
    final desktop = await Production().getAppInfo();
    expect(desktop.versionLabel, '1.2.0');
  });
}
