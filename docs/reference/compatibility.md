# Compatibility

## KDBX

| Feature | Support |
| :--- | :--- |
| Versions | 3.1 and 4 (read and write); new vaults use 4.0 |
| Ciphers | AES-256, ChaCha20 |
| Key derivation | Argon2d, AES-KDF |
| Key files | KeePass XML 1.0 and 2.0 (`.key`, `.keyx`), 32-byte binary, 64-character hexadecimal, any other file by its SHA-256 hash |
| Not supported | Argon2id, Twofish, KDB (KeePass 1) |

## Other apps

KeyNest writes standard KDBX files, which other apps such as KeePass 2, KeePassXC, KeePassDX and Strongbox can open. Item types and categories appear there as custom fields.

If a vault uses Argon2id, change it to Argon2d in the other app before you open it in KeyNest.

---

[Documentation](../README.md)
