# Vaults

You can open several vaults at once, for example one for private use and one for work. Manage them under **Settings → Manage Vaults & Folders**.

## Locking

- **Lock all** in the settings locks every open vault immediately.
- **Auto-Lock Vault** locks after a period without use, 5 minutes by default. On Windows, vaults also lock when you lock the session, switch users or let the computer sleep. **Never** turns both off.
- If changes cannot be saved while a vault locks, KeyNest keeps an encrypted copy and adds the changes the next time you unlock the vault.

## Master password

Change it under **Settings → Change Master Password**. You can add, replace or remove the key file in the same place.

## Key files

With a key file, a vault opens only with both the master password and the file. KeyNest creates KeePass `.keyx` files and accepts existing key files.

- Do not store the key file next to the vault or in the same cloud account.
- Keep a backup. Without the file the vault cannot be opened.

## Vault health

**Settings → Vault Health Overview** lists weak and reused passwords, logins without two-factor codes and expired payment cards. **Find & Clean Duplicates** merges or removes duplicate items.

## Merging vaults

**Settings → Vault Merge** copies items and folders from open vaults into another one. **Smart Merge** skips exact duplicates and keeps the newer version of changed items; the older version stays in the item's history. Source vaults are not changed.

## Trash

Deleted items move to **Settings → Recently Deleted**, where you can restore them or remove them for good.

---

[User guide](README.md) • Next: [Items and passwords](passwords-and-entries.md)
