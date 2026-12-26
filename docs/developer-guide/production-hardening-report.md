# Production hardening report

Status of the production-readiness audit started on 2026-12-23. This file is the
running record: what was verified, what was fixed, and what is still open.

## Verification

| Check | Before | After |
| :--- | :--- | :--- |
| `flutter analyze` (keynest) | 2 infos | no issues |
| `flutter test` (keynest) | 449 passed | 458 passed |
| `dart analyze` / `dart test` (autofill_shared) | not in CI | no issues, 64 passed |
| `flutter analyze` / `flutter test` (autofill_module) | not in CI | no issues, 6 passed |

Toolchain: Flutter 3.47.0 / Dart 3.13.0 (same as CI). New regression tests live
in `keynest/test/production_hardening_regression_test.dart`.

Not verified by running the app: everything below was checked by tests and code
reading only. No change has been exercised on a device or in a desktop window.

A signed release APK was built on 2026-12-23 (`flutter build apk --release
--flavor playstore`, universal, 92.6 MB). `apksigner verify` passes with the
release certificate (APK Signature Scheme v2), `zipalign -c -P 16` passes, and
every 64-bit native library, including `libargon2_ffi.so`, has 16 KB (or
larger) ELF LOAD alignment. The APK has not been installed or run on a device.
It was rebuilt the same day with the redesigned UI (92.5 MB);
signature and `zipalign` checks pass again, ELF alignment was not rechecked.
The build needs JDK 21 (`flutter config --jdk-dir`); Java 25 fails with
Gradle 8.14.5.

## Fixed

### Data loss and corruption
- **Cross-vault move** could lose an entry: when saving the source vault failed,
  the rollback deleted the copy while the original stayed deleted in memory.
  The copy is now kept (`utils/item_type_helper.dart`).
- **Password history** was dropped when an entry was copied or moved to another
  vault and when vaults were merged; merge also dropped the creation time.
- **Attachments** were stored twice on copy/merge, and repeated merges added a
  renamed copy each time.
- **Local saves** moved the live vault aside before promoting the new file,
  leaving a window with no vault at its path. The old file is now copied to the
  backup and replaced atomically (`file_source_local.dart`,
  `keynest_saf_service.dart`).
- **"Reload"** called `KdbxFile.save()` on the live vault, which marks every
  object clean without writing anything and left dirty tracking permanently
  inconsistent (`kdbx_bloc.dart`).
- **Saving could target the wrong file**: an unknown vault was resolved to "the
  only open vault". Save paths now refuse that fallback.
- **Cloud working copy**: a save made while an upload was in flight was
  overwritten by the uploaded (older) bytes and marked clean.

### Cloud sync
- **First sync without a checkpoint** replaced the local vault with the remote
  one, discarding offline edits, and could overwrite the local file with a
  vault the user's password cannot open. Such a sync now always goes through
  the merge path, which decrypts and validates the remote first (Drive and
  Dropbox).
- **Google Drive merge** uploaded over a newer remote revision on its last
  retry, and recorded a checkpoint after a checksum mismatch. Both now stop
  with a conflict/error.
- **Sync preferences** were used before being loaded, so "Sync now" on a fresh
  launch ignored and then erased per-vault opt-outs.
- **Dropbox** uploads and downloads failed for vault names with non-ASCII
  characters (header encoding).
- **Drive `Retry-After`** is clamped to 30 s; it was honoured unbounded while
  holding the vault lock.

### Security and privacy
- **Search queries** were written to the persistent log file on every
  keystroke. Removed, together with OAuth state/authorize-URL logging.
- **Clipboard auto-clear** was skipped on Android 10+ whenever the app was in
  the background (the usual case when pasting elsewhere).
- **Soft keyboards** could learn revealed secrets: suggestions and autocorrect
  are now disabled on password, card, PIN and token fields.
- Legacy storage permissions are limited to the Android versions where they
  still apply.

### UI robustness and accessibility
- `mounted` guards after `await` at ~45 sites that could throw
  "setState() called after dispose()" when auto-lock replaced the route stack.
- Back navigation is blocked while a master password change or CSV import is
  in flight.
- Tooltips / screen-reader labels on ~50 icon-only buttons.
- Controller and listener leaks (`add_record_catalog.dart`,
  `keyboard_handler.dart`).
