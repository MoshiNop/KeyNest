# autofill_service

Flutter plugin that makes KeyNest an Android autofill service.

| File | Purpose |
| :--- | :--- |
| `lib/autofill_service.dart` | Dart interface |
| `AutofillServicePlugin.kt` | Connection between Dart and Android |
| `FlutterMyAutofillService.kt` | The autofill service |
| `AssistStructureParser.kt` | Finds the fields, app and domain of a form |

See [Platform integration](../../docs/developer-guide/platform-integration.md#android-autofill) and the [Android autofill documentation](https://developer.android.com/guide/topics/text/autofill).
