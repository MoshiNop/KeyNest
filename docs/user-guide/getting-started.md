# Getting Started

## Create a vault

1. Choose **Create New Vault**.
2. Enter a name and a master password of at least 8 characters. Several unrelated words make a strong password that you can remember.
3. Optional: turn on **Use key file** for a second factor. See [Key files](vault-management.md#key-files).
4. Choose where to save the vault: on the device or in your [cloud storage](cloud-storage.md).

> [!WARNING]
> A forgotten master password or a lost key file cannot be recovered.

## Open an existing vault

1. Choose **Open Existing Vault** and select a `.kdbx` file from your device or cloud storage.
2. Enter the master password and select the key file, if the vault has one.

Vaults from KeePass, KeePassXC and similar apps open directly. See [Compatibility](../reference/compatibility.md).

## Find your way around

| Tab | Contents |
| :--- | :--- |
| **Secrets** | Logins and passwords |
| **Records** | Structured data such as identities, licences and servers |
| **Cards** | Payment cards |
| **Notes** | Secure notes |
| **2FA** | One-time passwords |

Search covers all open vaults. **Settings** contains security, cloud, import and appearance options.

## Unlock with biometrics

Allow KeyNest to save the password with biometrics when you create or unlock a vault. From then on, your fingerprint or face opens it. To undo this for all vaults, use **Settings → Clear Biometric Storage**.

---

[User guide](README.md) • Next: [Vaults](vault-management.md)
