// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get fieldUserName => 'Benutzer';

  @override
  String get fieldPassword => 'Passwort';

  @override
  String get fieldWebsite => 'Website';

  @override
  String get fieldTitle => 'Titel';

  @override
  String get fieldTotp => 'Einmalpasswort (zeitbasiert)';

  @override
  String get selectItem => 'Auswählen';

  @override
  String get selectKeepassFile => 'Tresor öffnen';

  @override
  String get createNewFile => 'Neue Datei erstellen';

  @override
  String get openLocalFile => 'Lokale Datei öffnen';

  @override
  String get openFile => 'Datei öffnen';

  @override
  String get quickUnlockingFiles => 'Dateien werden schnell entsperrt …';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return '$fileName wird geöffnet … ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet => 'Es wurden noch keine Dateien geöffnet.';

  @override
  String get preferenceLanguage => 'Sprache';

  @override
  String get preferenceTheme => 'Design';

  @override
  String get preferenceThemeLight => 'Hell';

  @override
  String get preferenceThemeDark => 'Dunkel';

  @override
  String get preferenceSystemDefault => 'Systemstandard';

  @override
  String get lockAllFiles => 'Alle geöffneten Dateien sperren';

  @override
  String get preferenceAllowScreenshots => 'Screenshots der App erlauben';

  @override
  String get preferenceEnableAutoFill => 'Autofill aktivieren';

  @override
  String get enableAutofillSuggestionBanner =>
      'Aktivieren Sie Autofill, um Felder in anderen Apps auszufüllen!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'Ausblenden';

  @override
  String get enableAutofillSuggestionBannerButton => 'Aktivieren';

  @override
  String get preferenceAutoFillDescription =>
      'Nur unter Android Oreo (8.0) oder neuer verfügbar.';

  @override
  String get preferenceTitle => 'Einstellungen';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'Systemweite Tastenkürzel aktivieren';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'Registriert Strg+Alt+F als systemweites Tastenkürzel zum Öffnen der Suche.';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'URL kann nicht geöffnet werden';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return '$url kann nicht geöffnet werden: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler =>
      'Keine Anwendung für diese URL verfügbar.';

  @override
  String launchedUrl(Object url) {
    return 'URL geöffnet: $url';
  }

  @override
  String get menuItemGeneratePassword => 'Passwort generieren';

  @override
  String get menuItemPreferences => 'Einstellungen';

  @override
  String get menuItemOpenAnotherFile => 'Weitere Datei öffnen';

  @override
  String get menuItemSupport => 'Protokolle senden';

  @override
  String get menuItemForum => 'Support-Forum';

  @override
  String get menuItemForumSubtitle => 'Probleme melden und Hilfe erhalten';

  @override
  String get menuItemHelp => 'Hilfe';

  @override
  String get menuItemHelpSubtitle => 'Dokumentation anzeigen';

  @override
  String get menuItemAbout => 'Über';

  @override
  String get passwordPlainText => 'Passwort anzeigen';

  @override
  String get generatorPassword => 'Passwort';

  @override
  String get generatePassword => 'Passwort generieren';

  @override
  String get doneButtonLabel => 'Fertig';

  @override
  String get useAsDefault => 'Als Standard verwenden';

  @override
  String get characterSetLowerCase => 'Kleinbuchstaben (a-z)';

  @override
  String get characterSetUpperCase => 'Großbuchstaben (A-Z)';

  @override
  String get characterSetNumeric => 'Ziffern (0-9)';

  @override
  String get characterSetUmlauts => 'Umlaute (ä)';

  @override
  String get characterSetSpecial => 'Sonderzeichen (@%+)';

  @override
  String get length => 'Länge';

  @override
  String get customLength => 'Eigene Länge';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'Wird nur bei einer Länge > $customMinLength verwendet';
  }

  @override
  String savedFiles(int numFiles, Object files) {
    final intl.NumberFormat numFilesNumberFormat =
        intl.NumberFormat.compactLong(
          locale: localeName,
        );
    final String numFilesString = numFilesNumberFormat.format(numFiles);

    String _temp0 = intl.Intl.pluralLogic(
      numFiles,
      locale: localeName,
      other: '$numFilesString Dateien gespeichert: $files',
      one: '1 Datei gespeichert: $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'Dateien sperren';

  @override
  String get searchHint => 'Suchen';

  @override
  String get searchButtonLabel => 'Suchen';

  @override
  String get clear => 'Zurücksetzen';

  @override
  String get autofillFilterPrefix => 'Filter:';

  @override
  String get autofillMatchPrefix => 'Passende Einträge für:';

  @override
  String get autofillPrompt =>
      'Wählen Sie einen Passworteintrag für Autofill aus.';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert.';

  @override
  String get noTitle => '(kein Titel)';

  @override
  String get noUsername => '(kein Benutzername)';

  @override
  String get swipeCopyPassword => 'Passwort kopieren';

  @override
  String get swipeCopyUsername => 'Benutzernamen kopieren';

  @override
  String get copyUsernameNotExists => 'Der Eintrag hat keinen Benutzernamen.';

  @override
  String get copyPasswordNotExists => 'Der Eintrag hat kein Passwort.';

  @override
  String get doneCopiedField => 'Kopiert.';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return '$fieldName ist leer.';
  }

  @override
  String get loading => 'Wird geladen';

  @override
  String get loadingFile => 'Datei wird geladen …';

  @override
  String get internalFile => 'Interne Datei';

  @override
  String get internalFileSubtitle => 'Zuvor mit KeyNest erstellte Datenbank';

  @override
  String get filePicker => 'Dateiauswahl';

  @override
  String get filePickerSubtitle => 'Datei vom Gerät öffnen.';

  @override
  String get credentialsAppBarTitle => 'Zugangsdaten';

  @override
  String get masterPasswordInputLabel => 'Passwort';

  @override
  String get masterPasswordIncorrectValidator => 'Ungültiges Passwort';

  @override
  String get useKeyFile => 'Schlüsseldatei verwenden';

  @override
  String get saveMasterPasswordBiometric =>
      'Passwort im biometrischen Schlüsselspeicher sichern?';

  @override
  String get close => 'Schließen';

  @override
  String get errorOpenFileInvalidFileStructureTitle => 'Ungültiger Dateityp';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'Die Datei ($fileName) scheint keine gültige KDBX-Datei zu sein. Bitte wählen Sie eine gültige KDBX-Datei aus oder erstellen Sie eine neue Passwortdatenbank.';
  }

  @override
  String get loadFromUrl => 'Von URL herunterladen';

  @override
  String get loadFromUrlEnterUrl => 'URL eingeben';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'Bitte geben Sie die vollständige URL ein, beginnend mit http:// oder https://';

  @override
  String get loadFromUrlErrorInvalidUrl =>
      'Bitte geben Sie eine gültige URL ein.';

  @override
  String get linuxAppArmorWarning =>
      'KeyNest benötigt die Berechtigung, mit dem Secret Service zu kommunizieren, um Zugangsdaten für den Cloudspeicher zu speichern.\nBitte führen Sie den folgenden Befehl aus:';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get errorLoadFileFromSourceTitle => 'Fehler beim Öffnen der Datei.';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return '$source kann nicht geöffnet werden.\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'Datei kann nicht geöffnet werden';

  @override
  String errorUnlockFileBody(Object error) {
    return 'Unbekannter Fehler beim Öffnen der Datei. $error';
  }

  @override
  String get dialogContinue => 'Weiter';

  @override
  String get dialogSendErrorReport => 'Fehlerbericht senden';

  @override
  String get dialogReportErrorForum => 'Fehler im Forum melden/Hilfe';

  @override
  String get groupFilterDescription =>
      'Wählen Sie die anzuzeigenden Gruppen aus (einschließlich Untergruppen)';

  @override
  String get groupFilterSelectAll => 'Alle auswählen';

  @override
  String get groupFilterDeselectAll => 'Alle abwählen';

  @override
  String get createSubgroup => 'Untergruppe erstellen';

  @override
  String get editAction => 'Bearbeiten';

  @override
  String get masterPasswordDescription =>
      'Mit dem Master-Passwort wird Ihre Passwortdatenbank sicher verschlüsselt. Merken Sie es sich gut, es kann nicht wiederhergestellt werden.';

  @override
  String get unsavedChangesWarningTitle => 'Nicht gespeicherte Änderungen';

  @override
  String get unsavedChangesWarningBody =>
      'Es gibt noch nicht gespeicherte Änderungen. Möchten Sie die Änderungen verwerfen?';

  @override
  String get unsavedChangesDiscardActionLabel => 'Änderungen verwerfen';

  @override
  String get deletePermanentlyAction => 'Endgültig löschen';

  @override
  String get deleteAction => 'Löschen';

  @override
  String get deletedEntry => 'Eintrag gelöscht.';

  @override
  String get successfullyDeletedGroup => 'Gruppe gelöscht.';

  @override
  String get undoButtonLabel => 'Rückgängig';

  @override
  String get saveButtonLabel => 'Speichern';

  @override
  String get webDavSettings => 'WebDAV-Einstellungen';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'Basis-URL Ihres WebDAV-Dienstes.';

  @override
  String get webDavUrlValidatorError => 'Bitte geben Sie eine URL ein';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'Bitte geben Sie eine gültige URL mit http:// oder https:// ein';

  @override
  String get webDavAuthUser => 'Benutzername';

  @override
  String get webDavPassword => 'Passwort';

  @override
  String get mergeSuccessDialogTitle =>
      'Passwortdatenbank erfolgreich zusammengeführt';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return 'Beim Speichern von $fileName wurde ein Konflikt erkannt. Die Datei wurde erfolgreich mit der entfernten Datei zusammengeführt: \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'Der Passworteintrag $title wird endgültig gelöscht. Dies kann nicht rückgängig gemacht werden. Möchten Sie fortfahren?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar => 'Eintrag endgültig gelöscht.';

  @override
  String get initialNewGroupName => 'Neue Gruppe';

  @override
  String get deleteGroupErrorTitle => 'Gruppe kann nicht gelöscht werden';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'Diese Gruppe enthält noch weitere Gruppen. Derzeit können Sie nur leere Gruppen löschen.';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'Diese Gruppe enthält noch Passworteinträge. Derzeit können Sie nur leere Gruppen löschen.';

  @override
  String get groupListAppBarTitle => 'Gruppen';

  @override
  String get groupListFilterAppbarTitle => 'Nach Gruppen filtern';

  @override
  String get clearQuickUnlock => 'Biometrischen Speicher leeren';

  @override
  String get clearQuickUnlockSubtitle =>
      'Gespeicherte Master-Passwörter entfernen';

  @override
  String get unlock => 'Dateien entsperren';

  @override
  String get clearQuickUnlockSuccess =>
      'Gespeicherte Master-Passwörter wurden aus dem biometrischen Speicher entfernt.';

  @override
  String get diacOptIn => 'Neuigkeiten und Umfragen in der App aktivieren.';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return 'Autofill in $browserName aktivieren';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName verwendet derzeit einen eigenen Passwortmanager. Tippen Sie hier, um die Einstellungen zu öffnen, wählen Sie „Mit einem anderen Dienst automatisch ausfüllen“ aus und starten Sie $browserName dann neu.';
  }

  @override
  String get enableAutofillDebug => 'Autofill: Debugging aktivieren';

  @override
  String get enableAutofillDebugSubtitle =>
      'Blendet Informationen über jedem Eingabefeld ein';

  @override
  String get createPasswordDatabase => 'Passwortdatenbank erstellen';

  @override
  String get nameNewPasswordDatabase => 'Name Ihrer neuen Datenbank';

  @override
  String get validatorNameMissing =>
      'Bitte geben Sie einen Namen für Ihre neue Datenbank ein.';

  @override
  String get inputMasterPasswordText => 'Master-Passwort';

  @override
  String get masterPasswordMissingCreate =>
      'Bitte geben Sie ein sicheres Passwort ein, das Sie sich merken können.';

  @override
  String get createDatabaseAction => 'Datenbank erstellen';

  @override
  String get databaseExistsError => 'Datei vorhanden';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'Fehler beim Erstellen der Datenbank $filePath. Die Datei ist bereits vorhanden. Bitte wählen Sie einen anderen Namen.';
  }

  @override
  String get databaseCreateDefaultName => 'MeinTresor';

  @override
  String passwordScore(Object score) {
    return 'Stärke: $score von 4';
  }

  @override
  String get entryInfoGroup => 'Gruppe:';

  @override
  String sizeBytes(Object count) {
    return '$count Bytes';
  }

  @override
  String get entryAddAttachment => 'Anhang hinzufügen';

  @override
  String get entryAttachmentSizeWarning =>
      'Angehängte Dateien werden in die Passwortdatei eingebettet. Das Öffnen und Speichern von Passwörtern kann dadurch deutlich länger dauern.';

  @override
  String get iconPngSizeWarning =>
      'Eigene Symbole werden in die Passwortdatei eingebettet. Das Öffnen und Speichern von Passwörtern kann dadurch deutlich länger dauern.';

  @override
  String get notPngError => 'Die ausgewählte Datei ist keine PNG-Datei.';

  @override
  String get entryAddField => 'Feld hinzufügen';

  @override
  String get swipeCopyField => 'Feld kopieren';

  @override
  String get fieldRename => 'Umbenennen';

  @override
  String get fieldProtect => 'Wert schützen';

  @override
  String get fieldUnprotect => 'Schutz aufheben';

  @override
  String get fieldPresent => 'Als QR-Code anzeigen';

  @override
  String get backupButton => 'In Cloud speichern';

  @override
  String get dismissBackupButton => 'Ausblenden';

  @override
  String backupWarningMessage(Object databasename) {
    return 'Ihre Passwörter in $databasename sind nur lokal gespeichert!';
  }

  @override
  String get saveAs => 'Speichern unter...';

  @override
  String get saving => 'Wird gespeichert';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'Cloudspeicher - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'Sie werden weitergeleitet, um KeyNest den Zugriff auf Ihre Daten zu erlauben.';

  @override
  String get cloudStorageLogInCode => 'Code eingeben';

  @override
  String launchUrlError(Object url) {
    return 'URL kann nicht geöffnet werden. Bitte besuchen Sie $url';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return 'Bei $cloudStorageName anmelden';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return '$cloudStorageName-Authentifizierung';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'Authentifizierungscode';

  @override
  String get cloudStorageAuthErrorTitle => 'Fehler bei der Authentifizierung';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return 'Fehler bei der Authentifizierung bei $cloudStorageName: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'Suchbegriff';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return '$itemCount Elemente in diesem Ordner.';
  }

  @override
  String get errorWhileSavingTitle => 'Fehler beim Speichern';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'Datei kann nicht gespeichert werden: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'Diese Datenbank unterstützt leider kein Speichern. Bitte öffnen Sie eine lokale Datenbankdatei oder verwenden Sie „Speichern unter“.';

  @override
  String get otpInvalidKeyTitle => 'Ungültiger Schlüssel';

  @override
  String get otpInvalidKeyBody =>
      'Die Eingabe ist kein gültiger base32-TOTP-Code. Bitte überprüfen Sie Ihre Eingabe.';

  @override
  String get otpUnsupportedMigrationTitle => 'Nicht unterstützte OTP-Migration';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'Derzeit wird nur die Migration einzelner Einträge unterstützt. Erhalten: $uriCount';
  }

  @override
  String get otpPromptTitle => 'Zeitbasierte Authentifizierung';

  @override
  String get otpPromptHelperText =>
      'Bitte geben Sie den zeitbasierten Schlüssel ein.';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'Der Code kann nicht angezeigt werden: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'Geheimen Schlüssel kopieren';

  @override
  String get otpEntryLabel => 'Einmalcode';

  @override
  String get entryFieldActionRevealField => 'Geschütztes Feld anzeigen';

  @override
  String get entryAttachmentOpenActionLabel => 'Öffnen';

  @override
  String get entryAttachmentShareActionLabel => 'Teilen';

  @override
  String get entryAttachmentShareSubject => 'Anhang';

  @override
  String get entryAttachmentSaveActionLabel => 'Auf Gerät speichern';

  @override
  String get entryAttachmentRemoveActionLabel => 'Entfernen';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'Möchten Sie $attachmentLabel wirklich löschen?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'Feld umbenennen';

  @override
  String get removerecentfile => 'Ausblenden';

  @override
  String get entryRenameFieldPromptLabel =>
      'Geben Sie den neuen Namen für das Feld ein';

  @override
  String get promptDialogPasteActionTooltip => 'Aus Zwischenablage einfügen';

  @override
  String get promptDialogPasteHint =>
      'Tipp: Wenn Sie etwas einfügen möchten, versuchen Sie es mit der Schaltfläche links ;-)';

  @override
  String get genericErrorDialogTitle => 'Fehler beim Ausführen der Aktion';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'Ein unerwarteter Fehler ist aufgetreten. $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'Lokale Datei';

  @override
  String get fileTypePngs => 'Bilder (png)';

  @override
  String get selectIconDialogAction => 'Symbol auswählen';

  @override
  String get passwordFilterHideDeleted => 'Gelöschte Einträge ausblenden';

  @override
  String get passwordFilterOnlyDeleted => 'Gelöschte Einträge';

  @override
  String changesWithoutSaving(Object fileName) {
    return 'Sie haben Änderungen in „$fileName“. Diese Datei unterstützt das Schreiben von Änderungen nicht.';
  }

  @override
  String get changesSaveLocally => 'Lokal speichern';

  @override
  String get databaseRenameInputLabel => 'Namen der Datenbank eingeben';

  @override
  String get databasePath => 'Pfad';

  @override
  String get databaseColor => 'Farbe';

  @override
  String get databaseColorChoose =>
      'Wählen Sie eine Farbe aus, um Dateien zu unterscheiden.';

  @override
  String get databaseAutofill => 'Autofill';

  @override
  String get databaseAutofillSubtitle =>
      'Einträge dieser Datenbank anbieten, wenn Apps und Websites nach einem Passwort fragen.';

  @override
  String get databaseAutofillCopyWarning =>
      'Für Autofill wird eine verschlüsselte Kopie dieser Datenbank aufbewahrt, bis Sie die Funktion deaktivieren oder die Datenbank schließen.';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'Autofill benötigt KDBX 4. Aktualisieren Sie diese Datenbank unten, um die Funktion zu nutzen.';

  @override
  String get databaseAutofillSystemHint =>
      'Aktivieren Sie KeyNest auch unter Einstellungen › Allgemein › Automatisch ausfüllen & Passwörter.';

  @override
  String get databaseKdbxVersion => 'KDBX-Dateiversion';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return 'Auf $versionName aktualisieren';
  }

  @override
  String get databaseKdbxUpgradeSuccessful =>
      'Datei erfolgreich aktualisiert und gespeichert.';

  @override
  String get databaseReload => 'Neu laden und zusammenführen';

  @override
  String progressStatus(Object statusProgress) {
    return 'Status: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'Zusammenführung abgeschlossen $status';
  }

  @override
  String get closeAndLockFile => 'Schließen/Sperren';

  @override
  String get addNewPasswordButtonLabel => 'Neues Passwort hinzufügen';

  @override
  String get unnamedGroupPlaceholder => '(Unbenannt)';

  @override
  String get editGroupScreenTitle => 'Gruppe bearbeiten';

  @override
  String get editGroupGroupNameLabel => 'Gruppenname';

  @override
  String get files => 'Dateien';

  @override
  String get newGroupDialogTitle => 'Neue Gruppe';

  @override
  String get newGroupDialogInputLabel => 'Name der neuen Gruppe';

  @override
  String get groupActionShowPasswords => 'Passwörter anzeigen';

  @override
  String get groupActionDelete => 'Löschen';

  @override
  String get logoutTooltip => 'Abmelden';

  @override
  String get shareCodeInputDialogScan => 'QR-Code scannen';

  @override
  String get changeMasterPasswordActionLabel => 'Master-Passwort ändern';

  @override
  String get changeMasterPasswordScreenTitle => 'Master-Passwort ändern';

  @override
  String get shortcutCopyUsername => 'Benutzernamen kopieren';

  @override
  String get shortcutCopyPassword => 'Passwort kopieren';

  @override
  String get shortcutCopyTotp => 'TOTP kopieren';

  @override
  String get shortcutMoveUp => 'Vorheriges Passwort auswählen';

  @override
  String get shortcutMoveDown => 'Nächstes Passwort auswählen';

  @override
  String get shortcutGeneratePassword => 'Passwort generieren';

  @override
  String get shortcutCopyUrl => 'URL kopieren';

  @override
  String get shortcutOpenUrl => 'URL öffnen';

  @override
  String get shortcutCancelSearch => 'Suche abbrechen';

  @override
  String get shortcutShortcutHelp => 'Hilfe zu Tastenkürzeln';

  @override
  String get shortcutHelpTitle => 'Tastenkürzel';

  @override
  String unexpectedError(String error) {
    return 'Unerwarteter Fehler: $error';
  }

  @override
  String get scanQrCodeTitle => 'QR-Code scannen.';

  @override
  String get unsavedChangesKeptTitle => 'Änderungen noch nicht geschrieben';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest konnte Ihre letzten Änderungen nicht in $fileName schreiben. Sie werden verschlüsselt auf diesem Gerät aufbewahrt und beim nächsten Öffnen hinzugefügt.';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'Änderungen, die zuvor nicht gespeichert werden konnten, wurden zu $fileName hinzugefügt.';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonRemove => 'Entfernen';

  @override
  String get commonTryAgain => 'Erneut versuchen';

  @override
  String get commonRefresh => 'Aktualisieren';

  @override
  String get commonSelectAll => 'Alle auswählen';

  @override
  String get commonDeselectAll => 'Alle abwählen';

  @override
  String get commonCreate => 'Erstellen';

  @override
  String get commonImport => 'Importieren';

  @override
  String get commonExport => 'Exportieren';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String get commonMove => 'Verschieben';

  @override
  String get commonRestore => 'Wiederherstellen';

  @override
  String get commonUsername => 'Benutzername';

  @override
  String get commonPassword => 'Passwort';

  @override
  String get commonNotes => 'Notizen';

  @override
  String get commonVault => 'Tresor';

  @override
  String get commonCategory => 'Kategorie';

  @override
  String get commonFolder => 'Ordner';

  @override
  String get vaultManagerBadgeLocal => 'LOKAL';

  @override
  String get vaultManagerBadgeVault => 'TRESOR';

  @override
  String get vaultManagerTitle => 'Tresore & Ordner';

  @override
  String get vaultManagerSyncAll => 'Alle Tresore synchronisieren';

  @override
  String get vaultManagerAddOrOpen => 'Tresor hinzufügen / öffnen';

  @override
  String get vaultManagerOpenVaultGroup => 'Geöffneter Tresor';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'Geöffnete Tresore ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'Alle Einträge anzeigen';

  @override
  String get vaultManagerNewVault => 'Neuer Tresor';

  @override
  String get vaultManagerOpenVault => 'Tresor öffnen';

  @override
  String get vaultManagerEmptyTitle => 'Kein Tresor geöffnet';

  @override
  String get vaultManagerEmptyMessage =>
      'Öffnen Sie eine vorhandene .kdbx-Datenbank oder erstellen Sie einen neuen verschlüsselten Tresor.';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders Ordner',
      one: '1 Ordner',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'Ausklappen';

  @override
  String get vaultManagerCollapse => 'Einklappen';

  @override
  String get vaultManagerVaultOptions => 'Tresoroptionen';

  @override
  String get vaultManagerAddRootFolder => 'Hauptordner hinzufügen';

  @override
  String get vaultManagerSyncVault => 'Tresor synchronisieren';

  @override
  String get vaultManagerFilterToVault => 'Nur diesen Tresor anzeigen';

  @override
  String get vaultManagerMoveVault => 'Tresor verschieben';

  @override
  String get vaultManagerCloseOrLock => 'Tresor schließen / sperren';

  @override
  String get vaultManagerDisconnectOrRemove => 'Tresor trennen / entfernen';

  @override
  String get vaultManagerFolders => 'Ordner';

  @override
  String get vaultManagerNewFolderButton => 'Neuer Ordner';

  @override
  String get vaultManagerNoSubfolders =>
      'Keine Unterordner. Alle Einträge liegen im Stammordner.';

  @override
  String get vaultManagerViewEntries => 'Einträge anzeigen';

  @override
  String get vaultManagerRestoreFolder => 'Ordner wiederherstellen';

  @override
  String get vaultManagerPermanentlyDelete => 'Endgültig löschen';

  @override
  String get vaultManagerAddSubfolder => 'Unterordner hinzufügen';

  @override
  String get vaultManagerMoveFolder => 'Ordner verschieben';

  @override
  String get vaultManagerDeleteFolder => 'Ordner löschen';

  @override
  String get vaultManagerEmptyTrash => 'Papierkorb leeren';

  @override
  String get vaultManagerMoveConfirm =>
      'Möchten Sie diesen Tresor wirklich verschieben? Die Tresordatei wird an den ausgewählten Zielort verschoben.';

  @override
  String get vaultManagerMoveChooseNext =>
      'Wählen Sie als Nächstes aus, wo der Tresor gespeichert werden soll. KeyNest verwendet ab dann die neue Datei.';

  @override
  String get vaultManagerCurrentLocation => 'Aktueller Speicherort:';

  @override
  String get vaultManagerNewDestination => 'Neuer Zielort:';

  @override
  String get vaultManagerChooseLocation => 'Speicherort auswählen';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'Nur lokale Tresore können an einen anderen Ort verschoben werden.';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'Der Tresor kann während der Synchronisierung nicht verschoben werden. Bitte warten Sie, bis die Synchronisierung abgeschlossen ist.';

  @override
  String get vaultManagerMoveSameDestination =>
      'Der ausgewählte Zielort ist mit dem aktuellen Speicherort identisch.';

  @override
  String get vaultManagerSelectDestinationFolder => 'Zielordner auswählen';

  @override
  String get vaultManagerFileType => 'KeePass-Datenbank (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'Datei bereits vorhanden';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'Am Zielort ist bereits eine Datei mit dem Namen „$fileName“ vorhanden. Möchten Sie sie überschreiben?';
  }

  @override
  String get vaultManagerOverwrite => 'Überschreiben';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'Zielort konnte nicht ausgewählt werden: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'Die Integritätsprüfung der Zieldatei ist fehlgeschlagen.';

  @override
  String get vaultManagerMoveNotCreated =>
      'Die Zieldatei konnte nicht erstellt werden oder ist leer.';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'Die Zieldatei ist keine gültige KDBX-Datei.';

  @override
  String get vaultManagerMoveNoPath => 'Kein Zielpfad verfügbar.';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'Tresor nach $destination verschoben. Die alte Datei in $source ist noch vorhanden und wird nicht mehr verwendet: Löschen Sie sie, wenn Sie sie nicht benötigen.';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'Tresor erfolgreich nach $destination verschoben';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'Tresor konnte nicht verschoben werden: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'Fehler';

  @override
  String get vaultManagerCloseTitle => 'Tresor schließen?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'Möchten Sie „$vault“ wirklich sperren und schließen? Nicht gespeicherte Änderungen werden vor dem Schließen gespeichert.';
  }

  @override
  String get vaultManagerClose => 'Tresor schließen';

  @override
  String vaultManagerClosed(String vault) {
    return 'Tresor $vault geschlossen.';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'Tresor konnte nicht geschlossen werden: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'Tresor trennen?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'Möchten Sie „$vault“ wirklich von KeyNest trennen?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'Ihre ursprüngliche KDBX-Datenbankdatei auf dem Datenträger wird NICHT gelöscht oder verändert. Der Tresor wird nur von KeyNest getrennt und daraus entfernt, sodass er nicht mehr geöffnet oder unter den zuletzt verwendeten Tresoren gespeichert wird. Sie können ihn jederzeit über „Vorhandenen Tresor öffnen“ erneut öffnen.';

  @override
  String get vaultManagerDisconnect => 'Tresor trennen';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'Tresor „$vault“ getrennt. Die Originaldatei ist weiterhin sicher auf dem Datenträger.';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'Tresor konnte nicht getrennt werden: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'Neuer Ordner';

  @override
  String get vaultManagerFolderName => 'Ordnername';

  @override
  String get vaultManagerFolderNameHint =>
      'z. B. Arbeit, Banking, Soziale Medien';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'Ordner konnte nicht erstellt werden: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'Ordner umbenennen';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'Ordner konnte nicht umbenannt werden: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'Stammordner ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'Ordner konnte nicht verschoben werden: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'Ordner löschen?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return 'Ordner „$folder“ löschen und seinen Inhalt in den Papierkorb verschieben?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'Ordner konnte nicht gelöscht werden: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle => 'Ordner endgültig löschen?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return 'Ordner „$folder“ endgültig löschen?\n\nDieser Ordner wird endgültig entfernt.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries Einträge',
      one: '1 Eintrag',
    );
    return 'Ordner „$folder“ endgültig löschen?\n\nDieser Ordner und $_temp0 werden endgültig entfernt.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders Unterordner',
      one: '1 Unterordner',
    );
    return 'Ordner „$folder“ endgültig löschen?\n\nDieser Ordner und $_temp0 werden endgültig entfernt.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String vaultManagerPurgeFolderWithBoth(
    String folder,
    int entries,
    int subfolders,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders Unterordner',
      one: '1 Unterordner',
    );
    return 'Ordner „$folder“ endgültig löschen?\n\nDieser Ordner, $_temp0 und $_temp1 werden endgültig entfernt.\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '„$folder“ endgültig gelöscht.';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'Ordner konnte nicht endgültig gelöscht werden: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '„$folder“ im Stammordner wiederhergestellt.';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'Ordner konnte nicht wiederhergestellt werden: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'Papierkorb leeren?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'Alle Ordner und Einträge im Papierkorb endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get vaultManagerTrashEmptied => 'Papierkorb endgültig geleert.';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'Papierkorb konnte nicht geleert werden: $error';
  }

  @override
  String get vaultManagerAddTitle => 'KDBX-Tresor hinzufügen';

  @override
  String get vaultManagerCreateNew => 'Neuen Tresor erstellen';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'Neue verschlüsselte KDBX-Datenbank mit Master-Passwort einrichten';

  @override
  String get vaultManagerOpenExisting => 'Vorhandenen Tresor öffnen';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'Eine .kdbx-Datei von Ihrem Gerät auswählen und mit dem Master-Passwort entsperren';

  @override
  String get vaultManagerUnnamedFile => 'Datenbank';

  @override
  String get vaultManagerEmptyFileTitle => 'Leere Datei';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'Die ausgewählte Datei „$fileName“ ist leer (0 Bytes).';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'Ungültige Datei';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'Die Datei „$fileName“ ist keine gültige KeePass-Datenbank (.kdbx).';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'Die ausgewählte Datei ist keine gültige KeePass-Datenbank (.kdbx).';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'Der Tresor „$vault“ ist bereits geöffnet.';
  }

  @override
  String get vaultManagerCreateTitle => 'KDBX-Tresor erstellen';

  @override
  String get vaultManagerVaultName => 'Tresorname';

  @override
  String get vaultManagerVaultNameMissing =>
      'Bitte geben Sie einen Tresornamen ein';

  @override
  String get vaultManagerPasswordMissing =>
      'Bitte geben Sie ein Master-Passwort ein';

  @override
  String get vaultManagerPasswordTooShort =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get vaultManagerConfirmPassword => 'Master-Passwort bestätigen';

  @override
  String get vaultManagerPasswordMismatch =>
      'Die Passwörter stimmen nicht überein';

  @override
  String get vaultManagerBiometricDetail =>
      'Diesen Tresor schnell mit Biometrie entsperren';

  @override
  String get vaultManagerSaveLocation => 'Speicherort';

  @override
  String get vaultManagerAppStorageDefault => 'App-Speicher (Standard)';

  @override
  String get vaultManagerResetLocation => 'Zurücksetzen';

  @override
  String get vaultManagerChangeLocation => 'Speicherort ändern';

  @override
  String get vaultManagerCustomLocation => 'Eigenen Speicherort auswählen';

  @override
  String get vaultManagerCreateFootnote =>
      'Es wird eine zu 100 % standardkonforme KDBX-Datei mit Argon2/AES-Verschlüsselung erstellt, die mit allen KeePass-Anwendungen kompatibel ist.';

  @override
  String get vaultManagerCreate => 'Tresor erstellen';

  @override
  String vaultManagerCreated(String fileName) {
    return 'Tresor „$fileName“ erstellt und geöffnet!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'Erstellen fehlgeschlagen';

  @override
  String get vaultManagerNameTaken =>
      'Es gibt bereits einen Tresor mit diesem Namen. Wählen Sie einen anderen Namen oder Speicherort.';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'Tresor konnte nicht erstellt werden: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'KeyNest-Dokumente';

  @override
  String get cloudBrowserKeyNestStorage => 'KeyNest-Speicher';

  @override
  String get cloudBrowserDocuments => 'Dokumente';

  @override
  String get cloudBrowserAppStorage => 'App-Speicher';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'Ordner konnte nicht ausgewählt werden: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'Cloud-Tresor löschen?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'Möchten Sie „$vault“ wirklich endgültig aus $provider löschen?';
  }

  @override
  String get cloudBrowserVaultLabel => 'Tresor:';

  @override
  String get cloudBrowserSizeLabel => 'Größe:';

  @override
  String get cloudBrowserLocationLabel => 'Speicherort:';

  @override
  String get cloudBrowserDeleteWarning =>
      'WARNUNG: Diese Aktion löscht die Tresordatei direkt aus Ihrem Cloudspeicher. Je nach Cloud-Anbieter kann dies möglicherweise nicht rückgängig gemacht und die Datei nicht über KeyNest wiederhergestellt werden.';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'Hinweis: Dieser Tresor ist derzeit in KeyNest geöffnet. Beim Löschen wird die aktive Sitzung sicher geschlossen und getrennt.';

  @override
  String get cloudBrowserDeleteFromCloud => 'Aus Cloud löschen';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '„$vault“ erfolgreich aus $provider gelöscht.';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '„$vault“ erfolgreich aus $provider gelöscht. Die Synchronisierung wurde für den verknüpften lokalen Tresor deaktiviert.';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'Tresor konnte nicht gelöscht werden: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle => 'Ausgewählte Tresore löschen?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return 'Möchten Sie $_temp0 wirklich endgültig aus $provider löschen?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'WARNUNG: Diese Aktion löscht die Dateien direkt aus Ihrem Cloudspeicher. Dieser Vorgang kann über KeyNest nicht rückgängig gemacht werden.';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return '$_temp0 erfolgreich aus $provider gelöscht.';
  }

  @override
  String cloudBrowserDeletedSelectedSyncOff(
    int count,
    String provider,
    int detached,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: '$detached verknüpfte lokale Tresore',
      one: '1 verknüpften lokalen Tresor',
    );
    return '$_temp0 erfolgreich aus $provider gelöscht. Die Synchronisierung wurde für $_temp1 deaktiviert.';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'Tresore konnten nicht gelöscht werden: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'Lokal importieren';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return '$_temp0 in den lokalen Speicher importieren? Die ursprünglichen Cloud-Tresore werden nicht verändert oder gelöscht.';
  }

  @override
  String get cloudBrowserDestinationLabel => 'Zielordner:';

  @override
  String get cloudBrowserChangeDestination => 'Ändern';

  @override
  String get cloudBrowserStartImport => 'Import starten';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'Bitte erlauben Sie den Zugriff auf den Zielordner.';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'Auf den Zielordner kann nicht zugegriffen werden: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'Die heruntergeladene Datei „$fileName“ ist kein gültiger verschlüsselter KDBX-Tresor.';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'Datei bereits vorhanden';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return 'In „$destination“ ist bereits ein lokaler Tresor mit dem Namen „$fileName“ vorhanden. Möchten Sie ihn überschreiben oder unter einem neuen Namen speichern?';
  }

  @override
  String get cloudBrowserKeepBoth => 'Beide behalten (umbenennen)';

  @override
  String get cloudBrowserOverwrite => 'Überschreiben';

  @override
  String get cloudBrowserNothingImported => 'Es wurde nichts importiert.';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return '$_temp0 nach $destination importiert.';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'Tresor konnte nicht importiert werden: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return '$provider durchsuchen';
  }

  @override
  String get cloudBrowserDeleteSelected => 'Auswahl aus Cloud löschen';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return 'Tresore konnten nicht aus $provider geladen werden: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'Verfügbare Tresore ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle => 'Keine .kdbx-Tresordateien gefunden';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return 'Erstellen Sie Tresore im Ordner „KeyNest“ in $provider oder laden Sie sie dorthin hoch.';
  }

  @override
  String get cloudBrowserInfoTitle => 'Speicherung & Portabilität von Tresoren';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• In KeyNest öffnen: Öffnet den Tresor direkt aus $provider. Änderungen werden automatisch synchronisiert.\n• Lokal importieren: Lädt eine unabhängige, verschlüsselte .kdbx-Kopie in den Speicher Ihres Geräts herunter.';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'In KeyNest öffnen';

  @override
  String cloudBrowserSize(String size) {
    return 'Größe: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'Geändert: $date';
  }

  @override
  String get cloudBrowserLinked => 'Verknüpft / Geöffnet';

  @override
  String get cloudManagementDisconnectTitle => 'Konto trennen?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'Möchten Sie $provider wirklich trennen? Ihre lokalen Tresore bleiben vollständig erhalten.';
  }

  @override
  String get cloudManagementDisconnect => 'Trennen';

  @override
  String get cloudManagementNothingToSync =>
      'Derzeit sind keine Tresore zum Synchronisieren geöffnet.';

  @override
  String get cloudManagementNoneChecked =>
      'Es sind keine Tresore für die Synchronisierung ausgewählt. Wählen Sie unten mindestens einen Tresor aus.';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return '$_temp0 erfolgreich synchronisiert.';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'Synchronisierung abgeschlossen: $succeeded erfolgreich, $failed mit Fehlern.';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return '$provider-Synchronisierung';
  }

  @override
  String get cloudManagementBrowse => 'Cloud-Tresore durchsuchen';

  @override
  String get cloudManagementConnected => 'Verbunden';

  @override
  String cloudManagementFolder(String folder) {
    return 'Ordner: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'Synchronisierung pro Tresor';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'Wählen Sie die Tresore aus, die Sie mit Ihrem $provider-Konto synchronisieren möchten. Nicht ausgewählte Tresore werden niemals hochgeladen.';
  }

  @override
  String get cloudManagementEmptyTitle =>
      'Derzeit sind keine Tresore geöffnet.';

  @override
  String get cloudManagementEmptyMessage =>
      'Öffnen oder importieren Sie einen Tresor in KeyNest, um seine Cloud-Synchronisierung einzurichten.';

  @override
  String get cloudManagementSyncing => 'Wird synchronisiert...';

  @override
  String get cloudManagementSyncSelected =>
      'Ausgewählte Tresore synchronisieren';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'Synchronisiert: $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'Synchronisiert';

  @override
  String get cloudManagementConflict => 'Konflikt';

  @override
  String get cloudManagementSyncFailed => 'Synchronisierung fehlgeschlagen';

  @override
  String get cloudManagementConfigured => 'Für Synchronisierung eingerichtet';

  @override
  String get cloudManagementSyncDisabled => 'Synchronisierung deaktiviert';

  @override
  String get cloudManagementCloudVault => 'Cloud-Tresor';

  @override
  String get cloudManagementSyncNow => 'Diesen Tresor jetzt synchronisieren';

  @override
  String get cloudManagementSynchronized => 'Synchronisiert.';

  @override
  String get cloudConnectFieldsMissing =>
      'Bitte füllen Sie alle Server- und Anmeldefelder aus.';

  @override
  String cloudConnectFailed(Object error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'Die Cloud-Verbindung ist nicht richtig konfiguriert. Bitte wenden Sie sich an den Administrator der App.';

  @override
  String get cloudConnectDropboxOpened =>
      'Dropbox wurde in Ihrem Browser geöffnet. Melden Sie sich an und tippen Sie auf „Zulassen“. Dropbox zeigt dann einen Autorisierungscode auf dem Bildschirm an.';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Der Browser für die Dropbox-Autorisierung konnte nicht geöffnet werden: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'Die Dropbox-Autorisierung wurde abgebrochen: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return 'Erfolgreich mit $provider verbunden!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Dropbox-Autorisierung fehlgeschlagen: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'Der Autorisierungscode ist abgelaufen oder ungültig. Bitte klicken Sie auf „Mit Dropbox verbinden“, um einen neuen Code zu erhalten.';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'Bitte geben Sie Ihr Dropbox-Zugriffstoken ein.';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Dropbox-Authentifizierung fehlgeschlagen: $error';
  }

  @override
  String get cloudConnectGoogleCancelled =>
      'Die Google-Anmeldung wurde abgebrochen.';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Google Cloud-Konfigurationsfehler (Developer Error 10). Der Android-Paketname ($packageName) und der SHA-1-Fingerabdruck der Signatur müssen Ihrem OAuth-Client in der Google Cloud Console hinzugefügt werden.';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Fehler bei der Google-Anmeldung (12500). Bitte prüfen Sie, ob in der Google Cloud Console der OAuth-Zustimmungsbildschirm konfiguriert ist und Testnutzer hinzugefügt wurden.';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Google Drive-Konto erfolgreich getrennt. Lokale Tresore bleiben erhalten.';

  @override
  String get cloudConnectDropboxDisconnected =>
      'Dropbox-Konto erfolgreich getrennt.';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return '$provider konnte nicht getrennt werden: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return '$provider verbinden';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Synchronisieren Sie Ihren Tresor mit Nextcloud, ownCloud oder einem eigenen WebDAV-Server';

  @override
  String get cloudConnectDropboxSubtitle =>
      'Synchronisieren Sie Ihren Passworttresor mit Ihrem Dropbox-Konto';

  @override
  String get cloudConnectGoogleSubtitle =>
      'Passwortdatenbanken direkt in Google Drive speichern und synchronisieren';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return 'Cloud-Synchronisierung für $provider einrichten';
  }

  @override
  String get cloudConnectWebDavUrl => 'WebDAV-URL des Servers';

  @override
  String get cloudConnectWebDavUser => 'Benutzername / E-Mail';

  @override
  String get cloudConnectWebDavPassword => 'Passwort / App-Passwort';

  @override
  String get cloudConnectShowPassword => 'Passwort anzeigen';

  @override
  String get cloudConnectHidePassword => 'Passwort verbergen';

  @override
  String get cloudConnectWebDavButton => 'WebDAV verbinden & prüfen';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (Browser)';

  @override
  String get cloudConnectDropboxModeToken => 'Zugriffstoken';

  @override
  String get cloudConnectDropboxInfoTitle => 'OAuth 2.0-PKCE-Autorisierung';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'Verbinden Sie Ihr Dropbox-Konto sicher, um Ihre verschlüsselten KDBX-Tresore zu synchronisieren. KeyNest öffnet Dropbox in Ihrem Browser. Dort melden Sie sich an und erlauben den Zugriff.';

  @override
  String get cloudConnectDropboxButton => 'Mit Dropbox verbinden';

  @override
  String get cloudConnectDropboxStepsTitle => 'Dropbox im Browser geöffnet';

  @override
  String get cloudConnectDropboxSteps =>
      '1. Melden Sie sich in Ihrem Browser an und tippen Sie auf „Zulassen“.\n2. Dropbox zeigt einen Autorisierungscode auf dem Bildschirm an.\n3. Kopieren Sie den Code und fügen Sie ihn unten ein, um die Verbindung abzuschließen:';

  @override
  String get cloudConnectDropboxCode => 'Dropbox-Autorisierungscode';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Autorisierungscode von Dropbox einfügen...';

  @override
  String get cloudConnectPaste => 'Aus Zwischenablage einfügen';

  @override
  String get cloudConnectReopenBrowser => 'Browser erneut öffnen';

  @override
  String get cloudConnectStartOver => 'Abbrechen / Neu beginnen';

  @override
  String get cloudConnectComplete => 'Verbindung abschließen';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'Erstellen Sie ein Zugriffstoken in Ihrer Dropbox Developer Console (App Console -> Permissions -> Generate Token).';

  @override
  String get cloudConnectDropboxToken => 'Dropbox-Zugriffstoken';

  @override
  String get cloudConnectShowToken => 'Token anzeigen';

  @override
  String get cloudConnectHideToken => 'Token verbergen';

  @override
  String get cloudConnectDropboxConsole => 'Dropbox App Console öffnen';

  @override
  String get cloudConnectDropboxTokenButton => 'Mit Zugriffstoken verbinden';

  @override
  String get cloudConnectGoogleInfoTitle => 'Google Drive-Synchronisierung';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'Verbinden Sie Ihr Google Drive-Konto, um Ihre verschlüsselten Passworttresore sicher zu speichern und geräteübergreifend zu synchronisieren. Wenn Sie auf „Verbinden“ tippen, wird die offizielle Anmeldeseite von Google geöffnet, auf der Sie den Zugriff erlauben.';

  @override
  String cloudConnectConnectedTo(String provider) {
    return 'Mit $provider verbunden';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'Speicherort: $folder in $provider';
  }

  @override
  String get cloudConnectReady => 'Bereit zum Synchronisieren von Tresoren';

  @override
  String get cloudConnectDisconnect => 'Trennen';

  @override
  String get cloudConnectManagementTitle => 'Tresorverwaltung';

  @override
  String get cloudConnectManageSync => 'Tresor-Synchronisierung verwalten';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'Tresore für die Synchronisierung auswählen und manuell synchronisieren';

  @override
  String get cloudConnectBrowse => 'Cloud-Tresore durchsuchen & importieren';

  @override
  String get cloudConnectBrowseSubtitle =>
      'In Ihrer Cloud gespeicherte KDBX-Dateien ansehen und importieren';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'Aktuell: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'Nicht synchronisiert: $vaults';
  }

  @override
  String get selectFileIntro =>
      'Öffnen Sie einen KeePass-Tresor (.kdbx) oder erstellen Sie einen neuen.';

  @override
  String get selectFileOnComputer => 'Auf diesem Computer';

  @override
  String get selectFileOnDevice => 'Auf diesem Gerät';

  @override
  String get selectFileOpenComputerSubtitle =>
      'Eine .kdbx-Datei auf diesem Computer';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'Eine .kdbx-Datei aus dem Telefonspeicher oder den Dokumenten';

  @override
  String get selectFileCreateComputerSubtitle =>
      'Eine neue verschlüsselte Datenbank auf Ihrem Computer';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'Eine neue verschlüsselte Datenbank auf Ihrem Gerät';

  @override
  String get selectFileCloudStorage => 'Cloudspeicher';

  @override
  String get selectFileRecentVaults => 'Zuletzt verwendete Tresore';

  @override
  String get selectFileVaultOptions => 'Tresoroptionen';

  @override
  String get selectFileFileType => 'KeePass-Datenbanken (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'Datenbank';

  @override
  String get selectFileEmptyTitle => 'Leere Datei';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'Die ausgewählte Datei „$fileName“ ist leer (0 Bytes). Bitte wählen Sie eine gültige KeePass-Datei (.kdbx) aus.';
  }

  @override
  String get selectFileIncompleteTitle => 'Unvollständige / beschädigte Datei';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'Die ausgewählte Datei „$fileName“ enthält Platzhalterdaten, weil sie nicht vollständig erstellt oder gespeichert wurde. Bitte wählen Sie eine gültige .kdbx-Datei aus oder erstellen Sie eine neue Datenbank.';
  }

  @override
  String get selectFileInvalidTitle => 'Ungültige KeePass-Datei';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'Die Datei „$fileName“ hat keine gültige KeePass-Header-Struktur. Bitte prüfen Sie, ob es sich um eine echte .kdbx-Datenbankdatei handelt.';
  }

  @override
  String get selectFilePickerErrorTitle => 'Fehler beim Öffnen der Datei';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'Auf die ausgewählte Datei konnte nicht zugegriffen werden: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'Die Schlüsseldatei „$fileName“ ist beschädigt oder ungültig. Bitte suchen Sie die richtige Datei und wählen Sie sie aus.';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'Der Tresor ist mit der Schlüsseldatei „$fileName“ konfiguriert. Bitte suchen Sie sie und wählen Sie sie aus.';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'Dieser Tresor ist mit der Schlüsseldatei „$fileName“ geschützt. Bitte suchen Sie die Schlüsseldatei und wählen Sie sie aus, um ihn zu entsperren.';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'Ungültige Schlüsseldatei';

  @override
  String get credentialsDeselectKeyFile => 'Schlüsseldatei abwählen';

  @override
  String get credentialsInvalidPassword =>
      'Ungültiges Master-Passwort oder fehlende Schlüsseldatei. Wenn dieser Tresor eine Schlüsseldatei benötigt, wählen Sie sie bitte unten aus.';

  @override
  String get credentialsDecryptionFailed =>
      'Entschlüsselung fehlgeschlagen. Das Master-Passwort oder die Schlüsseldatei ist falsch.';

  @override
  String get credentialsAlreadyOpenTitle => 'Tresor bereits geöffnet';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'Die Datenbank „$vault“ ist bereits in KeyNest geöffnet.';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'Die Aktualisierung auf KDBX 4 (Argon2) kann nicht rückgängig gemacht werden, und ältere KDBX 3-Programme können diese Datenbank dann nicht mehr öffnen. Fortfahren?';

  @override
  String get createFilePasswordFirst =>
      'Bitte geben Sie zuerst ein Master-Passwort ein, bevor Sie den Speicherort auswählen.';

  @override
  String get createFileConfirmFirst =>
      'Bitte bestätigen Sie Ihr Master-Passwort, sodass beide Felder übereinstimmen.';

  @override
  String get createFileConfirmPassword => 'Master-Passwort bestätigen';

  @override
  String get createFileConfirmPasswordMissing =>
      'Bitte bestätigen Sie Ihr Master-Passwort.';

  @override
  String get createFilePasswordMismatch =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get createFileLocationTitle => 'Speicherort';

  @override
  String get createFileThisComputer => 'Dieser Computer';

  @override
  String get createFilePhoneFolder => 'Telefonordner';

  @override
  String createFileSelectedPath(String path) {
    return 'Ausgewählt: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'Dokumente, Desktop oder ein Ordner Ihrer Wahl';

  @override
  String get createFilePhoneSubtitle =>
      'Telefonspeicher, Dokumente oder SD-Karte';

  @override
  String get createFilePathLabel => 'Ordnerpfad oder Dateiname';

  @override
  String get createFilePathHint => 'Ordnerpfad eingeben...';

  @override
  String get createFileBrowsePicker => 'Mit Dateiauswahl des Systems suchen';

  @override
  String get createFileDocuments => 'Dokumente';

  @override
  String get createFilePhoneStorage => 'Telefonspeicher';

  @override
  String get createFileBrowseFilesystem => 'Dateisystem durchsuchen';

  @override
  String get createFileAppStorage => 'App-Speicher';

  @override
  String get createFileAppStorageSubtitle =>
      'Wird in KeyNest aufbewahrt, für Dateimanager nicht sichtbar';

  @override
  String get createFileCloudStorage => 'Cloudspeicher';

  @override
  String createFileCloudTarget(String destination) {
    return 'Ziel: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud oder WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (verbinden)';
  }

  @override
  String get createFilePathMissing =>
      'Bitte wählen Sie einen gültigen Dateipfad aus oder geben Sie ihn ein.';

  @override
  String get createFileCloudTargetMissing =>
      'Bitte wählen Sie ein Ziel im Cloudspeicher aus.';

  @override
  String get lockedScreenUnlockFailed =>
      'KeyNest konnte damit nicht entsperrt werden. Versuchen Sie es erneut oder geben Sie Ihr Master-Passwort ein.';

  @override
  String get lockedScreenBiometricFailed =>
      'Die biometrische Authentifizierung wurde abgebrochen oder ist fehlgeschlagen.';

  @override
  String get lockedScreenTitle => 'KeyNest ist gesperrt';

  @override
  String get lockedScreenMessage =>
      'Entsperren Sie KeyNest, um Ihre Passwörter und Einträge zu sehen.';

  @override
  String get lockedScreenUnlockBiometrics => 'Mit Biometrie entsperren';

  @override
  String get lockedScreenEnterPassword => 'Master-Passwort eingeben';

  @override
  String get lockedScreenOpenOther => 'Anderen Tresor öffnen';

  @override
  String get cloudStorageBrowseFolders => 'Ordner durchsuchen';

  @override
  String get cloudStorageSearchFiles => 'Dateien suchen';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return 'Dateien konnten nicht aus $provider geladen werden. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'Sicherheit';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'Master-Passwort für geöffnete Tresore ändern';

  @override
  String get preferencesLockAllSubtitle =>
      'Alle geöffneten Tresore sofort sperren und schützen';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'Möchten Sie wirklich die Zugangsdaten für die Schnellentsperrung löschen und alle geöffneten Tresore schließen?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'Aus Sicherheitsgründen standardmäßig deaktiviert';

  @override
  String get preferencesVaultStorageHeader => 'Tresor & Speicher';

  @override
  String get preferencesManageVaultsTitle => 'Tresore & Ordner verwalten';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Tresore',
      one: '1 aktiver Tresor',
    );
    return '$_temp0 • Struktur organisieren';
  }

  @override
  String get preferencesVaultMergeHeader => 'Tresore zusammenführen';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'Einträge und Ordnerstrukturen aus mehreren geöffneten Tresoren kombinieren';

  @override
  String get preferencesCloudHeader => 'Ihre eigene Cloud';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Tresordatenbanken nahtlos mit Google Drive synchronisieren';

  @override
  String get preferencesDropboxSubtitle =>
      'Mit Ihrem Dropbox-Konto verbinden und synchronisieren';

  @override
  String get preferencesWebDavSubtitle =>
      'Nextcloud, ownCloud oder eigenen WebDAV-Server verbinden';

  @override
  String get preferencesSyncOpenVaultsTitle =>
      'Geöffnete Tresore jetzt synchronisieren';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'Geöffnete Tresore werden mit dem Speicher synchronisiert, bitte warten…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'Synchronisierung von Cloudspeicher und lokalem Cache erzwingen';

  @override
  String get preferencesAutoLockHeader => 'Sicherheit & automatische Sperre';

  @override
  String get preferencesAutoLockTitle => 'Tresor automatisch sperren';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'Zeitlimit: $duration';
  }

  @override
  String get preferencesClipboardClearTitle =>
      'Zwischenablage automatisch leeren';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'Kopierte vertrauliche Daten löschen nach: $duration';
  }

  @override
  String get preferencesDataHeader => 'Daten';

  @override
  String get preferencesImportExportSubtitle =>
      'KDBX, CSV, JSON exportieren • Bitwarden, LastPass, CSV importieren';

  @override
  String get preferencesVaultHealthTitle => 'Tresor-Check';

  @override
  String get preferencesVaultHealthSubtitle =>
      'Schwache Passwörter, Duplikate, 2FA und Ablaufdaten von Karten prüfen';

  @override
  String get preferencesDuplicatesTitle => 'Duplikate suchen & bereinigen';

  @override
  String get preferencesDuplicatesSubtitle =>
      'Nach übereinstimmenden Logins, Websites und Benutzernamen suchen';

  @override
  String get preferencesCategoriesTitle => 'Kategorien verwalten';

  @override
  String get preferencesCategoriesSubtitle =>
      'Eigene Bezeichnungen, Farben und Struktur';

  @override
  String get preferencesRecentlyDeletedTitle => 'Zuletzt gelöscht';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'Papierkorb • Einträge wiederherstellen oder endgültig löschen';

  @override
  String get preferencesToolsHeader => 'Werkzeuge';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'Starke Passwörter und Passphrasen generieren';

  @override
  String get preferencesAppearanceHeader => 'Darstellung';

  @override
  String get preferencesWebsiteIconsTitle => 'Website-Symbole abrufen';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'Wenn aktiviert, werden Website-Symbole anhand der Domainnamen im Feld $fieldName von externen Diensten (Google, DuckDuckGo) angefordert.';
  }

  @override
  String get preferencesAboutTitle => 'KeyNest Passwortmanager';

  @override
  String get preferencesAboutSubtitle => 'Hilfe, Informationen und Kontakt';

  @override
  String get preferencesAutoLockImmediate => 'Sofort im Hintergrund';

  @override
  String get preferencesNever => 'Nie';

  @override
  String get preferencesNeverNotRecommended => 'Nie (nicht empfohlen)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten (empfohlen)',
      one: '1 Minute (empfohlen)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden (empfohlen)',
      one: '1 Sekunde (empfohlen)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'Datenbank sperren, wenn KeyNest in den Hintergrund wechselt.';

  @override
  String get preferencesClipboardClearMessage =>
      'Vertrauliche Zugangsdaten nach dem Kopieren automatisch aus der Zwischenablage löschen.';

  @override
  String get preferencesCloudConnected => 'Verbunden';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'Verbunden und bereit zum Synchronisieren';

  @override
  String preferencesCloudConfigure(String provider) {
    return '$provider konfigurieren';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return '$provider trennen';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return 'Möchten Sie $provider wirklich trennen? Ihre lokalen Tresordateien werden nicht gelöscht.';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return 'Verbindung mit $provider getrennt. Ihr lokaler Tresor wurde nicht gelöscht.';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return 'Erfolgreich mit $provider verbunden!';
  }

  @override
  String get preferencesCloudConnect => 'Verbinden';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'Tresor mit $provider synchronisieren';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return 'Aus $provider-Backup wiederherstellen';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return '$provider-Backups (letzte 5)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return 'Bitte entsperren oder öffnen Sie zuerst Ihren Tresor, bevor Sie mit $provider synchronisieren.';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return 'Wird mit $provider synchronisiert...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'Es wurden noch keine lokalen Backups erstellt. Backups werden automatisch vor jeder $provider-Synchronisierung erstellt (die letzten 5 werden aufbewahrt).';
  }

  @override
  String get preferencesNoBackupsTitle => 'Keine Backups verfügbar';

  @override
  String get preferencesCloudSyncHint =>
      'Tippen, um den geöffneten Tresor jetzt zu synchronisieren';

  @override
  String get preferencesCloudSyncNow => 'Jetzt synchronisieren';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'Die letzten 5 automatischen Backups vor der Synchronisierung ansehen und wiederherstellen';

  @override
  String get preferencesNoOpenVaultsTitle => 'Keine geöffneten Tresore';

  @override
  String get preferencesSyncCompleted => 'Synchronisierung abgeschlossen.';

  @override
  String get preferencesSyncFailed => 'Synchronisierung fehlgeschlagen.';

  @override
  String preferencesSyncError(String error) {
    return 'Fehler bei der Synchronisierung: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'Vor jeder Synchronisierung wird automatisch ein Snapshot gespeichert.';

  @override
  String get preferencesBackupVaultNotOpen =>
      'Öffnen Sie den zugehörigen Tresor, um das Backup wiederherzustellen';

  @override
  String get preferencesRestoreBackupTitle => 'Backup wiederherstellen';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return 'Der gesamte Inhalt von „$vault“ wird durch den Inhalt von $backup ersetzt. Der aktuelle Stand wird als neues Backup aufbewahrt.';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '„$vault“ wurde aus dem Backup wiederhergestellt';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'Es wurde nichts geändert. $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'Es wurde nichts geändert. Das Backup konnte nicht wiederhergestellt werden: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'Derzeit sind keine Tresore zum Synchronisieren entsperrt oder geöffnet. Bitte öffnen oder entsperren Sie zuerst Ihre Datenbank und verwenden Sie dann diese Option zum Synchronisieren.';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: Aktualisierungen aus dem Speicher zusammengeführt';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: Aktuell';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: Fehler ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'Alle geöffneten Tresore ($count) erfolgreich synchronisiert!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'Synchronisierung mit Problemen abgeschlossen:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'Biometrischen Speicher leeren?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'Alle Tresore werden gesperrt, und Sie benötigen das Master-Passwort, um sie wieder zu öffnen.';

  @override
  String aboutBrowserError(String url) {
    return 'Der Browser konnte nicht geöffnet werden. Link kopiert: $url';
  }

  @override
  String get aboutTitle => 'Über KeyNest';

  @override
  String get aboutRefreshTooltip => 'Repository-Informationen aktualisieren';

  @override
  String get aboutRateLimitTitle => 'GitHub API-Ratenlimit';

  @override
  String get aboutRateLimitMessage =>
      'Es werden zwischengespeicherte Repository-Details angezeigt. Das Ratenlimit wird in Kürze zurückgesetzt.';

  @override
  String get aboutOfflineTitle => 'Offline / Zwischengespeicherte Ansicht';

  @override
  String get aboutFooter =>
      'KeyNest • Sicherer KeePass-Passwortmanager\nZero-Knowledge-Architektur';

  @override
  String get aboutDescription =>
      'Kostenloser, quelloffener, plattformübergreifender Passwortmanager auf Basis des KeePass-Formats KDBX.';

  @override
  String get aboutProjectHeader => 'Projektinformationen';

  @override
  String get aboutRepositoryTitle => 'GitHub-Repository';

  @override
  String get aboutUserGuideTitle => 'Benutzerhandbuch & Dokumentation';

  @override
  String get aboutUserGuideSubtitle => 'Das offizielle Handbuch lesen';

  @override
  String get aboutIssuesTitle => 'Issue-Tracker';

  @override
  String get aboutIssuesSubtitle => 'Fehler und Funktionswünsche melden';

  @override
  String get aboutContributingTitle => 'Richtlinien für Beiträge';

  @override
  String get aboutContributingSubtitle =>
      'Erfahren Sie, wie Sie zu KeyNest beitragen können';

  @override
  String get aboutReleaseHeader => 'Neueste Version';

  @override
  String get aboutReleaseNoDescription =>
      'Die Versionshinweise auf GitHub beschreiben, was sich geändert hat.';

  @override
  String get aboutReleaseNotes => 'Versionshinweise';

  @override
  String get aboutReleaseApk => 'APK-Datei';

  @override
  String get aboutLicensesHeader => 'Open-Source-Lizenzen';

  @override
  String get aboutProjectLicenseTitle => 'Projektlizenz';

  @override
  String get aboutPrivacyTitle => 'Datenschutzerklärung';

  @override
  String get aboutPrivacySubtitle =>
      'Was KeyNest speichert und was Ihr Gerät verlässt';

  @override
  String get aboutDependencyLicensesTitle => 'Lizenzen von Drittanbietern';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'Lizenzen der enthaltenen Open-Source-Pakete ansehen';

  @override
  String get aboutSupportHeader => 'Hilfe & Kontakt';

  @override
  String get aboutEmailSupportTitle => 'E-Mail an KeyNest-Support';

  @override
  String get aboutSendLogsTitle => 'Diagnoseprotokolle senden';

  @override
  String get aboutSendLogsSubtitle =>
      'Diagnosedaten sicher vorbereiten und teilen';

  @override
  String get aboutLoading =>
      'KeyNest-Projektdaten werden von GitHub geladen...';

  @override
  String get appBarMenuThemeSelection => 'Design auswählen';

  @override
  String get appBarMenuLightTheme => 'Helles Design';

  @override
  String get appBarMenuDarkTheme => 'Dunkles Design';

  @override
  String get appBarMenuSendLogs => 'Protokolle senden';

  @override
  String get importExportTitle => 'Import & Export';

  @override
  String get appBarMenuVaultHealth => 'Tresor-Check';

  @override
  String get appBarMenuFindDuplicates => 'Duplikate suchen';

  @override
  String get appBarMenuSyncOpenVaults => 'Geöffnete Tresore synchronisieren';

  @override
  String get appBarMenuSendLogsSubtitle => 'Diagnoseprotokolle teilen';

  @override
  String get importExportNoVaultForImport =>
      'Bitte entsperren oder öffnen Sie einen Tresor, bevor Sie importieren.';

  @override
  String get importExportVaultUnavailable =>
      'Der ausgewählte Tresor ist nicht mehr verfügbar.';

  @override
  String get importExportTrashSelected =>
      'In den Papierkorb kann nicht importiert werden. Bitte wählen Sie einen aktiven Ordner aus.';

  @override
  String get importExportNoVaultForExport =>
      'Kein aktiver Tresor zum Exportieren geöffnet.';

  @override
  String get importExportExportingKdbx =>
      'KDBX-Tresor wird verschlüsselt und exportiert...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return 'Verschlüsseltes KDBX-Backup erfolgreich exportiert ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'Export fehlgeschlagen';

  @override
  String get importExportExportingCsv =>
      'Passwörter werden als CSV exportiert...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 als CSV exportiert.';
  }

  @override
  String get importExportExportingJson =>
      'Passwörter werden als JSON exportiert...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 als JSON exportiert.';
  }

  @override
  String get importExportFileTypeKdbx => 'KeePass-Datenbank';

  @override
  String importExportCredentialsTitle(String fileName) {
    return 'Zugangsdaten für $fileName eingeben';
  }

  @override
  String get importExportImportingKdbx =>
      'KDBX wird entschlüsselt und importiert...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 aus KDBX erfolgreich zusammengeführt!';
  }

  @override
  String get importExportImportFailed => 'Import fehlgeschlagen';

  @override
  String importExportImportError(String error) {
    return 'Importfehler: $error';
  }

  @override
  String get importExportFileTypeCsv => 'CSV- oder Textdatei';

  @override
  String get importExportReadingCsv => 'CSV-Datei wird gelesen...';

  @override
  String get importExportCsvEmpty =>
      'Die CSV-Datei ist leer oder enthält keine Spaltenüberschriften.';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 erfolgreich importiert!';
  }

  @override
  String get importExportJsonDocument => 'JSON-Dokument';

  @override
  String get importExportImportingJson =>
      'Zugangsdaten werden aus JSON importiert...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 aus JSON importiert!';
  }

  @override
  String get importExportCredentialsMessage =>
      'Geben Sie das Master-Passwort ein und/oder wählen Sie die Schlüsseldatei aus:';

  @override
  String get importExportNoKeyFile => 'Keine Schlüsseldatei ausgewählt';

  @override
  String get importExportKeyFileSelected => 'Schlüsseldatei ausgewählt';

  @override
  String get importExportRemoveKeyFile => 'Schlüsseldatei entfernen';

  @override
  String get importExportInvalidKeyFile => 'Ungültige Schlüsseldatei';

  @override
  String get importExportFileTypeKeyFiles =>
      'Schlüsseldateien (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'Durchsuchen';

  @override
  String get importExportUnlockAndMerge => 'Entsperren & zusammenführen';

  @override
  String get importExportExportKdbxTitle => 'KeePass (.kdbx) exportieren';

  @override
  String get importExportBadgeEncrypted => 'VERSCHLÜSSELT';

  @override
  String get importExportExportKdbxSubtitle =>
      'Eine KDBX 4.0-Kopie, geschützt durch ein Master-Passwort. Die sichere Wahl für Backups.';

  @override
  String get importExportExportKdbx => 'KDBX exportieren';

  @override
  String get importExportExportCsvTitle => 'CSV-Tabelle exportieren';

  @override
  String get importExportBadgeUnencrypted => 'UNVERSCHLÜSSELT';

  @override
  String get importExportExportCsvSubtitle =>
      'Titel, Logins, Passwörter, URLs und geheime TOTP-Schlüssel als Klartext.';

  @override
  String get importExportExportCsv => 'CSV exportieren';

  @override
  String get importExportExportJsonTitle => 'JSON-Dokument exportieren';

  @override
  String get importExportExportJsonSubtitle =>
      'Alle Eintragsfelder und eigenen Attribute als Klartext.';

  @override
  String get importExportExportJson => 'JSON exportieren';

  @override
  String get importExportImportKdbxTitle => 'KeePass-Datenbank (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'Einträge aus einem anderen KeePass 3.x- / 4.x-Tresor in Ihre aktuelle Datenbank übernehmen.';

  @override
  String get importExportSelectKdbx => '.kdbx auswählen';

  @override
  String get importExportImportCsvTitle => 'CSV-Tabelle (.csv)';

  @override
  String get importExportBadgeUnified => 'UNIVERSAL-IMPORT';

  @override
  String get importExportImportCsvSubtitle =>
      'Zugangsdaten aus Bitwarden, LastPass oder einer beliebigen CSV-Datei per Schnellimport oder eigener Feldzuordnung importieren.';

  @override
  String get importExportImportCsv => 'CSV importieren';

  @override
  String get importExportImportJsonSubtitle =>
      'Zugangsdaten aus JSON-Exportdateien von KeyNest oder Bitwarden importieren.';

  @override
  String get importExportImportJson => 'JSON importieren';

  @override
  String get importExportProcessing => 'Wird verarbeitet...';

  @override
  String get csvImportVaultUnavailable =>
      'Der ausgewählte Tresor ist nicht mehr verfügbar.';

  @override
  String get csvImportFailed => 'Import fehlgeschlagen.';

  @override
  String get importExportRootFolder => 'Stammordner';

  @override
  String get csvImportTitle => 'CSV-Tabelle importieren';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting =>
      'Einträge werden importiert und verschlüsselt...';

  @override
  String get csvImportDestination => 'Zieltresor';

  @override
  String get csvImportChangeDestination => 'Ändern';

  @override
  String get csvImportModeQuick => 'Schnellimport';

  @override
  String get csvImportModeCustom => 'Eigene Zuordnung';

  @override
  String get csvImportModeQuickHint =>
      'Der Schnellimport erkennt automatisch die Spaltenüberschriften von Bitwarden, LastPass, KeePass und allgemeinen CSV-Tabellen.';

  @override
  String get csvImportSwitchToCustom =>
      'Wechseln Sie zu „Eigene Zuordnung“, um die Spalten selbst auszuwählen.';

  @override
  String csvImportDetectedColumns(int count) {
    return 'Erkannte Spalten ($count)';
  }

  @override
  String get csvImportCustomize => 'Spaltenzuordnung anpassen →';

  @override
  String get csvImportModeCustomHint =>
      'Ordnen Sie jede Spalte manuell einem KeyNest-Feld zu oder erstellen Sie ein eigenes Feld. Ihre manuelle Auswahl hat Vorrang vor den ursprünglichen Spaltennamen.';

  @override
  String csvImportColumnAssignments(int count) {
    return 'Spaltenzuordnungen ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'Spalte $number';
  }

  @override
  String csvImportSample(String value) {
    return 'Beispiel: „$value“';
  }

  @override
  String get csvImportMapTo => 'Zuordnen zu:';

  @override
  String get csvImportCustomFieldName => 'Name des eigenen Feldes';

  @override
  String get csvImportMapToCustom => 'Eigenes Feld (benutzerdefiniert)';

  @override
  String get csvImportMapToSkip => 'Überspringen (nicht importieren)';

  @override
  String get csvImportDuplicatesHeader => 'Duplikate';

  @override
  String get csvImportDuplicatesSkip =>
      'Doppelte Einträge überspringen (empfohlen)';

  @override
  String get csvImportDuplicatesUpdate =>
      'Vorhandene Einträge mit neuen Werten aktualisieren';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'Beide behalten (doppelte Datensätze erstellen)';

  @override
  String get csvImportPreviewHeader => 'Datensatzvorschau';

  @override
  String get csvImportHideSecrets => 'Geheime Werte verbergen';

  @override
  String get csvImportRevealSecrets => 'Geheime Werte anzeigen';

  @override
  String get csvImportHide => 'Verbergen';

  @override
  String get csvImportReveal => 'Anzeigen';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gültige Datensätze',
      one: '1 gültiger Datensatz',
    );
    return '$_temp0 (Stichprobe)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Probleme gefunden',
      one: '1 Problem gefunden',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords =>
      'Keine Datensätze in der CSV-Datei gefunden.';

  @override
  String csvImportRowNumber(int number) {
    return 'Zeile $number';
  }

  @override
  String get csvImportRowValid => 'Gültig';

  @override
  String get csvImportRowInvalid => 'Ungültig';

  @override
  String get csvImportEmptyValue => '(leer)';

  @override
  String get csvImportMappingErrorTitle =>
      'Konflikt / Unvollständige Zuordnung';

  @override
  String get csvImportButtonBusy => 'Wird importiert...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 importieren';
  }

  @override
  String get mergeVaultsTitle => 'KDBX-Tresore zusammenführen';

  @override
  String get mergeVaultsMerging => 'Tresore werden zusammengeführt...';

  @override
  String get mergeVaultsMergingDetails =>
      'Ordner, Anhänge und Eintragsfelder bleiben erhalten';

  @override
  String get mergeVaultsDestinationHeader => 'Zusammenführen in';

  @override
  String get mergeVaultsDestinationHint =>
      'Der Tresor, der alle zusammengeführten Ordner und Einträge erhält.';

  @override
  String get mergeVaultsSourcesHeader => 'Zusammenführen aus';

  @override
  String get mergeVaultsSourcesHint =>
      'Wählen Sie die Tresore aus, deren Ordner und Einträge in den Zieltresor übernommen werden.';

  @override
  String get mergeVaultsStrategyHeader =>
      'Wenn ein Eintrag in beiden vorhanden ist';

  @override
  String get mergeVaultsStrategyHint =>
      'Umgang mit Einträgen mit identischen Titeln, Zugangsdaten oder Ordnern.';

  @override
  String get mergeVaultsPreservationHeader => 'Quelltresore';

  @override
  String get mergeVaultsPreservationHint =>
      'Quelltresore werden niemals verändert oder gelöscht.';

  @override
  String get mergeVaultsStart => 'Zusammenführung starten';

  @override
  String get mergeVaultsInsufficientTitle =>
      'Öffnen Sie zuerst einen zweiten Tresor';

  @override
  String get mergeVaultsOneOpen =>
      'Zum Zusammenführen sind zwei geöffnete Tresore nötig. Sie haben einen geöffnet.';

  @override
  String get mergeVaultsNoneOpen =>
      'Zum Zusammenführen sind zwei geöffnete Tresore nötig. Sie haben keinen geöffnet.';

  @override
  String get mergeVaultsOpenManager => 'Tresorverwaltung öffnen';

  @override
  String get mergeVaultsOverview =>
      'Kopiert Ordner, Einträge, Anhänge und geschützte Felder aus einem oder mehreren Tresoren in einen anderen. Die Quelltresore werden nicht verändert.';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount Ordner',
      one: '1 Ordner',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return '$selectedCount von $count ausgewählt';
  }

  @override
  String get mergeVaultsStrategySmartTitle =>
      'Intelligent zusammenführen (empfohlen)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'Überspringt exakte Duplikate. Bei geänderten Einträgen bleibt die neuere Version erhalten, die ältere wird im Verlauf archiviert.';

  @override
  String get mergeVaultsStrategyKeepTitle => 'Alles behalten (auch Duplikate)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'Überschreibt niemals. Einträge mit Konflikten werden mit dem Zusatz „(Merged)“ dupliziert, sodass alle Versionen vorhanden sind.';

  @override
  String get mergeVaultsStrategySkipTitle =>
      'Einträge mit Konflikten überspringen';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'Importiert nur Einträge, die im Zieltresor noch nicht vorhanden sind.';

  @override
  String get mergeVaultsPreservedTitle => 'Quelltresore bleiben unverändert';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'Die KDBX-Quelldateien auf dem Datenträger werden nicht verändert.';

  @override
  String get mergeVaultsCloseSourcesTitle => 'Quelltresore danach schließen';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'Entfernt die Quelltresore nach dem Zusammenführen in den Zieltresor aus der aktiven Sitzung.';

  @override
  String get mergeVaultsNoDestination => 'Keiner';

  @override
  String get mergeVaultsSummaryTitle => 'Vorschau der Zusammenführung';

  @override
  String get mergeVaultsSummaryDestination => 'Ziel:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'Quelltresore ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'Keine ausgewählt';

  @override
  String get mergeVaultsSummaryItems => 'Zusammenzuführende Einträge:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount Tresoren',
      one: '1 Tresor',
    );
    return '$_temp0 aus $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'Zusammenführung bestätigen';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return '$_temp0 mit „$vault“ zusammenführen?\n\nAlle Ordnerstrukturen und Einträge werden gemäß der ausgewählten Strategie sicher in diesen Tresor übernommen.';
  }

  @override
  String get mergeVaultsConfirm => 'Jetzt zusammenführen';

  @override
  String get mergeVaultsSuccessTitle => 'Zusammenführung erfolgreich';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return 'Erfolgreich in „$vault“ zusammengeführt:';
  }

  @override
  String get mergeVaultsStatAdded => 'Neue Einträge hinzugefügt';

  @override
  String get mergeVaultsStatUpdated => 'Vorhandene Einträge aktualisiert';

  @override
  String get mergeVaultsStatDuplicates => 'Duplikate behandelt / übersprungen';

  @override
  String get mergeVaultsStatFolders => 'Ordner erstellt';

  @override
  String get mergeVaultsFailedTitle => 'Zusammenführung fehlgeschlagen';

  @override
  String get mergeVaultsFailedMessage =>
      'Beim Zusammenführen ist ein Fehler aufgetreten.';

  @override
  String get destinationPickerTitle => 'Speicherziel auswählen';

  @override
  String get destinationPickerFolderName => 'Ordnername';

  @override
  String get destinationPickerNewFolder => 'Neuer Ordner';

  @override
  String get destinationPickerSubtitle => 'Zieltresor und Zielordner auswählen';

  @override
  String get destinationPickerConfirm => 'Ziel bestätigen';

  @override
  String get destinationPickerRootFolder => 'Stammordner';

  @override
  String get destinationPickerSavedIn => 'Gespeichert in';

  @override
  String get destinationPickerChange => 'Ändern';

  @override
  String get exportOptionsVaultEmpty =>
      'Der Tresor enthält keine exportierbaren Einträge.';

  @override
  String get exportOptionsNoFolder =>
      'Bitte wählen Sie einen Ordner zum Exportieren aus.';

  @override
  String get exportOptionsFolderEmpty =>
      'Der ausgewählte Ordner enthält keine exportierbaren Einträge.';

  @override
  String get exportOptionsNoEntries =>
      'Bitte wählen Sie mindestens einen Eintrag zum Exportieren aus.';

  @override
  String get exportOptionsNoCredentials =>
      'Bitte legen Sie für den exportierten KDBX-Tresor ein Master-Passwort fest oder konfigurieren Sie eine Schlüsseldatei.';

  @override
  String get exportOptionsPasswordMismatch =>
      'Das Master-Passwort für den Export und die Bestätigung stimmen nicht überein.';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'Bitte geben Sie das Master-Passwort für „$vault“ ein, um den unverschlüsselten Export zu autorisieren.';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return 'Falsches Master-Passwort für „$vault“.';
  }

  @override
  String get exportOptionsSubtitle =>
      'Umfang, Einträge und Sicherheit des Exports festlegen';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return 'Alle geöffneten Tresore ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tresore',
      one: '1 Tresor',
    );
    return 'Alle geöffneten Tresore ($_temp0 • $selectedCount ausgewählt)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault ($count ausgewählt)';
  }

  @override
  String get exportOptionsScopeHeader => 'Was exportiert wird';

  @override
  String get exportOptionsScopeAllVaults => 'Alle Tresore';

  @override
  String get exportOptionsScopeEntireVault => 'Ganzer Tresor';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'Ordner & Unterordner';

  @override
  String get exportOptionsScopeSelected => 'Auswahl';

  @override
  String exportOptionsChosenCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'Einträge';

  @override
  String get exportOptionsSearchHint => 'Einträge suchen...';

  @override
  String get exportOptionsNoResults => 'Keine Einträge gefunden';

  @override
  String get exportOptionsUntitled => 'Ohne Titel';

  @override
  String get exportOptionsUnencryptedTitle =>
      'Diese Datei wird nicht verschlüsselt';

  @override
  String get exportOptionsUnencryptedCsv =>
      'CSV-Dateien sind vollständig unverschlüsselt. Alle Benutzernamen, Passwörter und geheimen 2FA-Schlüssel werden als Klartext gespeichert, den jede Anwendung lesen kann.';

  @override
  String get exportOptionsUnencryptedJson =>
      'JSON-Exporte werden als unverschlüsselter Klartext gespeichert. Bewahren Sie diese Datei ausschließlich in einem sicheren Offline-Speicher auf.';

  @override
  String get exportOptionsConfirmHeader => 'Bestätigen Sie Ihr Master-Passwort';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return 'Master-Passwort von „$vault“';
  }

  @override
  String get exportOptionsNewPasswordHeader =>
      'Passwort für die exportierte Datei';

  @override
  String get exportOptionsNewPasswordHint =>
      'Erstellen Sie ein neues Master-Passwort, um die exportierte KDBX-Datenbank zu verschlüsseln. Verwenden Sie Zugangsdaten niemals unbedacht erneut.';

  @override
  String get exportOptionsNewPasswordLabel =>
      'Neues Master-Passwort für den Export';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'Master-Passwort für den Export bestätigen';

  @override
  String get exportOptionsShowPassword => 'Passwort anzeigen';

  @override
  String get exportOptionsHidePassword => 'Passwort verbergen';

  @override
  String get onboardingFactOffline => '100 % offline & privat';

  @override
  String get onboardingFactStandard => 'Offener Standard KDBX 4.0';

  @override
  String get onboardingWelcome => 'Willkommen bei KeyNest';

  @override
  String get onboardingIntro =>
      'Ein lokaler Passwortmanager für KeePass-Tresore. Ihre Daten bleiben in einer Datei, über die Sie die Kontrolle haben.';

  @override
  String get onboardingSetupHeader => 'Tresor einrichten';

  @override
  String get onboardingCreateVault => 'Neuen Tresor erstellen';

  @override
  String get onboardingCreateSubtitleComputer =>
      'Eine neue verschlüsselte Datenbank auf diesem Computer';

  @override
  String get onboardingCreateSubtitleDevice =>
      'Eine neue verschlüsselte Datenbank auf diesem Gerät';

  @override
  String get onboardingOpenVault => 'Vorhandenen Tresor öffnen';

  @override
  String get onboardingOpenVaultSubtitle =>
      'Eine .kdbx-Datei von diesem Gerät oder aus dem Cloudspeicher';

  @override
  String get onboardingCompatibility =>
      'Kompatibel mit KeePass, KeePassXC und anderen KDBX 4.0-Apps.';

  @override
  String get supportBrowserError => 'Der Browser konnte nicht geöffnet werden.';

  @override
  String get supportContactTitle => 'Support kontaktieren';

  @override
  String get supportContactMessage =>
      'Es wurde keine Standard-App für E-Mails gefunden. Sie erreichen uns direkt unter:';

  @override
  String get supportCopyEmailTooltip => 'E-Mail-Adresse kopieren';

  @override
  String get supportEmailCopied =>
      'E-Mail-Adresse des Supports in die Zwischenablage kopiert.';

  @override
  String get supportCopyAddress => 'Adresse kopieren';

  @override
  String get supportLogsEmailPrompt =>
      'Im Anhang finden Sie die bereinigten Diagnoseprotokolle.\nBitte beschreiben Sie unten das Problem oder das beobachtete Verhalten:';

  @override
  String get supportLogsEmailOpened =>
      'E-Mail-Entwurf mit angehängten Diagnoseprotokollen geöffnet.';

  @override
  String get supportLogsTitle => 'Diagnoseprotokolle vorbereitet';

  @override
  String get supportLogsMessage =>
      'Die Diagnoseprotokolle wurden bereinigt (alle geheimen Daten und Passwörter wurden unkenntlich gemacht). Sie können die Protokolle kopieren oder per E-Mail an den Support senden:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'Gespeicherte Datei: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated => '[...in der Vorschau gekürzt...]';

  @override
  String get supportCopyLogs => 'Protokolle kopieren';

  @override
  String get supportLogsCopied =>
      'Bereinigte Diagnoseprotokolle in die Zwischenablage kopiert.';

  @override
  String get supportSendEmail => 'Per E-Mail senden';

  @override
  String get supportEmailClientError =>
      'Das E-Mail-Programm konnte nicht geöffnet werden. Protokolle in die Zwischenablage kopiert.';

  @override
  String get manageCategoriesTitle => 'Kategorien verwalten';

  @override
  String manageCategoriesCreated(String name) {
    return 'Kategorie „$name“ erstellt.';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'Kategorie „$name“ aktualisiert.';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return 'Diese Kategorie enthält derzeit $_temp0.\n\nDie Einträge werden automatisch „$targetCategory“ zugeordnet, damit keine Zugangsdaten verloren gehen.';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'Möchten Sie diese eigene Kategorie wirklich löschen?';

  @override
  String get manageCategoriesMoveAndDelete => 'Verschieben & löschen';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return 'Kategorie „$name“ gelöscht. $_temp0 nach $targetCategory verschoben.';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'Kategorie „$name“ gelöscht.';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'Kein Tresor geöffnet';

  @override
  String get manageCategoriesNoVaultMessage =>
      'Öffnen oder entsperren Sie einen Tresor, um seine Kategorien zu verwalten.';

  @override
  String get manageCategoriesSortByName => 'Nach Name sortieren';

  @override
  String get manageCategoriesSortByItemCount =>
      'Nach Anzahl der Einträge sortieren';

  @override
  String get manageCategoriesNewCategory => 'Neue Kategorie';

  @override
  String get manageCategoriesSearchHint => 'Kategorien suchen...';

  @override
  String get manageCategoriesFilterAll => 'Alle';

  @override
  String get manageCategoriesFilterCustom => 'Eigene';

  @override
  String get manageCategoriesFilterDefault => 'Standard';

  @override
  String get manageCategoriesFilterWithItems => 'Mit Einträgen';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return '$categoryCount Kategorien, $customCount eigene, $itemCount Einträge';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return 'Keine Kategorien für „$query“ gefunden';
  }

  @override
  String get manageCategoriesNoneInFilter =>
      'Keine Kategorien in diesem Filter';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge, eigene Kategorie',
      one: '1 Eintrag, eigene Kategorie',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'Kategorie bearbeiten';

  @override
  String get manageCategoriesDeleteCategory => 'Kategorie löschen';

  @override
  String categoryDetailMovedItem(String category) {
    return 'Eintrag nach „$category“ verschoben.';
  }

  @override
  String get categoryDetailAddItem => 'Eintrag hinzufügen';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge zugeordnet',
      one: '1 Eintrag zugeordnet',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'Keine Einträge in dieser Kategorie';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'Fügen Sie Einträge zu „$category“ hinzu, um Ihren Tresor zu ordnen.';
  }

  @override
  String get categoryDetailAddFirstItem => 'Ersten Eintrag hinzufügen';

  @override
  String get categoryDetailUntitled => 'Ohne Titel';

  @override
  String get categoryDetailOpenDetails => 'Details öffnen';

  @override
  String get categoryDetailMoveToCategory => 'In Kategorie verschieben';

  @override
  String get categoryDetailRemoveFromCategory => 'Aus Kategorie entfernen';

  @override
  String get recentlyDeletedTitle => 'Zuletzt gelöscht';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'Papierkorb leeren?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'Papierkorb leeren';

  @override
  String get recentlyDeletedTrashEmptied => 'Papierkorb endgültig geleert.';

  @override
  String get recentlyDeletedEmptyButton => 'Leeren';

  @override
  String get recentlyDeletedPlaceholderTitle => 'Papierkorb ist leer';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'Gelöschte Einträge bleiben hier, bis Sie sie endgültig entfernen.';

  @override
  String get recentlyDeletedRestored => 'Eintrag wiederhergestellt!';

  @override
  String get recentlyDeletedDeleteTitle => 'Endgültig löschen?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return '„$title“ endgültig löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get recentlyDeletedItemDeleted => 'Eintrag endgültig gelöscht.';

  @override
  String get archivedTitle => 'Archiviert';

  @override
  String get archivedEmptyTitle => 'Keine archivierten Einträge';

  @override
  String get archivedEmptyMessage =>
      'Archivieren Sie Einträge, die Sie nicht mehr verwenden, um Ihren Tresor übersichtlich zu halten.';

  @override
  String get archivedUnarchived => 'Eintrag aus dem Archiv geholt!';

  @override
  String get archivedUnarchiveAction => 'Aus Archiv holen';

  @override
  String get receiveItemTitle => 'Eintrag empfangen';

  @override
  String get receiveItemDescription =>
      'Scannen Sie einen QR-Code von einem anderen KeyNest-Gerät oder fügen Sie geteilte Zugangsdaten ein.';

  @override
  String get receiveItemPasteLabel => 'Oder Freigabecode einfügen';

  @override
  String get receiveItemImportButton => 'Code importieren';

  @override
  String get receiveItemErrorEmpty =>
      'Bitte scannen Sie zuerst einen QR-Code oder fügen Sie einen Freigabecode ein.';

  @override
  String get receiveItemErrorNoVault =>
      'Es ist kein entsperrter Tresor geöffnet. Bitte entsperren Sie zuerst einen Tresor.';

  @override
  String get receiveItemErrorInvalidOtp =>
      'Ungültige oder nicht unterstützte otpauth://-URI (nur zeitbasiertes TOTP wird unterstützt).';

  @override
  String get receiveItemErrorMalformedLink =>
      'Fehlerhafter keynest://share-Link.';

  @override
  String get receiveItemErrorNoData =>
      'Der keynest://share-Link enthält keine Zugangsdaten.';

  @override
  String get receiveItemErrorUnrecognized =>
      'Geteilte Daten nicht erkannt. Unterstützte Formate: keynest://share/..., otpauth://totp/... oder JSON.';

  @override
  String get receiveItemErrorCredentialImport =>
      'Geteilte Zugangsdaten konnten nicht importiert werden.';

  @override
  String receiveItemErrorImport(String error) {
    return 'Geteilter Eintrag konnte nicht importiert werden: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return '2FA-Eintrag „$title“ importiert.';
  }

  @override
  String get receiveItemImported => 'Geteilte Zugangsdaten importiert.';

  @override
  String get homeTabSecrets => 'Passwörter';

  @override
  String get homeTabRecords => 'Datensätze';

  @override
  String get homeTabCards => 'Karten';

  @override
  String get homeTabNotes => 'Notizen';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'Eintrag hinzufügen';

  @override
  String get homeSwitchVault => 'Tresor wechseln';

  @override
  String get homeManageVaults => 'Tresore verwalten';

  @override
  String get homeLockVault => 'Tresor sperren';

  @override
  String get mainAllVaults => 'Alle Tresore';

  @override
  String mainSearchVaultHint(String vault) {
    return '$vault durchsuchen';
  }

  @override
  String get mainSearchAllVaultsHint => 'Alle Tresore durchsuchen';

  @override
  String get mainForward => 'Vorwärts';

  @override
  String get mainNewItem => 'Neuer Eintrag';

  @override
  String get mainNewItemShortcut => 'Neuer Eintrag (Strg+N)';

  @override
  String get mainNewItemButton => 'Neuer Eintrag';

  @override
  String get mainMoreActions => 'Weitere Aktionen';

  @override
  String get mainFilterByCategory => 'Nach Kategorie filtern';

  @override
  String get mainShowAllItems => 'Alle Einträge anzeigen';

  @override
  String get mainShowFavoritesOnly => 'Nur Favoriten anzeigen';

  @override
  String get mainClearFilter => 'Filter zurücksetzen';

  @override
  String get mainSortEntriesBy => 'Einträge sortieren nach';

  @override
  String get mainEmptyAddRecord => 'Datensatz hinzufügen';

  @override
  String get mainEmptyAddCard => 'Karte hinzufügen';

  @override
  String get mainEmptyAddNote => 'Notiz hinzufügen';

  @override
  String get mainEmptyAdd2fa => '2FA-Code hinzufügen';

  @override
  String get mainEmptySelectRecord =>
      'Wählen Sie einen Datensatz aus der Liste aus, um Details anzuzeigen oder zu bearbeiten';

  @override
  String get mainEmptySelectCard =>
      'Wählen Sie eine Karte aus der Liste aus, um Details anzuzeigen oder zu bearbeiten';

  @override
  String get mainEmptySelectNote =>
      'Wählen Sie eine Notiz aus der Liste aus, um Details anzuzeigen oder zu bearbeiten';

  @override
  String get mainEmptySelect2fa =>
      'Wählen Sie ein 2FA-Konto aus der Liste aus, um Details anzuzeigen oder zu bearbeiten';

  @override
  String get mainEmptySelectItem =>
      'Wählen Sie einen Eintrag aus der Liste aus, um Details anzuzeigen oder zu bearbeiten';

  @override
  String get mainClearSearch => 'Suche löschen';

  @override
  String get navRailTooltipSecrets => 'Geheime Daten / Passwörter (Strg+1)';

  @override
  String get navRailTooltipRecords =>
      'Persönliche Datensätze & Ausweise (Strg+2)';

  @override
  String get navRailTooltipCards => 'Zahlungskarten (Strg+3)';

  @override
  String get navRailTooltipNotes => 'Verschlüsselte Notizen (Strg+4)';

  @override
  String get navRailTooltip2fa => 'Authenticator-Codes (Strg+5)';

  @override
  String get navRailFolders => 'Ordner';

  @override
  String get navRailVaults => 'Tresore';

  @override
  String get navRailLock => 'Sperren';

  @override
  String get topChipsSortNameAscending => 'Sortierung: A-Z';

  @override
  String get topChipsSortNameDescending => 'Sortierung: Z-A';

  @override
  String get topChipsSortModified => 'Sortierung: Geändert';

  @override
  String get topChipsSortCreated => 'Sortierung: Erstellt';

  @override
  String get topChipsSelectVault => 'Tresor auswählen';

  @override
  String get topChipsSelectVaultSubtitle =>
      'Aktive Datenbank wechseln oder alle anzeigen';

  @override
  String get topChipsAllVaultItems => 'Alle Tresoreinträge';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'Zeigt Einträge aus allen geöffneten Tresoren ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'Tresoreinträge sortieren';

  @override
  String get topChipsSortByTitleAscending => 'Titel (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle =>
      'Alphabetische Reihenfolge';

  @override
  String get topChipsSortByTitleDescending => 'Titel (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'Umgekehrte alphabetische Reihenfolge';

  @override
  String get topChipsSortByDateModified => 'Änderungsdatum';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'Zuletzt aktualisierte Einträge zuerst';

  @override
  String get topChipsSortByDateCreated => 'Erstellungsdatum';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'Neueste Einträge zuerst';

  @override
  String get topChipsFavorites => 'Favoriten';

  @override
  String get topChipsClearCategory => 'Kategorie zurücksetzen';

  @override
  String get headerFoldersAndGroups => 'Ordner & Gruppen';

  @override
  String get searchBarHint => 'Tresor durchsuchen...';

  @override
  String get searchBarSortItems => 'Einträge sortieren';

  @override
  String get searchBarListView => 'Listenansicht';

  @override
  String get searchBarGridView => 'Rasteransicht';

  @override
  String get categoryPickerFilterTitle => 'Nach Kategorie filtern';

  @override
  String get categoryPickerChooseTitle => 'Kategorie auswählen';

  @override
  String get categoryPickerAll => 'Alle';

  @override
  String get categoryEditorNewTitle => 'Neue eigene Kategorie';

  @override
  String get categoryEditorName => 'Kategoriename';

  @override
  String get categoryEditorEditing => 'Kategorie bearbeiten';

  @override
  String get categoryEditorPreview => 'Live-Vorschau';

  @override
  String get categoryEditorBuiltInHelp =>
      'Integrierte Kategorien behalten ihren Namen';

  @override
  String get categoryEditorNameHint => 'z. B. Gaming, Krypto, Steuern';

  @override
  String get categoryEditorColor => 'Kategoriefarbe';

  @override
  String get categoryEditorIcon => 'Kategoriesymbol';

  @override
  String get categoryEditorNameMissing => 'Geben Sie einen Namen ein';

  @override
  String get categoryEditorNameTaken => 'Diese Kategorie ist bereits vorhanden';

  @override
  String get categoryEditorSaveChanges => 'Änderungen speichern';

  @override
  String get categoryEditorCreate => 'Kategorie erstellen';

  @override
  String get duplicateWarningUntitled => 'Eintrag ohne Titel';

  @override
  String get duplicateWarningTitle => 'Mögliches Duplikat';

  @override
  String get duplicateWarningSubtitle =>
      'Ein Eintrag mit übereinstimmenden Angaben ist bereits vorhanden';

  @override
  String duplicateWarningUsername(String username) {
    return 'Benutzername: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'Vorhandenen Eintrag öffnen';

  @override
  String get duplicateWarningSaveAnyway =>
      'Trotzdem als neuen Eintrag speichern';

  @override
  String get duplicateWarningKeepEditing => 'Weiter bearbeiten';

  @override
  String get emptyStateAddPassword => 'Passwort hinzufügen';

  @override
  String get emptyStateAddRecord => 'Datensatz hinzufügen';

  @override
  String get emptyStateAddCard => 'Karte hinzufügen';

  @override
  String get emptyStateAddNote => 'Notiz hinzufügen';

  @override
  String get emptyStateAdd2fa => '2FA-Konto hinzufügen';

  @override
  String get emptyStateDesktopSubtitle =>
      'Hinzugefügte Einträge werden hier angezeigt';

  @override
  String get emptyStateNoItems => 'Keine Einträge';

  @override
  String get emptyStateItemsTitle => 'Ihr Tresor ist leer';

  @override
  String get emptyStateItemsSubtitle =>
      'Speichern Sie ein Passwort, dann wird es hier angezeigt.';

  @override
  String get emptyStateNoRecords => 'Keine Datensätze';

  @override
  String get emptyStateRecordsTitle => 'Noch keine Datensätze';

  @override
  String get emptyStateRecordsSubtitle =>
      'Reisepässe, Führerscheine, Bankkonten und Mitgliedschaften.';

  @override
  String get emptyStateNoCards => 'Keine Karten';

  @override
  String get emptyStateCardsTitle => 'Ihre Geldbörse, sicher verwahrt';

  @override
  String get emptyStateCardsSubtitle =>
      'Speichern Sie eine Kredit- oder Debitkarte, um damit zu bezahlen.';

  @override
  String get emptyStateNoNotes => 'Keine Notizen';

  @override
  String get emptyStateNotesTitle => 'Ein sicherer Ort für Ihre Notizen';

  @override
  String get emptyStateNotesSubtitle =>
      'Wiederherstellungscodes, Türcodes, alles Private.';

  @override
  String get emptyStateNo2fa => 'Keine 2FA-Konten';

  @override
  String get emptyState2faTitle => 'Noch keine 2FA-Konten';

  @override
  String get emptyState2faSubtitle =>
      'Scannen Sie einen QR-Code oder geben Sie einen Schlüssel ein, um hier Anmeldecodes zu erhalten.';

  @override
  String get popupMenuDismiss => 'Schließen';

  @override
  String get totpTileLabel => 'Einmalpasswort';

  @override
  String get totpTileReveal => 'TOTP anzeigen';

  @override
  String get totpTileHide => 'TOTP verbergen';

  @override
  String get totpTileDeleteField => 'Feld löschen';

  @override
  String duplicatesScanFailed(String error) {
    return 'Suche fehlgeschlagen: $error';
  }

  @override
  String get duplicatesDeleteTitle => 'Duplikat löschen?';

  @override
  String duplicatesDeleteBody(String title) {
    return '„$title“ in den Papierkorb verschieben?';
  }

  @override
  String get duplicatesItemFallback => 'Eintrag';

  @override
  String get duplicatesMoveToTrash => 'In den Papierkorb';

  @override
  String get duplicatesMovedToTrash => 'Duplikat in den Papierkorb verschoben';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'Duplikat konnte nicht gelöscht werden: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duplikate löschen?',
      one: '1 Duplikat löschen?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ausgewählte doppelte Einträge in den Papierkorb verschieben?',
      one: '1 ausgewählten doppelten Eintrag in den Papierkorb verschieben?',
    );
    return '$_temp0\n\nDie Haupteinträge bleiben vollständig sicher und unverändert.';
  }

  @override
  String get duplicatesBatchAction => 'Duplikate löschen';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duplikate in den Papierkorb verschoben',
      one: '1 Duplikat in den Papierkorb verschoben',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'Duplikate konnten nicht gelöscht werden: $error';
  }

  @override
  String get duplicatesMergeTitle => 'Einträge zusammenführen?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return '„$duplicate“ mit „$primary“ zusammenführen. Abweichende Notizen und eigene Felder werden in den Haupteintrag kopiert, und das Duplikat wird in den Papierkorb verschoben.';
  }

  @override
  String get duplicatesDuplicateFallback => 'Duplikat';

  @override
  String get duplicatesPrimaryFallback => 'Haupteintrag';

  @override
  String get duplicatesMergeAction => 'Einträge zusammenführen';

  @override
  String get duplicatesMerged => 'Erfolgreich zusammengeführt!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'Zusammenführen fehlgeschlagen: $error';
  }

  @override
  String get duplicatesTitle => 'Duplikate suchen';

  @override
  String get duplicatesNoVault => 'Kein aktiver Tresor geöffnet.';

  @override
  String duplicatesVaultFallback(int number) {
    return 'Tresor $number';
  }

  @override
  String get duplicatesDeleteAll => 'Alle Duplikate löschen';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Duplikate löschen?',
      one: '1 Duplikat löschen?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'Auswahl löschen ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählte Duplikate löschen?',
      one: '1 ausgewähltes Duplikat löschen?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'Tresor wird nach Duplikaten durchsucht ($percent %)...';
  }

  @override
  String get duplicatesScanning => 'Tresor wird nach Duplikaten durchsucht...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other:
          '$groupCount Duplikatgruppen ($duplicateCount Duplikate insgesamt)',
      one: '1 Duplikatgruppe ($duplicateCount Duplikate insgesamt)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'Wählen Sie Duplikate aus, um sie gesammelt zu entfernen, oder löschen Sie alle Duplikate auf einmal. Die Haupteinträge bleiben erhalten.';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'Alle Duplikate löschen ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'Keine Duplikate gefunden';

  @override
  String get duplicatesEmptyMessage =>
      'Jeder Eintrag in diesem Tresor hat einen eigenen Login und eine eigene Website.';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'Duplikate löschen';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duplikate',
      one: '1 Duplikat',
    );
    return '$_temp0 in der Gruppe löschen?';
  }

  @override
  String get duplicatesPrimaryKept => 'Haupteintrag (bleibt)';

  @override
  String get duplicatesViewPrimary => 'Haupteintrag anzeigen';

  @override
  String get duplicatesMergeIntoPrimary => 'Mit Haupteintrag zusammenführen';

  @override
  String get duplicatesDeleteTooltip => 'Duplikat löschen';

  @override
  String get vaultHealthNoPassword => 'Kein Passwort';

  @override
  String get vaultHealthVeryWeak => 'Sehr schwach';

  @override
  String get vaultHealthWeak => 'Schwach';

  @override
  String get vaultHealthFair => 'Mittel';

  @override
  String get vaultHealthRatingStrong => 'Guter Zustand';

  @override
  String get vaultHealthRatingModerate => 'Mittlerer Zustand';

  @override
  String get vaultHealthRatingAttention => 'Prüfung nötig';

  @override
  String get vaultHealthRatingAction => 'Handeln empfohlen';

  @override
  String get vaultHealthTitle => 'Tresor-Check';

  @override
  String get vaultHealthRescan => 'Tresor erneut prüfen';

  @override
  String get vaultHealthNoVaultTitle => 'Kein Tresor geöffnet.';

  @override
  String get vaultHealthNoVaultMessage =>
      'Öffnen Sie einen Tresor, um seine Passwörter, Codes und Karten zu prüfen.';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'Tresorsicherheit wird analysiert ($percent %)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'Keine Daten verfügbar';

  @override
  String get vaultHealthNoDataMessage =>
      'Verwenden Sie die Schaltfläche oben, um den Tresor erneut zu prüfen.';

  @override
  String get vaultHealthWeakTitle => 'Schwache Passwörter';

  @override
  String get vaultHealthWeakNone =>
      'Alle Passwörter erfüllen die Anforderungen an die Stärke';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Passwörter sind leicht zu erraten',
      one: '1 Passwort ist leicht zu erraten',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'Kein Benutzername';

  @override
  String get vaultHealthReusedTitle => 'Mehrfach verwendete Passwörter';

  @override
  String get vaultHealthReusedNone =>
      'Keine mehrfach verwendeten Passwörter gefunden';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Passwörter',
      one: '1 Passwort',
    );
    return '$_temp0 bei mehreren Konten verwendet';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'Duplikatbereinigung öffnen';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'Mehrfach verwendet ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle =>
      'Fehlende Zwei-Faktor-Authentifizierung (2FA)';

  @override
  String get vaultHealthMissing2faNone =>
      'Alle Logins sind aktiv durch TOTP / 2FA geschützt';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Konten',
      one: '1 Konto',
    );
    return '$_temp0 ohne Einmalcodes';
  }

  @override
  String get vaultHealthNo2faBadge => 'Keine 2FA';

  @override
  String get vaultHealthExpiredTitle => 'Abgelaufene Zahlungskarten';

  @override
  String get vaultHealthExpiredNone =>
      'Keine abgelaufenen Kredit- oder Debitkarten';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten sind abgelaufen',
      one: '1 Karte ist abgelaufen',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'Zahlungskarte';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • Gültig bis: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'Gültig bis: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'Abgelaufen';

  @override
  String vaultHealthNoIssues(int total) {
    return 'Keine Sicherheitsprobleme in $total Einträgen gefunden.';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count von $total Einträgen sollten geprüft werden.',
      one: '1 von $total Einträgen sollte geprüft werden.',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'Einklappen';

  @override
  String get vaultHealthExpand => 'Ausklappen';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'Karten suchen...';

  @override
  String get cardsTabCredit => 'Kredit';

  @override
  String get cardsTabDebit => 'Debit';

  @override
  String cardsTabNoMatch(String query) {
    return 'Keine Karten für „$query“ gefunden';
  }

  @override
  String get cardsTabNoFavorites => 'Keine Karten in den Favoriten gefunden';

  @override
  String get cardsTabNoCards => 'Keine Karten gefunden';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten',
      one: '1 Karte',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'Notizen suchen...';

  @override
  String notesTabNoMatch(String query) {
    return 'Keine Notizen für „$query“ gefunden';
  }

  @override
  String get notesTabNoFavorites => 'Keine Notizen in den Favoriten gefunden';

  @override
  String get notesTabNoNotes => 'Keine Notizen gefunden';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '1 Notiz',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'Notiz ohne Titel';

  @override
  String get notesTabNoContent => 'Kein Inhalt';

  @override
  String get recordsTabSearchHint => 'Datensätze suchen...';

  @override
  String recordsTabNoMatch(String query) {
    return 'Keine Datensätze für „$query“ gefunden';
  }

  @override
  String get recordsTabNoFavorites =>
      'Keine Datensätze in den Favoriten gefunden';

  @override
  String get recordsTabNoRecords => 'Keine Datensätze gefunden';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Datensätze',
      one: '1 Datensatz',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'Zwei-Faktor-Konto hinzufügen';

  @override
  String get authenticatorScanSubtitle => 'Standard-TOTP-QR-Code scannen';

  @override
  String get authenticatorEnterManually => 'Schlüssel manuell eingeben';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'Geheimen Schlüssel und Kontodaten eingeben';

  @override
  String get authenticatorScanTitle => 'TOTP-QR-Code scannen';

  @override
  String get authenticatorInvalidQrCode =>
      'Kein gültiger TOTP-QR-Code. Richten Sie einen TOTP-QR-Code im Rahmen aus.';

  @override
  String get authenticatorScanNotParsed =>
      'Der gescannte Code konnte nicht vollständig ausgelesen werden. Sie können die Felder manuell bearbeiten.';

  @override
  String get authenticatorSearchHint => '2FA-Konten suchen...';

  @override
  String get authenticatorAddAccount => 'Konto hinzufügen';

  @override
  String authenticatorNoMatch(String query) {
    return 'Keine 2FA-Konten für „$query“ gefunden';
  }

  @override
  String get authenticatorNoFavorites =>
      'Keine 2FA-Konten in den Favoriten gefunden';

  @override
  String get authenticatorNoAccounts => 'Keine 2FA-Konten gefunden';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Konten',
      one: '1 Konto',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => '2FA-Konto';

  @override
  String get authenticatorOtpCodeLabel => 'OTP-Code';

  @override
  String get authenticatorViewDetails => 'Details anzeigen';

  @override
  String get authenticatorEditEntry => 'Eintrag bearbeiten';

  @override
  String get groupListNewGroup => 'Neue Gruppe';

  @override
  String get groupListMoreOptions => 'Weitere Optionen';

  @override
  String get groupEditFolderIcon => 'Ordnersymbol';

  @override
  String get groupEditNameRequired => 'Ein Ordnername ist erforderlich';

  @override
  String get passwordListCopyTo => 'Kopieren nach';

  @override
  String get passwordListMoveTo => 'Verschieben nach';

  @override
  String get passwordListFolderFallback => 'Ordner';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge nach „$folder“ in $vault kopiert.',
      one: '1 Eintrag nach „$folder“ in $vault kopiert.',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'Einträge konnten nicht kopiert werden: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge nach „$folder“ in $vault verschoben.',
      one: '1 Eintrag nach „$folder“ in $vault verschoben.',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'Einträge konnten nicht verschoben werden: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge endgültig löschen?',
      one: '1 Eintrag endgültig löschen?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge löschen?',
      one: '1 Eintrag löschen?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Möchten Sie $count ausgewählte Einträge wirklich endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.',
      one:
          'Möchten Sie 1 ausgewählten Eintrag wirklich endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Möchten Sie $count ausgewählte Einträge wirklich löschen? Sie werden in den Papierkorb verschoben (oder endgültig gelöscht, wenn der Papierkorb deaktiviert ist).',
      one:
          'Möchten Sie 1 ausgewählten Eintrag wirklich löschen? Er wird in den Papierkorb verschoben (oder endgültig gelöscht, wenn der Papierkorb deaktiviert ist).',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge endgültig gelöscht.',
      one: '1 Eintrag endgültig gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge gelöscht.',
      one: '1 Eintrag gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'Einträge konnten nicht gelöscht werden: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get passwordListUpOneFolder => 'Eine Ordnerebene nach oben';

  @override
  String get passwordListFolderOptions => 'Ordneroptionen';

  @override
  String get passwordListRenameFolder => 'Ordner umbenennen';

  @override
  String get passwordListAddSubfolder => 'Unterordner hinzufügen';

  @override
  String get passwordListDeleteFolder => 'Ordner löschen';

  @override
  String get passwordListFolderName => 'Ordnername';

  @override
  String passwordListFolderRenamed(String name) {
    return 'Ordner in „$name“ umbenannt.';
  }

  @override
  String get passwordListErrorTitle => 'Fehler';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'Ordner konnte nicht umbenannt werden: $error';
  }

  @override
  String get passwordListNewSubfolder => 'Neuer Unterordner';

  @override
  String get passwordListFolderNameHint =>
      'z. B. Arbeit, Banking, Soziale Medien';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'Unterordner „$name“ erstellt.';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'Unterordner konnte nicht erstellt werden: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'Ordner endgültig löschen?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return 'Ordner „$folder“ und alle darin enthaltenen Einträge endgültig löschen?\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'Ordner „$folder“ endgültig gelöscht.';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'Ordner konnte nicht gelöscht werden: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'Ordner löschen?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return 'Ordner „$folder“ löschen und seinen Inhalt in den Papierkorb verschieben?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'Ordner „$folder“ in den Papierkorb verschoben.';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount Unterordner',
      one: '1 Unterordner',
    );
    return 'Möchten Sie wirklich den gesamten Inhalt des Papierkorbs ($_temp0, $_temp1) endgültig löschen?\n\nDiese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get passwordListTrashEmptied => 'Papierkorb erfolgreich geleert.';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'Papierkorb konnte nicht geleert werden: $error';
  }

  @override
  String get passwordListFolderEmpty => 'Leer';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount Unterordner',
      one: '1 Unterordner',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'Der Papierkorb ist leer.';

  @override
  String get passwordListNoMatch => 'Keine passenden Einträge gefunden';

  @override
  String get passwordListFolderIsEmpty => 'Dieser Ordner ist leer';

  @override
  String get passwordListAddEntry => 'Eintrag hinzufügen';

  @override
  String get passwordListSecureNote => 'Sichere Notiz';

  @override
  String get passwordListAuthenticator => '2FA-Authenticator';

  @override
  String get passwordListAuthenticatorCode => 'Authenticator-Code';

  @override
  String get passwordListRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get passwordListAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get passwordListCopyPassword => 'Passwort kopieren';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'Favorit konnte nicht gespeichert werden: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'In Ordner verschieben';

  @override
  String get itemDetailDuplicate => 'Duplizieren';

  @override
  String get itemDetailHistory => 'Verlauf';

  @override
  String itemDetailHistoryCount(int count) {
    return 'Verlauf ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return 'In „$folder“ abgelegt';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return '„$title“ dupliziert nach $vault » $folder';
  }

  @override
  String get itemDetailDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get itemDetailDiscardAction => 'Verwerfen';

  @override
  String get itemDetailKeepEditing => 'Weiter bearbeiten';

  @override
  String get itemDetailAttachments => 'Anhänge';

  @override
  String get itemDetailMoreDetails => 'Weitere Details';

  @override
  String get itemDetailScanTotpTitle => 'TOTP-QR-Code scannen';

  @override
  String get itemDetailTotpSecretMissing =>
      'Bitte geben Sie einen geheimen Schlüssel ein';

  @override
  String get itemDetailTotpDigits => 'Stellen';

  @override
  String get itemDetailTotpAlgorithm => 'Algorithmus';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (Standard)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'In anderen Ordner verschieben';

  @override
  String get itemDetailRemoveFavorite => 'Aus Favoriten entfernen';

  @override
  String get itemDetailAddFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get itemDetailShowValue => 'Wert anzeigen';

  @override
  String get itemDetailHideValue => 'Wert verbergen';

  @override
  String get itemDetailYes => 'Ja';

  @override
  String get itemDetailNo => 'Nein';

  @override
  String get itemDetailTags => 'Tags';

  @override
  String itemDetailLastModified(String date) {
    return 'Zuletzt geändert: $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'Erstellt: $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'Verlauf anzeigen ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'Änderungen gespeichert';

  @override
  String get entryDetailsFallbackName => 'Eintrag';

  @override
  String get entryDetailsDeleteTitle => 'Eintrag löschen';

  @override
  String get entryDetailsDeleteConfirm =>
      'Möchten Sie diesen Eintrag wirklich löschen?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'Möchten Sie diesen Eintrag wirklich endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get entryDetailsDeletedPermanently => 'Eintrag endgültig gelöscht.';

  @override
  String get entryDetailsTitleRequiredMessage => 'Ein Titel ist erforderlich.';

  @override
  String get entryDetailsTitleRequired => 'Ein Titel ist erforderlich';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'Mindestens ein Benutzername oder eine E-Mail-Adresse ist erforderlich.';

  @override
  String get entryDetailsSelection => 'Auswahl';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'Das Feld „$fieldName“ ist bereits vorhanden.';
  }

  @override
  String get entryDetailsProtected => 'Geschützt';

  @override
  String get entryDetailsDeleteFieldTitle => 'Feld löschen';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'Möchten Sie „$fieldName“ wirklich löschen?';
  }

  @override
  String get entryDetailsPasswordHistory => 'Passwortverlauf';

  @override
  String get entryDetailsPickDate =>
      'Tippen, um ein Datum auszuwählen (JJJJ-MM-TT)';

  @override
  String get entryDetailsSwitchEnabled => 'Aktiviert';

  @override
  String get entryDetailsSwitchDisabled => 'Deaktiviert';

  @override
  String get entryDetailsSwitchOn => 'EIN';

  @override
  String get entryDetailsSwitchOff => 'AUS';

  @override
  String get entryDetailsOtpNoData => 'Das OTP-Feld enthält keine Daten.';

  @override
  String get entryDetailsOtpUnknownFormat => 'Unbekanntes OTP-Format';

  @override
  String get entryDetailsOtpCode => 'OTP-Code';

  @override
  String get entryDetailsRawOtpSecret => 'OTP-Schlüssel (Rohdaten)';

  @override
  String get entryDetailsEditTotp => 'TOTP-Einstellungen bearbeiten';

  @override
  String get entryDetailsTotpSecretLabel =>
      'Geheimer Schlüssel oder otpauth://-URI';

  @override
  String get entryDetailsTotpInvalidUri => 'Ungültige otpauth://-URI';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'Nur zeitbasierte TOTP-URIs (otpauth://totp/...) werden unterstützt';

  @override
  String get entryDetailsTotpMissingSecret =>
      'In der otpauth://-URI fehlt der Parameter „secret“';

  @override
  String get entryDetailsTotpPeriodSeconds => 'Intervall (s)';

  @override
  String get entryDetailsTotpInvalidNumber => 'Ungültig';

  @override
  String get entryDetailsTotpProtectHint =>
      'TOTP in der Ansicht mit Punkten verdecken, bis es angezeigt wird';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return '$fieldName hinzufügen';
  }

  @override
  String get entryDetailsHideField => 'Feld verbergen';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'Passwort generieren ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'URL öffnen ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'Eintrag ohne Titel';

  @override
  String get entryDetailsEmail => 'E-Mail';

  @override
  String get entryDetailsOpenWebsite => 'Website öffnen';

  @override
  String get entryDetailsCopyPassword => 'Passwort kopieren';

  @override
  String get entryDetailsCopyUsername => 'Benutzernamen kopieren';

  @override
  String get entryDetailsKindLogin => 'Login';

  @override
  String entryDetailsKindLoginCategory(String category) {
    return 'Login · $category';
  }

  @override
  String passwordHistoryTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Frühere Notizen',
        'card': 'Frühere Kartennummern',
        'other': 'Frühere Passwörter',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Keine früheren Notizen',
        'card': 'Keine früheren Kartennummern',
        'other': 'Keine früheren Passwörter',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'Bei jeder Änderung dieses Eintrags wird die vorherige Version aufbewahrt.';

  @override
  String get passwordHistoryUnknownDate => 'Unbekanntes Datum';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(leer)';

  @override
  String get passwordHistoryHide => 'Verbergen';

  @override
  String get passwordHistoryReveal => 'Anzeigen';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Frühere Notiz',
        'card': 'Frühere Kartennummer',
        'other': 'Früheres Passwort',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Diese Notiz wiederherstellen',
        'card': 'Diese Kartennummer wiederherstellen',
        'other': 'Dieses Passwort wiederherstellen',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Notiz wiederherstellen?',
        'card': 'Kartennummer wiederherstellen?',
        'other': 'Passwort wiederherstellen?',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreConfirm(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note':
            'Ihre aktuelle Notiz wird im Verlauf archiviert, und diese Version wird an ihrer Stelle wiederhergestellt.',
        'card':
            'Ihre aktuelle Kartennummer wird im Verlauf archiviert, und diese Version wird an ihrer Stelle wiederhergestellt.',
        'other':
            'Ihr aktuelles Passwort wird im Verlauf archiviert, und diese Version wird an seiner Stelle wiederhergestellt.',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Notiz erfolgreich wiederhergestellt!',
        'card': 'Kartennummer erfolgreich wiederhergestellt!',
        'other': 'Passwort erfolgreich wiederhergestellt!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Notiz konnte nicht wiederhergestellt werden: $error',
        'card': 'Kartennummer konnte nicht wiederhergestellt werden: $error',
        'other': 'Passwort konnte nicht wiederhergestellt werden: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'Notiz';

  @override
  String get noteDetailsDiscardConfirm =>
      'Sie haben nicht gespeicherte Änderungen, die verloren gehen. Verwerfen?';

  @override
  String get noteDetailsTitleRequired =>
      'Ein Titel für die Notiz ist erforderlich.';

  @override
  String get noteDetailsContentRequired =>
      'Der Inhalt der Notiz ist erforderlich.';

  @override
  String get noteDetailsSaved => 'Notiz im verschlüsselten Tresor gespeichert';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'Fehler beim Speichern der Notiz: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'Bitte speichern Sie die Notiz, bevor Sie Anhänge hinzufügen.';

  @override
  String noteDetailsAttached(String fileName) {
    return '„$fileName“ angehängt';
  }

  @override
  String get noteDetailsNewTitle => 'Neue Notiz';

  @override
  String get noteDetailsEditTitle => 'Notiz bearbeiten';

  @override
  String get noteDetailsDeleteTitle => 'Notiz löschen';

  @override
  String get noteDetailsDeleteConfirm =>
      'Möchten Sie diese Notiz wirklich löschen?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'Möchten Sie diese Notiz wirklich endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get noteDetailsDeletedPermanently => 'Notiz endgültig gelöscht';

  @override
  String get noteDetailsDeleted => 'Notiz erfolgreich gelöscht';

  @override
  String get noteDetailsUntitled => 'Notiz ohne Titel';

  @override
  String get noteDetailsKind => 'Sichere Notiz';

  @override
  String get noteDetailsContentLabel => 'Inhalt der Notiz';

  @override
  String get noteDetailsReveal => 'Notiz anzeigen';

  @override
  String get noteDetailsHide => 'Notiz verbergen';

  @override
  String get noteDetailsEmpty => 'Diese Notiz ist leer.';

  @override
  String get noteDetailsAttachFile => 'Datei anhängen';

  @override
  String get noteDetailsTitleHint => 'Wiederherstellungscodes, Türcode';

  @override
  String get noteDetailsBodyHint => 'Notiz schreiben';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'Anhang entfernen';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'Anhang entfernen';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return '„$fileName“ aus der Notiz entfernen?';
  }

  @override
  String get noteDetailsAddFile => 'Datei hinzufügen';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'Speichern Sie zuerst die Notiz, um Dateien anzuhängen.';

  @override
  String get cardDetailsFallbackName => 'Karte';

  @override
  String get cardDetailsUntitled => 'Kartendetails';

  @override
  String get cardDetailsDeleteTitle => 'Karte löschen';

  @override
  String get cardDetailsDeleteConfirm =>
      'Möchten Sie diese Zahlungskarte wirklich löschen?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'Möchten Sie diese Karte wirklich endgültig löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get cardDetailsDeletedPermanently => 'Karte endgültig gelöscht';

  @override
  String get cardDetailsDeleted => 'Karte erfolgreich gelöscht';

  @override
  String get cardDetailsKind => 'Zahlungskarte';

  @override
  String get cardDetailsCardholder => 'Karteninhaber';

  @override
  String get cardDetailsNotSpecified => 'Nicht angegeben';

  @override
  String get cardDetailsNumber => 'Kartennummer';

  @override
  String get cardDetailsExpires => 'Gültig bis';

  @override
  String get cardDetailsSecurityCode => 'Sicherheitscode';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'Kartennummer';

  @override
  String get paymentCardType => 'Kartentyp';

  @override
  String get paymentCardNetwork => 'Netzwerk';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/JJ';

  @override
  String get paymentCardHolderPlaceholder => 'NAME DES INHABERS';

  @override
  String get addPaymentCardDiscardConfirm =>
      'Sie haben nicht gespeicherte Änderungen an der Karte, die verloren gehen. Verwerfen?';

  @override
  String get addPaymentCardNoVault =>
      'Kein Tresor zum Speichern der Karte ausgewählt.';

  @override
  String get addPaymentCardHolderRequired =>
      'Der Name des Karteninhabers ist erforderlich.';

  @override
  String get addPaymentCardNumberRequired =>
      'Die Kartennummer ist erforderlich.';

  @override
  String get addPaymentCardNumberInvalid =>
      'Die Kartennummer muss 13 bis 19 Ziffern haben.';

  @override
  String get addPaymentCardExpiryRequired =>
      'Das Ablaufdatum ist erforderlich.';

  @override
  String get addPaymentCardExpiryInvalid =>
      'Ungültiges Format des Ablaufdatums (MM/JJ erwartet).';

  @override
  String get addPaymentCardExpired => 'Die Karte ist abgelaufen.';

  @override
  String get addPaymentCardCvcRequired => 'Der CVC ist erforderlich.';

  @override
  String get addPaymentCardCvcInvalid =>
      'Der CVC muss ein gültiger 3- oder 4-stelliger Code sein.';

  @override
  String get addPaymentCardSaved => 'Karte sicher im Tresor gespeichert';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'Karte konnte nicht gespeichert werden: $error';
  }

  @override
  String get addPaymentCardExpiry => 'Ablaufdatum';

  @override
  String get addPaymentCardPreviousYear => 'Vorheriges Jahr';

  @override
  String get addPaymentCardNextYear => 'Nächstes Jahr';

  @override
  String get addPaymentCardTitle => 'Karte hinzufügen';

  @override
  String get addPaymentCardEditTitle => 'Karte bearbeiten';

  @override
  String get addPaymentCardSelectExpiry => 'Ablaufdatum auswählen';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 Ziffern';

  @override
  String get addPaymentCardTitleLabel => 'Kartentitel (optional)';

  @override
  String get addPaymentCardTitleHint => 'z. B. Amex privat, Visa für Reisen';

  @override
  String get addPaymentCardHolder => 'Name des Karteninhabers';

  @override
  String get addPaymentCardHolderHint => 'Name auf der Karte';

  @override
  String get addPaymentCardNumberHint => '13 bis 19 Ziffern';

  @override
  String get addPaymentCardPin => 'Karten-PIN (optional)';

  @override
  String get addPaymentCardGeneratePin => 'Zufällige PIN generieren';

  @override
  String get addPaymentCardPinHint => '4 bis 6 Ziffern';

  @override
  String get addPaymentCardNotes => 'Notizen (optional)';

  @override
  String get addPaymentCardNotesHint =>
      'Rechnungsadresse, Nummer des Kundenservice usw.';

  @override
  String get addPaymentCardAppearance => 'Darstellung';

  @override
  String get addPaymentCardColor => 'Kartenfarbe';

  @override
  String get addPaymentCardSecondaryColor => 'Zweitfarbe';

  @override
  String get addPaymentCardGradient => 'Farbverlauf';

  @override
  String get addPaymentCardGradientDiagonal => 'Diagonal';

  @override
  String get addPaymentCardGradientHorizontal => 'Horizontal';

  @override
  String get addPaymentCardGradientVertical => 'Vertikal';

  @override
  String get addPaymentCardFinish => 'Oberfläche';

  @override
  String get addPaymentCardFinishMatte => 'Matt';

  @override
  String get addPaymentCardFinishMetal => 'Metall';

  @override
  String get addPaymentCardFinishPlastic => 'Kunststoff';

  @override
  String get addPaymentCardOrientation => 'Ausrichtung';

  @override
  String get addPaymentCardLandscape => 'Querformat';

  @override
  String get addPaymentCardPortrait => 'Hochformat';

  @override
  String get addPaymentCardNamePosition => 'Position des Namens';

  @override
  String get addPaymentCardNameLeft => 'Links';

  @override
  String get addPaymentCardNameCenter => 'Mitte';

  @override
  String get addPaymentCardNameRight => 'Rechts';

  @override
  String get addPaymentCardSave => 'Karte speichern';

  @override
  String get addPaymentCardMonthJan => 'Jan';

  @override
  String get addPaymentCardMonthFeb => 'Feb';

  @override
  String get addPaymentCardMonthMar => 'Mär';

  @override
  String get addPaymentCardMonthApr => 'Apr';

  @override
  String get addPaymentCardMonthMay => 'Mai';

  @override
  String get addPaymentCardMonthJun => 'Jun';

  @override
  String get addPaymentCardMonthJul => 'Jul';

  @override
  String get addPaymentCardMonthAug => 'Aug';

  @override
  String get addPaymentCardMonthSep => 'Sep';

  @override
  String get addPaymentCardMonthOct => 'Okt';

  @override
  String get addPaymentCardMonthNov => 'Nov';

  @override
  String get addPaymentCardMonthDec => 'Dez';

  @override
  String get addTwoFactorTitle => '2FA-Konto hinzufügen';

  @override
  String get addTwoFactorPaste => 'Schlüssel / URI einfügen';

  @override
  String get addTwoFactorScanInvalid =>
      'Kein gültiger TOTP-QR-Code. Richten Sie einen TOTP-QR-Code im Rahmen aus.';

  @override
  String get addTwoFactorScanned =>
      'QR-Code erfolgreich gescannt und Daten übernommen';

  @override
  String get addTwoFactorScanUnsupported =>
      'Der gescannte Code hat kein unterstütztes TOTP-Format';

  @override
  String get addTwoFactorClipboardEmpty => 'Die Zwischenablage ist leer';

  @override
  String get addTwoFactorPasted => 'TOTP-Daten erfolgreich eingefügt';

  @override
  String get addTwoFactorClipboardInvalid =>
      'Die Zwischenablage enthält keine gültigen TOTP-Daten';

  @override
  String get addTwoFactorNoVault =>
      'Bitte wählen Sie einen gültigen, geöffneten Zieltresor aus';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'Der geheime Schlüssel muss eine gültige Base32-Zeichenfolge sein (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'Titel des Eintrags *';

  @override
  String get addTwoFactorTitleHint => 'z. B. GitHub (Arbeit), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'Bitte geben Sie einen Titel ein';

  @override
  String get addTwoFactorSecretLabel => 'Geheimer Schlüssel (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'z. B. JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid =>
      'Ungültiger geheimer Base32-Schlüssel';

  @override
  String get addTwoFactorAccountLabel => 'Konto / Benutzername (optional)';

  @override
  String get addTwoFactorAccountHint => 'z. B. alice@example.com oder user123';

  @override
  String get addTwoFactorIssuerLabel => 'Aussteller / Dienst (optional)';

  @override
  String get addTwoFactorIssuerHint => 'z. B. GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'Erweiterte TOTP-Einstellungen';

  @override
  String get addTwoFactorPeriod => 'Intervall';

  @override
  String addTwoFactorCreated(String title) {
    return '2FA-Konto „$title“ erstellt';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return '2FA-Eintrag konnte nicht gespeichert werden: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stellen',
      one: '1 Stelle',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'Datensatz hinzufügen';

  @override
  String get addRecordSearchHint => 'Datensatztypen suchen...';

  @override
  String get addRecordNothingFound => 'Keine Datensatztypen gefunden';

  @override
  String get addRecordCategorySecurity => 'Sicherheit';

  @override
  String get addRecordCategoryPersonal => 'Persönlich';

  @override
  String get addRecordCategoryTechnology => 'Technik';

  @override
  String get addRecordCategoryMemberships => 'Mitgliedschaften und Dienste';

  @override
  String get addRecordCategoryAssets => 'Besitz';

  @override
  String get barcodeScanTitle => 'Barcode scannen';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'Die Einstellungen konnten nicht automatisch geöffnet werden. Bitte aktivieren Sie die Kameraberechtigung in den Einstellungen des Geräts.';

  @override
  String get barcodeScanOpenSettings => 'Einstellungen öffnen';

  @override
  String get barcodeScanPermissionTitle => 'Kameraberechtigung erforderlich';

  @override
  String get barcodeScanUnavailableTitle => 'Kamera nicht verfügbar';

  @override
  String get barcodeScanUnknownError => 'Fehler';

  @override
  String get barcodeScanPermissionBody =>
      'KeyNest benötigt Zugriff auf die Kamera, um QR-Codes zu scannen. Bitte erlauben Sie den Kamerazugriff in den Einstellungen Ihres Geräts oder tippen Sie auf „Erneut versuchen“.';

  @override
  String get barcodeScanUnavailableBody =>
      'Auf die Kamera des Geräts konnte nicht zugegriffen werden. Sie können den geheimen Schlüssel manuell eingeben oder die QR-Code-URI einfügen.';

  @override
  String get barcodeScanEnterManually => 'Manuell eingeben';

  @override
  String get barcodeScanToggleFlashlight => 'Taschenlampe ein-/ausschalten';

  @override
  String get barcodeScanSwitchCamera => 'Kamera wechseln';

  @override
  String get barcodeScanAlign => 'Richten Sie den QR-Code im Rahmen aus';

  @override
  String get paymentCardShowNumber => 'Kartennummer anzeigen';

  @override
  String get paymentCardHideNumber => 'Kartennummer verbergen';

  @override
  String get addFieldSwitchLabelPrompt => 'Bezeichnung des Schalters';

  @override
  String get addFieldDateLabelPrompt => 'Bezeichnung des Datumsfelds';

  @override
  String get addFieldNamePrompt => 'Feldname';

  @override
  String get addFieldAuthenticatorTitle => 'Authenticator (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'Laufend aktualisierter 6-stelliger Bestätigungscode';

  @override
  String get addFieldSecretTitle => 'Geheimes / verdecktes Feld';

  @override
  String get addFieldSecretSubtitle =>
      'Verdeckter Wert für API-Schlüssel, Wiederherstellungsphrasen';

  @override
  String get addFieldSecretLabelPrompt =>
      'Feldbezeichnung (z. B. API-Schlüssel, Sicherheitsschlüssel)';

  @override
  String get addFieldPinTitle => 'PIN-Code';

  @override
  String get addFieldPinSubtitle =>
      'Numerische Sicherheits-PIN oder Zugangscode';

  @override
  String get addFieldTextTitle => 'Textfeld';

  @override
  String get addFieldTextSubtitle =>
      'Eigener einzeiliger Text (z. B. Kontonummer)';

  @override
  String get addFieldTextLabelPrompt =>
      'Feldbezeichnung (z. B. Kontonummer, Mitgliedsnummer)';

  @override
  String get addFieldNotesSubtitle => 'Zusätzliche Notizen oder Anmerkungen';

  @override
  String get addFieldUrlTitle => 'Weitere URL / Website';

  @override
  String get addFieldUrlSubtitle => 'Alternative Anmelde- oder Portaladresse';

  @override
  String get addFieldDateTitle => 'Datum / Ablauf';

  @override
  String get addFieldDateSubtitle =>
      'Verlängerungsdatum oder anderer wichtiger Termin';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'Bezeichnung des Datumsfelds (z. B. Läuft ab, Verlängerung)';

  @override
  String get addFieldSwitchTitle => 'Schalter / Ja-Nein';

  @override
  String get addFieldSwitchSubtitle =>
      'Ein-/Aus-Schalter für Ja-Nein-Einstellungen';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'Feldbezeichnung (z. B. 2FA aktiviert, Automatische Zahlung)';

  @override
  String get addFieldTagsTitle => 'Tags / Labels';

  @override
  String get addFieldTagsSubtitle =>
      'Durch Semikolon getrennte Tags (z. B. Persönlich; Finanzen)';

  @override
  String get addFieldSheetTitle => 'Eigenes Feld hinzufügen';

  @override
  String get addFieldSheetSubtitle =>
      'Wählen Sie einen speziellen Feldtyp oder ein eigenes Attribut';

  @override
  String get addFieldNameHint => 'Namen eingeben';

  @override
  String get addFieldSwitchDialogTitle => 'Schalter hinzufügen';

  @override
  String get addFieldSwitchHint => 'z. B. 2FA aktiviert, Automatische Zahlung';

  @override
  String get addFieldDateDialogTitle => 'Datum / Ablauf hinzufügen';

  @override
  String get addFieldDateHint => 'z. B. Läuft ab, Verlängerung';

  @override
  String get addFieldDateValueLabel => 'Datum auswählen';

  @override
  String get addFieldDateValueHint => 'Tippen, um ein Datum auszuwählen';

  @override
  String get customFieldSwitchStateOn => 'Status: Ein';

  @override
  String get customFieldSwitchStateOff => 'Status: Aus';

  @override
  String get customFieldSwitchEnabled => 'Aktiviert';

  @override
  String get customFieldSwitchDisabled => 'Deaktiviert';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'Text';

  @override
  String get customFieldTextSubtitle => 'z. B. Kontonummer, IFSC, Notizen';

  @override
  String get customFieldHiddenTitle => 'Verdeckt';

  @override
  String get customFieldHiddenSubtitle => 'verdeckt wie ein Passwort';

  @override
  String get customFieldPinSubtitle => 'nur Ziffern, verdeckt';

  @override
  String get customFieldDateTitle => 'Datum';

  @override
  String get customFieldDateSubtitle => 'ein Kalenderdatum auswählen';

  @override
  String get customFieldSwitchSubtitle => 'ein Ein-/Aus-Schalter';

  @override
  String get customFieldAuthenticatorTitle => 'Authenticator (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle =>
      'Geheimer TOTP-Schlüssel oder Token';

  @override
  String get customFieldNameEmpty => 'Der Feldname darf nicht leer sein';

  @override
  String customFieldNameReserved(String name) {
    return '„$name“ wird vom Eintrag selbst verwendet. Wählen Sie einen anderen Namen.';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'Das Feld „$name“ ist bereits vorhanden';
  }

  @override
  String get customFieldTextNameHint =>
      'z. B. Kontonummer, Abrechnungszeitraum, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'z. B. Sicherheitsantwort, Client Secret';

  @override
  String get customFieldPinNameHint => 'z. B. Geldautomaten-PIN, Türcode';

  @override
  String get customFieldDateNameHint =>
      'z. B. Ausstellungsdatum, Verlängerungsdatum';

  @override
  String get customFieldSwitchNameHint =>
      'z. B. Kontaktlos aktiviert, Automatische Zahlung';

  @override
  String get customFieldDateValueLabel => 'Datumswert';

  @override
  String get customFieldDateValueHint =>
      'Tippen, um ein Datum auszuwählen (JJJJ-MM-TT)';

  @override
  String get customFieldTotpValueLabel => 'Geheimer Schlüssel (TOTP)';

  @override
  String get customFieldValueLabel => 'Feldwert';

  @override
  String get customFieldPinValueHint => 'Nur Ziffern';

  @override
  String get customFieldTotpValueHint =>
      'Geheimer Base32-Schlüssel (z. B. JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'Wert';

  @override
  String get customFieldShowValue => 'Wert anzeigen';

  @override
  String get customFieldHideValue => 'Wert verbergen';

  @override
  String get customFieldScanTotpTitle => 'TOTP-QR-Code scannen';

  @override
  String get customFieldScanTotpInvalid =>
      'Kein gültiger TOTP-QR-Code. Richten Sie einen TOTP-QR-Code im Rahmen aus.';

  @override
  String get customFieldTypeSheetTitle => 'Feldtyp auswählen';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Authenticator (2FA) hinzufügen',
        'hidden': 'Verdecktes Feld hinzufügen',
        'pin': 'PIN-Feld hinzufügen',
        'day': 'Datumsfeld hinzufügen',
        'yesNo': 'Schalter / Ja-Nein-Feld hinzufügen',
        'other': 'Textfeld hinzufügen',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Authenticator (2FA) bearbeiten',
        'hidden': 'Verdecktes Feld bearbeiten',
        'pin': 'PIN-Feld bearbeiten',
        'day': 'Datumsfeld bearbeiten',
        'yesNo': 'Schalter / Ja-Nein-Feld bearbeiten',
        'other': 'Textfeld bearbeiten',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'Aktualisieren';

  @override
  String get customFieldsDeleteTitle => 'Feld löschen';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'Möchten Sie „$name“ wirklich löschen?';
  }

  @override
  String get customFieldsValueYes => 'Ja';

  @override
  String get customFieldsValueNo => 'Nein';

  @override
  String get customFieldsRemoveTooltip => 'Feld entfernen';

  @override
  String get customFieldsTitle => 'Eigene Felder';

  @override
  String get keyFileTypeGroup => 'Schlüsseldateien (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'Schlüsseldatei konnte nicht gelesen werden: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'Schlüsseldatei entfernen';

  @override
  String get keyFileAttached => 'Schlüsseldatei angehängt';

  @override
  String get keyFileDialogChange => 'Schlüsseldatei ändern...';

  @override
  String get keyFileDialogBrowse => 'Schlüsseldatei suchen...';

  @override
  String get keyFileDialogApply => 'Übernehmen';

  @override
  String get keyFileSaveAndGenerate =>
      'Schlüsseldatei speichern & generieren (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting =>
      'Vorhandene Schlüsseldatei suchen...';

  @override
  String get keyFileDialogTitle => 'Schlüsseldatei des Tresors';

  @override
  String get keyFileDialogSubtitle =>
      'Wählen Sie die Schlüsseldatei aus, die zum Entschlüsseln dieses Tresors erforderlich ist.';

  @override
  String get keyFileDialogNoneSelected => 'Keine Schlüsseldatei ausgewählt';

  @override
  String get keyFileDialogProtectionTitle => 'Schutz durch Schlüsseldatei';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'Schützen Sie Ihren neuen Tresor zusätzlich zum Master-Passwort mit einer Schlüsseldatei.';

  @override
  String get keyFileDialogGenerateNew => 'Neu generieren (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'Vorhandene Schlüsseldatei verwenden';

  @override
  String get keyFileDialogXmlFormat => 'XML v2.0-Schlüsseldatei';

  @override
  String get keyFileDialogRegenerate => 'Neu generieren';

  @override
  String get keyFileDialogWarningTitle => 'Wichtige Sicherheitsanforderung';

  @override
  String get keyFileDialogWarningMessage =>
      'Zum Entsperren Ihres Tresors sind sowohl Ihr Master-Passwort als auch diese Schlüsseldatei erforderlich. Geht eines davon verloren, kann Ihr Tresor nicht wiederhergestellt werden.';

  @override
  String get keyFileKeePassTypeGroup => 'KeePass-Schlüsseldatei (*.keyx)';

  @override
  String get keyFileErrorTitle => 'Fehler bei der Schlüsseldatei';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'Schlüsseldatei konnte nicht generiert oder gespeichert werden: $error';
  }

  @override
  String get keyFileInvalidTitle => 'Ungültige Schlüsseldatei';

  @override
  String get keyFileSaveFirst =>
      'Bitte speichern Sie Ihre generierte Schlüsseldatei, um den geschützten Tresor zu erstellen.';

  @override
  String get keyFileSelectFirst =>
      'Bitte wählen Sie eine vorhandene Schlüsseldatei aus oder wechseln Sie zum Generieren einer neuen Schlüsseldatei.';

  @override
  String get keyFileUnnamed => 'Schlüsseldatei';

  @override
  String get keyFileChange => 'Ändern';

  @override
  String get keyFileConfigure => 'Konfigurieren...';

  @override
  String get keyFileSaveAgain => 'Erneut speichern';

  @override
  String get keyFileSelectExisting => 'Vorhandene Schlüsseldatei auswählen';

  @override
  String get keyFileUse => 'Schlüsseldatei verwenden';

  @override
  String get keyFileUseSubtitle =>
      'Diesen Tresor zusätzlich zum Master-Passwort mit einer Schlüsseldatei schützen.';

  @override
  String get keyFileNoticeTitle => 'Wichtiger Sicherheitshinweis';

  @override
  String get keyFileNoticeMessage =>
      'Zum Entsperren Ihres Tresors sind sowohl Ihr Master-Passwort als auch diese Schlüsseldatei erforderlich. Bewahren Sie die Schlüsseldatei getrennt von Ihrem Tresor auf. Wenn Sie diese Schlüsseldatei verlieren, kann Ihr Tresor nicht wiederhergestellt werden.';

  @override
  String get keyFileNotConfiguredTitle =>
      'Schlüsseldatei noch nicht konfiguriert';

  @override
  String get keyFileNotConfiguredMessage =>
      'Generieren Sie eine neue .keyx-Datei oder wählen Sie eine vorhandene aus.';

  @override
  String get keyFileGenerateNew => 'Neue Schlüsseldatei generieren';

  @override
  String get keyFileUseExisting => 'Vorhandene Schlüsseldatei verwenden';

  @override
  String get iconSelectorChangeIcon => 'Symbol ändern';

  @override
  String get saveFileMoreOptions => 'Weitere Optionen';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch $count Sekunden',
      one: 'noch 1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'Passwort anzeigen';

  @override
  String get textFieldHidePassword => 'Passwort verbergen';

  @override
  String get textFieldClear => 'Text löschen';

  @override
  String get textFieldSearchHint => 'Suchen...';

  @override
  String get moveOrCopyTitle => 'In Tresor verschieben oder kopieren?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'Der ausgewählte Ordner befindet sich in „$vaultName“.\n\nMöchten Sie diesen Eintrag in den anderen Tresor verschieben oder kopieren?';
  }

  @override
  String get moveOrCopyCopyItem => 'Eintrag kopieren';

  @override
  String get moveOrCopyMoveItem => 'Eintrag verschieben';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'Eintrag nach „$vaultName“ in den Ordner „$folderName“ kopiert.';
  }

  @override
  String get masterPasswordChangeFailedTitle =>
      'Passwortänderung fehlgeschlagen';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'Das Master-Passwort konnte nicht geändert werden. Der Tresor bleibt mit Ihren bisherigen Zugangsdaten unverändert.\n\nFehler: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'Zieltresor';

  @override
  String get masterPasswordChangeCurrentGroup => 'Aktuelles Passwort';

  @override
  String get masterPasswordChangeNewGroup => 'Neues Passwort';

  @override
  String get masterPasswordChangeConfirmGroup => 'Neues Passwort bestätigen';

  @override
  String get masterPasswordChangeKeyFileGroup => 'Schlüsseldatei';

  @override
  String get masterPasswordChangeSubmit => 'Master-Passwort ändern';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'Neue Schlüsseldatei: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed =>
      'Neue Schlüsseldatei: ausgewählt';

  @override
  String get masterPasswordChangeKeyFileAdd => 'Schlüsseldatei hinzufügen';

  @override
  String get masterPasswordChangeVaultActive => 'Aktiv';

  @override
  String get masterPasswordChangeOpenVault => 'Tresor öffnen';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'Bitte geben Sie Ihr aktuelles Master-Passwort ein';

  @override
  String get masterPasswordChangeNewMissing =>
      'Bitte geben Sie ein neues Master-Passwort ein';

  @override
  String get masterPasswordChangeNewTooShort =>
      'Das Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'Bitte bestätigen Sie das neue Master-Passwort';

  @override
  String get masterPasswordChangeMismatch =>
      'Die neuen Passwörter stimmen nicht überein';

  @override
  String get masterPasswordChangeUnchanged =>
      'Das neue Passwort muss sich vom aktuellen Passwort unterscheiden';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'Das aktuelle Master-Passwort ist falsch';

  @override
  String get masterPasswordChangeSuccess =>
      'Master-Passwort erfolgreich geändert';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'Master-Passwort geändert. Wählen Sie die Schlüsseldatei beim nächsten Entsperren erneut aus.';

  @override
  String get masterPasswordChangeHeadline =>
      'Master-Passwort des Tresors ändern';

  @override
  String get masterPasswordChangeSubtitle =>
      'Bestätigen Sie Ihr aktuelles Passwort und wählen Sie dann ein neues.';

  @override
  String get masterPasswordChangeCurrentHint =>
      'Aktuelles Master-Passwort eingeben';

  @override
  String get masterPasswordChangeNewHint => 'Neues Master-Passwort eingeben';

  @override
  String get masterPasswordChangeConfirmHint =>
      'Neues Master-Passwort bestätigen';

  @override
  String get masterPasswordChangeWarning =>
      'Schreiben Sie Ihr neues Passwort auf oder prägen Sie es sich ein. Wenn Sie Ihr Master-Passwort verlieren, kann Ihr Tresor nicht wiederhergestellt werden.';

  @override
  String get masterPasswordChangeKeyFileKept =>
      'Aktuelle Schlüsseldatei bleibt erhalten';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'Die Schlüsseldatei wird entfernt (der Tresor ist dann nur noch durch das Passwort geschützt).';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'Keine Schlüsseldatei (nur Passwort)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'Keine geöffneten Tresore';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'Bitte öffnen oder entsperren Sie zuerst einen Tresor, um sein Master-Passwort zu ändern.';

  @override
  String get passwordInputHidePassword => 'Passwort verbergen';

  @override
  String get iconSelectorAddImage => 'Eigenes Bild verwenden';

  @override
  String get importExportNoCredential =>
      'Für die exportierte KDBX-Datenbank ist ein Master-Passwort oder eine Schlüsseldatei erforderlich.';

  @override
  String get importExportNothingSelected =>
      'Keine exportierbaren Einträge ausgewählt.';

  @override
  String get importExportCancelled => 'Export abgebrochen.';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge erfolgreich als verschlüsselte KDBX-Datei exportiert.',
      one: '1 Eintrag erfolgreich als verschlüsselte KDBX-Datei exportiert.',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge als $format exportiert.',
      one: '1 Eintrag als $format exportiert.',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return '$format-Export fehlgeschlagen: $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return '$format-Import fehlgeschlagen: $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'Import fehlgeschlagen: Falsches Passwort oder ungültige KDBX-Datei ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'Import fehlgeschlagen. Ihr Tresor wurde nicht verändert: $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'Tresorkopie zusammengeführt: $added hinzugefügt, $updated aktualisiert, $deleted gelöscht.';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'KDBX erfolgreich zusammengeführt: $added neue Einträge hinzugefügt, $updated Einträge aktualisiert.';
  }

  @override
  String get importExportJsonEncrypted =>
      'Verschlüsselte JSON-Exporte können ohne ihren Verschlüsselungsschlüssel nicht direkt importiert werden.';

  @override
  String get importExportJsonEmpty =>
      'Keine gültigen Zugangsdaten in der JSON-Datei gefunden.';

  @override
  String importExportComplete(String format, String details) {
    return '$format-Import abgeschlossen: $details.';
  }

  @override
  String importExportCountAdded(int count) {
    return '$count hinzugefügt';
  }

  @override
  String importExportCountUpdated(int count) {
    return '$count aktualisiert';
  }

  @override
  String importExportCountSkipped(int count) {
    return '$count Duplikate übersprungen';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return 'Mit $provider synchronisiert.';
  }

  @override
  String get syncNothingToUpload =>
      'Nichts zum Hochladen: Es wurde keine lokale Arbeitskopie dieses Tresors gefunden. Speichern Sie den Tresor und synchronisieren Sie erneut.';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return 'Tresor mit $provider synchronisiert.';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'Nicht unterstützter Anbieter: $provider';
  }

  @override
  String syncError(Object error) {
    return 'Fehler bei der Synchronisierung: $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return 'Tresor zu $provider hochgeladen.';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return 'Neueste Tresorversion von $provider heruntergeladen.';
  }

  @override
  String syncUpToDateOn(String provider) {
    return 'Der Tresor in $provider ist aktuell.';
  }

  @override
  String syncOtherCredentials(String provider) {
    return 'Der entfernte Tresor in $provider verwendet andere Master-Zugangsdaten.';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return 'Auch nach $count Versuchen gab es in $provider noch gleichzeitige Änderungen.';
  }

  @override
  String syncFailedWith(String provider) {
    return 'Synchronisierung mit $provider fehlgeschlagen.';
  }

  @override
  String get syncUpToDate => 'Der Tresor ist aktuell.';

  @override
  String get syncUploaded => 'Tresor erfolgreich hochgeladen.';

  @override
  String get syncDownloaded => 'Tresor heruntergeladen und lokal aktualisiert.';

  @override
  String get syncDriveUpToDate => 'Der Google Drive-Tresor ist aktuell.';

  @override
  String get syncDriveMigrated =>
      'Tresor in den sichtbaren KeyNest-Ordner in Google Drive verschoben.';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'Zusammengeführt: $added hinzugefügt, $updated aktualisiert, $deleted gelöscht.';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return '$label in die Zwischenablage kopiert.';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return '$label kopiert. Zwischenablage wird in $seconds s automatisch geleert.';
  }

  @override
  String get biometricEnableTitle => 'Biometrie aktivieren';

  @override
  String get biometricEnableSubtitle =>
      'Authentifizieren Sie sich, um das biometrische Entsperren für Ihren Tresor zu aktivieren';

  @override
  String get biometricEnableReason =>
      'Biometrisches Entsperren für Ihren Tresor aktivieren';

  @override
  String get biometricUpdateTitle => 'Biometrische Zugangsdaten aktualisieren';

  @override
  String get biometricUpdateSubtitle =>
      'Authentifizieren Sie sich, um die biometrischen Zugangsdaten zu aktualisieren';

  @override
  String get biometricUpdateReason =>
      'Biometrische Zugangsdaten für Ihren Tresor aktualisieren';

  @override
  String get biometricUnlockTitle => 'KeyNest entsperren';

  @override
  String get biometricUnlockSubtitle =>
      'Bestätigen Sie Ihre Biometrie, um Ihren Tresor zu entsperren';

  @override
  String get biometricUnlockReason => 'KeyNest mit Biometrie entsperren';

  @override
  String get vaultChangedOutside =>
      'Die Tresordatei wurde seit dem letzten Lesen außerhalb von KeyNest geändert.';

  @override
  String get backupWrongPassword =>
      'Das Backup konnte mit dem aktuellen Master-Passwort nicht geöffnet werden.';

  @override
  String get backupOtherVault => 'Das Backup gehört zu einem anderen Tresor.';

  @override
  String get vaultWriteNotVerified =>
      'Der Tresor wurde geschrieben, konnte aber zur Überprüfung nicht wieder gelesen werden. Bitte speichern Sie erneut.';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'Der Tresor wurde nicht vollständig gespeichert ($actual von $expected Bytes überprüft). Ihre Änderungen sind noch in der App geöffnet - bitte speichern Sie erneut. Die vorherige Version wurde als internes Backup aufbewahrt.';
  }

  @override
  String get duplicateReasonIdentical =>
      'Identischer Eintrag (alle Felder stimmen überein)';

  @override
  String get locationInternalStorage => 'Interner Speicher';

  @override
  String get locationSdCard => 'SD-Karte';

  @override
  String get locationSelected => 'Ausgewählter Speicherort';

  @override
  String get locationCustom => 'Eigener Speicherort';

  @override
  String get locationLocal => 'Lokaler Speicher';

  @override
  String get cloudConfigEmailNotClientId =>
      'Dies ist eine E-Mail-Adresse, keine OAuth Client ID. Geben Sie die Client ID ein, die auf .apps.googleusercontent.com endet';

  @override
  String get cloudConfigSecretNotClientId =>
      'Dies ist ein Client Secret, keine Client ID. Geben Sie die Client ID ein, die auf .apps.googleusercontent.com endet';

  @override
  String get cloudConfigClientIdEnding =>
      'Die Client ID muss auf „.apps.googleusercontent.com“ enden.';

  @override
  String get cloudConfigClientIdFormat =>
      'Ungültiges Format der Client ID (muss mit der Projektnummer beginnen, z. B. 123456789-abcdef.apps.googleusercontent.com).';

  @override
  String get categoryGeneral => 'Allgemein';

  @override
  String get categorySocialMedia => 'Soziale Medien';

  @override
  String get categoryEmail => 'E-Mail';

  @override
  String get categoryBanking => 'Banking';

  @override
  String get categoryMobileBanking => 'Mobile Banking';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categoryEntertainment => 'Unterhaltung';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryGaming => 'Gaming';

  @override
  String get categoryCrypto => 'Krypto';

  @override
  String get categoryPersonal => 'Persönlich';

  @override
  String get categoryOther => 'Sonstiges';

  @override
  String get typePaymentCard => 'Zahlungskarte';

  @override
  String get typeSecureNote => 'Sichere Notiz';

  @override
  String get typeTwoFactor => '2FA-Authenticator';

  @override
  String get typeRecord => 'Datensatz';

  @override
  String get recordWifiPassword => 'WLAN-Passwort';

  @override
  String get recordSshKey => 'SSH-Schlüssel';

  @override
  String get recordSoftwareLicense => 'Softwarelizenz';

  @override
  String get recordApiCredential => 'API-Zugangsdaten';

  @override
  String get recordCombinationLock => 'Zahlenschloss';

  @override
  String get recordIdCard => 'Personalausweis';

  @override
  String get recordPassport => 'Reisepass';

  @override
  String get recordSocialSecurityNumber => 'Sozialversicherungsnummer';

  @override
  String get recordNationalInsuranceNumber => 'National Insurance No (UK)';

  @override
  String get recordTaxNumber => 'Steuernummer';

  @override
  String get recordBirthCertificate => 'Geburtsurkunde';

  @override
  String get recordMarriageCertificate => 'Heiratsurkunde';

  @override
  String get recordDatabase => 'Datenbank';

  @override
  String get recordServer => 'Server';

  @override
  String get recordFtpInfo => 'FTP-Daten';

  @override
  String get recordInternetProvider => 'Internetanbieter';

  @override
  String get recordWebHosting => 'Webhosting';

  @override
  String get recordWirelessRouter => 'WLAN-Router';

  @override
  String get recordRewardProgram => 'Bonusprogramm';

  @override
  String get recordMembership => 'Mitgliedschaft';

  @override
  String get recordVehicle => 'Fahrzeug';

  @override
  String get preferencesLanguageMessage => 'Fachbegriffe bleiben auf Englisch.';

  @override
  String get recordDriversLicence => 'Führerschein';

  @override
  String get cardTypeCredit => 'Kredit';

  @override
  String get cardTypeDebit => 'Debit';

  @override
  String get cardNetworkAuto => 'Automatisch';

  @override
  String get commonEmail => 'E-Mail';

  @override
  String get vaultManagerTrash => 'Papierkorb';

  @override
  String get csvFieldTotp => 'Geheimer TOTP- / 2FA-Schlüssel';

  @override
  String get csvFieldCategory => 'Ordner / Kategorie';

  @override
  String get csvFieldExpiry => 'Ablaufdatum';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'Mehrere Spalten ($columns) sind „$field“ zugeordnet. Bitte ordnen Sie jedes Standardfeld nur einer Spalte zu.';
  }

  @override
  String csvErrorEmptyName(String column) {
    return 'Der Name des eigenen Feldes für Spalte „$column“ darf nicht leer sein.';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'Doppelter Name für eigenes Feld: „$name“. Bitte geben Sie jedem eigenen Feld einen eindeutigen Namen, damit keine Daten überschrieben werden.';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'Bitte ordnen Sie mindestens eine Spalte „$field“ zu.';
  }

  @override
  String csvColumnNumber(int number) {
    return 'Spalte $number';
  }

  @override
  String get csvWarningNoUsername =>
      'Keine Spalte ist Benutzername oder E-Mail zugeordnet. Für Login-Einträge wird mindestens Benutzername oder E-Mail empfohlen.';

  @override
  String get csvIssueEmptyRow =>
      'Die Zeile ist in allen zugeordneten Spalten leer.';

  @override
  String get csvIssueNoTitle => 'Der Titel fehlt oder ist leer.';

  @override
  String get csvIssueNoLogin => 'Benutzername, E-Mail und Passwort fehlen.';

  @override
  String csvUntitledRow(int number) {
    return 'Ohne Titel (Zeile $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'Die Schlüsseldatei ist leer (0 Bytes). Eine gültige Schlüsseldatei muss Schlüsseldaten enthalten.';

  @override
  String get keyFileErrorTooLarge =>
      'Die Schlüsseldatei überschreitet die maximal zulässige Größe von 32 MB.';

  @override
  String get keyFileErrorHash =>
      'Beschädigte XML-Schlüsseldatei: Der Prüf-Hash stimmt nicht mit den Schlüsseldaten überein. Die Schlüsseldatei ist möglicherweise beschädigt.';

  @override
  String csvImportCustomDestination(String name) {
    return 'Eigenes Feld: $name';
  }
}