- The "new forum topic" link was malformed.

### Build, packaging, CI, docs
- `libargon2_ffi.so` was built with the plugin's default NDK (r27, 4 KB
  alignment) because the plugin reads a property the app no longer set.
  The property is set again in `android/build.gradle.kts` (not yet confirmed
  by a build, see above).
- MSIX: version now follows the app version; language list reduced to the one
  locale that ships.
- `window_manager` is pinned to a commit instead of a branch (since replaced by
  the version on pub.dev).
- `android/app/_proguard_usage.txt` (generated, 5 MB) is no longer tracked.
- CI analyzes and tests `autofill_shared` and `autofill_module`, and no longer
  ignores analyzer infos; dependabot covers pub and gradle.
- Docs corrected: minimum Android/macOS versions, clipboard timeout, auto-lock
  description, non-existent build flags, localization claims.

## Second pass (2026-12-23)

Verification after this pass: `flutter analyze` clean; `flutter test` 559
passed (was 458); `autofill_shared` 64 and `autofill_module` 6 passed.
`flutter build windows --debug` succeeded and the single-instance guard was
run live. The Android release build is described above. One existing
wall-clock benchmark (`keynest_biometric_transition_benchmark_test.dart`,
"< 5 ms") fails intermittently under load.

### Fixed
- **Desktop idle auto-lock**: pointer/keyboard inactivity for the configured
  auto-lock time now locks the vault on desktop. Mobile is unchanged.
- **"Lock immediately"** locks when the app reaches the background instead of
  at the next resume.
- **External changes to a local vault** (sync folder, KeePassXC) are detected
  on save and merged instead of overwritten (desktop, directly accessed
  files).
- **`AppData.json`** is written atomically with a backup that is used when the
  file is empty, partial or missing; the key-file store likewise.
- Closing or locking waits for in-flight saves; a vault closed during a
  settings update no longer reappears as open.
- **Cloud**: request timeouts everywhere; Dropbox no longer moves a
  user-chosen file out of the Dropbox root; download integrity checks; merge
  keeps the vault's own history limit; credential store is not overwritten
  after a failed read; OAuth loopback listener is closed with the dialog;
  "Delete from Cloud" stops sync for the mirrored local vault; list/search
  errors are shown instead of "no vaults".
- **Sync merge and KDBX import/export** no longer turn history revisions into
  live entries (a `kdbx` `cloneInto` behaviour).
- **Import**: trashed/tombstoned UUIDs get a fresh UUID; attachments are no
  longer duplicated; passwords are not trimmed; CSV parser handles stray and
  unterminated quotes, other delimiters and non-UTF-8 files; failed imports
  roll back updated entries; secrets are masked in the mapping preview;
  Chrome `note` and KeePassXC `Group` headers are recognised.
- **Duplicate detector** no longer offers entries that differ only in TOTP or
  other fields, or live entries matched against trashed copies.
- **Key files**: plain XML/HTML files are accepted (hashed) like KeePass does;
  64-hex files follow the KeePass rule (see decisions).
- **Picker-backed vaults (Android/iOS)** keep an app-private backup of the
  previous version and verify the write by reading it back.
- **UI**: password list no longer recomputes on every parent rebuild and
  keyboard navigation follows the displayed order; no synchronous file IO in
  `build`; vault health scan yields on a time budget; favicons decoded at
  display size; readable text on light payment cards; 40 dp tap targets;
  dialog controllers disposed; dead widgets removed.
- **Release**: 21 unused dependencies and WinSparkle removed; Windows
  single-instance guard; `MainActivity` works on API 24; `PRIVACY.md` added
  and linked from About; README/docs no longer advertise a `.deb` or missing
  screenshots.

### Behaviour changes to review
- A 64-hex key file with trailing whitespace is now hashed (KeePass rule). A
  vault created in KeyNest with such a file will not open until the
  whitespace is removed from the key file.
- CSV "skip duplicates" skips only rows whose password, URL, notes and TOTP
  also match.
- CSV export writes secret columns verbatim (no leading apostrophe guard).
- Emerald and amber payment cards now use dark text.

