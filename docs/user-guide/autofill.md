# Autofill

KeyNest fills user names and passwords in other apps and browsers on Android and iOS.

## Android

Needs Android 8.0 or later.

1. Turn on **Settings → Enable autofill** in KeyNest.
2. Select KeyNest as the autofill service in the system screen that opens.
3. Some browsers need autofill from other apps turned on in their own settings. KeyNest lists the installed browsers where it is still off.

Tap a login field and choose the suggested item. If the vault is locked, KeyNest asks you to unlock it first.

## iOS

1. In KeyNest, open the options of a vault and turn on **AutoFill**. The vault must use KDBX 4.
2. Turn KeyNest on in the iOS **Settings → General → AutoFill & Passwords**.

KeyNest keeps an encrypted copy of the vault for autofill until you turn it off or close the vault.

## Which items are suggested

KeyNest compares the registered domain, so an item for `google.com` is offered on `accounts.google.com`, but not on `google.com.example.org`. The item needs its website in the URL field.

---

[User guide](README.md) • Next: [Cloud sync](cloud-storage.md)
