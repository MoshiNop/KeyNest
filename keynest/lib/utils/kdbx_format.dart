import 'package:kdbx/kdbx.dart';
// ignore: implementation_imports
import 'package:kdbx/src/kdbx_header.dart' show KdbxHeader;

/// Reads and writes vaults with a key derivation that is slow enough to make
/// guessing the master password of a stolen vault expensive.
///
/// The `kdbx` package creates vaults with 1 MiB of memory and 2 iterations,
/// which is far too fast. New vaults, and existing ones that still have those
/// settings, get stronger ones when they are saved. The settings of all other
/// vaults were chosen by the user or another app and stay as they are.
class KeyNestKdbxFormat extends KdbxFormat {
  KeyNestKdbxFormat([super.argon2]);

  /// The second recommendation of RFC 9106, for devices with little memory.
  static const kdfMemory = 64 * 1024 * 1024;
  static const kdfIterations = 3;
  static const kdfParallelism = 4;

  /// The defaults of the `kdbx` package.
  static const _weakMemory = 1024 * 1024;
  static const _weakIterations = 2;

  @override
  Future<T> save<T>(KdbxFile file, FileSaveCallback<T> saveBytes) {
    strengthenKeyDerivation(file.header);
    return super.save(file, saveBytes);
  }

  /// Raises the cost if [header] uses Argon2 with the package defaults or less.
  /// Returns whether it changed anything.
  static bool strengthenKeyDerivation(KdbxHeader header) {
    if (header.version < KdbxVersion.V4) {
      return false;
    }
    final kdf = header.readKdfParameters;
    if (KeyEncrypterKdf.kdfTypeFor(kdf) == KdfType.Aes) {
      return false;
    }
    if (KdfField.memory.read(kdf)! > _weakMemory ||
        KdfField.iterations.read(kdf)! > _weakIterations) {
      return false;
    }
    KdfField.memory.write(kdf, kdfMemory);
    KdfField.iterations.write(kdf, kdfIterations);
    KdfField.parallelism.write(kdf, kdfParallelism);
    header.writeKdfParameters(kdf);
    return true;
  }
}