The items left open by this pass are covered by the third pass below, except
for the ones listed under "Still open" at the end of this file.

## UI redesign (2026-12-23)

Scope: every screen, desktop first. No change to storage, sync, autofill
matching or TOTP code.

- **Layout**: three-pane desktop shell (sidebar, list, detail) that collapses
  as the window narrows; secondary screens open as centered dialogs.
- **System**: one accent color, neutral icons, hairlines, one corner scale,
  Inter with a real semibold, JetBrains Mono for secrets. Tokens live in
  `design_tokens.dart`; shared parts are `KeyNestFieldGroup`,
  `KeyNestFieldRow`, `KeyNestSectionLabel`, `KeyNestPlaceholder` and
  `KeyNestItemDetail`.
- **Removed**: gradients, glow blobs, blur behind menus and sheets, tinted
  icon tiles, all-caps headings, nested cards, press-scale on desktop.
- **Speed**: no backdrop blur and short desktop fades. Resizing the window no
  longer rebuilds the panes, hidden tabs no longer rebuild with the shell, and
  switching tabs no longer rescans the vault for every tab.
- **Fixes found on the way**: the open-file screen failed a provider
  assertion in debug builds; the category search "clear" button did not clear
  the text; the generator, categories and trash dialogs had no close button
  on desktop.
- **Tests**: four expected headings were updated to the new wording in
  `keynest_unified_csv_import_test.dart` and
  `master_password_change_test.dart`. No assertion was removed.

Frame times, Windows profile build in a real window, demo vault with 1,000+
entries, one quiet run each (same script before and after; runs on a busy
machine were several times slower):

| Action | Before | After |
| :--- | :--- | :--- |
| Scroll the list, slowest build | 4.8 ms | 4.9 ms |
| Open items, slowest build | 13.1 ms | 8.4 ms |
| Switch tabs, slowest build | 60.2 ms | 21.1 ms |
| Switch tabs, frames over 16 ms | 14 of 106 | 1 of 139 |
| Resize the window, frames over 16 ms | 61 of 433 | 6 of 681 |

Verification: `dart analyze` clean; 563 tests passed (4 new in
`desktop_tab_refresh_test.dart`); the main window, add-card and create-vault
screens showed no overflow from 480 to 1900 px wide at 100-160 % text size.
Light and dark screens were reviewed as rendered images, because the Windows
runner blocks screen capture of the real window. Not checked: a physical phone,
macOS, Linux and screen readers.

## Redesign (branch `redesign-expressive`)

The whole app now follows one design language, based on Material 3 Expressive:

- **Design system** (`lib/ui/design_system/`): colors by item type, tonal icon
  tiles, grouped lists with rounded ends, pill buttons, cookie shapes, one
  loader, one segmented control, spring motion that respects "reduce motion".
  About 350 local button, radius, spinner and color styles were replaced.
- **Font**: Google Sans Flex (OFL, bundled, with its licence on the licences
  page); Inter stays as fallback.
- **Logo and icons**: house, keyhole and nest redrawn as flat shapes for all
  platforms by `tool/generate_brand_assets.py`, with a themed Android icon.
- **Layout**: Trash is no longer at the top of Secrets. It is the last folder in
  the desktop sidebar and the last row of the list on phones.

Bugs found and fixed on the way, each with a regression test where one could be
written: lost items and edits in the editors, backup restore and vault move
errors, false sync success messages, lock-out risks when changing the master
password, import mapping errors, wrong counts, tabs that rebuilt their page
twice per switch, sheets that overflowed on small phones, and dark red or brown
text on dark surfaces.

Measured in a Windows profile build (165 Hz display, 6 ms per frame):

| Action | Build p95 / max | Raster p95 / max |
| --- | --- | --- |
| Scroll the list | 2.3 / 16.3 ms | 2.4 / 2.9 ms |
| Open items | 1.4 / 10.2 ms | 4.8 / 8.4 ms |
| Switch tabs | 0.8 / 13.3 ms | 2.7 / 4.0 ms |
| Resize the window | 7.4 / 25.7 ms | 12.3 / 162.9 ms |

No frame took over 16 ms except while resizing (12 of 645) and one at start.
On Android the app asks for the fastest display mode; that was not measured on
a phone.

