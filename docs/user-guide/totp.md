# Two-Factor Codes

KeyNest generates time-based one-time passwords (TOTP), so you do not need a separate authenticator app. Counter-based codes (HOTP) are not supported.

## Add a code

1. Open the **2FA** tab and add an account, or edit a login and add an authenticator field.
2. Scan the QR code of the website, or enter the secret key or `otpauth://` address by hand.
3. Save the item and confirm the setup on the website with the code KeyNest shows.

The algorithm (SHA-1, SHA-256 or SHA-512), the number of digits and the period are read from the QR code.

## Use a code

Tap a code to copy it. The ring shows how long it stays valid. Copied codes are cleared from the clipboard like passwords, after 30 seconds by default.

## Move from Google Authenticator

Choose **Transfer accounts → Export accounts** in Google Authenticator and select **one account at a time**. KeyNest reads export codes that contain a single account.

> [!TIP]
> Codes in the same vault as the password are convenient, but whoever opens the vault has both. For your most important accounts, consider a separate vault.

---

[User guide](README.md) • Next: [Autofill](autofill.md)
