# Import and Export

Both are under **Settings → Import & Export**.

## Import

| Format | Sources |
| :--- | :--- |
| **KDBX** | KeePass, KeePassXC and other KeePass apps |
| **CSV** | Bitwarden, LastPass, KeePass, browsers and any other table |
| **JSON** | KeyNest and Bitwarden (unencrypted export) |

1. Export the data from your old app.
2. Choose the format, the file, the target vault and the folder.
3. For CSV, **Quick Import** detects the columns. Use **Custom Mapping** to assign them yourself.

> [!WARNING]
> CSV and JSON files contain your passwords as plain text. Delete them after the import, also from the trash.

## Export

| Format | Encrypted | Contents |
| :--- | :--- | :--- |
| **KDBX** | Yes, with a new password of at least 8 characters, a key file or both | Everything; best for backups |
| **CSV** | No | Main fields as a table |
| **JSON** | No | All text fields |

Export all vaults, one vault, a folder or selected items. KeyNest asks for your master password first.

---

[User guide](README.md) • Next: [Troubleshooting](troubleshooting.md)