Verification: `dart analyze` clean; 582 tests passed. Every page, sheet and
dialog was rendered in light and dark, and laid out from 480 to 1900 px on the
desktop and 320 to 600 px on phones, at 100, 130 and 160 % text size. One sheet
(`KeyNestPrivacyScoreSheet`) still overflowed, but nothing in the app opened
it; it has since been removed.
The benchmark of the cached read now warms up before it measures; it timed the
compiler and failed at random. Its limit is unchanged.

Not checked: a physical phone, iOS, macOS, Linux, screen readers and live cloud
accounts.

### Calmer second version (2026-12-24)

The colors, icons and spacing described above were then toned down in every
screen, dialog, sheet and menu:

- **Color**: neutral greys with one accent, the Material 3 tonal palette of the
  brand color; only the logo is pure blue. Item type colors are only
  used for small icon tiles, status colors for a small icon or text. Buttons
  that delete or discard are red.
- **Icons**: Material Symbols Rounded at one weight, cut to the icons in use by
  `tool/generate_symbols.py`. `tool/generate_android_icons.py` draws the native
  autofill suggestions from the same font.
- **Progress**: the curvy loader is used wherever the app works or syncs. The
  countdown of one-time codes is a circle with a very small wave.
- **Shared parts**: one notice, one row, one group title and one chip bar
  replace the copies that single screens had.
- **Launch screens** match the theme of the system on all platforms.
- **Text**: the same typeface with slightly stronger strokes, cut by
  `tool/generate_text_fonts.py`. Codes, passwords and card numbers use
  JetBrains Mono Medium.

- **Version**: `version` in `pubspec.yaml` is the only place that holds it. The
  APK, the Windows executable, the MSIX and the Inno Setup installer were checked;
  the Apple, Linux and web builds were not run.

Behavior that changed: the vault picker counts items without the trash on every
tab; the favorites filter in Secrets accepts `IsFavorite` as the other tabs do;
failed unlocks are counted with their real result. The settings for text scale
factor and visual density are gone; the text size set in the system still
applies, and settings files that hold the old values still load.

Verification: `dart analyze` clean, 591 tests passed. Narrow screens and text
up to 200 % were checked on the main pages. Both APKs are signed with the
release key. The Windows build was started with an empty profile. Speed was not
measured again. The new launch code for macOS and Linux has not been compiled,
and nothing was run on a phone.

Known: the cloud vault browser lists vaults only for Google Drive and Dropbox;
for WebDAV and OneDrive it always reports that none were found.

## Third pass (2026-12-26, branch `production-hardening-3`)

Verification: `flutter analyze` clean; `flutter test` 854 passed;
`autofill_shared` 64 and `autofill_module` 6 passed. Release builds for Windows
and Android (arm64) succeed. The Windows app was started, and it kept running
after the messages Windows sends for a locked session and for sleep. Nothing
was run on a phone, on macOS or Linux, or against a real cloud account.

### Fixed
- **Locking** shows the lock screen at once instead of after pending saves.
  Changes that cannot be written are kept as an encrypted copy and merged into
  the vault at the next unlock (`bloc/kdbx/vault_recovery_store.dart`).
- **Windows** locks the vaults with the session, on user switch and on sleep,
  unless auto-lock is "Never".
- **KDBX import** is all or nothing: the merge runs on a copy
  (`KdbxBloc.changeOnCopy`). Bitwarden JSON folders and collections are kept.
- **Sync fallbacks** no longer mark unsaved changes of an open vault as saved
  (`utils/kdbx_snapshot.dart`).
- **History** gets one revision per change. The kdbx package records it itself,
  and most editors and merges added the same one again
  (`utils/kdbx_history.dart`).
- **Secrets:** an unreadable one-time password secret was written to the log
  and shown on screen. Merging duplicates wrote differing secrets into the
  notes and dropped a differing password; both are now protected fields.
  Copying a protected note now clears the clipboard later.
- **OneDrive and WebDAV** vaults can be browsed, imported and deleted. WebDAV
  servers that indent their answers no longer hide files. Deleting a remote
  file only closes the vault opened from that very file.
- **Startup** shows a themed loading screen while a vault is unlocked. The same
  unexpected error is shown at most once a minute.
