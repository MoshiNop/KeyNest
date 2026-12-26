# autofill_module

Headless Flutter module for the [iOS autofill extension](../keynest/ios/KeyNestAutofill/README.md). It opens the vault copies, finds matching logins and returns them to the Swift code. It has no user interface.

iOS limits the extension to about 120 MB of memory. The module therefore opens vaults with a key that the app has already derived, and depends on as few packages as possible.

```bash
./build_ios_framework.sh                         # build for the extension (macOS)
dart run tool/generate_test_vault.dart 50 2      # test vault, once
flutter test
```

See [Platform integration](../docs/developer-guide/platform-integration.md#ios-autofill).
