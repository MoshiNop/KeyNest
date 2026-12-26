# Troubleshooting

## The vault does not open

- Check the keyboard layout and Caps Lock.
- Select the key file if the vault was created with one.
- Vaults that use **Argon2id** are not supported yet. In KeePassXC, change the key derivation function to **Argon2d** in the database security settings, save, and open the vault again.

## Biometric unlock stopped working

This is expected after you change the fingerprints or faces on the device. Unlock with the master password and turn biometrics on again.

## A vault does not synchronise

- Check that the vault is selected under **Settings → Your Own Cloud**, then use **Sync Open Vaults Now**.
- *Unauthorized* on WebDAV: check the address and use an app password if the server requires two-factor login.
- After you change the master password on one device, the others need the new one before they can merge.

## Autofill offers nothing

- Check that KeyNest is the selected autofill service, and that the browser allows it. See [Autofill](autofill.md).
- Check that the item has a website in its URL field.

## Get help

Search or open an [issue](https://github.com/MoshiNop/KeyNest/issues). **Send Logs** creates a report without passwords; review it before you share it.

---

[User guide](README.md)