- **Settings** for locking and the clipboard are written atomically.
- **Localization:** all interface texts outside autofill come from
  `lib/l10n/app_en.arb` (`context.loc`, or `appLoc` in code without a context),
  with translations into Bengali, German, Spanish, French, Hindi and Brazilian
  Portuguese and a language setting. The translations have not been reviewed by
  native speakers.
- **Text size:** `test/large_text_test.dart` opens 27 screens and sheets on a
  small phone at twice the text size; none overflows.
- **Dependencies:** `oauth2`, `otpauth_migration` and `window_manager` come from
  pub.dev, `flutter_windowmanager` is gone. `file_picker_writable` 2.3 no
  longer empties a vault file on Android before writing it. Kotlin 2.3.20.
- **Privacy policy** names the publisher, a contact and an effective date.

### Decisions
- Only the `sideload` build links to the APK from the About screen. All store
  builds, including the `playstore` one, hide it.
- `argon2_ffi` stays on a pinned commit with build fixes that are newer than the
  version on pub.dev.
- Gradle 9 and the Android Gradle Plugin 9 wait: the current versions still
  build, and the change needs a test on a phone. Flutter already warns that it
  will drop the current ones.

### Still open
- **Autofill** (left by request): web domain verification, and the texts of the
  autofill screens and settings.
- **Owner:** the Apple team id (`YOURTEAMID`) and the Google client ids
  (`000000000000-placeholder`) in the iOS and macOS projects are placeholders.
  iOS and macOS builds cannot be signed for release, and Google sign-in does not
  work there, until they are replaced.
- **Not tested:** phone, macOS, Linux and real cloud accounts.

## State after the first pass

Kept for reference. Everything below is fixed unless "Still open" above says
otherwise.

### Needed a decision

1. **Autofill trusts the web domain any app claims** (high). A malicious app
   can present a form that claims to be `paypal.com` and be offered that
   entry. `isOriginVerifiedForWebDomain` exists in
   `deps/autofill_service/.../AssistStructureParser.kt` but has no callers.
   Not changed, because it alters which suggestions appear inside third-party
   WebView apps and unlisted browsers and needs device testing.
2. **No idle auto-lock in the foreground** (medium). On desktop an unlocked,
   focused window never locks, and Windows session lock/sleep is not handled.
   The empty `_checkForegroundInactivity()` is commented as intentional.
3. **"Lock immediately" only locks on the next resume** (medium); the vault
   stays decrypted in memory while the app is in the background.
4. **External changes to a local vault are overwritten** on save (high for
   vaults in Syncthing/OneDrive folders or shared with KeePassXC). The
   conflict handler in `kdbx_bloc.dart` exists but nothing raises the
   conflict.
5. **Dropbox moves a user-chosen file from the Dropbox root into `/KeyNest/`**
   on first sync, breaking other clients that use the same file.
6. **Privacy policy**: none exists; required by Google Play and the Microsoft
   Store.
7. **Play flavor shows a direct APK download button** in About, which Play
   policy does not allow.

### Known work

- No timeouts on Google Drive, WebDAV, OneDrive and token requests; a stalled
  socket holds the vault sync lock until restart.
- `AppData.json` is written non-atomically; a partial write makes every later
  load fail.
- Picker-backed vaults on Android/iOS are overwritten in place without a
  backup or read-back check.
- KDBX import ignores trashed/tombstoned UUIDs in the target.
- Lock paths that skip `waitForPendingSaves()`; locking discards unsaved
  changes after a failed save without warning.
- Lock screen appears only after pending saves finish.
- Password list recomputes all view models on every parent rebuild; keyboard
  navigation order differs from the displayed order while searching.
- Synchronous file IO in `build()` on the unlock screen; vault health scan
  stutters on large vaults.
- Localization: English only; roughly two thirds of UI strings are hardcoded.
- 18 unused runtime dependencies; several git dependencies on third-party
  forks; WinSparkle bundled although the updater is a stub.
- No single-instance handling on Windows.
- Apple team id and Google client ids in the iOS/macOS projects need the
  owner's confirmation.
- Unaudited: `main.dart`, CSV import, `duplicate_detector.dart`, key file
  store and widgets. Text scaling at 1.3–2.0x was not checked.
