import 'package:argon2_ffi_base/argon2_ffi_base.dart';
import 'package:flutter/foundation.dart';
import 'package:keynest/utils/logging_utils.dart';
import 'package:logging/logging.dart';

final _logger = Logger('kdbx_argon2_ffi');

// ignore_for_file: non_constant_identifier_names

class FlutterArgon2 extends Argon2 {
  static final singleton = kIsWeb ? null : Argon2FfiFlutter();

  @override
  Uint8List argon2(Argon2Arguments args) {
    throw StateError('Use [argon2Async]');
  }

  @override
  Future<Uint8List> argon2Async(Argon2Arguments args) async {
    final started = Stopwatch()..start();
    try {
      _logger.finest('Starting argon2');
      return await compute(FlutterArgon2._runArgon2, args);
    } finally {
      _logger.fine('Finished argon2 in ${started.elapsedMilliseconds}ms');
    }
  }

  static Uint8List _runArgon2(Argon2Arguments args) {
    LoggingUtils().setupLogging(fromMainIsolate: false);
    try {
      return singleton!.argon2(args);
    } on UnsupportedError {
      // The native library returned no key.
      throw StateError('Argon2 failed. There may not be enough free memory.');
    } finally {
      // Scrub worker-isolate copies of key material and salt after KDF completes.
      try {
        args.key.fillRange(0, args.key.length, 0);
      } catch (_) {}
      try {
        args.salt.fillRange(0, args.salt.length, 0);
      } catch (_) {}
    }
  }

  @override
  bool get isFfi => singleton?.isFfi ?? false;

  @override
  bool get isImplemented => singleton?.isFfi ?? false;
}
