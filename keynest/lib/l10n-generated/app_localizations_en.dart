// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get fieldUserName => 'User';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldWebsite => 'Website';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldTotp => 'One Time Password (Time Based)';

  @override
  String get english => 'English';

  @override
  String get german => 'German';

  @override
  String get russian => 'Russian';

  @override
  String get ukrainian => 'Ukrainian';

  @override
  String get lithuanian => 'Lithuanian';

  @override
  String get french => 'French';

  @override
  String get spanish => 'Spanish';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get turkish => 'Turkish';

  @override
  String get hebrew => 'Hebrew';

  @override
  String get italian => 'italian';

  @override
  String get chineseSimplified => 'Chinese Simplified';

  @override
  String get chineseTraditional => 'Chinese Traditional';

  @override
  String get portugueseBrazilian => 'Portuguese, Brazilian';

  @override
  String get slovak => 'Slovak';

  @override
  String get dutch => 'Dutch';

  @override
  String get selectItem => 'Select';

  @override
  String get selectKeepassFile => 'Open a vault';

  @override
  String get selectKeepassFileLabel => 'Please select a KeePass (.kdbx) file.';

  @override
  String get createNewFile => 'Create New File';

  @override
  String get openLocalFile => 'Open Local File';

  @override
  String get openFile => 'Open File';

  @override
  String get loadFromDropdownMenu => 'Load from …';

  @override
  String get quickUnlockingFiles => 'Quick unlocking files …';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return 'Opening $fileName … ($current / $totalCount)';
  }

  @override
  String loadFrom(String cloudStorageName) {
    return 'Load from $cloudStorageName';
  }

  @override
  String get loadFromRemoteUrl => 'Open kdbx from URL';

  @override
  String get createNewKeepass =>
      'New to KeePass?\nCreate New Password Database';

  @override
  String get labelLastOpenFiles => 'Last opened files:';

  @override
  String get noFilesHaveBeenOpenYet => 'No files have been opened yet.';

  @override
  String get preferenceSelectLanguage => 'Select Language';

  @override
  String get preferenceLanguage => 'Language';

  @override
  String get preferenceTheme => 'Theme';

  @override
  String get preferenceThemeLight => 'Light';

  @override
  String get preferenceThemeDark => 'Dark';

  @override
  String get preferenceSystemDefault => 'System Default';

  @override
  String get lockAllFiles => 'Lock all open files';

  @override
  String get preferenceAllowScreenshots => 'Allow Screenshots of the App';

  @override
  String get preferenceEnableAutoFill => 'Enable autofill';

  @override
  String get enableAutofillSuggestionBanner =>
      'You can fill fields in other apps by enabling autofill!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'Dismiss';

  @override
  String get enableAutofillSuggestionBannerButton => 'Enable';

  @override
  String get preferenceAutoFillDescription =>
      'Only supported on Android Oreo (8.0) or later.';

  @override
  String get preferenceTitle => 'Settings';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'Enable system wide shortcuts';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'Registers ctrl+alt+f as system wide shortcut to open search.';

  @override
  String get preferencesSearchFields => 'Customize Search fields';

  @override
  String get preferencesSearchFieldPromptTitle => 'Search fields';

  @override
  String get preferencesSearchFieldPromptLabel =>
      'Comma separated list of fields to use in the password list search.';

  @override
  String preferencesSearchFieldPromptHelp(
    Object wildCardCharacter,
    Object defaultSearchFields,
  ) {
    return 'Use $wildCardCharacter for all, leave empty for default ($defaultSearchFields)';
  }

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get aboutLinkFeedback => 'We welcome any kind of feedback!';

  @override
  String get aboutLinkVisitWebsite => 'Also make sure to visit our website';

  @override
  String get aboutLinkGitHub => 'And Open Source Project';

  @override
  String aboutLogFile(String logFilePath) {
    return 'Log File: $logFilePath';
  }

  @override
  String get aboutLinkContributors => 'Show Contributors';

  @override
  String get unableToLaunchUrlTitle => 'Unable to open Url';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return 'Unable to launch $url: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler => 'No application available for url.';

  @override
  String launchedUrl(Object url) {
    return 'Opened URL: $url';
  }

  @override
  String get menuItemGeneratePassword => 'Generate Password';

  @override
  String get menuItemPreferences => 'Settings';

  @override
  String get menuItemOpenAnotherFile => 'Open another File';

  @override
  String get menuItemCheckForUpdates => 'Check for updates';

  @override
  String get menuItemSupport => 'Send logs';

  @override
  String get menuItemSupportSubtitle => 'Send logs by email';

  @override
  String get menuItemForum => 'Support Forum';

  @override
  String get menuItemForumSubtitle => 'Report Problems and get help';

  @override
  String get menuItemHelp => 'Help';

  @override
  String get menuItemHelpSubtitle => 'Show documentation';

  @override
  String get menuItemAbout => 'About';

  @override
  String get actionOpenUrl => 'Open URL';

  @override
  String get passwordPlainText => 'Reveal password';

  @override
  String get generatorPassword => 'Password';

  @override
  String get generatePassword => 'Generate Password';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get useAsDefault => 'Use as Default';

  @override
  String get characterSetLowerCase => 'Lowercase (a-z)';

  @override
  String get characterSetUpperCase => 'Uppercase (A-Z)';

  @override
  String get characterSetNumeric => 'Numeric (0-9)';

  @override
  String get characterSetUmlauts => 'Umlauts (ä)';

  @override
  String get characterSetSpecial => 'Special (@%+)';

  @override
  String get length => 'Length';

  @override
  String get customLength => 'Custom Length';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'Only used for length > $customMinLength';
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
      other: '$numFilesString files saved: $files',
      one: 'One file saved: $files',
    );
    return '$_temp0';
  }

  @override
  String get manageGroups => 'Manage Groups';

  @override
  String get lockFiles => 'Lock Files';

  @override
  String get searchHint => 'Search';

  @override
  String get searchButtonLabel => 'Search';

  @override
  String get filterButtonLabel => 'Filter by group';

  @override
  String get clear => 'Clear';

  @override
  String get autofillFilterPrefix => 'Filter:';

  @override
  String get autofillMatchPrefix => 'Matching entries for:';

  @override
  String get autofillPrompt => 'Select password entry for autofill.';

  @override
  String get copiedToClipboard => 'Copied to clipboard.';

  @override
  String get noTitle => '(no title)';

  @override
  String get noUsername => '(no username)';

  @override
  String get filterCustomize => 'Customize …';

  @override
  String get swipeCopyPassword => 'Copy Password';

  @override
  String get swipeCopyUsername => 'Copy Username';

  @override
  String get copyUsernameNotExists => 'Entry has no username defined.';

  @override
  String get copyPasswordNotExists => 'Entry has no password defined.';

  @override
  String get doneCopiedPassword => 'Copied password to clipboard.';

  @override
  String get doneCopiedUsername => 'Copied username to clipboard.';

  @override
  String get doneCopiedField => 'Copied.';

  @override
  String copiedFieldToClipboard(Object fieldName) {
    return '$fieldName copied.';
  }

  @override
  String copiedFieldEmpty(Object fieldName) {
    return '$fieldName is empty.';
  }

  @override
  String get emptyPasswordVaultPlaceholder =>
      'You do not have any password in your database yet.';

  @override
  String get emptyPasswordVaultButtonLabel => 'Create your first Password';

  @override
  String get loading => 'Loading';

  @override
  String get loadingFile => 'Loading file …';

  @override
  String get internalFile => 'Internal file';

  @override
  String get internalFileSubtitle => 'Database previously created with KeyNest';

  @override
  String get filePicker => 'File Picker';

  @override
  String get filePickerSubtitle => 'Open file from the device.';

  @override
  String get credentialsAppBarTitle => 'Credentials';

  @override
  String get credentialLabel => 'Enter the password for:';

  @override
  String get masterPasswordInputLabel => 'Password';

  @override
  String get masterPasswordEmptyValidator => 'Please enter your password.';

  @override
  String get masterPasswordIncorrectValidator => 'Invalid password';

  @override
  String get useKeyFile => 'Use Key File';

  @override
  String get saveMasterPasswordBiometric =>
      'Save Password with biometric key store?';

  @override
  String get close => 'Close';

  @override
  String get addNewPassword => 'Add New Password';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'Tried to open invalid file type';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'The file ($fileName) does not appear to be a valid KDBX file. Please either choose a valid KDBX file or create a new password database.';
  }

  @override
  String get errorOpenFileAlreadyOpenTitle => 'File already open';

  @override
  String errorOpenFileAlreadyOpenBody(
    Object databaseName,
    Object openFileSource,
    Object newFileSource,
  ) {
    return 'The selected database $databaseName is already open from $openFileSource (Tried to open from $newFileSource)';
  }

  @override
  String get loadFromUrl => 'Download from Url';

  @override
  String get loadFromUrlEnterUrl => 'Enter URL';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'Please enter full url starting with http:// or https://';

  @override
  String get loadFromUrlErrorInvalidUrl => 'Please enter a valid url.';

  @override
  String get linuxAppArmorWarning =>
      'KeyNest requires permission to communicate with Secret Service to store credentials for cloud storage.\nPlease run the following command:';

  @override
  String get cancel => 'Cancel';

  @override
  String get errorLoadFileFromSourceTitle => 'Error while opening file.';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return 'Unable to open $source.\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'Unable to open File';

  @override
  String errorUnlockFileBody(Object error) {
    return 'Unknown error while trying to open file. $error';
  }

  @override
  String get dialogContinue => 'Continue';

  @override
  String get dialogSendErrorReport => 'Send Error Report';

  @override
  String get dialogReportErrorForum => 'Report Error in Forum/Help';

  @override
  String get groupFilterDescription =>
      'Select which Groups to show (recursively)';

  @override
  String get groupFilterSelectAll => 'Select all';

  @override
  String get groupFilterDeselectAll => 'Deselect all';

  @override
  String get createSubgroup => 'Create Subgroup';

  @override
  String get editAction => 'Edit';

  @override
  String get mailboxEnableLabel => '(re)enable';

  @override
  String get mailboxEnableHint => 'Continue receiving emails';

  @override
  String get mailboxDisableLabel => 'Disable';

  @override
  String get mailboxDisableHint => 'Receive no more emails';

  @override
  String get mailListNoMail => 'You do not have any emails yet.';

  @override
  String mailboxLabelPrefixForEntry(Object entryLabel) {
    return 'Entry: $entryLabel';
  }

  @override
  String mailboxLabelPrefixUnknownEntry(Object entryUuid) {
    return 'Unknown Entry: $entryUuid';
  }

  @override
  String mailboxLabelPrefixCreatedAt(Object dateTime) {
    return 'Created at: $dateTime';
  }

  @override
  String get masterPasswordDescription =>
      'The master password is used to securely encrypt your password database. Make sure to remember it, it can not be restored.';

  @override
  String get unsavedChangesWarningTitle => 'Unsaved Changes';

  @override
  String get unsavedChangesWarningBody =>
      'There are still unsaved changes. Do you want to discard changes?';

  @override
  String get unsavedChangesDiscardActionLabel => 'Discard Changes';

  @override
  String get deletePermanentlyAction => 'Delete Permanently';

  @override
  String get restoreFromRecycleBinAction => 'Restore';

  @override
  String get deleteAction => 'Delete';

  @override
  String get deletedEntry => 'Deleted entry.';

  @override
  String get successfullyDeletedGroup => 'Deleted group.';

  @override
  String get undoButtonLabel => 'Undo';

  @override
  String get saveButtonLabel => 'Save';

  @override
  String get webDavSettings => 'WebDAV Settings';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'Base Url to your WebDAV service.';

  @override
  String get webDavUrlValidatorError => 'Please enter a URL';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'Please enter a valid url with http:// or https://';

  @override
  String get webDavAuthUser => 'Username';

  @override
  String get webDavPassword => 'Password';

  @override
  String get mergeSuccessDialogTitle => 'Successfully merged password database';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return 'Conflict detected while saving $fileName, it was merged successfully with the remote file: \n\n$mergeSummary';
  }

  @override
  String forDetailsVisitUrl(Object url) {
    return 'For details visit $url';
  }

  @override
  String get keyNestCloudAuthEmailInputLabel =>
      'Enter email address to register or sign in.';

  @override
  String get keyNestCloudAuthEmailInvalid =>
      'Please enter a valid email address.';

  @override
  String get keyNestCloudAuthConfirmEmailButtonLabel => 'Confirm Address';

  @override
  String get keyNestCloudAuthConfirmEmail =>
      'Please check your emails to confirm your email address.';

  @override
  String get keyNestCloudAuthConfirmEmailExplain =>
      'Keep this screen open until you visited the link you received by email.';

  @override
  String get keyNestCloudAuthResendExplain =>
      'If you have not received an email, please check your spam folder. Otherwise you can try to request a new confirmation link.';

  @override
  String get keyNestCloudAuthResendButtonLabel =>
      'Request a new confirmation link';

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'This will permanently delete the password entry $title. This can not be undone. Do you want to continue?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar => 'Permanently deleted entry.';

  @override
  String get initialNewGroupName => 'New Group';

  @override
  String get deleteGroupErrorTitle => 'Unable to delete group';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'This group still contains other groups. You can currently only delete empty groups.';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'This group still contains password entries. You can currently only delete empty groups.';

  @override
  String get groupListAppBarTitle => 'Groups';

  @override
  String get groupListFilterAppbarTitle => 'Filter by groups';

  @override
  String get clearQuickUnlock => 'Clear Biometric Storage';

  @override
  String get clearQuickUnlockSubtitle => 'Remove saved master passwords';

  @override
  String get unlock => 'Unlock Files';

  @override
  String get closePasswordFiles => 'close password files';

  @override
  String get clearQuickUnlockSuccess =>
      'Removed saved master passwords from biometric storage.';

  @override
  String get diacOptIn => 'Opt in to In-App News, Surveys.';

  @override
  String get diacOptInSubtitle =>
      'Will occasionally send a network request to fetch news.';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return 'Enable AutoFill in $browserName';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName currently uses its own password manager. Tap to open its settings and select “Autofill using another service”, then restart $browserName.';
  }

  @override
  String get enableAutofillDebug => 'AutoFill: Enable debug';

  @override
  String get enableAutofillDebugSubtitle =>
      'Shows information overlays for every input field';

  @override
  String get createPasswordDatabase => 'Create Password Database';

  @override
  String get nameNewPasswordDatabase => 'Name of your new Database';

  @override
  String get validatorNameMissing =>
      'Please enter a name for your new database.';

  @override
  String get masterPasswordHelpText =>
      'Select a secure master Password. Make sure to remember it.';

  @override
  String get inputMasterPasswordText => 'Master Password';

  @override
  String get masterPasswordMissingCreate =>
      'Please enter a secure, rememberable password.';

  @override
  String get createDatabaseAction => 'Create Database';

  @override
  String get databaseExistsError => 'File Exists';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'Error while trying to create database $filePath. File already exists. Please choose another name.';
  }

  @override
  String get databaseCreateDefaultName => 'PersonalPasswords';

  @override
  String get preferenceDynamicLoadIcons => 'Dynamically load Icons';

  @override
  String preferenceDynamicLoadIconsSubtitle(Object urlFieldName) {
    return 'Will make http requests with the value in $urlFieldName field to load website icons.';
  }

  @override
  String passwordScore(Object score) {
    return 'Strength: $score of 4';
  }

  @override
  String get entryInfoFile => 'File:';

  @override
  String get entryInfoGroup => 'Group:';

  @override
  String get entryInfoLastModified => 'Last Modified:';

  @override
  String movedEntryToGroup(Object groupName) {
    return 'Moved entry into $groupName';
  }

  @override
  String sizeBytesStoredKeyNestCloud(Object count) {
    return '$count bytes, stored on KeyNest Cloud';
  }

  @override
  String sizeBytes(Object count) {
    return '$count bytes';
  }

  @override
  String get entryAddAttachment => 'Add Attachment';

  @override
  String get entryAttachmentSizeWarning =>
      'Attached files will be embedded in password file. This can significantly increase time required to open/save passwords.';

  @override
  String get iconPngSizeWarning =>
      'Custom icons will be embedded in password file. This can significantly increase time required to open/save passwords.';

  @override
  String get notPngError => 'Chosen file is not a PNG.';

  @override
  String get entryAddField => 'Add Field';

  @override
  String get entryCustomField => 'Custom Field';

  @override
  String get entryCustomFieldTitle => 'Adding new custom Field';

  @override
  String get entryCustomFieldInputLabel => 'Enter a name for the field';

  @override
  String get swipeCopyField => 'Copy Field';

  @override
  String get fieldRename => 'Rename';

  @override
  String get fieldGeneratePassword => 'Generate Password …';

  @override
  String get fieldProtect => 'Protect Value';

  @override
  String get fieldUnprotect => 'Unprotect Value';

  @override
  String get fieldPresent => 'Present';

  @override
  String get fieldGenerateEmail => 'Generate Email';

  @override
  String get onboardingBackToOnboarding => 'Tour';

  @override
  String get onboardingBackToOnboardingSubtitle =>
      'Relive the first run experience 😅️';

  @override
  String get onboardingHeadline => 'Let\'s make your Passwords Secure!';

  @override
  String get onboardingQuestion => 'Have you used a password manager before?';

  @override
  String get onboardingYesOpenPasswords => 'Yes, open my passwords';

  @override
  String get onboardingNoCreate => 'I\'m all new! Get me started.';

  @override
  String get backupButton => 'Save to cloud';

  @override
  String get dismissBackupButton => 'Dismiss';

  @override
  String backupWarningMessage(Object databasename) {
    return 'Your passwords in $databasename are only saved locally!';
  }

  @override
  String get saveAs => 'Save In...';

  @override
  String get saving => 'Saving';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'CloudStorage - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'You will be redirected to authenticate KeyNest to access your data.';

  @override
  String get cloudStorageLogInCode => 'Enter code';

  @override
  String launchUrlError(Object url) {
    return 'Unable to launch url. Please visit $url';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return 'Login to $cloudStorageName';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return '$cloudStorageName Authentication';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'Authentication Code';

  @override
  String get cloudStorageAuthErrorTitle => 'Error while authenticating';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return 'Error while trying to authenticate to $cloudStorageName: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'Search Query';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return '$itemCount items in this folder.';
  }

  @override
  String get mailSubject => 'Subject';

  @override
  String get mailFrom => 'From';

  @override
  String get mailDate => 'Date';

  @override
  String get mailMailbox => 'Mailbox';

  @override
  String get mailNoData => 'No Data';

  @override
  String get mailMailboxesTitle => 'Mailboxes';

  @override
  String get mailboxCreateButtonLabel => 'Create';

  @override
  String get mailboxNameInputDialogTitle => 'Optionally label for new mailbox';

  @override
  String get mailboxNameInputLabel => '(Internal) Label';

  @override
  String get mailScreenTitle => 'KeyNest Mail';

  @override
  String get mailTabBarTitleMailbox => 'Mailbox';

  @override
  String get mailTabBarTitleMail => 'Mail';

  @override
  String get mailMailboxListEmpty => 'You do not have any mailboxes yet.';

  @override
  String mailMailboxAddressCopied(Object mailboxAddress) {
    return 'Copied mailbox address to clipboard: $mailboxAddress';
  }

  @override
  String get errorWhileSavingTitle => 'Error while saving';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'Unable to save file: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'Sorry this database does not support saving. Please open a local database file. Or use \"Save As\".';

  @override
  String get otpInvalidKeyTitle => 'Invalid Key';

  @override
  String get otpInvalidKeyBody =>
      'Given input is not a valid base32 TOTP code. Please verify your input.';

  @override
  String get otpUnsupportedMigrationTitle => 'Unsupported OTP Migration';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'We currently only support single item migrations. Got $uriCount';
  }

  @override
  String get otpPromptTitle => 'Time Based Authentication';

  @override
  String get otpPromptHelperText => 'Please enter time based key.';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'Unable to show the code: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'Copy Secret';

  @override
  String get otpEntryLabel => 'One Time Token';

  @override
  String get entryFieldProtected => 'Protected field. Click to reveal.';

  @override
  String get entryFieldActionRevealField => 'Show protected field';

  @override
  String get entryAttachmentOpenActionLabel => 'Open';

  @override
  String get entryAttachmentShareActionLabel => 'Share';

  @override
  String get entryAttachmentShareSubject => 'Attachment';

  @override
  String get entryAttachmentSaveActionLabel => 'Save to device';

  @override
  String get entryAttachmentRemoveActionLabel => 'Remove';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'Do you really want to delete $attachmentLabel?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'Renaming field';

  @override
  String get removerecentfile => 'Hide';

  @override
  String get entryRenameFieldPromptLabel => 'Enter the new name for the field';

  @override
  String get promptDialogPasteActionTooltip => 'Paste from Clipboard';

  @override
  String get promptDialogPasteHint =>
      'Hint: If you need to paste, try the button to the left ;-)';

  @override
  String get genericErrorDialogTitle => 'Error while handling action';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'Encountered an unexpected error. $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'Local File';

  @override
  String get fileTypePngs => 'Images (png)';

  @override
  String get selectIconDialogAction => 'Select icon';

  @override
  String get retryDialogActionLabel => 'RETRY';

  @override
  String errorDuringNetworkCall(Object errorMessage) {
    return 'Error during api call. $errorMessage';
  }

  @override
  String get passwordFilterHideDeleted => 'Hide Deleted Entries';

  @override
  String get passwordFilterOnlyDeleted => 'Deleted Entries';

  @override
  String passwordFilterPrefixForOneGroup(Object groupName) {
    return 'Group: $groupName';
  }

  @override
  String passwordFilterPrefixForMultipleGroups(Object groupCount) {
    return 'Custom Filter ($groupCount Groups)';
  }

  @override
  String get menuItemKeyNestCloudAuthenticate =>
      'Authenticate with KeyNest Cloud';

  @override
  String get menuItemKeyNestCloudMailboxes => 'KeyNest Mailboxes';

  @override
  String changesWithoutSaving(Object fileName) {
    return 'You have changes in \"$fileName\", which does not support writing of changes.';
  }

  @override
  String get changesSaveLocally => 'Save locally';

  @override
  String get clearColor => 'Clear Color';

  @override
  String get databaseRenameInputLabel => 'Enter database name';

  @override
  String get databasePath => 'Path';

  @override
  String get databaseColor => 'Color';

  @override
  String get databaseColorChoose =>
      'Select a color to distinguish between files.';

  @override
  String get databaseAutofill => 'AutoFill';

  @override
  String get databaseAutofillSubtitle =>
      'Offer this database\'s entries when apps and websites ask for a password.';

  @override
  String get databaseAutofillCopyWarning =>
      'An encrypted copy of this database is kept for AutoFill until you switch it off, or close the database.';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'AutoFill needs KDBX 4. Upgrade this database below to use it.';

  @override
  String get databaseAutofillSystemHint =>
      'Also turn KeyNest on in Settings › General › AutoFill & Passwords.';

  @override
  String get databaseKdbxVersion => 'KDBX File Version';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return 'Upgrade to $versionName';
  }

  @override
  String get databaseKdbxUpgradeSuccessful =>
      'Successfully upgraded file and saved.';

  @override
  String get databaseReload => 'Reload and Merge';

  @override
  String progressStatus(Object statusProgress) {
    return 'Status: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'Finished Merge $status';
  }

  @override
  String get closeAndLockFile => 'Close/Lock';

  @override
  String get keyNestHomeScreenTagline =>
      'password manager, open source, available on all platforms.';

  @override
  String get addNewPasswordButtonLabel => 'Add new Password';

  @override
  String get unnamedEntryPlaceholder => '(Unnamed)';

  @override
  String get unnamedGroupPlaceholder => '(Unnamed)';

  @override
  String get unnamedFilePlaceholder => '(Unnamed)';

  @override
  String get editGroupScreenTitle => 'Edit Group';

  @override
  String get editGroupGroupNameLabel => 'Group Name';

  @override
  String get files => 'Files';

  @override
  String get newGroupDialogTitle => 'New Group';

  @override
  String get newGroupDialogInputLabel => 'Name for the new group';

  @override
  String get groupActionShowPasswords => 'Show passwords';

  @override
  String get groupActionDelete => 'Delete';

  @override
  String get logoutTooltip => 'Logout';

  @override
  String get successfullyDeletedFileCloudStorage =>
      'Successfully deleted file.';

  @override
  String shareDialogTitle(Object fileName) {
    return 'Sharing Options for $fileName';
  }

  @override
  String get shareFileActionLabel => 'Share …';

  @override
  String get shareTokenListEmptyScreenPlaceholder => 'File not shared yet.';

  @override
  String get shareTokenNoLabel => 'No Label/Description';

  @override
  String get shareTokenReadWrite => 'Read/Write';

  @override
  String get shareTokenReadOnly => 'Read only';

  @override
  String get shareCreateTokenDialogTitle => 'Share file';

  @override
  String get shareCreateTokenReadOnly => 'Read only';

  @override
  String get shareCreateTokenReadOnlyHelpText =>
      'Do not allow saving of changes';

  @override
  String get shareCreateTokenLabelText => 'Description';

  @override
  String get shareCreateTokenLabelHint => 'Share for my friend';

  @override
  String get shareCreateTokenLabelHelp =>
      'Optional label to differentiate share code.';

  @override
  String get shareCreateTokenSuccess => 'Successfully created share code.';

  @override
  String get sharePresentDialogTitle => 'Share file with secret share code';

  @override
  String get sharePresentDialogHelp =>
      'Using the following share code users can access the password file. They will need the password and/or key file to open it.';

  @override
  String get sharePresentToken => 'Share Code';

  @override
  String get sharePresentCopied => 'Copied share code to clipboard.';

  @override
  String get keyNestCloudOpenWithShareCodeTooltip => 'Open with Share Code';

  @override
  String get keyNestCloudShareFileActionLabel => 'Share';

  @override
  String get preferenceKeyNestCloudAttachmentTitle =>
      'Use KeyNest Cloud Attachments';

  @override
  String get preferenceKeyNestCloudAttachmentSubtitle =>
      'Store Attachments encrypted on KeyNest Cloud separately.';

  @override
  String get shareCodeInputDialogTitle => 'Input Secret Share Code';

  @override
  String get shareCodeInputDialogScan => 'Scan QR Code';

  @override
  String get shareCodeInputLabel => 'Secret Share Code';

  @override
  String get shareCodeInputHelperText =>
      'If you have received a share code, please paste it above.';

  @override
  String get shareCodeOpen => 'Received a Share Code for KeyNest Cloud?';

  @override
  String get shareCodeOpenScreenTitle => 'Loading file with share code';

  @override
  String get shareCodeLoadingProgress => 'Loading file …';

  @override
  String get shareCodeOpenFileButtonLabel => 'OPEN';

  @override
  String get shareCodeOpenInstallAppCaption =>
      'Want to open this file with one of our native Apps instead?';

  @override
  String get shareCodeOpenAnotherAppCaption =>
      'Want to open this file on another device?';

  @override
  String get shareCodeOpenInstallAppButtonLabel => 'Install App';

  @override
  String get shareCodeOpenShowCodeButtonLabel => 'Show Share Code';

  @override
  String get changeMasterPasswordActionLabel => 'Change Master Password';

  @override
  String get changeMasterPasswordFormSubmit => 'Save with new password';

  @override
  String get changeMasterPasswordSuccess =>
      'Successfully saved master password.';

  @override
  String get changeMasterPasswordScreenTitle => 'Change Master Password';

  @override
  String get keyNestCloudAuthClickedLink => 'I received email and visited link';

  @override
  String get keyNestCloudAuthNotConfirmed =>
      'Email address was not yet confirmed. Make sure to click the link in the email you received and solve the captcha to confirm your email address.';

  @override
  String get getHelpButton => 'Get help in the forum';

  @override
  String get shortcutCopyUsername => 'Copy Username';

  @override
  String get shortcutCopyPassword => 'Copy Password';

  @override
  String get shortcutCopyTotp => 'Copy TOTP';

  @override
  String get shortcutMoveUp => 'Select the previous password';

  @override
  String get shortcutMoveDown => 'Select the next password';

  @override
  String get shortcutGeneratePassword => 'Generate Password';

  @override
  String get shortcutCopyUrl => 'Copy URL';

  @override
  String get shortcutOpenUrl => 'Open URL';

  @override
  String get shortcutCancelSearch => 'Cancel Search';

  @override
  String get shortcutShortcutHelp => 'Keyboard Shortcut Help';

  @override
  String get shortcutHelpTitle => 'Keyboard Shortcuts';

  @override
  String unexpectedError(String error) {
    return 'Unexpected Error: $error';
  }

  @override
  String get googleDriveMorePermissionsRequired =>
      'Additional permissions needed to access Google Drive.';

  @override
  String get googleDriveRequestPermissionButtonLabel => 'Request Permissions';

  @override
  String get scanQrCodeTitle => 'Scan QR Code.';

  @override
  String get unsavedChangesKeptTitle => 'Changes not written yet';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest could not write your latest changes to $fileName. They are kept encrypted on this device and will be added the next time you open it.';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'Changes that could not be saved earlier were added to $fileName.';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonBack => 'Back';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonTryAgain => 'Try Again';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonSelectAll => 'Select All';

  @override
  String get commonDeselectAll => 'Deselect All';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonImport => 'Import';

  @override
  String get commonExport => 'Export';

  @override
  String get commonShare => 'Share';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonMove => 'Move';

  @override
  String get commonRestore => 'Restore';

  @override
  String get commonDownload => 'Download';

  @override
  String get commonLater => 'Later';

  @override
  String get commonNotNow => 'Not Now';

  @override
  String get commonUsername => 'Username';

  @override
  String get commonPassword => 'Password';

  @override
  String get commonNotes => 'Notes';

  @override
  String get commonVault => 'Vault';

  @override
  String get commonCategory => 'Category';

  @override
  String get commonFolder => 'Folder';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonOptional => 'Optional';

  @override
  String get vaultManagerBadgeLocal => 'LOCAL';

  @override
  String get vaultManagerBadgeVault => 'VAULT';

  @override
  String get vaultManagerTitle => 'Vaults & Folders';

  @override
  String get vaultManagerSyncAll => 'Sync All Vaults';

  @override
  String get vaultManagerAddOrOpen => 'Add / Open Vault';

  @override
  String get vaultManagerOpenVaultGroup => 'Open vault';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'Open vaults ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'Show All Entries';

  @override
  String get vaultManagerNewVault => 'New Vault';

  @override
  String get vaultManagerOpenVault => 'Open Vault';

  @override
  String get vaultManagerEmptyTitle => 'No vault is open';

  @override
  String get vaultManagerEmptyMessage =>
      'Open an existing .kdbx database or create a new encrypted vault.';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders folders',
      one: '1 folder',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'Expand';

  @override
  String get vaultManagerCollapse => 'Collapse';

  @override
  String get vaultManagerVaultOptions => 'Vault options';

  @override
  String get vaultManagerAddRootFolder => 'Add Root Folder';

  @override
  String get vaultManagerSyncVault => 'Sync Vault';

  @override
  String get vaultManagerFilterToVault => 'Filter View to This Vault';

  @override
  String get vaultManagerMoveVault => 'Move Vault';

  @override
  String get vaultManagerCloseOrLock => 'Close / Lock Vault';

  @override
  String get vaultManagerDisconnectOrRemove => 'Disconnect / Remove Vault';

  @override
  String get vaultManagerFolders => 'Folders';

  @override
  String get vaultManagerNewFolderButton => 'New folder';

  @override
  String get vaultManagerNoSubfolders =>
      'No subfolders. All entries are in root.';

  @override
  String get vaultManagerViewEntries => 'View Entries';

  @override
  String get vaultManagerRestoreFolder => 'Restore Folder';

  @override
  String get vaultManagerPermanentlyDelete => 'Permanently Delete';

  @override
  String get vaultManagerAddSubfolder => 'Add Subfolder';

  @override
  String get vaultManagerMoveFolder => 'Move Folder';

  @override
  String get vaultManagerDeleteFolder => 'Delete Folder';

  @override
  String get vaultManagerEmptyTrash => 'Empty Trash';

  @override
  String get vaultManagerMoveConfirm =>
      'Are you sure you want to move this vault? The vault file will be relocated to the selected destination.';

  @override
  String get vaultManagerMoveChooseNext =>
      'Next, choose where the vault should be stored. KeyNest uses the new file from then on.';

  @override
  String get vaultManagerCurrentLocation => 'Current Location:';

  @override
  String get vaultManagerNewDestination => 'New Destination:';

  @override
  String get vaultManagerChooseLocation => 'Choose Location';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'Only local vaults can be moved to another location.';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'Cannot move vault while synchronization is in progress. Please wait for sync to finish.';

  @override
  String get vaultManagerMoveSameDestination =>
      'The selected destination is the same as the current location.';

  @override
  String get vaultManagerSelectDestinationFolder => 'Select Destination Folder';

  @override
  String get vaultManagerFileType => 'KeePass Database (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'File Already Exists';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'A file named \"$fileName\" already exists at this destination. Do you want to overwrite it?';
  }

  @override
  String get vaultManagerOverwrite => 'Overwrite';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'Could not select destination: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'Destination file failed integrity verification.';

  @override
  String get vaultManagerMoveNotCreated =>
      'Destination file could not be created or is empty.';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'Destination file is not a valid KDBX file.';

  @override
  String get vaultManagerMoveNoPath => 'No destination path available.';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'Vault moved to $destination. The old file in $source is still there and no longer used: delete it when you do not need it.';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'Vault moved successfully to $destination';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'Failed to move vault: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'Error';

  @override
  String get vaultManagerCloseTitle => 'Close Vault?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'Are you sure you want to lock and close \"$vault\"? Any unsaved changes will be saved before closing.';
  }

  @override
  String get vaultManagerClose => 'Close Vault';

  @override
  String vaultManagerClosed(String vault) {
    return 'Closed vault $vault.';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'Could not close vault: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'Disconnect Vault?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'Are you sure you want to disconnect \"$vault\" from KeyNest?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'Your original KDBX database file on disk will NOT be deleted or modified. This only disconnects and removes the vault from KeyNest so it is no longer opened or remembered in your recent vaults. You can reopen it at any time using \"Open Existing Vault\".';

  @override
  String get vaultManagerDisconnect => 'Disconnect Vault';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'Disconnected vault \"$vault\". Original file safe on disk.';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'Could not disconnect vault: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'New Folder';

  @override
  String get vaultManagerFolderName => 'Folder Name';

  @override
  String get vaultManagerFolderNameHint => 'e.g. Work, Banking, Social';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'Failed to create folder: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'Rename Folder';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'Failed to rename folder: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'Root Folder ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'Failed to move folder: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'Delete Folder?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return 'Delete folder \"$folder\" and move its contents to Recycle Bin?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'Failed to delete folder: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle => 'Permanently Delete Folder?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return 'Permanently delete folder \"$folder\"?\n\nThis will permanently remove this folder.\n\nThis action cannot be undone.';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries entries',
      one: '1 entry',
    );
    return 'Permanently delete folder \"$folder\"?\n\nThis will permanently remove this folder and $_temp0.\n\nThis action cannot be undone.';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subfolders',
      one: '1 subfolder',
    );
    return 'Permanently delete folder \"$folder\"?\n\nThis will permanently remove this folder and $_temp0.\n\nThis action cannot be undone.';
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
      other: '$entries entries',
      one: '1 entry',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subfolders',
      one: '1 subfolder',
    );
    return 'Permanently delete folder \"$folder\"?\n\nThis will permanently remove this folder, $_temp0, and $_temp1.\n\nThis action cannot be undone.';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return 'Permanently deleted \"$folder\".';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'Failed to permanently delete folder: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return 'Restored \"$folder\" to root.';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'Failed to restore folder: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'Empty Trash?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'Permanently delete all folders and entries in Trash? This action cannot be undone.';

  @override
  String get vaultManagerTrashEmptied => 'Trash emptied permanently.';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'Failed to empty trash: $error';
  }

  @override
  String get vaultManagerAddTitle => 'Add KDBX Vault';

  @override
  String get vaultManagerCreateNew => 'Create New Vault';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'Set up a new encrypted KDBX database with a master password';

  @override
  String get vaultManagerOpenExisting => 'Open Existing Vault';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'Choose a .kdbx file from your device and unlock with master password';

  @override
  String get vaultManagerUnnamedFile => 'database';

  @override
  String get vaultManagerEmptyFileTitle => 'Empty File';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'The selected file \"$fileName\" is empty (0 bytes).';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'Invalid File';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'The file \"$fileName\" is not a valid KeePass (.kdbx) database.';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'The selected file is not a valid KeePass (.kdbx) database.';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'Vault \"$vault\" is already open.';
  }

  @override
  String get vaultManagerCreateTitle => 'Create KDBX Vault';

  @override
  String get vaultManagerVaultName => 'Vault Name';

  @override
  String get vaultManagerVaultNameMissing => 'Please enter a vault name';

  @override
  String get vaultManagerPasswordMissing => 'Please enter a master password';

  @override
  String get vaultManagerPasswordTooShort =>
      'Password must be at least 6 characters';

  @override
  String get vaultManagerConfirmPassword => 'Confirm Master Password';

  @override
  String get vaultManagerPasswordMismatch => 'Passwords do not match';

  @override
  String get vaultManagerBiometricDetail =>
      'Unlock this vault quickly with biometrics';

  @override
  String get vaultManagerSaveLocation => 'Save Location';

  @override
  String get vaultManagerAppStorageDefault => 'App Storage (Default)';

  @override
  String get vaultManagerResetLocation => 'Reset';

  @override
  String get vaultManagerChangeLocation => 'Change Location';

  @override
  String get vaultManagerCustomLocation => 'Choose Custom Location';

  @override
  String get vaultManagerCreateFootnote =>
      'This creates a 100% standard KDBX file with Argon2/AES encryption, compatible with all KeePass applications.';

  @override
  String get vaultManagerCreate => 'Create Vault';

  @override
  String vaultManagerCreated(String fileName) {
    return 'Vault \"$fileName\" created and opened!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'Creation Failed';

  @override
  String get vaultManagerNameTaken =>
      'There already is a vault with this name. Choose another name or location.';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'Failed to create vault: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'KeyNest Documents';

  @override
  String get cloudBrowserKeyNestStorage => 'KeyNest Storage';

  @override
  String get cloudBrowserDocuments => 'Documents';

  @override
  String get cloudBrowserAppStorage => 'App Storage';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'Could not select directory: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'Delete Cloud Vault?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'Are you sure you want to permanently delete \"$vault\" from $provider?';
  }

  @override
  String get cloudBrowserVaultLabel => 'Vault:';

  @override
  String get cloudBrowserSizeLabel => 'Size:';

  @override
  String get cloudBrowserLocationLabel => 'Location:';

  @override
  String get cloudBrowserDeleteWarning =>
      'WARNING: This action deletes the vault file directly from your cloud storage. Depending on your cloud provider, this may be irreversible or unrecoverable through KeyNest.';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'Note: This vault is currently open in KeyNest. Deleting it will safely close and detach the active session.';

  @override
  String get cloudBrowserDeleteFromCloud => 'Delete from Cloud';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return 'Successfully deleted \"$vault\" from $provider.';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return 'Successfully deleted \"$vault\" from $provider. Sync was turned off for the linked local vault.';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'Failed to delete vault: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle => 'Delete Selected Vaults?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Are you sure you want to permanently delete $_temp0 from $provider?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'WARNING: This action deletes the files directly from your cloud storage. This operation cannot be undone through KeyNest.';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Successfully deleted $_temp0 from $provider.';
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
      other: '$count vaults',
      one: '1 vault',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: '$detached linked local vaults',
      one: '1 linked local vault',
    );
    return 'Successfully deleted $_temp0 from $provider. Sync was turned off for $_temp1.';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'Failed to delete vaults: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'Import to Local';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Import $_temp0 to local storage? Original cloud vaults will not be modified or deleted.';
  }

  @override
  String get cloudBrowserDestinationLabel => 'Destination Directory:';

  @override
  String get cloudBrowserChangeDestination => 'Change';

  @override
  String get cloudBrowserStartImport => 'Start Import';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'Please authorize access to the destination folder.';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'Destination directory is inaccessible: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'The downloaded file \"$fileName\" is not a valid encrypted KDBX vault.';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'File Already Exists';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return 'A local vault named \"$fileName\" already exists in \"$destination\". Would you like to overwrite it or save with a new name?';
  }

  @override
  String get cloudBrowserKeepBoth => 'Keep Both (Rename)';

  @override
  String get cloudBrowserOverwrite => 'Overwrite';

  @override
  String get cloudBrowserNothingImported => 'Nothing was imported.';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Imported $_temp0 to $destination.';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'Failed to import vault: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return 'Browse $provider';
  }

  @override
  String get cloudBrowserDeleteSelected => 'Delete Selected from Cloud';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return 'Could not load vaults from $provider: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'Available Vaults ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle => 'No .kdbx vault files found';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return 'Create or upload vaults into the \"KeyNest\" folder in $provider.';
  }

  @override
  String get cloudBrowserInfoTitle => 'Vault Storage & Portability';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• Open from Cloud: Opens the vault directly from $provider. Changes synchronize automatically.\n• Import Local Copy: Downloads an independent, encrypted .kdbx copy to your device storage.';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'Open in KeyNest';

  @override
  String cloudBrowserSize(String size) {
    return 'Size: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'Modified: $date';
  }

  @override
  String get cloudBrowserLinked => 'Linked / Open';

  @override
  String get cloudManagementDisconnectTitle => 'Disconnect Account?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'Are you sure you want to disconnect $provider? Your local vaults will remain completely intact.';
  }

  @override
  String get cloudManagementDisconnect => 'Disconnect';

  @override
  String get cloudManagementNothingToSync =>
      'No vaults currently open to synchronize.';

  @override
  String get cloudManagementNoneChecked =>
      'No vaults were checked for sync. Check at least one vault below.';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Successfully synchronized $_temp0.';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'Sync completed: $succeeded succeeded, $failed encountered errors.';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'Sync failed: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return '$provider Sync';
  }

  @override
  String get cloudManagementBrowse => 'Browse Cloud Vaults';

  @override
  String get cloudManagementConnected => 'Connected';

  @override
  String cloudManagementFolder(String folder) {
    return 'Folder: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'Per-Vault Synchronization';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'Select the vaults you want to synchronize with your $provider account. Unchecked vaults will never be uploaded.';
  }

  @override
  String get cloudManagementEmptyTitle => 'No vaults are currently open.';

  @override
  String get cloudManagementEmptyMessage =>
      'Open or import a vault in KeyNest to configure its cloud synchronization.';

  @override
  String get cloudManagementSyncing => 'Syncing...';

  @override
  String get cloudManagementSyncSelected => 'Sync Selected Vaults';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'Synced $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'Synced';

  @override
  String get cloudManagementConflict => 'Conflict';

  @override
  String get cloudManagementSyncFailed => 'Sync failed';

  @override
  String get cloudManagementConfigured => 'Configured to sync';

  @override
  String get cloudManagementSyncDisabled => 'Sync disabled';

  @override
  String get cloudManagementCloudVault => 'Cloud Vault';

  @override
  String get cloudManagementSyncNow => 'Sync this vault now';

  @override
  String get cloudManagementSynchronized => 'Synchronized.';

  @override
  String get cloudConnectFieldsMissing =>
      'Please fill in all server and login fields.';

  @override
  String cloudConnectFailed(Object error) {
    return 'Connection failed: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'Cloud connection is not configured correctly. Please contact the app administrator.';

  @override
  String get cloudConnectDropboxOpened =>
      'Dropbox opened in your browser. Log in and tap \"Allow\". Dropbox will display an authorization code on the screen.';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Failed to launch Dropbox authorization browser: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'Dropbox authorization was cancelled: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return 'Connected to $provider successfully!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Dropbox authorization failed: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'Authorization code expired or invalid. Please click \"Connect with Dropbox\" to get a fresh code.';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'Please enter your Dropbox Access Token.';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Dropbox authentication failed: $error';
  }

  @override
  String get cloudConnectGoogleCancelled => 'Google Sign-In was cancelled.';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Google Cloud configuration error (Developer Error 10). The Android package name ($packageName) and SHA-1 signing fingerprint must be added to your Google Cloud Console OAuth client.';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Google Sign-In error (12500). Please check that the OAuth consent screen is configured and test users are added in Google Cloud Console.';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Google Drive account disconnected successfully. Local vaults are preserved.';

  @override
  String get cloudConnectDropboxDisconnected =>
      'Dropbox account disconnected successfully.';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return 'Failed to disconnect $provider: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return 'Connect $provider';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Synchronize your vault with Nextcloud, ownCloud, or custom WebDAV';

  @override
  String get cloudConnectDropboxSubtitle =>
      'Synchronize your password vault with your Dropbox account';

  @override
  String get cloudConnectGoogleSubtitle =>
      'Store and sync password databases directly in Google Drive';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return 'Setup cloud synchronization for $provider';
  }

  @override
  String get cloudConnectWebDavUrl => 'Server WebDAV URL';

  @override
  String get cloudConnectWebDavUser => 'Username / Email';

  @override
  String get cloudConnectWebDavPassword => 'Password / App Password';

  @override
  String get cloudConnectShowPassword => 'Show password';

  @override
  String get cloudConnectHidePassword => 'Hide password';

  @override
  String get cloudConnectWebDavButton => 'Connect & Verify WebDAV';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (Browser)';

  @override
  String get cloudConnectDropboxModeToken => 'Access Token';

  @override
  String get cloudConnectDropboxInfoTitle => 'OAuth 2.0 PKCE Authorization';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'Connect your Dropbox account securely to sync your encrypted KDBX vaults. KeyNest opens Dropbox in your browser where you sign in and grant access.';

  @override
  String get cloudConnectDropboxButton => 'Connect with Dropbox';

  @override
  String get cloudConnectDropboxStepsTitle => 'Dropbox Opened in Browser';

  @override
  String get cloudConnectDropboxSteps =>
      '1. In your browser, log in and tap \"Allow\".\n2. Dropbox will display an authorization code on the screen.\n3. Copy the code and paste it below to complete connection:';

  @override
  String get cloudConnectDropboxCode => 'Dropbox Authorization Code';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Paste authorization code from Dropbox...';

  @override
  String get cloudConnectPaste => 'Paste from clipboard';

  @override
  String get cloudConnectReopenBrowser => 'Reopen Browser';

  @override
  String get cloudConnectStartOver => 'Cancel / Start Over';

  @override
  String get cloudConnectComplete => 'Complete Connection';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'Generate an access token in your Dropbox Developer Console (App Console -> Permissions -> Generate Token).';

  @override
  String get cloudConnectDropboxToken => 'Dropbox Access Token';

  @override
  String get cloudConnectShowToken => 'Show token';

  @override
  String get cloudConnectHideToken => 'Hide token';

  @override
  String get cloudConnectDropboxConsole => 'Open Dropbox App Console';

  @override
  String get cloudConnectDropboxTokenButton => 'Connect with Access Token';

  @override
  String get cloudConnectGoogleInfoTitle => 'Google Drive Synchronization';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'Connect your Google Drive account to securely store and synchronize your encrypted password vaults across devices. Tapping connect will open Google\'s official sign-in screen to grant access.';

  @override
  String cloudConnectConnectedTo(String provider) {
    return 'Connected to $provider';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'Storage Location: $folder in $provider';
  }

  @override
  String get cloudConnectReady => 'Ready to synchronize vaults';

  @override
  String get cloudConnectDisconnect => 'Disconnect';

  @override
  String get cloudConnectManagementTitle => 'Vault Management';

  @override
  String get cloudConnectManageSync => 'Manage Vault Synchronization';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'Choose which vaults sync and run manual sync';

  @override
  String get cloudConnectBrowse => 'Browse & Import Cloud Vaults';

  @override
  String get cloudConnectBrowseSubtitle =>
      'View and import KDBX files stored in your cloud';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'Up to date: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'Not synchronized: $vaults';
  }

  @override
  String get selectFileIntro =>
      'Open a KeePass (.kdbx) vault or create a new one.';

  @override
  String get selectFileOnComputer => 'On this computer';

  @override
  String get selectFileOnDevice => 'On this device';

  @override
  String get selectFileOpenComputerSubtitle => 'A .kdbx file on this computer';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'A .kdbx file from phone storage or documents';

  @override
  String get selectFileCreateComputerSubtitle =>
      'A new encrypted database on your computer';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'A new encrypted database on your device';

  @override
  String get selectFileCloudStorage => 'Cloud storage';

  @override
  String get selectFileRecentVaults => 'Recent vaults';

  @override
  String get selectFileVaultOptions => 'Vault options';

  @override
  String get selectFileFileType => 'KeePass Databases (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'database';

  @override
  String get selectFileEmptyTitle => 'Empty File';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'The selected file \"$fileName\" is empty (0 bytes). Please select a valid KeePass (.kdbx) file.';
  }

  @override
  String get selectFileIncompleteTitle => 'Incomplete / Corrupted File';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'The selected file \"$fileName\" contains placeholder data from an incomplete file creation or save. Please select a valid .kdbx file or create a new database.';
  }

  @override
  String get selectFileInvalidTitle => 'Invalid KeePass File';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'The file \"$fileName\" does not have a valid KeePass header structure. Please verify this is a genuine .kdbx database file.';
  }

  @override
  String get selectFilePickerErrorTitle => 'Error Opening File';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'Could not access the selected file: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'Key file \"$fileName\" is damaged or invalid. Please locate and select the correct file.';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'Vault is configured with key file \"$fileName\". Please locate and select it.';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'This vault is protected with key file \"$fileName\". Please locate and select the key file to unlock.';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'Invalid Key File';

  @override
  String get credentialsDeselectKeyFile => 'Deselect key file';

  @override
  String get credentialsInvalidPassword =>
      'Invalid master password or missing key file. If this vault requires a key file, please select it below.';

  @override
  String get credentialsDecryptionFailed =>
      'Decryption failed. The master password or key file is incorrect.';

  @override
  String get credentialsAlreadyOpenTitle => 'Vault Already Open';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'The database \"$vault\" is already open in KeyNest.';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'Upgrading to KDBX 4 (Argon2) is irreversible and older KDBX 3 clients will not be able to open this database. Continue?';

  @override
  String get createFilePasswordFirst =>
      'Please enter a master password first before choosing file location.';

  @override
  String get createFileConfirmFirst =>
      'Please confirm your master password so both fields match.';

  @override
  String get createFileConfirmPassword => 'Confirm Master Password';

  @override
  String get createFileConfirmPasswordMissing =>
      'Please confirm your master password.';

  @override
  String get createFilePasswordMismatch => 'Passwords do not match.';

  @override
  String get createFileLocationTitle => 'Where to save it';

  @override
  String get createFileThisComputer => 'This computer';

  @override
  String get createFilePhoneFolder => 'Phone folder';

  @override
  String createFileSelectedPath(String path) {
    return 'Selected: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'Documents, Desktop or any folder you choose';

  @override
  String get createFilePhoneSubtitle => 'Phone storage, Documents or SD card';

  @override
  String get createFilePathLabel => 'Folder Path or File Name';

  @override
  String get createFilePathHint => 'Enter folder path...';

  @override
  String get createFileBrowsePicker => 'Browse with System File Picker';

  @override
  String get createFileDocuments => 'Documents';

  @override
  String get createFilePhoneStorage => 'Phone Storage';

  @override
  String get createFileBrowseFilesystem => 'Browse Filesystem';

  @override
  String get createFileAppStorage => 'App storage';

  @override
  String get createFileAppStorageSubtitle =>
      'Kept inside KeyNest, hidden from file managers';

  @override
  String get createFileCloudStorage => 'Cloud storage';

  @override
  String createFileCloudTarget(String destination) {
    return 'Target: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud or WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (Connect)';
  }

  @override
  String get createFilePathMissing =>
      'Please select or enter a valid file path.';

  @override
  String get createFileCloudTargetMissing =>
      'Please select a cloud storage destination.';

  @override
  String get lockedScreenUnlockFailed =>
      'That did not unlock KeyNest. Try again, or enter your master password.';

  @override
  String get lockedScreenBiometricFailed =>
      'Biometric authentication was cancelled or failed.';

  @override
  String get lockedScreenTitle => 'KeyNest is locked';

  @override
  String get lockedScreenMessage => 'Unlock to see your passwords and items.';

  @override
  String get lockedScreenUnlockBiometrics => 'Unlock with Biometrics';

  @override
  String get lockedScreenEnterPassword => 'Enter Master Password';

  @override
  String get lockedScreenOpenOther => 'Open a different vault';

  @override
  String get cloudStorageBrowseFolders => 'Browse Folders';

  @override
  String get cloudStorageSearchFiles => 'Search Files';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return 'Could not load files from $provider. Check your connection and try again.\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'Security';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'Update master password for open vaults';

  @override
  String get preferencesLockAllSubtitle =>
      'Instantly lock and secure all open vaults';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'Are you sure you want to clear Quick Unlock credentials and close all open vaults?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'Disabled by default for security';

  @override
  String get preferencesVaultStorageHeader => 'Vault & Storage';

  @override
  String get preferencesManageVaultsTitle => 'Manage Vaults & Folders';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active vaults',
      one: '1 active vault',
    );
    return '$_temp0 • Organize hierarchy';
  }

  @override
  String get preferencesVaultMergeHeader => 'Vault Merge';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'Combine entries and folder hierarchies from multiple open vaults';

  @override
  String get preferencesCloudHeader => 'Your Own Cloud';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Sync vault databases seamlessly with Google Drive';

  @override
  String get preferencesDropboxSubtitle =>
      'Connect and synchronize with your Dropbox account';

  @override
  String get preferencesWebDavSubtitle =>
      'Connect Nextcloud, ownCloud, or custom WebDAV server';

  @override
  String get preferencesSyncOpenVaultsTitle => 'Sync Open Vaults Now';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'Synchronizing open vaults with storage, please wait…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'Force sync remote cloud storage with local cache';

  @override
  String get preferencesAutoLockHeader => 'Security & Auto-Lock';

  @override
  String get preferencesAutoLockTitle => 'Auto-Lock Vault';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'Timeout: $duration';
  }

  @override
  String get preferencesClipboardClearTitle => 'Clipboard Auto-Clear';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'Clear copied secrets after: $duration';
  }

  @override
  String get preferencesDataHeader => 'Data';

  @override
  String get preferencesImportExportSubtitle =>
      'Export KDBX, CSV, JSON • Import Bitwarden, LastPass, CSV';

  @override
  String get preferencesVaultHealthTitle => 'Vault Health Overview';

  @override
  String get preferencesVaultHealthSubtitle =>
      'Check weak passwords, duplicates, 2FA, and card expiry';

  @override
  String get preferencesDuplicatesTitle => 'Find & Clean Duplicates';

  @override
  String get preferencesDuplicatesSubtitle =>
      'Scan for matching logins, websites, and usernames';

  @override
  String get preferencesCategoriesTitle => 'Manage Categories';

  @override
  String get preferencesCategoriesSubtitle =>
      'Custom labels, colors, and organization';

  @override
  String get preferencesRecentlyDeletedTitle => 'Recently Deleted';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'Recycle bin • Restore or purge items';

  @override
  String get preferencesToolsHeader => 'Tools';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'Generate strong passwords and passphrases';

  @override
  String get preferencesAppearanceHeader => 'Appearance';

  @override
  String get preferencesWebsiteIconsTitle => 'Fetch website icons';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'When enabled, requests website icons from external services (Google, DuckDuckGo) using domain names in the $fieldName field.';
  }

  @override
  String get preferencesAboutTitle => 'KeyNest Password Manager';

  @override
  String get preferencesAboutSubtitle => 'Help, About, and Contact';

  @override
  String get preferencesAutoLockImmediate => 'Immediate on background';

  @override
  String get preferencesNever => 'Never';

  @override
  String get preferencesNeverNotRecommended => 'Never (Not Recommended)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes (Recommended)',
      one: '1 minute (Recommended)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds (Recommended)',
      one: '1 second (Recommended)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'Lock database when KeyNest is sent to background.';

  @override
  String get preferencesClipboardClearMessage =>
      'Automatically wipe sensitive credentials from the clipboard after copying.';

  @override
  String get preferencesCloudConnected => 'Connected';

  @override
  String get preferencesCloudConnectedSubtitle => 'Connected and ready to sync';

  @override
  String preferencesCloudConfigure(String provider) {
    return 'Configure $provider';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return 'Disconnect $provider';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return 'Are you sure you want to disconnect $provider? Your local vault files will not be deleted.';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return 'Disconnected from $provider. Your local vault was not deleted.';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return 'Connected to $provider successfully!';
  }

  @override
  String get preferencesCloudConnect => 'Connect';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'Sync Vault with $provider';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return 'Restore from $provider Backup';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return '$provider Backups (Last 5)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return 'Please unlock or open your vault first before synchronizing with $provider.';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return 'Synchronizing with $provider...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'No local backups have been created yet. Backups are created automatically before every $provider sync (keeping the last 5).';
  }

  @override
  String get preferencesNoBackupsTitle => 'No Backups Available';

  @override
  String get preferencesCloudSyncHint => 'Tap to synchronize open vault now';

  @override
  String get preferencesCloudSyncNow => 'Sync Now';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'View and restore from the last 5 automatic pre-sync backups';

  @override
  String get preferencesNoOpenVaultsTitle => 'No Open Vaults';

  @override
  String get preferencesSyncCompleted => 'Sync completed.';

  @override
  String get preferencesSyncFailed => 'Sync failed.';

  @override
  String preferencesSyncError(String error) {
    return 'Sync error: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'A snapshot is saved automatically before each sync.';

  @override
  String get preferencesBackupVaultNotOpen => 'Open its vault to restore it';

  @override
  String get preferencesRestoreBackupTitle => 'Restore Backup';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return 'Everything in \"$vault\" will be replaced with the contents of $backup. The current state is kept as a new backup.';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '\"$vault\" was restored from the backup';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'Nothing was changed. $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'Nothing was changed. The backup could not be restored: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'There are no vaults currently unlocked or open to synchronize. Please open or unlock your database first, then use this option to sync.';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: Merged updates from storage';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: Up to date';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: Error ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'All open vaults ($count) synchronized successfully!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'Sync completed with issues:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'Clear Biometric Storage?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'All vaults are locked, and you will need the master password to open them again.';

  @override
  String aboutBrowserError(String url) {
    return 'Could not open browser. Link copied: $url';
  }

  @override
  String get aboutTitle => 'About KeyNest';

  @override
  String get aboutRefreshTooltip => 'Refresh Repository Info';

  @override
  String get aboutRateLimitTitle => 'GitHub API Rate Limit';

  @override
  String get aboutRateLimitMessage =>
      'Showing cached repository details. Rate limit resets shortly.';

  @override
  String get aboutOfflineTitle => 'Offline / Cached View';

  @override
  String get aboutFooter =>
      'KeyNest • Secure KeePass Password Manager\nZero-Knowledge Architecture';

  @override
  String get aboutDescription =>
      'Free, open-source, cross-platform password manager built on the KeePass KDBX format.';

  @override
  String get aboutProjectHeader => 'Project Information';

  @override
  String get aboutRepositoryTitle => 'GitHub Repository';

  @override
  String get aboutUserGuideTitle => 'User Guide & Documentation';

  @override
  String get aboutUserGuideSubtitle => 'Read the official handbook';

  @override
  String get aboutIssuesTitle => 'Issue Tracker';

  @override
  String get aboutIssuesSubtitle => 'Report bugs and feature requests';

  @override
  String get aboutContributingTitle => 'Contribution Guidelines';

  @override
  String get aboutContributingSubtitle => 'Learn how to contribute to KeyNest';

  @override
  String get aboutReleaseHeader => 'Latest Release';

  @override
  String get aboutReleaseNoDescription =>
      'The release notes on GitHub describe what changed.';

  @override
  String get aboutReleaseNotes => 'Release Notes';

  @override
  String get aboutReleaseApk => 'APK Asset';

  @override
  String get aboutLicensesHeader => 'Open-Source Licenses';

  @override
  String get aboutProjectLicenseTitle => 'Project License';

  @override
  String get aboutPrivacyTitle => 'Privacy Policy';

  @override
  String get aboutPrivacySubtitle =>
      'What KeyNest stores and what leaves your device';

  @override
  String get aboutDependencyLicensesTitle => 'Third-Party Dependency Licenses';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'View bundled open-source package licenses';

  @override
  String get aboutSupportHeader => 'Help & Contact';

  @override
  String get aboutEmailSupportTitle => 'Email KeyNest Support';

  @override
  String get aboutSendLogsTitle => 'Send Diagnostic Logs';

  @override
  String get aboutSendLogsSubtitle =>
      'Safely prepare and share diagnostic info';

  @override
  String get aboutLoading => 'Loading KeyNest project data from GitHub...';

  @override
  String get appBarMenuThemeSelection => 'Theme Selection';

  @override
  String get appBarMenuLightTheme => 'Light Theme';

  @override
  String get appBarMenuDarkTheme => 'Dark Theme';

  @override
  String get appBarMenuSendLogs => 'Send Logs';

  @override
  String get importExportTitle => 'Import & Export';

  @override
  String get appBarMenuVaultHealth => 'Vault Health';

  @override
  String get appBarMenuFindDuplicates => 'Find Duplicates';

  @override
  String get appBarMenuSyncOpenVaults => 'Sync Open Vaults';

  @override
  String get appBarMenuSendLogsSubtitle => 'Share diagnostic logs';

  @override
  String get importExportNoVaultForImport =>
      'Please unlock or open a vault before importing.';

  @override
  String get importExportVaultUnavailable =>
      'The selected vault is no longer available.';

  @override
  String get importExportTrashSelected =>
      'Cannot import into Trash. Please select an active folder.';

  @override
  String get importExportNoVaultForExport => 'No active vault open to export.';

  @override
  String get importExportExportingKdbx =>
      'Encrypting and exporting KDBX vault...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Encrypted KDBX backup exported successfully ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'Export failed';

  @override
  String get importExportExportingCsv => 'Exporting passwords to CSV...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credentials',
      one: '1 credential',
    );
    return 'Exported $_temp0 to CSV.';
  }

  @override
  String get importExportExportingJson => 'Exporting passwords to JSON...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credentials',
      one: '1 credential',
    );
    return 'Exported $_temp0 to JSON.';
  }

  @override
  String get importExportFileTypeKdbx => 'KeePass Database';

  @override
  String importExportCredentialsTitle(String fileName) {
    return 'Enter Credentials for $fileName';
  }

  @override
  String get importExportImportingKdbx => 'Decrypting and importing KDBX...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return 'Successfully merged $_temp0 from KDBX!';
  }

  @override
  String get importExportImportFailed => 'Import failed';

  @override
  String importExportImportError(String error) {
    return 'Import error: $error';
  }

  @override
  String get importExportFileTypeCsv => 'CSV or Text File';

  @override
  String get importExportReadingCsv => 'Reading CSV file...';

  @override
  String get importExportCsvEmpty =>
      'CSV file is empty or does not have headers.';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credentials',
      one: '1 credential',
    );
    return 'Imported $_temp0 successfully!';
  }

  @override
  String get importExportJsonDocument => 'JSON Document';

  @override
  String get importExportImportingJson => 'Importing credentials from JSON...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credentials',
      one: '1 credential',
    );
    return 'Imported $_temp0 from JSON!';
  }

  @override
  String get importExportCredentialsMessage =>
      'Enter master password and/or select key file:';

  @override
  String get importExportNoKeyFile => 'No Key File Selected';

  @override
  String get importExportKeyFileSelected => 'Key File Selected';

  @override
  String get importExportRemoveKeyFile => 'Remove key file';

  @override
  String get importExportInvalidKeyFile => 'Invalid Key File';

  @override
  String get importExportFileTypeKeyFiles => 'Key Files (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'Browse';

  @override
  String get importExportUnlockAndMerge => 'Unlock & Merge';

  @override
  String get importExportExportKdbxTitle => 'Export KeePass (.kdbx)';

  @override
  String get importExportBadgeEncrypted => 'ENCRYPTED';

  @override
  String get importExportExportKdbxSubtitle =>
      'A KDBX 4.0 copy protected by a master password. The safe choice for backups.';

  @override
  String get importExportExportKdbx => 'Export KDBX';

  @override
  String get importExportExportCsvTitle => 'Export CSV Spreadsheet';

  @override
  String get importExportBadgeUnencrypted => 'UNENCRYPTED';

  @override
  String get importExportExportCsvSubtitle =>
      'Titles, logins, passwords, URLs and TOTP secrets as plain text.';

  @override
  String get importExportExportCsv => 'Export CSV';

  @override
  String get importExportExportJsonTitle => 'Export JSON Document';

  @override
  String get importExportExportJsonSubtitle =>
      'All entry fields and custom attributes as plain text.';

  @override
  String get importExportExportJson => 'Export JSON';

  @override
  String get importExportImportKdbxTitle => 'KeePass Database (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'Merge entries from another KeePass 3.x / 4.x vault into your current database.';

  @override
  String get importExportSelectKdbx => 'Select .kdbx';

  @override
  String get importExportImportCsvTitle => 'CSV Spreadsheet (.csv)';

  @override
  String get importExportBadgeUnified => 'UNIFIED IMPORT';

  @override
  String get importExportImportCsvSubtitle =>
      'Import credentials from Bitwarden, LastPass, or any CSV with Quick Import or Custom Field Mapping.';

  @override
  String get importExportImportCsv => 'Import CSV';

  @override
  String get importExportImportJsonSubtitle =>
      'Import credentials from KeyNest or Bitwarden JSON export files.';

  @override
  String get importExportImportJson => 'Import JSON';

  @override
  String get importExportProcessing => 'Processing...';

  @override
  String get csvImportVaultUnavailable =>
      'Selected vault is no longer available.';

  @override
  String get csvImportFailed => 'Import failed.';

  @override
  String get importExportRootFolder => 'Root';

  @override
  String get csvImportTitle => 'Import CSV Spreadsheet';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'Importing and encrypting entries...';

  @override
  String get csvImportDestination => 'Destination Vault';

  @override
  String get csvImportChangeDestination => 'Change';

  @override
  String get csvImportModeQuick => 'Quick Import';

  @override
  String get csvImportModeCustom => 'Custom Mapping';

  @override
  String get csvImportModeQuickHint =>
      'Quick Import automatically detects headers from Bitwarden, LastPass, KeePass, and generic CSV tables.';

  @override
  String get csvImportSwitchToCustom =>
      'Switch to Custom Mapping to choose the columns yourself.';

  @override
  String csvImportDetectedColumns(int count) {
    return 'Detected columns ($count)';
  }

  @override
  String get csvImportCustomize => 'Customize column assignments →';

  @override
  String get csvImportModeCustomHint =>
      'Manually map each column to any KeyNest field or create a custom field. Your manual selections override original column names.';

  @override
  String csvImportColumnAssignments(int count) {
    return 'Column assignments ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'Col $number';
  }

  @override
  String csvImportSample(String value) {
    return 'Sample: \"$value\"';
  }

  @override
  String get csvImportMapTo => 'Map to:';

  @override
  String get csvImportCustomFieldName => 'Custom Field Name';

  @override
  String get csvImportMapToCustom => 'Custom Field (User Defined)';

  @override
  String get csvImportMapToSkip => 'Skip (Do not import)';

  @override
  String get csvImportDuplicatesHeader => 'Duplicates';

  @override
  String get csvImportDuplicatesSkip => 'Skip duplicate entries (Recommended)';

  @override
  String get csvImportDuplicatesUpdate =>
      'Update existing entries with new values';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'Keep both (Create duplicate records)';

  @override
  String get csvImportPreviewHeader => 'Record preview';

  @override
  String get csvImportHideSecrets => 'Hide Secrets';

  @override
  String get csvImportRevealSecrets => 'Reveal Secrets';

  @override
  String get csvImportHide => 'Hide';

  @override
  String get csvImportReveal => 'Reveal';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Valid Records',
      one: '1 Valid Record',
    );
    return '$_temp0 (Sample)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Issues Found',
      one: '1 Issue Found',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords => 'No records found in CSV file.';

  @override
  String csvImportRowNumber(int number) {
    return 'Row #$number';
  }

  @override
  String get csvImportRowValid => 'Valid';

  @override
  String get csvImportRowInvalid => 'Invalid';

  @override
  String get csvImportEmptyValue => '(empty)';

  @override
  String get csvImportMappingErrorTitle =>
      'Mapping Conflict / Incomplete Mapping';

  @override
  String get csvImportButtonBusy => 'Importing...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Entries',
      one: '1 Entry',
    );
    return 'Import $_temp0';
  }

  @override
  String get mergeVaultsTitle => 'Merge KDBX Vaults';

  @override
  String get mergeVaultsMerging => 'Merging vaults...';

  @override
  String get mergeVaultsMergingDetails =>
      'Preserving folders, attachments, and entry fields';

  @override
  String get mergeVaultsDestinationHeader => 'Merge into';

  @override
  String get mergeVaultsDestinationHint =>
      'The vault that will receive all merged folders and entries.';

  @override
  String get mergeVaultsSourcesHeader => 'Merge from';

  @override
  String get mergeVaultsSourcesHint =>
      'Select the vaults whose folders and items will be merged into destination.';

  @override
  String get mergeVaultsStrategyHeader => 'When an entry exists in both';

  @override
  String get mergeVaultsStrategyHint =>
      'How to handle entries with identical titles, credentials, or folders.';

  @override
  String get mergeVaultsPreservationHeader => 'Source vaults';

  @override
  String get mergeVaultsPreservationHint =>
      'Source vaults are never modified or deleted.';

  @override
  String get mergeVaultsStart => 'Start Vault Merge';

  @override
  String get mergeVaultsInsufficientTitle => 'Open a second vault first';

  @override
  String get mergeVaultsOneOpen =>
      'Merging needs two open vaults. You have one open.';

  @override
  String get mergeVaultsNoneOpen =>
      'Merging needs two open vaults. You have none open.';

  @override
  String get mergeVaultsOpenManager => 'Open Vault Manager';

  @override
  String get mergeVaultsOverview =>
      'Copies folders, entries, attachments and protected fields from one or more vaults into another. The source vaults are not changed.';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount folders',
      one: '1 folder',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return '$selectedCount of $count selected';
  }

  @override
  String get mergeVaultsStrategySmartTitle => 'Smart Merge (Recommended)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'Skips exact duplicates. For modified entries, keeps newer revision and archives older to history.';

  @override
  String get mergeVaultsStrategyKeepTitle => 'Keep Everything (Duplicate-Safe)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'Never overwrites. Conflicting entries are cloned with \"(Merged)\" suffix so all versions exist.';

  @override
  String get mergeVaultsStrategySkipTitle => 'Skip Conflicting Entries';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'Only imports entries that do not already exist in destination vault.';

  @override
  String get mergeVaultsPreservedTitle => 'Source vaults preserved intact';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'Source KDBX files on disk remain completely unmodified.';

  @override
  String get mergeVaultsCloseSourcesTitle => 'Close source vaults after merge';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'Removes source vaults from the active session after merging into target.';

  @override
  String get mergeVaultsNoDestination => 'None';

  @override
  String get mergeVaultsSummaryTitle => 'Merge Preview Summary';

  @override
  String get mergeVaultsSummaryDestination => 'Destination:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'Source Vaults ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'None selected';

  @override
  String get mergeVaultsSummaryItems => 'Total Items to Merge:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount vaults',
      one: '1 vault',
    );
    return '$_temp0 across $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'Confirm Vault Merge';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'Merge $_temp0 into \"$vault\"?\n\nAll folder hierarchies and entries will be safely combined according to the selected strategy.';
  }

  @override
  String get mergeVaultsConfirm => 'Merge Now';

  @override
  String get mergeVaultsSuccessTitle => 'Merge Successful';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return 'Successfully merged into \"$vault\":';
  }

  @override
  String get mergeVaultsStatAdded => 'New Entries Added';

  @override
  String get mergeVaultsStatUpdated => 'Existing Entries Updated';

  @override
  String get mergeVaultsStatDuplicates => 'Duplicates Handled / Skipped';

  @override
  String get mergeVaultsStatFolders => 'Folders Created';

  @override
  String get mergeVaultsFailedTitle => 'Merge Failed';

  @override
  String get mergeVaultsFailedMessage => 'An error occurred during merge.';

  @override
  String get destinationPickerTitle => 'Select Save Destination';

  @override
  String get destinationPickerFolderName => 'Folder Name';

  @override
  String get destinationPickerNewFolder => 'New Folder';

  @override
  String get destinationPickerSubtitle =>
      'Choose the destination vault and folder';

  @override
  String get destinationPickerConfirm => 'Confirm Destination';

  @override
  String get destinationPickerRootFolder => 'Root Folder';

  @override
  String get destinationPickerSavedIn => 'Saved in';

  @override
  String get destinationPickerChange => 'Change';

  @override
  String get exportOptionsVaultEmpty =>
      'Vault has no eligible entries to export.';

  @override
  String get exportOptionsNoFolder => 'Please select a folder to export.';

  @override
  String get exportOptionsFolderEmpty =>
      'Selected folder has no eligible entries to export.';

  @override
  String get exportOptionsNoEntries =>
      'Please select at least one entry to export.';

  @override
  String get exportOptionsNoCredentials =>
      'Please set a master password or configure a key file for the exported KDBX vault.';

  @override
  String get exportOptionsPasswordMismatch =>
      'Export master password and confirmation do not match.';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'Please enter the master password for \"$vault\" to authorize unencrypted export.';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return 'Incorrect master password for \"$vault\".';
  }

  @override
  String get exportOptionsSubtitle =>
      'Configure scope, items, and export security';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'All Open Vaults ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaults',
      one: '1 vault',
    );
    return 'All Open Vaults ($_temp0 • $selectedCount selected)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault ($count selected)';
  }

  @override
  String get exportOptionsScopeHeader => 'What to export';

  @override
  String get exportOptionsScopeAllVaults => 'All Vaults';

  @override
  String get exportOptionsScopeEntireVault => 'Entire Vault';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'Folder & subfolders';

  @override
  String get exportOptionsScopeSelected => 'Selected';

  @override
  String exportOptionsChosenCount(int count) {
    return '$count chosen';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'Entries';

  @override
  String get exportOptionsSearchHint => 'Search entries...';

  @override
  String get exportOptionsNoResults => 'No entries found';

  @override
  String get exportOptionsUntitled => 'Untitled';

  @override
  String get exportOptionsUnencryptedTitle => 'This file will not be encrypted';

  @override
  String get exportOptionsUnencryptedCsv =>
      'CSV files are completely unencrypted. All usernames, passwords, and 2FA secrets will be stored in plain text readable by any application.';

  @override
  String get exportOptionsUnencryptedJson =>
      'JSON exports are stored as unencrypted plain text. Keep this file strictly in secure offline storage.';

  @override
  String get exportOptionsConfirmHeader => 'Confirm your master password';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return 'Master password of \"$vault\"';
  }

  @override
  String get exportOptionsNewPasswordHeader => 'Password for the exported file';

  @override
  String get exportOptionsNewPasswordHint =>
      'Create a new master password to encrypt the exported KDBX database. Never reuse credentials blindly.';

  @override
  String get exportOptionsNewPasswordLabel => 'New Master Password for Export';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'Confirm Export Master Password';

  @override
  String get exportOptionsShowPassword => 'Show password';

  @override
  String get exportOptionsHidePassword => 'Hide password';

  @override
  String get onboardingFactOffline => '100% Offline & Private';

  @override
  String get onboardingFactStandard => 'Open KDBX 4.0 Standard';

  @override
  String get onboardingWelcome => 'Welcome to KeyNest';

  @override
  String get onboardingIntro =>
      'A local-first password manager for KeePass vaults. Your data stays in a file you control.';

  @override
  String get onboardingSetupHeader => 'Set up your vault';

  @override
  String get onboardingCreateVault => 'Create New Vault';

  @override
  String get onboardingCreateSubtitleComputer =>
      'A new encrypted database on this computer';

  @override
  String get onboardingCreateSubtitleDevice =>
      'A new encrypted database on this device';

  @override
  String get onboardingOpenVault => 'Open Existing Vault';

  @override
  String get onboardingOpenVaultSubtitle =>
      'A .kdbx file from this device or cloud storage';

  @override
  String get onboardingCompatibility =>
      'Works with KeePass, KeePassXC and other KDBX 4.0 apps.';

  @override
  String get supportBrowserError => 'Could not open the browser.';

  @override
  String get supportContactTitle => 'Contact Support';

  @override
  String get supportContactMessage =>
      'No default email application was detected. You can reach out directly at:';

  @override
  String get supportCopyEmailTooltip => 'Copy Email';

  @override
  String get supportEmailCopied => 'Support email copied to clipboard.';

  @override
  String get supportCopyAddress => 'Copy Address';

  @override
  String get supportLogsEmailPrompt =>
      'Attached are the sanitized diagnostic logs.\nPlease describe the issue or behavior you observed below:';

  @override
  String get supportLogsEmailOpened =>
      'Email composer opened with diagnostic logs attached.';

  @override
  String get supportLogsTitle => 'Diagnostic Logs Prepared';

  @override
  String get supportLogsMessage =>
      'Diagnostic logs have been sanitized (all secrets and passwords redacted). You can copy the logs or email them to support:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'Saved file: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated => '[...truncated in preview...]';

  @override
  String get supportCopyLogs => 'Copy Logs';

  @override
  String get supportLogsCopied =>
      'Sanitized diagnostic logs copied to clipboard.';

  @override
  String get supportSendEmail => 'Send via Email';

  @override
  String get supportEmailClientError =>
      'Could not open email client. Logs copied to clipboard.';

  @override
  String get manageCategoriesTitle => 'Manage Categories';

  @override
  String manageCategoriesCreated(String name) {
    return 'Category \"$name\" created.';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'Category \"$name\" updated.';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'This category currently contains $_temp0.\n\nItems will be automatically reassigned to \"$targetCategory\" so no credentials are lost.';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'Are you sure you want to delete this custom category?';

  @override
  String get manageCategoriesMoveAndDelete => 'Move & Delete';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'Category \"$name\" deleted. $_temp0 moved to $targetCategory.';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'Category \"$name\" deleted.';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'No vault open';

  @override
  String get manageCategoriesNoVaultMessage =>
      'Open or unlock a vault to manage its categories.';

  @override
  String get manageCategoriesSortByName => 'Sort by Name';

  @override
  String get manageCategoriesSortByItemCount => 'Sort by Item Count';

  @override
  String get manageCategoriesNewCategory => 'New Category';

  @override
  String get manageCategoriesSearchHint => 'Search categories...';

  @override
  String get manageCategoriesFilterAll => 'All';

  @override
  String get manageCategoriesFilterCustom => 'Custom';

  @override
  String get manageCategoriesFilterDefault => 'Default';

  @override
  String get manageCategoriesFilterWithItems => 'With Items';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return '$categoryCount categories, $customCount custom, $itemCount items';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return 'No categories matching \"$query\"';
  }

  @override
  String get manageCategoriesNoneInFilter => 'No categories in this filter';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items, custom',
      one: '1 item, custom',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'Edit Category';

  @override
  String get manageCategoriesDeleteCategory => 'Delete Category';

  @override
  String categoryDetailMovedItem(String category) {
    return 'Moved item to \"$category\".';
  }

  @override
  String get categoryDetailAddItem => 'Add Item';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credentials assigned',
      one: '1 credential assigned',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'No items in this category';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'Add items to \"$category\" to organize your vault.';
  }

  @override
  String get categoryDetailAddFirstItem => 'Add First Item';

  @override
  String get categoryDetailUntitled => 'Untitled';

  @override
  String get categoryDetailOpenDetails => 'Open Details';

  @override
  String get categoryDetailMoveToCategory => 'Move to Category';

  @override
  String get categoryDetailRemoveFromCategory => 'Remove from Category';

  @override
  String get recentlyDeletedTitle => 'Recently Deleted';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'Empty Trash?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all $count items',
      one: '1 item',
    );
    return 'Permanently delete $_temp0? This action cannot be undone.';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'Empty Trash';

  @override
  String get recentlyDeletedTrashEmptied => 'Trash emptied permanently.';

  @override
  String get recentlyDeletedEmptyButton => 'Empty';

  @override
  String get recentlyDeletedPlaceholderTitle => 'Trash is Empty';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'Deleted items stay here until you remove them for good.';

  @override
  String get recentlyDeletedRestored => 'Restored credential!';

  @override
  String get recentlyDeletedDeleteTitle => 'Delete Permanently?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return 'Permanently delete \"$title\"? This cannot be undone.';
  }

  @override
  String get recentlyDeletedItemDeleted => 'Item permanently deleted.';

  @override
  String get archivedTitle => 'Archived';

  @override
  String get archivedEmptyTitle => 'No Archived Items';

  @override
  String get archivedEmptyMessage =>
      'Archive items you no longer use to keep your vault tidy.';

  @override
  String get archivedUnarchived => 'Unarchived credential!';

  @override
  String get archivedUnarchiveAction => 'Unarchive';

  @override
  String get receiveItemTitle => 'Receive Item';

  @override
  String get receiveItemDescription =>
      'Scan a QR code from another KeyNest device or paste a shared credential payload.';

  @override
  String get receiveItemPasteLabel => 'Or Paste Share Code';

  @override
  String get receiveItemImportButton => 'Import Code';

  @override
  String get receiveItemErrorEmpty =>
      'Please scan a QR code or paste a share code first.';

  @override
  String get receiveItemErrorNoVault =>
      'No unlocked vault is open. Please unlock a vault first.';

  @override
  String get receiveItemErrorInvalidOtp =>
      'Invalid or unsupported otpauth:// URI (only time-based TOTP is supported).';

  @override
  String get receiveItemErrorMalformedLink => 'Malformed keynest://share link.';

  @override
  String get receiveItemErrorNoData =>
      'keynest://share link does not contain any credential data.';

  @override
  String get receiveItemErrorUnrecognized =>
      'Unrecognized share payload. Supported formats: keynest://share/..., otpauth://totp/..., or JSON.';

  @override
  String get receiveItemErrorCredentialImport =>
      'Failed to import shared credential.';

  @override
  String receiveItemErrorImport(String error) {
    return 'Failed to import shared item: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return 'Imported 2FA item \"$title\".';
  }

  @override
  String get receiveItemImported => 'Shared credential imported.';

  @override
  String get homeTabSecrets => 'Secrets';

  @override
  String get homeTabRecords => 'Records';

  @override
  String get homeTabCards => 'Cards';

  @override
  String get homeTabNotes => 'Notes';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'Add item';

  @override
  String get homeSwitchVault => 'Switch vault';

  @override
  String get homeManageVaults => 'Manage Vaults';

  @override
  String get homeLockVault => 'Lock Vault';

  @override
  String get mainAllVaults => 'All vaults';

  @override
  String mainSearchVaultHint(String vault) {
    return 'Search $vault';
  }

  @override
  String get mainSearchAllVaultsHint => 'Search All vaults';

  @override
  String get mainForward => 'Forward';

  @override
  String get mainNewItem => 'New Item';

  @override
  String get mainNewItemShortcut => 'New Item (Ctrl+N)';

  @override
  String get mainNewItemButton => 'New item';

  @override
  String get mainMoreActions => 'More actions';

  @override
  String get mainFilterByCategory => 'Filter by category';

  @override
  String get mainShowAllItems => 'Show all items';

  @override
  String get mainShowFavoritesOnly => 'Show favorites only';

  @override
  String get mainClearFilter => 'Clear filter';

  @override
  String get mainSortEntriesBy => 'Sort entries by';

  @override
  String get mainEmptyAddRecord => 'Add Record';

  @override
  String get mainEmptyAddCard => 'Add Card';

  @override
  String get mainEmptyAddNote => 'Add Note';

  @override
  String get mainEmptyAdd2fa => 'Add 2FA Code';

  @override
  String get mainEmptySelectRecord =>
      'Select a record from the list to view or edit details';

  @override
  String get mainEmptySelectCard =>
      'Select a card from the list to view or edit details';

  @override
  String get mainEmptySelectNote =>
      'Select a note from the list to view or edit details';

  @override
  String get mainEmptySelect2fa =>
      'Select a 2FA account from the list to view or edit details';

  @override
  String get mainEmptySelectItem =>
      'Select an item from the list to view or edit details';

  @override
  String get mainClearSearch => 'Clear search';

  @override
  String get navRailTooltipSecrets => 'Secrets / Passwords (Ctrl+1)';

  @override
  String get navRailTooltipRecords => 'Personal Records & IDs (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'Payment Cards (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'Encrypted Notes (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'Authenticator Codes (Ctrl+5)';

  @override
  String get navRailFolders => 'Folders';

  @override
  String get navRailVaults => 'Vaults';

  @override
  String get navRailLock => 'Lock';

  @override
  String get topChipsSortNameAscending => 'Sort: A-Z';

  @override
  String get topChipsSortNameDescending => 'Sort: Z-A';

  @override
  String get topChipsSortModified => 'Sort: Modified';

  @override
  String get topChipsSortCreated => 'Sort: Created';

  @override
  String get topChipsSelectVault => 'Select Vault';

  @override
  String get topChipsSelectVaultSubtitle =>
      'Switch active database or view all';

  @override
  String get topChipsAllVaultItems => 'All Vault Items';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'Displays items from all opened vaults ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'Sort Vault Items';

  @override
  String get topChipsSortByTitleAscending => 'Title (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'Alphabetical order';

  @override
  String get topChipsSortByTitleDescending => 'Title (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'Reverse alphabetical order';

  @override
  String get topChipsSortByDateModified => 'Date Modified';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'Recently updated items first';

  @override
  String get topChipsSortByDateCreated => 'Date Created';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'Newest items first';

  @override
  String get topChipsFavorites => 'Favorites';

  @override
  String get topChipsClearCategory => 'Clear category';

  @override
  String get headerFoldersAndGroups => 'Folders & Groups';

  @override
  String get searchBarHint => 'Search vault...';

  @override
  String get searchBarSortItems => 'Sort items';

  @override
  String get searchBarListView => 'List view';

  @override
  String get searchBarGridView => 'Grid view';

  @override
  String get categoryPickerFilterTitle => 'Filter by Category';

  @override
  String get categoryPickerChooseTitle => 'Choose a Category';

  @override
  String get categoryPickerAll => 'All';

  @override
  String get categoryEditorNewTitle => 'New Custom Category';

  @override
  String get categoryEditorName => 'Category Name';

  @override
  String get categoryEditorEditing => 'Editing Category';

  @override
  String get categoryEditorPreview => 'Live Preview';

  @override
  String get categoryEditorBuiltInHelp => 'Built-in categories keep their name';

  @override
  String get categoryEditorNameHint => 'e.g., Gaming, Crypto, Taxes';

  @override
  String get categoryEditorColor => 'Category Color';

  @override
  String get categoryEditorIcon => 'Category Icon';

  @override
  String get categoryEditorNameMissing => 'Enter a name';

  @override
  String get categoryEditorNameTaken => 'This category already exists';

  @override
  String get categoryEditorSaveChanges => 'Save Changes';

  @override
  String get categoryEditorCreate => 'Create Category';

  @override
  String get duplicateWarningUntitled => 'Untitled Item';

  @override
  String get duplicateWarningTitle => 'Potential Duplicate';

  @override
  String get duplicateWarningSubtitle =>
      'An entry with matching details already exists';

  @override
  String duplicateWarningUsername(String username) {
    return 'Username: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'Open Existing Entry';

  @override
  String get duplicateWarningSaveAnyway => 'Save as New Item Anyway';

  @override
  String get duplicateWarningKeepEditing => 'Keep Editing';

  @override
  String get emptyStateAddPassword => 'Add Password';

  @override
  String get emptyStateAddRecord => 'Add record';

  @override
  String get emptyStateAddCard => 'Add card';

  @override
  String get emptyStateAddNote => 'Add note';

  @override
  String get emptyStateAdd2fa => 'Add 2FA account';

  @override
  String get emptyStateDesktopSubtitle => 'Items will appear here once added';

  @override
  String get emptyStateNoItems => 'No items';

  @override
  String get emptyStateItemsTitle => 'Your vault is empty';

  @override
  String get emptyStateItemsSubtitle =>
      'Save a password and it will show up here.';

  @override
  String get emptyStateNoRecords => 'No records';

  @override
  String get emptyStateRecordsTitle => 'No records yet';

  @override
  String get emptyStateRecordsSubtitle =>
      'Passports, licences, bank accounts and memberships.';

  @override
  String get emptyStateNoCards => 'No cards';

  @override
  String get emptyStateCardsTitle => 'Your wallet, secured';

  @override
  String get emptyStateCardsSubtitle =>
      'Save a credit or debit card to use at checkout.';

  @override
  String get emptyStateNoNotes => 'No notes';

  @override
  String get emptyStateNotesTitle => 'A safe place for your notes';

  @override
  String get emptyStateNotesSubtitle =>
      'Recovery codes, door codes, anything private.';

  @override
  String get emptyStateNo2fa => 'No 2FA accounts';

  @override
  String get emptyState2faTitle => 'No 2FA accounts yet';

  @override
  String get emptyState2faSubtitle =>
      'Scan a QR code or enter a key to get sign-in codes here.';

  @override
  String get popupMenuDismiss => 'Dismiss';

  @override
  String get totpTileLabel => 'One-time password';

  @override
  String get totpTileReveal => 'Reveal TOTP';

  @override
  String get totpTileHide => 'Hide TOTP';

  @override
  String get totpTileDeleteField => 'Delete field';

  @override
  String duplicatesScanFailed(String error) {
    return 'Scan failed: $error';
  }

  @override
  String get duplicatesDeleteTitle => 'Delete Duplicate?';

  @override
  String duplicatesDeleteBody(String title) {
    return 'Move \"$title\" to the Recycle Bin?';
  }

  @override
  String get duplicatesItemFallback => 'Item';

  @override
  String get duplicatesMoveToTrash => 'Move to Trash';

  @override
  String get duplicatesMovedToTrash => 'Moved duplicate to Trash';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'Failed to delete duplicate: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Duplicates?',
      one: 'Delete 1 Duplicate?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count selected duplicate items to the Recycle Bin?',
      one: 'Move 1 selected duplicate item to the Recycle Bin?',
    );
    return '$_temp0\n\nPrimary credentials will remain completely safe and untouched.';
  }

  @override
  String get duplicatesBatchAction => 'Delete Duplicates';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count duplicates to Trash',
      one: 'Moved 1 duplicate to Trash',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'Failed to delete duplicates: $error';
  }

  @override
  String get duplicatesMergeTitle => 'Merge Items?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return 'Merge \"$duplicate\" into \"$primary\". Unique notes and custom fields will be copied to the primary item, and the duplicate will be moved to Trash.';
  }

  @override
  String get duplicatesDuplicateFallback => 'Duplicate';

  @override
  String get duplicatesPrimaryFallback => 'Primary';

  @override
  String get duplicatesMergeAction => 'Merge Items';

  @override
  String get duplicatesMerged => 'Merged successfully!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'Failed to merge: $error';
  }

  @override
  String get duplicatesTitle => 'Find Duplicates';

  @override
  String get duplicatesNoVault => 'No active vault open.';

  @override
  String duplicatesVaultFallback(int number) {
    return 'Vault $number';
  }

  @override
  String get duplicatesDeleteAll => 'Delete All Duplicates';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete All $count Duplicates?',
      one: 'Delete 1 Duplicate?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'Delete Selected ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Selected Duplicates?',
      one: 'Delete 1 Selected Duplicate?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'Scanning vault for duplicates ($percent%)...';
  }

  @override
  String get duplicatesScanning => 'Scanning vault for duplicates...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other: '$groupCount Duplicate Groups ($duplicateCount Total Duplicates)',
      one: '1 Duplicate Group ($duplicateCount Total Duplicates)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'Select duplicates to remove them in batch or delete all duplicates at once while preserving primary entries.';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'Delete All Duplicates ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'No Duplicates Found';

  @override
  String get duplicatesEmptyMessage =>
      'Every entry in this vault has its own login and website.';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'Delete Group';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duplicates',
      one: '1 Duplicate',
    );
    return 'Delete $_temp0 in Group?';
  }

  @override
  String get duplicatesPrimaryKept => 'Primary (Kept)';

  @override
  String get duplicatesViewPrimary => 'View Primary Item';

  @override
  String get duplicatesMergeIntoPrimary => 'Merge into Primary';

  @override
  String get duplicatesDeleteTooltip => 'Delete Duplicate';

  @override
  String get vaultHealthNoPassword => 'No Password';

  @override
  String get vaultHealthVeryWeak => 'Very Weak';

  @override
  String get vaultHealthWeak => 'Weak';

  @override
  String get vaultHealthFair => 'Fair';

  @override
  String get vaultHealthRatingStrong => 'Strong Health';

  @override
  String get vaultHealthRatingModerate => 'Moderate Health';

  @override
  String get vaultHealthRatingAttention => 'Needs Attention';

  @override
  String get vaultHealthRatingAction => 'Action Recommended';

  @override
  String get vaultHealthTitle => 'Vault Health Overview';

  @override
  String get vaultHealthRescan => 'Rescan Vault';

  @override
  String get vaultHealthNoVaultTitle => 'No vault open.';

  @override
  String get vaultHealthNoVaultMessage =>
      'Open a vault to check its passwords, codes and cards.';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'Analyzing vault security ($percent%)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'No data available';

  @override
  String get vaultHealthNoDataMessage =>
      'Use the button at the top to check the vault again.';

  @override
  String get vaultHealthWeakTitle => 'Weak Passwords';

  @override
  String get vaultHealthWeakNone => 'All passwords meet strength criteria';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passwords are easy to guess',
      one: '1 password is easy to guess',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'No username';

  @override
  String get vaultHealthReusedTitle => 'Reused Passwords';

  @override
  String get vaultHealthReusedNone => 'No shared passwords detected';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count password sets',
      one: '1 password set',
    );
    return '$_temp0 shared across multiple accounts';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'Open Duplicate Cleaner';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'Reused ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle => 'Missing Two-Factor (2FA)';

  @override
  String get vaultHealthMissing2faNone =>
      'All logins have active TOTP / 2FA protection';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0 without one-time codes';
  }

  @override
  String get vaultHealthNo2faBadge => 'No 2FA';

  @override
  String get vaultHealthExpiredTitle => 'Expired Payment Cards';

  @override
  String get vaultHealthExpiredNone => 'No expired credit or debit cards';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards passed their expiration date',
      one: '1 card passed its expiration date',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'Payment Card';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • Exp: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'Exp: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'Expired';

  @override
  String vaultHealthNoIssues(int total) {
    return 'No security issues found across $total items.';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of $total items need attention.',
      one: '1 of $total items needs attention.',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'Collapse';

  @override
  String get vaultHealthExpand => 'Expand';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'Search cards...';

  @override
  String get cardsTabCredit => 'Credit';

  @override
  String get cardsTabDebit => 'Debit';

  @override
  String cardsTabNoMatch(String query) {
    return 'No cards found matching \"$query\"';
  }

  @override
  String get cardsTabNoFavorites => 'No favorite cards found';

  @override
  String get cardsTabNoCards => 'No cards found';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '1 card',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'Search notes...';

  @override
  String notesTabNoMatch(String query) {
    return 'No notes found matching \"$query\"';
  }

  @override
  String get notesTabNoFavorites => 'No favorite notes found';

  @override
  String get notesTabNoNotes => 'No notes found';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'Untitled Note';

  @override
  String get notesTabNoContent => 'No content';

  @override
  String get recordsTabSearchHint => 'Search records...';

  @override
  String recordsTabNoMatch(String query) {
    return 'No records found for \"$query\"';
  }

  @override
  String get recordsTabNoFavorites => 'No favorite records found';

  @override
  String get recordsTabNoRecords => 'No records found';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'Add Two-Factor Account';

  @override
  String get authenticatorScanSubtitle => 'Scan standard TOTP QR code';

  @override
  String get authenticatorEnterManually => 'Enter Key Manually';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'Input secret key and account details';

  @override
  String get authenticatorScanTitle => 'Scan TOTP QR Code';

  @override
  String get authenticatorInvalidQrCode =>
      'Not a valid TOTP QR code. Align a TOTP QR code within the frame.';

  @override
  String get authenticatorScanNotParsed =>
      'Scanned code could not be fully parsed. You can edit the fields manually.';

  @override
  String get authenticatorSearchHint => 'Search 2FA accounts...';

  @override
  String get authenticatorAddAccount => 'Add Account';

  @override
  String authenticatorNoMatch(String query) {
    return 'No 2FA accounts found for \"$query\"';
  }

  @override
  String get authenticatorNoFavorites => 'No favorite 2FA accounts found';

  @override
  String get authenticatorNoAccounts => 'No 2FA accounts found';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => '2FA Account';

  @override
  String get authenticatorOtpCodeLabel => 'OTP code';

  @override
  String get authenticatorViewDetails => 'View details';

  @override
  String get authenticatorEditEntry => 'Edit entry';

  @override
  String get groupListNewGroup => 'New group';

  @override
  String get groupListMoreOptions => 'More options';

  @override
  String get groupEditFolderIcon => 'Folder Glyph / Icon';

  @override
  String get groupEditNameRequired => 'Folder name is required';

  @override
  String get passwordListCopyTo => 'Copy to';

  @override
  String get passwordListMoveTo => 'Move to';

  @override
  String get passwordListFolderFallback => 'folder';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items copied to \"$folder\" in $vault.',
      one: '1 item copied to \"$folder\" in $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'Failed to copy items: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items moved to \"$folder\" in $vault.',
      one: '1 item moved to \"$folder\" in $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'Failed to move items: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Permanently Delete $count Entries?',
      one: 'Permanently Delete 1 Entry?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Entries?',
      one: 'Delete 1 Entry?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Are you sure you want to permanently delete $count selected items? This action cannot be undone.',
      one:
          'Are you sure you want to permanently delete 1 selected item? This action cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Are you sure you want to delete $count selected items? They will be moved to the Recycle Bin (or permanently deleted if recycle bin is disabled).',
      one:
          'Are you sure you want to delete 1 selected item? They will be moved to the Recycle Bin (or permanently deleted if recycle bin is disabled).',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items permanently deleted.',
      one: '1 item permanently deleted.',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items deleted.',
      one: '1 item deleted.',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'Failed to delete items: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return '$count Selected';
  }

  @override
  String get passwordListUpOneFolder => 'Up one folder';

  @override
  String get passwordListFolderOptions => 'Folder options';

  @override
  String get passwordListRenameFolder => 'Rename Folder';

  @override
  String get passwordListAddSubfolder => 'Add Subfolder';

  @override
  String get passwordListDeleteFolder => 'Delete Folder';

  @override
  String get passwordListFolderName => 'Folder Name';

  @override
  String passwordListFolderRenamed(String name) {
    return 'Renamed folder to \"$name\".';
  }

  @override
  String get passwordListErrorTitle => 'Error';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'Failed to rename folder: $error';
  }

  @override
  String get passwordListNewSubfolder => 'New Subfolder';

  @override
  String get passwordListFolderNameHint => 'e.g. Work, Banking, Social';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'Created subfolder \"$name\".';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'Failed to create subfolder: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'Permanently Delete Folder?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return 'Permanently delete folder \"$folder\" and all its items?\n\nThis action cannot be undone.';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'Permanently deleted folder \"$folder\".';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'Failed to delete folder: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'Delete Folder?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return 'Delete folder \"$folder\" and move its contents to Trash?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'Moved folder \"$folder\" to Trash.';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount entries',
      one: '1 entry',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subfolders',
      one: '1 subfolder',
    );
    return 'Are you sure you want to permanently delete all items in the Trash ($_temp0, $_temp1)?\n\nThis action cannot be undone.';
  }

  @override
  String get passwordListTrashEmptied => 'Trash emptied successfully.';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'Failed to empty trash: $error';
  }

  @override
  String get passwordListFolderEmpty => 'Empty';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount items',
      one: '1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subfolders',
      one: '1 subfolder',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'Trash is empty.';

  @override
  String get passwordListNoMatch => 'No matching secrets found';

  @override
  String get passwordListFolderIsEmpty => 'This folder is empty';

  @override
  String get passwordListAddEntry => 'Add Entry';

  @override
  String get passwordListSecureNote => 'Secure Note';

  @override
  String get passwordListAuthenticator => '2FA Authenticator';

  @override
  String get passwordListAuthenticatorCode => 'Authenticator Code';

  @override
  String get passwordListRemoveFromFavorites => 'Remove from favorites';

  @override
  String get passwordListAddToFavorites => 'Add to favorites';

  @override
  String get passwordListCopyPassword => 'Copy password';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'Failed to save favorite: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'Move to Folder';

  @override
  String get itemDetailDuplicate => 'Duplicate';

  @override
  String get itemDetailHistory => 'History';

  @override
  String itemDetailHistoryCount(int count) {
    return 'History ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return 'Placed in \"$folder\"';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return 'Duplicated \"$title\" into $vault » $folder';
  }

  @override
  String get itemDetailDiscardTitle => 'Discard Changes?';

  @override
  String get itemDetailDiscardAction => 'Discard';

  @override
  String get itemDetailKeepEditing => 'Keep Editing';

  @override
  String get itemDetailAttachments => 'Attachments';

  @override
  String get itemDetailMoreDetails => 'More details';

  @override
  String get itemDetailScanTotpTitle => 'Scan TOTP QR Code';

  @override
  String get itemDetailTotpSecretMissing => 'Please enter a secret key';

  @override
  String get itemDetailTotpDigits => 'Digits';

  @override
  String get itemDetailTotpAlgorithm => 'Algorithm';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (Default)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'Move to another folder';

  @override
  String get itemDetailRemoveFavorite => 'Remove from Favorites';

  @override
  String get itemDetailAddFavorite => 'Add to Favorites';

  @override
  String get itemDetailShowValue => 'Show value';

  @override
  String get itemDetailHideValue => 'Hide value';

  @override
  String get itemDetailYes => 'Yes';

  @override
  String get itemDetailNo => 'No';

  @override
  String get itemDetailTags => 'Tags';

  @override
  String itemDetailLastModified(String date) {
    return 'Last modified $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'Created $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'View history ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'Changes saved';

  @override
  String get entryDetailsFallbackName => 'Entry';

  @override
  String get entryDetailsDeleteTitle => 'Delete Entry';

  @override
  String get entryDetailsDeleteConfirm =>
      'Are you sure you want to delete this entry?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'Are you sure you want to permanently delete this entry? This action cannot be undone.';

  @override
  String get entryDetailsDeletedPermanently => 'Entry permanently deleted.';

  @override
  String get entryDetailsTitleRequiredMessage => 'Title is required.';

  @override
  String get entryDetailsTitleRequired => 'Title is required';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'At least one of Username or Email is required.';

  @override
  String get entryDetailsSelection => 'Selection';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'Field \"$fieldName\" already exists.';
  }

  @override
  String get entryDetailsProtected => 'Protected';

  @override
  String get entryDetailsDeleteFieldTitle => 'Delete Field';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'Are you sure you want to delete \"$fieldName\"?';
  }

  @override
  String get entryDetailsPasswordHistory => 'Password History';

  @override
  String get entryDetailsPickDate => 'Tap to pick date (YYYY-MM-DD)';

  @override
  String get entryDetailsSwitchEnabled => 'Enabled';

  @override
  String get entryDetailsSwitchDisabled => 'Disabled';

  @override
  String get entryDetailsSwitchOn => 'ON';

  @override
  String get entryDetailsSwitchOff => 'OFF';

  @override
  String get entryDetailsOtpNoData => 'OTP Field contains no data.';

  @override
  String get entryDetailsOtpUnknownFormat => 'Unknown format for OTP';

  @override
  String get entryDetailsOtpCode => 'OTP code';

  @override
  String get entryDetailsRawOtpSecret => 'Raw OTP Secret';

  @override
  String get entryDetailsEditTotp => 'Edit TOTP Settings';

  @override
  String get entryDetailsTotpSecretLabel => 'Secret Key or otpauth:// URI';

  @override
  String get entryDetailsTotpInvalidUri => 'Invalid otpauth:// URI';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'Only time-based TOTP URIs (otpauth://totp/...) are supported';

  @override
  String get entryDetailsTotpMissingSecret =>
      'Missing secret parameter in otpauth:// URI';

  @override
  String get entryDetailsTotpPeriodSeconds => 'Period (s)';

  @override
  String get entryDetailsTotpInvalidNumber => 'Invalid';

  @override
  String get entryDetailsTotpProtectHint =>
      'Keep TOTP masked with dots in view mode until revealed';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return 'Add $fieldName';
  }

  @override
  String get entryDetailsHideField => 'Hide field';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'Generate Password ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'Open URL ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'Untitled Item';

  @override
  String get entryDetailsEmail => 'Email';

  @override
  String get entryDetailsOpenWebsite => 'Open website';

  @override
  String get entryDetailsCopyPassword => 'Copy password';

  @override
  String get entryDetailsCopyUsername => 'Copy username';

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
        'note': 'Note History',
        'card': 'Card Number History',
        'other': 'Password History',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'No Previous Notes',
        'card': 'No Previous Card Numbers',
        'other': 'No Previous Passwords',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'Previous versions are kept whenever this item is changed.';

  @override
  String get passwordHistoryUnknownDate => 'Unknown date';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(empty)';

  @override
  String get passwordHistoryHide => 'Hide';

  @override
  String get passwordHistoryReveal => 'Reveal';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Historical Note',
        'card': 'Historical Card Number',
        'other': 'Historical Password',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restore This Note',
        'card': 'Restore This Card Number',
        'other': 'Restore This Password',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restore Note?',
        'card': 'Restore Card Number?',
        'other': 'Restore Password?',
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
            'Your current note will be archived to history, and this version will be restored in its place.',
        'card':
            'Your current card number will be archived to history, and this version will be restored in its place.',
        'other':
            'Your current password will be archived to history, and this version will be restored in its place.',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Note restored successfully!',
        'card': 'Card Number restored successfully!',
        'other': 'Password restored successfully!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Failed to restore note: $error',
        'card': 'Failed to restore card number: $error',
        'other': 'Failed to restore password: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'Note';

  @override
  String get noteDetailsDiscardConfirm =>
      'You have unsaved changes that will be lost. Discard them?';

  @override
  String get noteDetailsTitleRequired => 'Note title is required.';

  @override
  String get noteDetailsContentRequired => 'Note content is required.';

  @override
  String get noteDetailsSaved => 'Note saved to encrypted vault';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'Error saving note: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'Please save the note before adding attachments.';

  @override
  String noteDetailsAttached(String fileName) {
    return 'Attached \"$fileName\"';
  }

  @override
  String get noteDetailsNewTitle => 'New Note';

  @override
  String get noteDetailsEditTitle => 'Edit Note';

  @override
  String get noteDetailsDeleteTitle => 'Delete Note';

  @override
  String get noteDetailsDeleteConfirm =>
      'Are you sure you want to delete this note?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'Are you sure you want to permanently delete this note? This action cannot be undone.';

  @override
  String get noteDetailsDeletedPermanently => 'Note permanently deleted';

  @override
  String get noteDetailsDeleted => 'Note deleted successfully';

  @override
  String get noteDetailsUntitled => 'Untitled Note';

  @override
  String get noteDetailsKind => 'Secure note';

  @override
  String get noteDetailsContentLabel => 'Note content';

  @override
  String get noteDetailsReveal => 'Reveal note';

  @override
  String get noteDetailsHide => 'Hide note';

  @override
  String get noteDetailsEmpty => 'This note is empty.';

  @override
  String get noteDetailsAttachFile => 'Attach file';

  @override
  String get noteDetailsTitleHint => 'Recovery codes, door code';

  @override
  String get noteDetailsBodyHint => 'Write your note';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'Remove attachment';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'Remove Attachment';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return 'Remove \"$fileName\" from note?';
  }

  @override
  String get noteDetailsAddFile => 'Add File';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'Save the note first to attach files.';

  @override
  String get cardDetailsFallbackName => 'Card';

  @override
  String get cardDetailsUntitled => 'Card Details';

  @override
  String get cardDetailsDeleteTitle => 'Delete Card';

  @override
  String get cardDetailsDeleteConfirm =>
      'Are you sure you want to delete this payment card?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'Are you sure you want to permanently delete this card? This action cannot be undone.';

  @override
  String get cardDetailsDeletedPermanently => 'Card permanently deleted';

  @override
  String get cardDetailsDeleted => 'Card deleted successfully';

  @override
  String get cardDetailsKind => 'Payment card';

  @override
  String get cardDetailsCardholder => 'Cardholder';

  @override
  String get cardDetailsNotSpecified => 'Not specified';

  @override
  String get cardDetailsNumber => 'Card number';

  @override
  String get cardDetailsExpires => 'Expires';

  @override
  String get cardDetailsSecurityCode => 'Security code';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'Card Number';

  @override
  String get paymentCardType => 'Card type';

  @override
  String get paymentCardNetwork => 'Network';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/YY';

  @override
  String get paymentCardHolderPlaceholder => 'CARDHOLDER NAME';

  @override
  String get addPaymentCardDiscardConfirm =>
      'You have unsaved card changes that will be lost. Discard them?';

  @override
  String get addPaymentCardNoVault => 'No vault selected to save card.';

  @override
  String get addPaymentCardHolderRequired => 'Cardholder name is required.';

  @override
  String get addPaymentCardNumberRequired => 'Card number is required.';

  @override
  String get addPaymentCardNumberInvalid =>
      'Card number must be 13 to 19 digits.';

  @override
  String get addPaymentCardExpiryRequired => 'Expiration date is required.';

  @override
  String get addPaymentCardExpiryInvalid =>
      'Invalid expiration date format (MM/YY expected).';

  @override
  String get addPaymentCardExpired => 'Card has expired.';

  @override
  String get addPaymentCardCvcRequired => 'CVC is required.';

  @override
  String get addPaymentCardCvcInvalid =>
      'CVC must be a valid 3 or 4-digit code.';

  @override
  String get addPaymentCardSaved => 'Card saved securely to vault';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'Failed to save card: $error';
  }

  @override
  String get addPaymentCardExpiry => 'Expiry Date';

  @override
  String get addPaymentCardPreviousYear => 'Previous year';

  @override
  String get addPaymentCardNextYear => 'Next year';

  @override
  String get addPaymentCardTitle => 'Add Card';

  @override
  String get addPaymentCardEditTitle => 'Edit Card';

  @override
  String get addPaymentCardSelectExpiry => 'Select Expiry Date';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 digits';

  @override
  String get addPaymentCardTitleLabel => 'Card Title (Optional)';

  @override
  String get addPaymentCardTitleHint => 'e.g. Personal Amex, Travel Visa';

  @override
  String get addPaymentCardHolder => 'Cardholder Name';

  @override
  String get addPaymentCardHolderHint => 'Name on card';

  @override
  String get addPaymentCardNumberHint => '13 to 19 digits';

  @override
  String get addPaymentCardPin => 'Card PIN (optional)';

  @override
  String get addPaymentCardGeneratePin => 'Generate Random PIN';

  @override
  String get addPaymentCardPinHint => '4 to 6 digits';

  @override
  String get addPaymentCardNotes => 'Notes (Optional)';

  @override
  String get addPaymentCardNotesHint =>
      'Billing address, customer support number, etc.';

  @override
  String get addPaymentCardAppearance => 'Appearance';

  @override
  String get addPaymentCardColor => 'Card colour';

  @override
  String get addPaymentCardSecondaryColor => 'Secondary colour';

  @override
  String get addPaymentCardGradient => 'Gradient';

  @override
  String get addPaymentCardGradientDiagonal => 'Diagonal';

  @override
  String get addPaymentCardGradientHorizontal => 'Horizontal';

  @override
  String get addPaymentCardGradientVertical => 'Vertical';

  @override
  String get addPaymentCardFinish => 'Finish';

  @override
  String get addPaymentCardFinishMatte => 'Matte';

  @override
  String get addPaymentCardFinishMetal => 'Metal';

  @override
  String get addPaymentCardFinishPlastic => 'Plastic';

  @override
  String get addPaymentCardOrientation => 'Orientation';

  @override
  String get addPaymentCardLandscape => 'Landscape';

  @override
  String get addPaymentCardPortrait => 'Portrait';

  @override
  String get addPaymentCardNamePosition => 'Name position';

  @override
  String get addPaymentCardNameLeft => 'Left';

  @override
  String get addPaymentCardNameCenter => 'Center';

  @override
  String get addPaymentCardNameRight => 'Right';

  @override
  String get addPaymentCardSave => 'Save Card';

  @override
  String get addPaymentCardMonthJan => 'Jan';

  @override
  String get addPaymentCardMonthFeb => 'Feb';

  @override
  String get addPaymentCardMonthMar => 'Mar';

  @override
  String get addPaymentCardMonthApr => 'Apr';

  @override
  String get addPaymentCardMonthMay => 'May';

  @override
  String get addPaymentCardMonthJun => 'Jun';

  @override
  String get addPaymentCardMonthJul => 'Jul';

  @override
  String get addPaymentCardMonthAug => 'Aug';

  @override
  String get addPaymentCardMonthSep => 'Sep';

  @override
  String get addPaymentCardMonthOct => 'Oct';

  @override
  String get addPaymentCardMonthNov => 'Nov';

  @override
  String get addPaymentCardMonthDec => 'Dec';

  @override
  String get addTwoFactorTitle => 'Add 2FA Account';

  @override
  String get addTwoFactorPaste => 'Paste Key / URI';

  @override
  String get addTwoFactorScanInvalid =>
      'Not a valid TOTP QR code. Align a TOTP QR code within the frame.';

  @override
  String get addTwoFactorScanned =>
      'QR Code scanned and populated successfully';

  @override
  String get addTwoFactorScanUnsupported =>
      'Scanned code is not a supported TOTP format';

  @override
  String get addTwoFactorClipboardEmpty => 'Clipboard is empty';

  @override
  String get addTwoFactorPasted => 'Pasted TOTP data successfully';

  @override
  String get addTwoFactorClipboardInvalid =>
      'Clipboard does not contain valid TOTP data';

  @override
  String get addTwoFactorNoVault =>
      'Please select a valid open destination vault';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'Secret key must be a valid Base32 string (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'Entry Title *';

  @override
  String get addTwoFactorTitleHint => 'e.g. GitHub (work), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'Please enter a title';

  @override
  String get addTwoFactorSecretLabel => 'Secret Key (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'e.g. JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'Invalid Base32 secret key';

  @override
  String get addTwoFactorAccountLabel => 'Account / Username (Optional)';

  @override
  String get addTwoFactorAccountHint => 'e.g. alice@example.com or user123';

  @override
  String get addTwoFactorIssuerLabel => 'Issuer / Service (Optional)';

  @override
  String get addTwoFactorIssuerHint => 'e.g. GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'Advanced TOTP Settings';

  @override
  String get addTwoFactorPeriod => 'Period';

  @override
  String addTwoFactorCreated(String title) {
    return '2FA Account \"$title\" created';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return 'Failed to save 2FA entry: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Digits',
      one: '1 Digit',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seconds',
      one: '1 Second',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'Add Record';

  @override
  String get addRecordSearchHint => 'Search record types...';

  @override
  String get addRecordNothingFound => 'No record types found';

  @override
  String get addRecordCategorySecurity => 'Security';

  @override
  String get addRecordCategoryPersonal => 'Personal';

  @override
  String get addRecordCategoryTechnology => 'Technology';

  @override
  String get addRecordCategoryMemberships => 'Memberships and services';

  @override
  String get addRecordCategoryAssets => 'Assets';

  @override
  String get barcodeScanTitle => 'Scan Barcode';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'Could not open settings automatically. Please enable camera permission in device Settings.';

  @override
  String get barcodeScanOpenSettings => 'Open Settings';

  @override
  String get barcodeScanPermissionTitle => 'Camera Permission Required';

  @override
  String get barcodeScanUnavailableTitle => 'Camera Unavailable';

  @override
  String get barcodeScanUnknownError => 'Error';

  @override
  String get barcodeScanPermissionBody =>
      'KeyNest needs camera access to scan QR codes. Please allow camera permissions in your device settings, or tap \"Try Again\".';

  @override
  String get barcodeScanUnavailableBody =>
      'Could not access device camera. You can enter the secret key or paste the QR code URI manually.';

  @override
  String get barcodeScanEnterManually => 'Enter Manually';

  @override
  String get barcodeScanToggleFlashlight => 'Toggle Flashlight';

  @override
  String get barcodeScanSwitchCamera => 'Switch Camera';

  @override
  String get barcodeScanAlign => 'Align QR code within the frame';

  @override
  String get paymentCardShowNumber => 'Show card number';

  @override
  String get paymentCardHideNumber => 'Hide card number';

  @override
  String get addFieldSwitchLabelPrompt => 'Switch Field Label';

  @override
  String get addFieldDateLabelPrompt => 'Date Field Label';

  @override
  String get addFieldNamePrompt => 'Field Name';

  @override
  String get addFieldAuthenticatorTitle => 'Authenticator (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'Live 6-digit verification code token';

  @override
  String get addFieldSecretTitle => 'Secret / Hidden Field';

  @override
  String get addFieldSecretSubtitle =>
      'Masked value for API keys, recovery phrases';

  @override
  String get addFieldSecretLabelPrompt =>
      'Field Label (e.g. API Secret, Security Key)';

  @override
  String get addFieldPinTitle => 'PIN Code';

  @override
  String get addFieldPinSubtitle => 'Numeric security PIN or pass-code';

  @override
  String get addFieldTextTitle => 'Text Field';

  @override
  String get addFieldTextSubtitle =>
      'Custom single-line text (e.g. Account Number)';

  @override
  String get addFieldTextLabelPrompt =>
      'Field Label (e.g. Account No, Member ID)';

  @override
  String get addFieldNotesSubtitle => 'Additional notes or remarks';

  @override
  String get addFieldUrlTitle => 'Secondary URL / Website';

  @override
  String get addFieldUrlSubtitle => 'Alternative login or portal address';

  @override
  String get addFieldDateTitle => 'Date / Expiration';

  @override
  String get addFieldDateSubtitle =>
      'Renewal date or milestone calendar timestamp';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'Date Field Label (e.g. Expires, Renew Date)';

  @override
  String get addFieldSwitchTitle => 'Switch / Boolean';

  @override
  String get addFieldSwitchSubtitle =>
      'On / off toggle switch for boolean settings';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'Field Label (e.g. 2FA Enabled, Auto-Pay)';

  @override
  String get addFieldTagsTitle => 'Tags / Labels';

  @override
  String get addFieldTagsSubtitle =>
      'Semicolon-separated tags (e.g. Personal; Finance)';

  @override
  String get addFieldSheetTitle => 'Add Custom Field';

  @override
  String get addFieldSheetSubtitle =>
      'Choose a specialized field type or custom attribute';

  @override
  String get addFieldNameHint => 'Enter name';

  @override
  String get addFieldSwitchDialogTitle => 'Add Switch Field';

  @override
  String get addFieldSwitchHint => 'e.g. 2FA Enabled, Auto-Pay';

  @override
  String get addFieldDateDialogTitle => 'Add Date / Expiration';

  @override
  String get addFieldDateHint => 'e.g. Expires, Renew Date';

  @override
  String get addFieldDateValueLabel => 'Select Date';

  @override
  String get addFieldDateValueHint => 'Tap to select date';

  @override
  String get customFieldSwitchStateOn => 'State: On';

  @override
  String get customFieldSwitchStateOff => 'State: Off';

  @override
  String get customFieldSwitchEnabled => 'Enabled';

  @override
  String get customFieldSwitchDisabled => 'Disabled';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'Text';

  @override
  String get customFieldTextSubtitle => 'e.g. account number, IFSC, notes';

  @override
  String get customFieldHiddenTitle => 'Hidden';

  @override
  String get customFieldHiddenSubtitle => 'masked like a password';

  @override
  String get customFieldPinSubtitle => 'digits only, masked';

  @override
  String get customFieldDateTitle => 'Date';

  @override
  String get customFieldDateSubtitle => 'pick a calendar date';

  @override
  String get customFieldSwitchSubtitle => 'an on-off switch';

  @override
  String get customFieldAuthenticatorTitle => 'Authenticator (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'TOTP secret key or token';

  @override
  String get customFieldNameEmpty => 'Field name cannot be empty';

  @override
  String customFieldNameReserved(String name) {
    return '\"$name\" is used by the item itself. Choose another name.';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'Field \"$name\" already exists';
  }

  @override
  String get customFieldTextNameHint =>
      'e.g. Account Number, Billing Cycle, IBAN';

  @override
  String get customFieldHiddenNameHint => 'e.g. Security Answer, Client Secret';

  @override
  String get customFieldPinNameHint => 'e.g. ATM PIN, Door Code';

  @override
  String get customFieldDateNameHint => 'e.g. Issue Date, Renewal Date';

  @override
  String get customFieldSwitchNameHint => 'e.g. Contactless Enabled, Auto Pay';

  @override
  String get customFieldDateValueLabel => 'Date Value';

  @override
  String get customFieldDateValueHint => 'Tap to pick date (YYYY-MM-DD)';

  @override
  String get customFieldTotpValueLabel => 'Secret Key (TOTP)';

  @override
  String get customFieldValueLabel => 'Field Value';

  @override
  String get customFieldPinValueHint => 'Digits only';

  @override
  String get customFieldTotpValueHint =>
      'Base32 secret (e.g. JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'Value';

  @override
  String get customFieldShowValue => 'Show value';

  @override
  String get customFieldHideValue => 'Hide value';

  @override
  String get customFieldScanTotpTitle => 'Scan TOTP QR Code';

  @override
  String get customFieldScanTotpInvalid =>
      'Not a valid TOTP QR code. Align a TOTP QR code within the frame.';

  @override
  String get customFieldTypeSheetTitle => 'Select Field Type';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Add Authenticator (2FA)',
        'hidden': 'Add Hidden Field',
        'pin': 'Add PIN Field',
        'day': 'Add Date Field',
        'yesNo': 'Add Switch / Boolean Field',
        'other': 'Add Text Field',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Edit Authenticator (2FA)',
        'hidden': 'Edit Hidden Field',
        'pin': 'Edit PIN Field',
        'day': 'Edit Date Field',
        'yesNo': 'Edit Switch / Boolean Field',
        'other': 'Edit Text Field',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'Update';

  @override
  String get customFieldsDeleteTitle => 'Delete Field';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get customFieldsValueYes => 'Yes';

  @override
  String get customFieldsValueNo => 'No';

  @override
  String get customFieldsRemoveTooltip => 'Remove field';

  @override
  String get customFieldsTitle => 'Custom fields';

  @override
  String get keyFileTypeGroup => 'Key Files (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'Failed to read key file: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'Remove key file';

  @override
  String get keyFileAttached => 'Key File Attached';

  @override
  String get keyFileDialogChange => 'Change Key File...';

  @override
  String get keyFileDialogBrowse => 'Browse Key File...';

  @override
  String get keyFileDialogApply => 'Apply';

  @override
  String get keyFileSaveAndGenerate => 'Save & Generate Key File (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting => 'Browse Existing Key File...';

  @override
  String get keyFileDialogTitle => 'Vault Key File';

  @override
  String get keyFileDialogSubtitle =>
      'Select the key file required to decrypt this vault.';

  @override
  String get keyFileDialogNoneSelected => 'No key file selected';

  @override
  String get keyFileDialogProtectionTitle => 'Key File Protection';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'Protect your new vault with an encrypted key file in addition to your master password.';

  @override
  String get keyFileDialogGenerateNew => 'Generate New (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'Use Existing Key File';

  @override
  String get keyFileDialogXmlFormat => 'XML v2.0 Key File';

  @override
  String get keyFileDialogRegenerate => 'Regenerate';

  @override
  String get keyFileDialogWarningTitle => 'Important Security Requirement';

  @override
  String get keyFileDialogWarningMessage =>
      'Both your master password and this key file are required to unlock your vault. If lost, your vault cannot be recovered.';

  @override
  String get keyFileKeePassTypeGroup => 'KeePass Key File (*.keyx)';

  @override
  String get keyFileErrorTitle => 'Key File Error';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'Failed to generate or save key file: $error';
  }

  @override
  String get keyFileInvalidTitle => 'Invalid Key File';

  @override
  String get keyFileSaveFirst =>
      'Please save your generated key file to create the protected vault.';

  @override
  String get keyFileSelectFirst =>
      'Please select an existing key file or switch to generate a new key file.';

  @override
  String get keyFileUnnamed => 'keyfile';

  @override
  String get keyFileChange => 'Change';

  @override
  String get keyFileConfigure => 'Configure...';

  @override
  String get keyFileSaveAgain => 'Re-save';

  @override
  String get keyFileSelectExisting => 'Select Existing Key File';

  @override
  String get keyFileUse => 'Use key file';

  @override
  String get keyFileUseSubtitle =>
      'Protect this vault with a key file in addition to the master password.';

  @override
  String get keyFileNoticeTitle => 'Important Security Notice';

  @override
  String get keyFileNoticeMessage =>
      'Both your master password and this key file are required to unlock your vault. Keep the key file separate from your vault. If you lose this key file, your vault cannot be recovered.';

  @override
  String get keyFileNotConfiguredTitle => 'Key file not yet configured';

  @override
  String get keyFileNotConfiguredMessage =>
      'Generate a new .keyx file or select an existing one.';

  @override
  String get keyFileGenerateNew => 'Generate new key file';

  @override
  String get keyFileUseExisting => 'Use existing key file';

  @override
  String get iconSelectorChangeIcon => 'Change icon';

  @override
  String get saveFileMoreOptions => 'More options';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds left',
      one: '1 second left',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'Show password';

  @override
  String get textFieldHidePassword => 'Hide password';

  @override
  String get textFieldClear => 'Clear text';

  @override
  String get textFieldSearchHint => 'Search...';

  @override
  String get moveOrCopyTitle => 'Move or Copy to Vault?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'The selected folder is in \"$vaultName\".\n\nWould you like to move or copy this item to the other vault?';
  }

  @override
  String get moveOrCopyCopyItem => 'Copy Item';

  @override
  String get moveOrCopyMoveItem => 'Move Item';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'Item copied to \"$vaultName\" folder \"$folderName\".';
  }

  @override
  String get masterPasswordChangeFailedTitle => 'Password Change Failed';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'Could not update master password. The vault remains unchanged with your existing credentials.\n\nError: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'Target vault';

  @override
  String get masterPasswordChangeCurrentGroup => 'Current password';

  @override
  String get masterPasswordChangeNewGroup => 'New password';

  @override
  String get masterPasswordChangeConfirmGroup => 'Confirm new password';

  @override
  String get masterPasswordChangeKeyFileGroup => 'Key file';

  @override
  String get masterPasswordChangeSubmit => 'Update Master Password';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'New Key File: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed => 'New Key File: selected';

  @override
  String get masterPasswordChangeKeyFileAdd => 'Add Key File';

  @override
  String get masterPasswordChangeVaultActive => 'Active';

  @override
  String get masterPasswordChangeOpenVault => 'Open Vault';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'Please enter your current master password';

  @override
  String get masterPasswordChangeNewMissing =>
      'Please enter a new master password';

  @override
  String get masterPasswordChangeNewTooShort =>
      'Password must be at least 8 characters';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'Please confirm the new master password';

  @override
  String get masterPasswordChangeMismatch => 'New passwords do not match';

  @override
  String get masterPasswordChangeUnchanged =>
      'New password must be different from current password';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'Current master password is incorrect';

  @override
  String get masterPasswordChangeSuccess =>
      'Master password changed successfully';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'Master password changed. Select the key file again the next time you unlock.';

  @override
  String get masterPasswordChangeHeadline => 'Update Vault Master Password';

  @override
  String get masterPasswordChangeSubtitle =>
      'Confirm your current password, then choose a new one.';

  @override
  String get masterPasswordChangeCurrentHint => 'Enter current master password';

  @override
  String get masterPasswordChangeNewHint => 'Enter new master password';

  @override
  String get masterPasswordChangeConfirmHint => 'Confirm new master password';

  @override
  String get masterPasswordChangeWarning =>
      'Make sure to write down or memorize your new password. If you lose your master password, your vault cannot be recovered.';

  @override
  String get masterPasswordChangeKeyFileKept => 'Current Key File Preserved';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'Key file will be removed (vault becomes password-only).';

  @override
  String get masterPasswordChangeKeyFileNone => 'No key file (password only)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'No Open Vaults';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'Please open or unlock a vault first to change its master password.';

  @override
  String get passwordInputHidePassword => 'Hide password';

  @override
  String get iconSelectorAddImage => 'Use your own image';
}
