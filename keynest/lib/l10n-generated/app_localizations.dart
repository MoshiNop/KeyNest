// ignore_for_file: omit_local_variable_types,unused_local_variable
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n-generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @fieldUserName.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get fieldUserName;

  /// No description provided for @fieldPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get fieldPassword;

  /// No description provided for @fieldWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get fieldWebsite;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// Label for fields of TOTP (Time based one time passwords)
  ///
  /// In en, this message translates to:
  /// **'One Time Password (Time Based)'**
  String get fieldTotp;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Ukrainian'**
  String get ukrainian;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Lithuanian'**
  String get lithuanian;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get indonesian;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkish;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Hebrew'**
  String get hebrew;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'italian'**
  String get italian;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Chinese Simplified'**
  String get chineseSimplified;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Chinese Traditional'**
  String get chineseTraditional;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Portuguese, Brazilian'**
  String get portugueseBrazilian;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Slovak'**
  String get slovak;

  /// Language switcher subtitle
  ///
  /// In en, this message translates to:
  /// **'Dutch'**
  String get dutch;

  /// semantic label for checkboxes to select item.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectItem;

  /// No description provided for @selectKeepassFile.
  ///
  /// In en, this message translates to:
  /// **'Open a vault'**
  String get selectKeepassFile;

  /// No description provided for @selectKeepassFileLabel.
  ///
  /// In en, this message translates to:
  /// **'Please select a KeePass (.kdbx) file.'**
  String get selectKeepassFileLabel;

  /// button on select file screen to create a new password database.
  ///
  /// In en, this message translates to:
  /// **'Create New File'**
  String get createNewFile;

  /// No description provided for @openLocalFile.
  ///
  /// In en, this message translates to:
  /// **'Open Local File'**
  String get openLocalFile;

  /// Displayed as placeholder in password list when no file is open.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get openFile;

  /// label for dropdown menu which shows more cloud storage options.
  ///
  /// In en, this message translates to:
  /// **'Load from …'**
  String get loadFromDropdownMenu;

  /// Status shown while we are loading files and trying to unlock them.
  ///
  /// In en, this message translates to:
  /// **'Quick unlocking files …'**
  String get quickUnlockingFiles;

  /// Progress shown while files are loaded during quick unlock.
  ///
  /// In en, this message translates to:
  /// **'Opening {fileName} … ({current} / {totalCount})'**
  String openFileProgress(Object fileName, Object current, Object totalCount);

  /// No description provided for @loadFrom.
  ///
  /// In en, this message translates to:
  /// **'Load from {cloudStorageName}'**
  String loadFrom(String cloudStorageName);

  /// Overflow menu option to load KeePass file from URL.
  ///
  /// In en, this message translates to:
  /// **'Open kdbx from URL'**
  String get loadFromRemoteUrl;

  /// deprecated
  ///
  /// In en, this message translates to:
  /// **'New to KeePass?\nCreate New Password Database'**
  String get createNewKeepass;

  /// No description provided for @labelLastOpenFiles.
  ///
  /// In en, this message translates to:
  /// **'Last opened files:'**
  String get labelLastOpenFiles;

  /// No description provided for @noFilesHaveBeenOpenYet.
  ///
  /// In en, this message translates to:
  /// **'No files have been opened yet.'**
  String get noFilesHaveBeenOpenYet;

  /// No description provided for @preferenceSelectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get preferenceSelectLanguage;

  /// No description provided for @preferenceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get preferenceLanguage;

  /// No description provided for @preferenceTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get preferenceTheme;

  /// No description provided for @preferenceThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get preferenceThemeLight;

  /// No description provided for @preferenceThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get preferenceThemeDark;

  /// No description provided for @preferenceSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get preferenceSystemDefault;

  /// No description provided for @lockAllFiles.
  ///
  /// In en, this message translates to:
  /// **'Lock all open files'**
  String get lockAllFiles;

  /// No description provided for @preferenceAllowScreenshots.
  ///
  /// In en, this message translates to:
  /// **'Allow Screenshots of the App'**
  String get preferenceAllowScreenshots;

  /// No description provided for @preferenceEnableAutoFill.
  ///
  /// In en, this message translates to:
  /// **'Enable autofill'**
  String get preferenceEnableAutoFill;

  /// This text will shown as a banner on top of password list
  ///
  /// In en, this message translates to:
  /// **'You can fill fields in other apps by enabling autofill!'**
  String get enableAutofillSuggestionBanner;

  /// Button that is displayed in autofill suggestion warnings to dismiss the warning
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismissAutofillSuggestionBannerButton;

  /// Button that is displayed in autofill suggestion warnings to enable autofill
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enableAutofillSuggestionBannerButton;

  /// No description provided for @preferenceAutoFillDescription.
  ///
  /// In en, this message translates to:
  /// **'Only supported on Android Oreo (8.0) or later.'**
  String get preferenceAutoFillDescription;

  /// No description provided for @preferenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get preferenceTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Enable system wide shortcuts'**
  String get preferenceEnableSystemWideShortcuts;

  ///
  ///
  /// In en, this message translates to:
  /// **'Registers ctrl+alt+f as system wide shortcut to open search.'**
  String get preferenceEnableSystemWideShortcutsHelp;

  ///
  ///
  /// In en, this message translates to:
  /// **'Customize Search fields'**
  String get preferencesSearchFields;

  ///
  ///
  /// In en, this message translates to:
  /// **'Search fields'**
  String get preferencesSearchFieldPromptTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Comma separated list of fields to use in the password list search.'**
  String get preferencesSearchFieldPromptLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Use {wildCardCharacter} for all, leave empty for default ({defaultSearchFields})'**
  String preferencesSearchFieldPromptHelp(
    Object wildCardCharacter,
    Object defaultSearchFields,
  );

  /// No description provided for @aboutAppName.
  ///
  /// In en, this message translates to:
  /// **'KeyNest'**
  String get aboutAppName;

  /// No description provided for @aboutLinkFeedback.
  ///
  /// In en, this message translates to:
  /// **'We welcome any kind of feedback!'**
  String get aboutLinkFeedback;

  /// No description provided for @aboutLinkVisitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Also make sure to visit our website'**
  String get aboutLinkVisitWebsite;

  /// No description provided for @aboutLinkGitHub.
  ///
  /// In en, this message translates to:
  /// **'And Open Source Project'**
  String get aboutLinkGitHub;

  /// No description provided for @aboutLogFile.
  ///
  /// In en, this message translates to:
  /// **'Log File: {logFilePath}'**
  String aboutLogFile(String logFilePath);

  /// No description provided for @aboutLinkContributors.
  ///
  /// In en, this message translates to:
  /// **'Show Contributors'**
  String get aboutLinkContributors;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unable to open Url'**
  String get unableToLaunchUrlTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unable to launch {url}: {openError}'**
  String unableToLaunchUrlDescription(Object url, Object openError);

  ///
  ///
  /// In en, this message translates to:
  /// **'No application available for url.'**
  String get unableToLaunchUrlNoHandler;

  /// snackbar confirmation after opening a url externally
  ///
  /// In en, this message translates to:
  /// **'Opened URL: {url}'**
  String launchedUrl(Object url);

  /// No description provided for @menuItemGeneratePassword.
  ///
  /// In en, this message translates to:
  /// **'Generate Password'**
  String get menuItemGeneratePassword;

  /// No description provided for @menuItemPreferences.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get menuItemPreferences;

  /// No description provided for @menuItemOpenAnotherFile.
  ///
  /// In en, this message translates to:
  /// **'Open another File'**
  String get menuItemOpenAnotherFile;

  /// No description provided for @menuItemCheckForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get menuItemCheckForUpdates;

  /// No description provided for @menuItemSupport.
  ///
  /// In en, this message translates to:
  /// **'Send logs'**
  String get menuItemSupport;

  /// No description provided for @menuItemSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send logs by email'**
  String get menuItemSupportSubtitle;

  /// No description provided for @menuItemForum.
  ///
  /// In en, this message translates to:
  /// **'Support Forum'**
  String get menuItemForum;

  /// No description provided for @menuItemForumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Report Problems and get help'**
  String get menuItemForumSubtitle;

  /// No description provided for @menuItemHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get menuItemHelp;

  /// No description provided for @menuItemHelpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show documentation'**
  String get menuItemHelpSubtitle;

  /// No description provided for @menuItemAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get menuItemAbout;

  /// tooltip for button to open URL/Website of an entry.
  ///
  /// In en, this message translates to:
  /// **'Open URL'**
  String get actionOpenUrl;

  /// Master password input: show password as plain text during input. (shown as tooltip)
  ///
  /// In en, this message translates to:
  /// **'Reveal password'**
  String get passwordPlainText;

  /// Label for generated password
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get generatorPassword;

  /// screen title for password generator
  ///
  /// In en, this message translates to:
  /// **'Generate Password'**
  String get generatePassword;

  /// generic button label for 'Done' action.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Button Label for Password generator settings: use as defaults
  ///
  /// In en, this message translates to:
  /// **'Use as Default'**
  String get useAsDefault;

  /// No description provided for @characterSetLowerCase.
  ///
  /// In en, this message translates to:
  /// **'Lowercase (a-z)'**
  String get characterSetLowerCase;

  /// No description provided for @characterSetUpperCase.
  ///
  /// In en, this message translates to:
  /// **'Uppercase (A-Z)'**
  String get characterSetUpperCase;

  /// No description provided for @characterSetNumeric.
  ///
  /// In en, this message translates to:
  /// **'Numeric (0-9)'**
  String get characterSetNumeric;

  /// No description provided for @characterSetUmlauts.
  ///
  /// In en, this message translates to:
  /// **'Umlauts (ä)'**
  String get characterSetUmlauts;

  /// No description provided for @characterSetSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special (@%+)'**
  String get characterSetSpecial;

  /// Length of password
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// Label for custom length field
  ///
  /// In en, this message translates to:
  /// **'Custom Length'**
  String get customLength;

  /// Help text for custom length field
  ///
  /// In en, this message translates to:
  /// **'Only used for length > {customMinLength}'**
  String customLengthHelperText(Object customMinLength);

  /// Message displayed when files were saved. (One or more).
  ///
  /// In en, this message translates to:
  /// **'{numFiles, plural, =1 {One file saved: {files}} other {{numFiles} files saved: {files}}}'**
  String savedFiles(int numFiles, Object files);

  ///
  ///
  /// In en, this message translates to:
  /// **'Manage Groups'**
  String get manageGroups;

  /// Close all files and return to start screen.
  ///
  /// In en, this message translates to:
  /// **'Lock Files'**
  String get lockFiles;

  /// Placeholder in the password list search box
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// search button tooltip/semantic label
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchButtonLabel;

  /// tooltip/semantic label for filter app bar icon.
  ///
  /// In en, this message translates to:
  /// **'Filter by group'**
  String get filterButtonLabel;

  /// Remove existing group filter from password list
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Label displayed for android auto fill
  ///
  /// In en, this message translates to:
  /// **'Filter:'**
  String get autofillFilterPrefix;

  /// Label displayed during autofill when the list was narrowed to entries whose URL belongs to the requesting website or app, rather than by a text search. Followed by the domain or app name.
  ///
  /// In en, this message translates to:
  /// **'Matching entries for:'**
  String get autofillMatchPrefix;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select password entry for autofill.'**
  String get autofillPrompt;

  /// Snackbar text when copying text to clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get copiedToClipboard;

  /// Text to display in place of a title, when password entry has no name assigned.
  ///
  /// In en, this message translates to:
  /// **'(no title)'**
  String get noTitle;

  /// Text to display in place of a user name in the password list if none is defined.
  ///
  /// In en, this message translates to:
  /// **'(no username)'**
  String get noUsername;

  /// Customize filter in password list
  ///
  /// In en, this message translates to:
  /// **'Customize …'**
  String get filterCustomize;

  /// swipe action in password list to copy password
  ///
  /// In en, this message translates to:
  /// **'Copy Password'**
  String get swipeCopyPassword;

  /// swipe action in password list to copy username
  ///
  /// In en, this message translates to:
  /// **'Copy Username'**
  String get swipeCopyUsername;

  /// Error message when trying to copy username from an entry which has none.
  ///
  /// In en, this message translates to:
  /// **'Entry has no username defined.'**
  String get copyUsernameNotExists;

  /// Error message when trying to copy password from an entry which has none.
  ///
  /// In en, this message translates to:
  /// **'Entry has no password defined.'**
  String get copyPasswordNotExists;

  /// snackbar confirmation that password was copied.
  ///
  /// In en, this message translates to:
  /// **'Copied password to clipboard.'**
  String get doneCopiedPassword;

  /// snackbar confirmation that username was copied.
  ///
  /// In en, this message translates to:
  /// **'Copied username to clipboard.'**
  String get doneCopiedUsername;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get doneCopiedField;

  ///
  ///
  /// In en, this message translates to:
  /// **'{fieldName} copied.'**
  String copiedFieldToClipboard(Object fieldName);

  /// Displayed when user wants to copy a field which is empty or not defined.
  ///
  /// In en, this message translates to:
  /// **'{fieldName} is empty.'**
  String copiedFieldEmpty(Object fieldName);

  /// Placeholder text shown when a user opens an empty password file.
  ///
  /// In en, this message translates to:
  /// **'You do not have any password in your database yet.'**
  String get emptyPasswordVaultPlaceholder;

  /// Button shown under placeholder text when password database is empty
  ///
  /// In en, this message translates to:
  /// **'Create your first Password'**
  String get emptyPasswordVaultButtonLabel;

  /// generic loading indicator displayed during network request (e.g. when loading file list from cloud storage)
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// credential screen while unlocking file.
  ///
  /// In en, this message translates to:
  /// **'Loading file …'**
  String get loadingFile;

  /// Choose a file previously created in KeyNest app sandbox
  ///
  /// In en, this message translates to:
  /// **'Internal file'**
  String get internalFile;

  /// Choose a file previously created in KeyNest app sandbox
  ///
  /// In en, this message translates to:
  /// **'Database previously created with KeyNest'**
  String get internalFileSubtitle;

  /// Choose a file with the system's file picker. (ios/android)
  ///
  /// In en, this message translates to:
  /// **'File Picker'**
  String get filePicker;

  /// Choose a file with the system's file picker. (ios/android)
  ///
  /// In en, this message translates to:
  /// **'Open file from the device.'**
  String get filePickerSubtitle;

  /// Credential screen to enter master password when opening kdbx file.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get credentialsAppBarTitle;

  /// Label for the file/database being opened
  ///
  /// In en, this message translates to:
  /// **'Enter the password for:'**
  String get credentialLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get masterPasswordInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get masterPasswordEmptyValidator;

  ///
  ///
  /// In en, this message translates to:
  /// **'Invalid password'**
  String get masterPasswordIncorrectValidator;

  /// label for a key file in combination with mater password
  ///
  /// In en, this message translates to:
  /// **'Use Key File'**
  String get useKeyFile;

  /// Label for the checkbox to save master password for quick unlock.
  ///
  /// In en, this message translates to:
  /// **'Save Password with biometric key store?'**
  String get saveMasterPasswordBiometric;

  /// Tooltip/semantic label for close button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Tooltip for adding new password button (floating action button)
  ///
  /// In en, this message translates to:
  /// **'Add New Password'**
  String get addNewPassword;

  /// Title of error dialog when trying to open an invalid/unsupported file type
  ///
  /// In en, this message translates to:
  /// **'Tried to open invalid file type'**
  String get errorOpenFileInvalidFileStructureTitle;

  /// Body of error dialog when trying to open an invalid/unsupported file type
  ///
  /// In en, this message translates to:
  /// **'The file ({fileName}) does not appear to be a valid KDBX file. Please either choose a valid KDBX file or create a new password database.'**
  String errorOpenFileInvalidFileStructureBody(Object fileName);

  /// Trying to open a database from a second file source which is already open.
  ///
  /// In en, this message translates to:
  /// **'File already open'**
  String get errorOpenFileAlreadyOpenTitle;

  /// Trying to open a database from a second file source which is already open.
  ///
  /// In en, this message translates to:
  /// **'The selected database {databaseName} is already open from {openFileSource} (Tried to open from {newFileSource})'**
  String errorOpenFileAlreadyOpenBody(
    Object databaseName,
    Object openFileSource,
    Object newFileSource,
  );

  ///
  ///
  /// In en, this message translates to:
  /// **'Download from Url'**
  String get loadFromUrl;

  /// label for input box to enter url.
  ///
  /// In en, this message translates to:
  /// **'Enter URL'**
  String get loadFromUrlEnterUrl;

  /// validator error message when user does not enter a absolute url.
  ///
  /// In en, this message translates to:
  /// **'Please enter full url starting with http:// or https://'**
  String get loadFromUrlErrorEnterFullUrl;

  /// validator error message hwen user enters a url which could not be parsed.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid url.'**
  String get loadFromUrlErrorInvalidUrl;

  /// On linux when user has not given KeyNest permission to connect to secret service he has to execute a command on the console.
  ///
  /// In en, this message translates to:
  /// **'KeyNest requires permission to communicate with Secret Service to store credentials for cloud storage.\nPlease run the following command:'**
  String get linuxAppArmorWarning;

  /// button label for cancelling an action.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// error title when user selects a file which can't be downloaded.
  ///
  /// In en, this message translates to:
  /// **'Error while opening file.'**
  String get errorLoadFileFromSourceTitle;

  /// error body when user selects a file which can't be downloaded.
  ///
  /// In en, this message translates to:
  /// **'Unable to open {source}.\n{error}'**
  String errorLoadFileFromSourceBody(Object source, Object error);

  /// generic error when opening a file (dialog title)
  ///
  /// In en, this message translates to:
  /// **'Unable to open File'**
  String get errorUnlockFileTitle;

  /// generic error when opening a file (description)
  ///
  /// In en, this message translates to:
  /// **'Unknown error while trying to open file. {error}'**
  String errorUnlockFileBody(Object error);

  /// Dialog action to continue to next step (e.g. credential screen when finished with master password)
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get dialogContinue;

  /// action button in error dialogs to send email to support with log file.
  ///
  /// In en, this message translates to:
  /// **'Send Error Report'**
  String get dialogSendErrorReport;

  /// action button in error dialog to open forum and create new topic.
  ///
  /// In en, this message translates to:
  /// **'Report Error in Forum/Help'**
  String get dialogReportErrorForum;

  /// Description shown in the group list for filtering (e.g. app drawer)
  ///
  /// In en, this message translates to:
  /// **'Select which Groups to show (recursively)'**
  String get groupFilterDescription;

  /// No description provided for @groupFilterSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get groupFilterSelectAll;

  /// No description provided for @groupFilterDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get groupFilterDeselectAll;

  /// menu action: create nested group inside another group
  ///
  /// In en, this message translates to:
  /// **'Create Subgroup'**
  String get createSubgroup;

  /// menu action: edit item (e.g. delete a group)
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  ///
  ///
  /// In en, this message translates to:
  /// **'(re)enable'**
  String get mailboxEnableLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Continue receiving emails'**
  String get mailboxEnableHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get mailboxDisableLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Receive no more emails'**
  String get mailboxDisableHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'You do not have any emails yet.'**
  String get mailListNoMail;

  /// when a mailbox was created for a (password) entry.
  ///
  /// In en, this message translates to:
  /// **'Entry: {entryLabel}'**
  String mailboxLabelPrefixForEntry(Object entryLabel);

  /// when a mailbox was created for password entry which has been deleted or is otherwise not in the currently opened password files.
  ///
  /// In en, this message translates to:
  /// **'Unknown Entry: {entryUuid}'**
  String mailboxLabelPrefixUnknownEntry(Object entryUuid);

  /// When a mailbox was not created for an entry and has no label, the creation date is shown.
  ///
  /// In en, this message translates to:
  /// **'Created at: {dateTime}'**
  String mailboxLabelPrefixCreatedAt(Object dateTime);

  ///
  ///
  /// In en, this message translates to:
  /// **'The master password is used to securely encrypt your password database. Make sure to remember it, it can not be restored.'**
  String get masterPasswordDescription;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get unsavedChangesWarningTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'There are still unsaved changes. Do you want to discard changes?'**
  String get unsavedChangesWarningBody;

  ///
  ///
  /// In en, this message translates to:
  /// **'Discard Changes'**
  String get unsavedChangesDiscardActionLabel;

  /// menu action: delete an item permanently from the file (only shown for entries/groups already in the recycle bin.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get deletePermanentlyAction;

  /// menu action: restore an entry/group which was moved into the recycle bin.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreFromRecycleBinAction;

  /// menu action: delete item (e.g. delete a group)
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// Confirmation when a password entry was deleted (ie. moved to recycle bin)
  ///
  /// In en, this message translates to:
  /// **'Deleted entry.'**
  String get deletedEntry;

  /// snackbar after deleting a group.
  ///
  /// In en, this message translates to:
  /// **'Deleted group.'**
  String get successfullyDeletedGroup;

  /// undo action label (e.g. in a snackbar after deleting a group, or some other action)
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoButtonLabel;

  /// save file, for example button displayed in entry details
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButtonLabel;

  /// dialog title for entering WebDAV settings.
  ///
  /// In en, this message translates to:
  /// **'WebDAV Settings'**
  String get webDavSettings;

  ///
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get webDavUrlLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Base Url to your WebDAV service.'**
  String get webDavUrlHelperText;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please enter a URL'**
  String get webDavUrlValidatorError;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid url with http:// or https://'**
  String get webDavUrlValidatorInvalidUrlError;

  ///
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get webDavAuthUser;

  ///
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get webDavPassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'Successfully merged password database'**
  String get mergeSuccessDialogTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Conflict detected while saving {fileName}, it was merged successfully with the remote file: \n\n{mergeSummary}'**
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary);

  ///
  ///
  /// In en, this message translates to:
  /// **'For details visit {url}'**
  String forDetailsVisitUrl(Object url);

  ///
  ///
  /// In en, this message translates to:
  /// **'Enter email address to register or sign in.'**
  String get keyNestCloudAuthEmailInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get keyNestCloudAuthEmailInvalid;

  ///
  ///
  /// In en, this message translates to:
  /// **'Confirm Address'**
  String get keyNestCloudAuthConfirmEmailButtonLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please check your emails to confirm your email address.'**
  String get keyNestCloudAuthConfirmEmail;

  ///
  ///
  /// In en, this message translates to:
  /// **'Keep this screen open until you visited the link you received by email.'**
  String get keyNestCloudAuthConfirmEmailExplain;

  ///
  ///
  /// In en, this message translates to:
  /// **'If you have not received an email, please check your spam folder. Otherwise you can try to request a new confirmation link.'**
  String get keyNestCloudAuthResendExplain;

  ///
  ///
  /// In en, this message translates to:
  /// **'Request a new confirmation link'**
  String get keyNestCloudAuthResendButtonLabel;

  /// shown to force user to acknowledge delete before a entry will be permanently deleted.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete the password entry {title}. This can not be undone. Do you want to continue?'**
  String permanentlyDeleteEntryConfirm(Object title);

  /// snackbar confirming that the entry was deleted.
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted entry.'**
  String get permanentlyDeletedEntrySnackBar;

  /// initial name of groups when user creates a new one.
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get initialNewGroupName;

  /// Title of error dialog when group could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete group'**
  String get deleteGroupErrorTitle;

  /// Body of error dialog when a group can't be deleted because it is not empty.
  ///
  /// In en, this message translates to:
  /// **'This group still contains other groups. You can currently only delete empty groups.'**
  String get deleteGroupErrorBodyContainsGroup;

  /// Body of error dialog when a group can't be deleted because it is not empty.
  ///
  /// In en, this message translates to:
  /// **'This group still contains password entries. You can currently only delete empty groups.'**
  String get deleteGroupErrorBodyContainsEntries;

  /// title in the app bar for the groups list
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groupListAppBarTitle;

  /// title in the app bar for group lists when displayed for filtering password list
  ///
  /// In en, this message translates to:
  /// **'Filter by groups'**
  String get groupListFilterAppbarTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Clear Biometric Storage'**
  String get clearQuickUnlock;

  ///
  ///
  /// In en, this message translates to:
  /// **'Remove saved master passwords'**
  String get clearQuickUnlockSubtitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unlock Files'**
  String get unlock;

  /// delete quick unlock (passwords stored in biometric storage)
  ///
  /// In en, this message translates to:
  /// **'close password files'**
  String get closePasswordFiles;

  ///
  ///
  /// In en, this message translates to:
  /// **'Removed saved master passwords from biometric storage.'**
  String get clearQuickUnlockSuccess;

  /// No description provided for @diacOptIn.
  ///
  /// In en, this message translates to:
  /// **'Opt in to In-App News, Surveys.'**
  String get diacOptIn;

  /// No description provided for @diacOptInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Will occasionally send a network request to fetch news.'**
  String get diacOptInSubtitle;

  /// Preference which opens the settings of a browser, where the user has to allow third party autofill services.
  ///
  /// In en, this message translates to:
  /// **'Enable AutoFill in {browserName}'**
  String browserAutofillThirdPartyModeTitle(String browserName);

  /// Explains why autofill does not work inside a browser.
  ///
  /// In en, this message translates to:
  /// **'{browserName} currently uses its own password manager. Tap to open its settings and select “Autofill using another service”, then restart {browserName}.'**
  String browserAutofillThirdPartyModeSubtitle(String browserName);

  /// only visible in debug build. Preference to enable Auto-Fill Debugging.
  ///
  /// In en, this message translates to:
  /// **'AutoFill: Enable debug'**
  String get enableAutofillDebug;

  /// only visible in debug build. Preference to enable Auto-Fill Debugging.
  ///
  /// In en, this message translates to:
  /// **'Shows information overlays for every input field'**
  String get enableAutofillDebugSubtitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Create Password Database'**
  String get createPasswordDatabase;

  /// creating new kdbx file, prompt
  ///
  /// In en, this message translates to:
  /// **'Name of your new Database'**
  String get nameNewPasswordDatabase;

  /// Error message when no password database name is given.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name for your new database.'**
  String get validatorNameMissing;

  /// DEPRECATED FOR NOW help text for master password when creating new password database
  ///
  /// In en, this message translates to:
  /// **'Select a secure master Password. Make sure to remember it.'**
  String get masterPasswordHelpText;

  /// Creating new file: input field for master password
  ///
  /// In en, this message translates to:
  /// **'Master Password'**
  String get inputMasterPasswordText;

  /// Text displayed when master password is empty while creating new password database
  ///
  /// In en, this message translates to:
  /// **'Please enter a secure, rememberable password.'**
  String get masterPasswordMissingCreate;

  /// Label for button to create new database
  ///
  /// In en, this message translates to:
  /// **'Create Database'**
  String get createDatabaseAction;

  /// dialog title for error message when creating a new database with a name which already exists.
  ///
  /// In en, this message translates to:
  /// **'File Exists'**
  String get databaseExistsError;

  /// dialog body for error message when creating a new database with a name which already exists.
  ///
  /// In en, this message translates to:
  /// **'Error while trying to create database {filePath}. File already exists. Please choose another name.'**
  String databaseExistsErrorDescription(Object filePath);

  /// Default database name when creating a new database file. (WITHOUT .kdbx extension)
  ///
  /// In en, this message translates to:
  /// **'PersonalPasswords'**
  String get databaseCreateDefaultName;

  /// preferences: dynamically load website icons
  ///
  /// In en, this message translates to:
  /// **'Dynamically load Icons'**
  String get preferenceDynamicLoadIcons;

  /// preferences: dynamically load website icons help text.
  ///
  /// In en, this message translates to:
  /// **'Will make http requests with the value in {urlFieldName} field to load website icons.'**
  String preferenceDynamicLoadIconsSubtitle(Object urlFieldName);

  /// choosing a master password - calculated password strength.
  ///
  /// In en, this message translates to:
  /// **'Strength: {score} of 4'**
  String passwordScore(Object score);

  ///
  ///
  /// In en, this message translates to:
  /// **'File:'**
  String get entryInfoFile;

  ///
  ///
  /// In en, this message translates to:
  /// **'Group:'**
  String get entryInfoGroup;

  ///
  ///
  /// In en, this message translates to:
  /// **'Last Modified:'**
  String get entryInfoLastModified;

  ///
  ///
  /// In en, this message translates to:
  /// **'Moved entry into {groupName}'**
  String movedEntryToGroup(Object groupName);

  ///
  ///
  /// In en, this message translates to:
  /// **'{count} bytes, stored on KeyNest Cloud'**
  String sizeBytesStoredKeyNestCloud(Object count);

  ///
  ///
  /// In en, this message translates to:
  /// **'{count} bytes'**
  String sizeBytes(Object count);

  ///
  ///
  /// In en, this message translates to:
  /// **'Add Attachment'**
  String get entryAddAttachment;

  ///
  ///
  /// In en, this message translates to:
  /// **'Attached files will be embedded in password file. This can significantly increase time required to open/save passwords.'**
  String get entryAttachmentSizeWarning;

  /// Warning shown when user selects a large png file as custom icon.
  ///
  /// In en, this message translates to:
  /// **'Custom icons will be embedded in password file. This can significantly increase time required to open/save passwords.'**
  String get iconPngSizeWarning;

  /// Error when user selects an unsupported file as custom icon.
  ///
  /// In en, this message translates to:
  /// **'Chosen file is not a PNG.'**
  String get notPngError;

  ///
  ///
  /// In en, this message translates to:
  /// **'Add Field'**
  String get entryAddField;

  ///
  ///
  /// In en, this message translates to:
  /// **'Custom Field'**
  String get entryCustomField;

  ///
  ///
  /// In en, this message translates to:
  /// **'Adding new custom Field'**
  String get entryCustomFieldTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Enter a name for the field'**
  String get entryCustomFieldInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy Field'**
  String get swipeCopyField;

  ///
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get fieldRename;

  ///
  ///
  /// In en, this message translates to:
  /// **'Generate Password …'**
  String get fieldGeneratePassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'Protect Value'**
  String get fieldProtect;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unprotect Value'**
  String get fieldUnprotect;

  ///
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get fieldPresent;

  ///
  ///
  /// In en, this message translates to:
  /// **'Generate Email'**
  String get fieldGenerateEmail;

  /// Context menu entry which reverts to onboarding
  ///
  /// In en, this message translates to:
  /// **'Tour'**
  String get onboardingBackToOnboarding;

  /// Context menu entry which reverts to onboarding
  ///
  /// In en, this message translates to:
  /// **'Relive the first run experience 😅️'**
  String get onboardingBackToOnboardingSubtitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Let\'s make your Passwords Secure!'**
  String get onboardingHeadline;

  ///
  ///
  /// In en, this message translates to:
  /// **'Have you used a password manager before?'**
  String get onboardingQuestion;

  ///
  ///
  /// In en, this message translates to:
  /// **'Yes, open my passwords'**
  String get onboardingYesOpenPasswords;

  ///
  ///
  /// In en, this message translates to:
  /// **'I\'m all new! Get me started.'**
  String get onboardingNoCreate;

  /// Button that is displayed in backup warnings
  ///
  /// In en, this message translates to:
  /// **'Save to cloud'**
  String get backupButton;

  /// Button that is displayed in backup warnings to dismiss the warning
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismissBackupButton;

  /// Warning message that is displayed in backup warnings
  ///
  /// In en, this message translates to:
  /// **'Your passwords in {databasename} are only saved locally!'**
  String backupWarningMessage(Object databasename);

  /// Save as text
  ///
  /// In en, this message translates to:
  /// **'Save In...'**
  String get saveAs;

  /// Saving text
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get saving;

  /// app bar title for opening/saving to cloud storage.
  ///
  /// In en, this message translates to:
  /// **'CloudStorage - {cloudStorageName}'**
  String cloudStorageAppBarTitle(Object cloudStorageName);

  ///
  ///
  /// In en, this message translates to:
  /// **'You will be redirected to authenticate KeyNest to access your data.'**
  String get cloudStorageLogInCaption;

  /// for oauth authentication user has to enter auth code - this is the label for the text field.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get cloudStorageLogInCode;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unable to launch url. Please visit {url}'**
  String launchUrlError(Object url);

  /// when the user has not authenticated yet, he will see this button to start the login flow of a cloud storage backend.
  ///
  /// In en, this message translates to:
  /// **'Login to {cloudStorageName}'**
  String cloudStorageLogInActionLabel(Object cloudStorageName);

  ///
  ///
  /// In en, this message translates to:
  /// **'{cloudStorageName} Authentication'**
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName);

  ///
  ///
  /// In en, this message translates to:
  /// **'Authentication Code'**
  String get cloudStorageAuthCodeLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Error while authenticating'**
  String get cloudStorageAuthErrorTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Error while trying to authenticate to {cloudStorageName}: {errorMessage}'**
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  );

  ///
  ///
  /// In en, this message translates to:
  /// **'Search Query'**
  String get cloudStorageSearchBoxLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'{itemCount} items in this folder.'**
  String cloudStorageItemsInFolder(Object itemCount);

  ///
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get mailSubject;

  ///
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get mailFrom;

  ///
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get mailDate;

  ///
  ///
  /// In en, this message translates to:
  /// **'Mailbox'**
  String get mailMailbox;

  /// Message shown when email text body is empty (or can't be decoded)
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get mailNoData;

  /// Title of the screen showing all available mailboxes.
  ///
  /// In en, this message translates to:
  /// **'Mailboxes'**
  String get mailMailboxesTitle;

  /// FAB label to create a new mailbox.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get mailboxCreateButtonLabel;

  /// title of the dialog asking for a mailbox label/name
  ///
  /// In en, this message translates to:
  /// **'Optionally label for new mailbox'**
  String get mailboxNameInputDialogTitle;

  /// Label for the text field asking for a label for a mailbox, while creating it.
  ///
  /// In en, this message translates to:
  /// **'(Internal) Label'**
  String get mailboxNameInputLabel;

  /// title for the screen showing available emails
  ///
  /// In en, this message translates to:
  /// **'KeyNest Mail'**
  String get mailScreenTitle;

  /// title for the tab showing list of mailboxes.
  ///
  /// In en, this message translates to:
  /// **'Mailbox'**
  String get mailTabBarTitleMailbox;

  /// title for the tab showing list of mails.
  ///
  /// In en, this message translates to:
  /// **'Mail'**
  String get mailTabBarTitleMail;

  ///
  ///
  /// In en, this message translates to:
  /// **'You do not have any mailboxes yet.'**
  String get mailMailboxListEmpty;

  /// Success message when mailbox email address was copied to clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied mailbox address to clipboard: {mailboxAddress}'**
  String mailMailboxAddressCopied(Object mailboxAddress);

  /// title for error dialog shown when an error occurs while saving
  ///
  /// In en, this message translates to:
  /// **'Error while saving'**
  String get errorWhileSavingTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unable to save file: {errorMessage}'**
  String errorWhileSavingBody(Object errorMessage);

  /// keepass files loaded through a URL can't be saved.
  ///
  /// In en, this message translates to:
  /// **'Sorry this database does not support saving. Please open a local database file. Or use \"Save As\".'**
  String get databaseDoesNotSupportSaving;

  /// dialog title for an invalid key of a one time password (OTP/TOTP)
  ///
  /// In en, this message translates to:
  /// **'Invalid Key'**
  String get otpInvalidKeyTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Given input is not a valid base32 TOTP code. Please verify your input.'**
  String get otpInvalidKeyBody;

  /// No description provided for @otpUnsupportedMigrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsupported OTP Migration'**
  String get otpUnsupportedMigrationTitle;

  /// No description provided for @otpUnsupportedMigrationBody.
  ///
  /// In en, this message translates to:
  /// **'We currently only support single item migrations. Got {uriCount}'**
  String otpUnsupportedMigrationBody(Object uriCount);

  ///
  ///
  /// In en, this message translates to:
  /// **'Time Based Authentication'**
  String get otpPromptTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please enter time based key.'**
  String get otpPromptHelperText;

  ///
  ///
  /// In en, this message translates to:
  /// **'Unable to show the code: {errorMessage}'**
  String otpErrorMessageGeneration(Object errorMessage);

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy Secret'**
  String get otpCopySecretActionLabel;

  /// The label for entries which show a one time token for a TOTP
  ///
  /// In en, this message translates to:
  /// **'One Time Token'**
  String get otpEntryLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Protected field. Click to reveal.'**
  String get entryFieldProtected;

  ///
  ///
  /// In en, this message translates to:
  /// **'Show protected field'**
  String get entryFieldActionRevealField;

  ///
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get entryAttachmentOpenActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get entryAttachmentShareActionLabel;

  /// the 'subject' passed to the system when sharing an attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get entryAttachmentShareSubject;

  ///
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get entryAttachmentSaveActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get entryAttachmentRemoveActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete {attachmentLabel}?'**
  String entryAttachmentRemoveConfirm(Object attachmentLabel);

  ///
  ///
  /// In en, this message translates to:
  /// **'Renaming field'**
  String get entryRenameFieldPromptTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get removerecentfile;

  ///
  ///
  /// In en, this message translates to:
  /// **'Enter the new name for the field'**
  String get entryRenameFieldPromptLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Paste from Clipboard'**
  String get promptDialogPasteActionTooltip;

  /// sometimes the paste shortcut is not working properly, so tell users they can use the paste button from the UI
  ///
  /// In en, this message translates to:
  /// **'Hint: If you need to paste, try the button to the left ;-)'**
  String get promptDialogPasteHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'Error while handling action'**
  String get genericErrorDialogTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Encountered an unexpected error. {errorMessage}'**
  String genericErrorDialogBody(Object errorMessage);

  /// menu entry in the 'save as' dialog for saving as local file.
  ///
  /// In en, this message translates to:
  /// **'Local File'**
  String get saveAsEntryLocalFile;

  /// When selecting custom icons, users can choose a png image. This is the name of the 'file group'
  ///
  /// In en, this message translates to:
  /// **'Images (png)'**
  String get fileTypePngs;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select icon'**
  String get selectIconDialogAction;

  ///
  ///
  /// In en, this message translates to:
  /// **'RETRY'**
  String get retryDialogActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Error during api call. {errorMessage}'**
  String errorDuringNetworkCall(Object errorMessage);

  /// filter name to show only password entries which are not deleted
  ///
  /// In en, this message translates to:
  /// **'Hide Deleted Entries'**
  String get passwordFilterHideDeleted;

  /// filter name to show only deleted password entries
  ///
  /// In en, this message translates to:
  /// **'Deleted Entries'**
  String get passwordFilterOnlyDeleted;

  /// The label for a password filter for one specific group
  ///
  /// In en, this message translates to:
  /// **'Group: {groupName}'**
  String passwordFilterPrefixForOneGroup(Object groupName);

  /// The label for a password filter for multiple groups
  ///
  /// In en, this message translates to:
  /// **'Custom Filter ({groupCount} Groups)'**
  String passwordFilterPrefixForMultipleGroups(Object groupCount);

  /// menu entry in password list to allow users to authenticate with KeyNest Cloud
  ///
  /// In en, this message translates to:
  /// **'Authenticate with KeyNest Cloud'**
  String get menuItemKeyNestCloudAuthenticate;

  ///
  ///
  /// In en, this message translates to:
  /// **'KeyNest Mailboxes'**
  String get menuItemKeyNestCloudMailboxes;

  ///
  ///
  /// In en, this message translates to:
  /// **'You have changes in \"{fileName}\", which does not support writing of changes.'**
  String changesWithoutSaving(Object fileName);

  ///
  ///
  /// In en, this message translates to:
  /// **'Save locally'**
  String get changesSaveLocally;

  /// Action to remove a selected color and reset to default.
  ///
  /// In en, this message translates to:
  /// **'Clear Color'**
  String get clearColor;

  ///
  ///
  /// In en, this message translates to:
  /// **'Enter database name'**
  String get databaseRenameInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get databasePath;

  ///
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get databaseColor;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select a color to distinguish between files.'**
  String get databaseColorChoose;

  /// Switch on the database screen, enabling this database for iOS AutoFill.
  ///
  /// In en, this message translates to:
  /// **'AutoFill'**
  String get databaseAutofill;

  /// Explains what enabling AutoFill for a database does.
  ///
  /// In en, this message translates to:
  /// **'Offer this database\'s entries when apps and websites ask for a password.'**
  String get databaseAutofillSubtitle;

  /// Shown when AutoFill is on for a database, so it is clear a second copy of the file exists and what removes it.
  ///
  /// In en, this message translates to:
  /// **'An encrypted copy of this database is kept for AutoFill until you switch it off, or close the database.'**
  String get databaseAutofillCopyWarning;

  /// Shown instead of the AutoFill switch for kdbx3 databases, which cannot be mirrored for the extension.
  ///
  /// In en, this message translates to:
  /// **'AutoFill needs KDBX 4. Upgrade this database below to use it.'**
  String get databaseAutofillNeedsKdbx4;

  /// Reminder that iOS needs KeyNest enabled as a credential provider as well.
  ///
  /// In en, this message translates to:
  /// **'Also turn KeyNest on in Settings › General › AutoFill & Passwords.'**
  String get databaseAutofillSystemHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'KDBX File Version'**
  String get databaseKdbxVersion;

  ///
  ///
  /// In en, this message translates to:
  /// **'Upgrade to {versionName}'**
  String databaseKdbxUpgradeVersion(Object versionName);

  ///
  ///
  /// In en, this message translates to:
  /// **'Successfully upgraded file and saved.'**
  String get databaseKdbxUpgradeSuccessful;

  ///
  ///
  /// In en, this message translates to:
  /// **'Reload and Merge'**
  String get databaseReload;

  /// While an action is running this is displayed as status message. Don't worry too much, users should typically not see this for too long (if at all)
  ///
  /// In en, this message translates to:
  /// **'Status: {statusProgress}'**
  String progressStatus(Object statusProgress);

  ///
  ///
  /// In en, this message translates to:
  /// **'Finished Merge {status}'**
  String finishedMerge(Object status);

  ///
  ///
  /// In en, this message translates to:
  /// **'Close/Lock'**
  String get closeAndLockFile;

  ///
  ///
  /// In en, this message translates to:
  /// **'password manager, open source, available on all platforms.'**
  String get keyNestHomeScreenTagline;

  ///
  ///
  /// In en, this message translates to:
  /// **'Add new Password'**
  String get addNewPasswordButtonLabel;

  /// displayed instead of entry label, if entry has no name or it is blank.
  ///
  /// In en, this message translates to:
  /// **'(Unnamed)'**
  String get unnamedEntryPlaceholder;

  /// displayed instead of a groups name, it is unnamed or it's name is empty
  ///
  /// In en, this message translates to:
  /// **'(Unnamed)'**
  String get unnamedGroupPlaceholder;

  ///
  ///
  /// In en, this message translates to:
  /// **'(Unnamed)'**
  String get unnamedFilePlaceholder;

  ///
  ///
  /// In en, this message translates to:
  /// **'Edit Group'**
  String get editGroupScreenTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get editGroupGroupNameLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get files;

  ///
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get newGroupDialogTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Name for the new group'**
  String get newGroupDialogInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Show passwords'**
  String get groupActionShowPasswords;

  ///
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get groupActionDelete;

  /// Tooltip for logging out of a cloud storage provider.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutTooltip;

  /// deleted file from cloud storage.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted file.'**
  String get successfullyDeletedFileCloudStorage;

  ///
  ///
  /// In en, this message translates to:
  /// **'Sharing Options for {fileName}'**
  String shareDialogTitle(Object fileName);

  ///
  ///
  /// In en, this message translates to:
  /// **'Share …'**
  String get shareFileActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'File not shared yet.'**
  String get shareTokenListEmptyScreenPlaceholder;

  /// User did not specify a description for a given share code.
  ///
  /// In en, this message translates to:
  /// **'No Label/Description'**
  String get shareTokenNoLabel;

  /// Share Code allows reading and writing
  ///
  /// In en, this message translates to:
  /// **'Read/Write'**
  String get shareTokenReadWrite;

  /// Share code only allows reading.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get shareTokenReadOnly;

  ///
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get shareCreateTokenDialogTitle;

  /// switch between read only and read/write
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get shareCreateTokenReadOnly;

  /// help text for the switch between read only and read/write
  ///
  /// In en, this message translates to:
  /// **'Do not allow saving of changes'**
  String get shareCreateTokenReadOnlyHelpText;

  /// Allows users to add a description/label to a share code.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get shareCreateTokenLabelText;

  /// the placeholder/hint text displayed when the user has not yet entered a label
  ///
  /// In en, this message translates to:
  /// **'Share for my friend'**
  String get shareCreateTokenLabelHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'Optional label to differentiate share code.'**
  String get shareCreateTokenLabelHelp;

  /// snackbar when share code was created successfully.
  ///
  /// In en, this message translates to:
  /// **'Successfully created share code.'**
  String get shareCreateTokenSuccess;

  ///
  ///
  /// In en, this message translates to:
  /// **'Share file with secret share code'**
  String get sharePresentDialogTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Using the following share code users can access the password file. They will need the password and/or key file to open it.'**
  String get sharePresentDialogHelp;

  ///
  ///
  /// In en, this message translates to:
  /// **'Share Code'**
  String get sharePresentToken;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copied share code to clipboard.'**
  String get sharePresentCopied;

  /// Allows users to open cloud files using a share code/token.
  ///
  /// In en, this message translates to:
  /// **'Open with Share Code'**
  String get keyNestCloudOpenWithShareCodeTooltip;

  ///
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get keyNestCloudShareFileActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Use KeyNest Cloud Attachments'**
  String get preferenceKeyNestCloudAttachmentTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Store Attachments encrypted on KeyNest Cloud separately.'**
  String get preferenceKeyNestCloudAttachmentSubtitle;

  /// input dialog for inputting secret share code to access password file in KeyNest Cloud
  ///
  /// In en, this message translates to:
  /// **'Input Secret Share Code'**
  String get shareCodeInputDialogTitle;

  /// button label for triggering QR code scanner
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get shareCodeInputDialogScan;

  ///
  ///
  /// In en, this message translates to:
  /// **'Secret Share Code'**
  String get shareCodeInputLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'If you have received a share code, please paste it above.'**
  String get shareCodeInputHelperText;

  ///
  ///
  /// In en, this message translates to:
  /// **'Received a Share Code for KeyNest Cloud?'**
  String get shareCodeOpen;

  ///
  ///
  /// In en, this message translates to:
  /// **'Loading file with share code'**
  String get shareCodeOpenScreenTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Loading file …'**
  String get shareCodeLoadingProgress;

  ///
  ///
  /// In en, this message translates to:
  /// **'OPEN'**
  String get shareCodeOpenFileButtonLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Want to open this file with one of our native Apps instead?'**
  String get shareCodeOpenInstallAppCaption;

  ///
  ///
  /// In en, this message translates to:
  /// **'Want to open this file on another device?'**
  String get shareCodeOpenAnotherAppCaption;

  ///
  ///
  /// In en, this message translates to:
  /// **'Install App'**
  String get shareCodeOpenInstallAppButtonLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Show Share Code'**
  String get shareCodeOpenShowCodeButtonLabel;

  /// label for the button to show the dialog for changing master password.
  ///
  /// In en, this message translates to:
  /// **'Change Master Password'**
  String get changeMasterPasswordActionLabel;

  ///
  ///
  /// In en, this message translates to:
  /// **'Save with new password'**
  String get changeMasterPasswordFormSubmit;

  ///
  ///
  /// In en, this message translates to:
  /// **'Successfully saved master password.'**
  String get changeMasterPasswordSuccess;

  /// app bar title for change password screen.
  ///
  /// In en, this message translates to:
  /// **'Change Master Password'**
  String get changeMasterPasswordScreenTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'I received email and visited link'**
  String get keyNestCloudAuthClickedLink;

  ///
  ///
  /// In en, this message translates to:
  /// **'Email address was not yet confirmed. Make sure to click the link in the email you received and solve the captcha to confirm your email address.'**
  String get keyNestCloudAuthNotConfirmed;

  ///
  ///
  /// In en, this message translates to:
  /// **'Get help in the forum'**
  String get getHelpButton;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy Username'**
  String get shortcutCopyUsername;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy Password'**
  String get shortcutCopyPassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy TOTP'**
  String get shortcutCopyTotp;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select the previous password'**
  String get shortcutMoveUp;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select the next password'**
  String get shortcutMoveDown;

  ///
  ///
  /// In en, this message translates to:
  /// **'Generate Password'**
  String get shortcutGeneratePassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get shortcutCopyUrl;

  ///
  ///
  /// In en, this message translates to:
  /// **'Open URL'**
  String get shortcutOpenUrl;

  ///
  ///
  /// In en, this message translates to:
  /// **'Cancel Search'**
  String get shortcutCancelSearch;

  ///
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcut Help'**
  String get shortcutShortcutHelp;

  /// title of dialog showing keyboard shortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcuts'**
  String get shortcutHelpTitle;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected Error: {error}'**
  String unexpectedError(String error);

  /// No description provided for @googleDriveMorePermissionsRequired.
  ///
  /// In en, this message translates to:
  /// **'Additional permissions needed to access Google Drive.'**
  String get googleDriveMorePermissionsRequired;

  /// No description provided for @googleDriveRequestPermissionButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Request Permissions'**
  String get googleDriveRequestPermissionButtonLabel;

  /// No description provided for @scanQrCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code.'**
  String get scanQrCodeTitle;

  /// Title of a dialog shown after locking a vault whose file could not be written.
  ///
  /// In en, this message translates to:
  /// **'Changes not written yet'**
  String get unsavedChangesKeptTitle;

  /// No description provided for @unsavedChangesKeptMessage.
  ///
  /// In en, this message translates to:
  /// **'KeyNest could not write your latest changes to {fileName}. They are kept encrypted on this device and will be added the next time you open it.'**
  String unsavedChangesKeptMessage(String fileName);

  /// No description provided for @unsavedChangesRecovered.
  ///
  /// In en, this message translates to:
  /// **'Changes that could not be saved earlier were added to {fileName}.'**
  String unsavedChangesRecovered(String fileName);

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get commonTryAgain;

  /// No description provided for @commonRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get commonRefresh;

  /// No description provided for @commonSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get commonSelectAll;

  /// No description provided for @commonDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get commonDeselectAll;

  /// No description provided for @commonCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// No description provided for @commonImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get commonImport;

  /// No description provided for @commonExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get commonExport;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @commonOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// No description provided for @commonRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get commonRename;

  /// No description provided for @commonMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get commonMove;

  /// No description provided for @commonRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get commonRestore;

  /// No description provided for @commonDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get commonDownload;

  /// No description provided for @commonLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get commonLater;

  /// No description provided for @commonNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get commonNotNow;

  /// No description provided for @commonUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get commonUsername;

  /// No description provided for @commonPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get commonPassword;

  /// No description provided for @commonNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get commonNotes;

  /// No description provided for @commonVault.
  ///
  /// In en, this message translates to:
  /// **'Vault'**
  String get commonVault;

  /// No description provided for @commonCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get commonCategory;

  /// No description provided for @commonFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get commonFolder;

  /// No description provided for @commonRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get commonRequired;

  /// No description provided for @commonOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get commonOptional;

  /// No description provided for @vaultManagerBadgeLocal.
  ///
  /// In en, this message translates to:
  /// **'LOCAL'**
  String get vaultManagerBadgeLocal;

  /// No description provided for @vaultManagerBadgeVault.
  ///
  /// In en, this message translates to:
  /// **'VAULT'**
  String get vaultManagerBadgeVault;

  /// No description provided for @vaultManagerTitle.
  ///
  /// In en, this message translates to:
  /// **'Vaults & Folders'**
  String get vaultManagerTitle;

  /// No description provided for @vaultManagerSyncAll.
  ///
  /// In en, this message translates to:
  /// **'Sync All Vaults'**
  String get vaultManagerSyncAll;

  /// No description provided for @vaultManagerAddOrOpen.
  ///
  /// In en, this message translates to:
  /// **'Add / Open Vault'**
  String get vaultManagerAddOrOpen;

  /// No description provided for @vaultManagerOpenVaultGroup.
  ///
  /// In en, this message translates to:
  /// **'Open vault'**
  String get vaultManagerOpenVaultGroup;

  /// No description provided for @vaultManagerOpenVaultsGroup.
  ///
  /// In en, this message translates to:
  /// **'Open vaults ({count})'**
  String vaultManagerOpenVaultsGroup(int count);

  /// No description provided for @vaultManagerShowAllEntries.
  ///
  /// In en, this message translates to:
  /// **'Show All Entries'**
  String get vaultManagerShowAllEntries;

  /// No description provided for @vaultManagerNewVault.
  ///
  /// In en, this message translates to:
  /// **'New Vault'**
  String get vaultManagerNewVault;

  /// No description provided for @vaultManagerOpenVault.
  ///
  /// In en, this message translates to:
  /// **'Open Vault'**
  String get vaultManagerOpenVault;

  /// No description provided for @vaultManagerEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No vault is open'**
  String get vaultManagerEmptyTitle;

  /// No description provided for @vaultManagerEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Open an existing .kdbx database or create a new encrypted vault.'**
  String get vaultManagerEmptyMessage;

  /// No description provided for @vaultManagerVaultContents.
  ///
  /// In en, this message translates to:
  /// **'{items, plural, =1{1 item} other{{items} items}} · {folders, plural, =1{1 folder} other{{folders} folders}}'**
  String vaultManagerVaultContents(int items, int folders);

  /// No description provided for @vaultManagerExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get vaultManagerExpand;

  /// No description provided for @vaultManagerCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get vaultManagerCollapse;

  /// No description provided for @vaultManagerVaultOptions.
  ///
  /// In en, this message translates to:
  /// **'Vault options'**
  String get vaultManagerVaultOptions;

  /// No description provided for @vaultManagerAddRootFolder.
  ///
  /// In en, this message translates to:
  /// **'Add Root Folder'**
  String get vaultManagerAddRootFolder;

  /// No description provided for @vaultManagerSyncVault.
  ///
  /// In en, this message translates to:
  /// **'Sync Vault'**
  String get vaultManagerSyncVault;

  /// No description provided for @vaultManagerFilterToVault.
  ///
  /// In en, this message translates to:
  /// **'Filter View to This Vault'**
  String get vaultManagerFilterToVault;

  /// No description provided for @vaultManagerMoveVault.
  ///
  /// In en, this message translates to:
  /// **'Move Vault'**
  String get vaultManagerMoveVault;

  /// No description provided for @vaultManagerCloseOrLock.
  ///
  /// In en, this message translates to:
  /// **'Close / Lock Vault'**
  String get vaultManagerCloseOrLock;

  /// No description provided for @vaultManagerDisconnectOrRemove.
  ///
  /// In en, this message translates to:
  /// **'Disconnect / Remove Vault'**
  String get vaultManagerDisconnectOrRemove;

  /// No description provided for @vaultManagerFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get vaultManagerFolders;

  /// No description provided for @vaultManagerNewFolderButton.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get vaultManagerNewFolderButton;

  /// No description provided for @vaultManagerNoSubfolders.
  ///
  /// In en, this message translates to:
  /// **'No subfolders. All entries are in root.'**
  String get vaultManagerNoSubfolders;

  /// No description provided for @vaultManagerViewEntries.
  ///
  /// In en, this message translates to:
  /// **'View Entries'**
  String get vaultManagerViewEntries;

  /// No description provided for @vaultManagerRestoreFolder.
  ///
  /// In en, this message translates to:
  /// **'Restore Folder'**
  String get vaultManagerRestoreFolder;

  /// No description provided for @vaultManagerPermanentlyDelete.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get vaultManagerPermanentlyDelete;

  /// No description provided for @vaultManagerAddSubfolder.
  ///
  /// In en, this message translates to:
  /// **'Add Subfolder'**
  String get vaultManagerAddSubfolder;

  /// No description provided for @vaultManagerMoveFolder.
  ///
  /// In en, this message translates to:
  /// **'Move Folder'**
  String get vaultManagerMoveFolder;

  /// No description provided for @vaultManagerDeleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder'**
  String get vaultManagerDeleteFolder;

  /// No description provided for @vaultManagerEmptyTrash.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash'**
  String get vaultManagerEmptyTrash;

  /// No description provided for @vaultManagerMoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to move this vault? The vault file will be relocated to the selected destination.'**
  String get vaultManagerMoveConfirm;

  /// No description provided for @vaultManagerMoveChooseNext.
  ///
  /// In en, this message translates to:
  /// **'Next, choose where the vault should be stored. KeyNest uses the new file from then on.'**
  String get vaultManagerMoveChooseNext;

  /// No description provided for @vaultManagerCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current Location:'**
  String get vaultManagerCurrentLocation;

  /// No description provided for @vaultManagerNewDestination.
  ///
  /// In en, this message translates to:
  /// **'New Destination:'**
  String get vaultManagerNewDestination;

  /// No description provided for @vaultManagerChooseLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose Location'**
  String get vaultManagerChooseLocation;

  /// No description provided for @vaultManagerMoveOnlyLocal.
  ///
  /// In en, this message translates to:
  /// **'Only local vaults can be moved to another location.'**
  String get vaultManagerMoveOnlyLocal;

  /// No description provided for @vaultManagerMoveWhileSyncing.
  ///
  /// In en, this message translates to:
  /// **'Cannot move vault while synchronization is in progress. Please wait for sync to finish.'**
  String get vaultManagerMoveWhileSyncing;

  /// No description provided for @vaultManagerMoveSameDestination.
  ///
  /// In en, this message translates to:
  /// **'The selected destination is the same as the current location.'**
  String get vaultManagerMoveSameDestination;

  /// No description provided for @vaultManagerSelectDestinationFolder.
  ///
  /// In en, this message translates to:
  /// **'Select Destination Folder'**
  String get vaultManagerSelectDestinationFolder;

  /// No description provided for @vaultManagerFileType.
  ///
  /// In en, this message translates to:
  /// **'KeePass Database (*.kdbx)'**
  String get vaultManagerFileType;

  /// No description provided for @vaultManagerFileExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'File Already Exists'**
  String get vaultManagerFileExistsTitle;

  /// No description provided for @vaultManagerFileExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'A file named \"{fileName}\" already exists at this destination. Do you want to overwrite it?'**
  String vaultManagerFileExistsMessage(String fileName);

  /// No description provided for @vaultManagerOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get vaultManagerOverwrite;

  /// No description provided for @vaultManagerSelectDestinationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not select destination: {error}'**
  String vaultManagerSelectDestinationFailed(Object error);

  /// No description provided for @vaultManagerMoveIntegrityFailed.
  ///
  /// In en, this message translates to:
  /// **'Destination file failed integrity verification.'**
  String get vaultManagerMoveIntegrityFailed;

  /// No description provided for @vaultManagerMoveNotCreated.
  ///
  /// In en, this message translates to:
  /// **'Destination file could not be created or is empty.'**
  String get vaultManagerMoveNotCreated;

  /// No description provided for @vaultManagerMoveInvalidKdbx.
  ///
  /// In en, this message translates to:
  /// **'Destination file is not a valid KDBX file.'**
  String get vaultManagerMoveInvalidKdbx;

  /// No description provided for @vaultManagerMoveNoPath.
  ///
  /// In en, this message translates to:
  /// **'No destination path available.'**
  String get vaultManagerMoveNoPath;

  /// No description provided for @vaultManagerMovedOriginalKept.
  ///
  /// In en, this message translates to:
  /// **'Vault moved to {destination}. The old file in {source} is still there and no longer used: delete it when you do not need it.'**
  String vaultManagerMovedOriginalKept(String destination, String source);

  /// No description provided for @vaultManagerMoved.
  ///
  /// In en, this message translates to:
  /// **'Vault moved successfully to {destination}'**
  String vaultManagerMoved(String destination);

  /// No description provided for @vaultManagerMoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to move vault: {error}'**
  String vaultManagerMoveFailed(Object error);

  /// No description provided for @vaultManagerErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get vaultManagerErrorTitle;

  /// No description provided for @vaultManagerCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Close Vault?'**
  String get vaultManagerCloseTitle;

  /// No description provided for @vaultManagerCloseMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to lock and close \"{vault}\"? Any unsaved changes will be saved before closing.'**
  String vaultManagerCloseMessage(String vault);

  /// No description provided for @vaultManagerClose.
  ///
  /// In en, this message translates to:
  /// **'Close Vault'**
  String get vaultManagerClose;

  /// No description provided for @vaultManagerClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed vault {vault}.'**
  String vaultManagerClosed(String vault);

  /// No description provided for @vaultManagerCloseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not close vault: {error}'**
  String vaultManagerCloseFailed(Object error);

  /// No description provided for @vaultManagerDisconnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Vault?'**
  String get vaultManagerDisconnectTitle;

  /// No description provided for @vaultManagerDisconnectMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disconnect \"{vault}\" from KeyNest?'**
  String vaultManagerDisconnectMessage(String vault);

  /// No description provided for @vaultManagerDisconnectNotice.
  ///
  /// In en, this message translates to:
  /// **'Your original KDBX database file on disk will NOT be deleted or modified. This only disconnects and removes the vault from KeyNest so it is no longer opened or remembered in your recent vaults. You can reopen it at any time using \"Open Existing Vault\".'**
  String get vaultManagerDisconnectNotice;

  /// No description provided for @vaultManagerDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Vault'**
  String get vaultManagerDisconnect;

  /// No description provided for @vaultManagerDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected vault \"{vault}\". Original file safe on disk.'**
  String vaultManagerDisconnected(String vault);

  /// No description provided for @vaultManagerDisconnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not disconnect vault: {error}'**
  String vaultManagerDisconnectFailed(Object error);

  /// No description provided for @vaultManagerNewFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get vaultManagerNewFolderTitle;

  /// No description provided for @vaultManagerFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get vaultManagerFolderName;

  /// No description provided for @vaultManagerFolderNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Work, Banking, Social'**
  String get vaultManagerFolderNameHint;

  /// No description provided for @vaultManagerCreateFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create folder: {error}'**
  String vaultManagerCreateFolderFailed(Object error);

  /// No description provided for @vaultManagerRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename Folder'**
  String get vaultManagerRenameFolder;

  /// No description provided for @vaultManagerRenameFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to rename folder: {error}'**
  String vaultManagerRenameFolderFailed(Object error);

  /// No description provided for @vaultManagerRootFolder.
  ///
  /// In en, this message translates to:
  /// **'Root Folder ({vault})'**
  String vaultManagerRootFolder(String vault);

  /// No description provided for @vaultManagerMoveFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to move folder: {error}'**
  String vaultManagerMoveFolderFailed(Object error);

  /// No description provided for @vaultManagerDeleteFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder?'**
  String get vaultManagerDeleteFolderTitle;

  /// No description provided for @vaultManagerDeleteFolderMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete folder \"{folder}\" and move its contents to Recycle Bin?'**
  String vaultManagerDeleteFolderMessage(String folder);

  /// No description provided for @vaultManagerDeleteFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete folder: {error}'**
  String vaultManagerDeleteFolderFailed(Object error);

  /// No description provided for @vaultManagerPurgeFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete Folder?'**
  String get vaultManagerPurgeFolderTitle;

  /// No description provided for @vaultManagerPurgeFolder.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete folder \"{folder}\"?\n\nThis will permanently remove this folder.\n\nThis action cannot be undone.'**
  String vaultManagerPurgeFolder(String folder);

  /// No description provided for @vaultManagerPurgeFolderWithEntries.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete folder \"{folder}\"?\n\nThis will permanently remove this folder and {entries, plural, =1{1 entry} other{{entries} entries}}.\n\nThis action cannot be undone.'**
  String vaultManagerPurgeFolderWithEntries(String folder, int entries);

  /// No description provided for @vaultManagerPurgeFolderWithSubfolders.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete folder \"{folder}\"?\n\nThis will permanently remove this folder and {subfolders, plural, =1{1 subfolder} other{{subfolders} subfolders}}.\n\nThis action cannot be undone.'**
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders);

  /// No description provided for @vaultManagerPurgeFolderWithBoth.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete folder \"{folder}\"?\n\nThis will permanently remove this folder, {entries, plural, =1{1 entry} other{{entries} entries}}, and {subfolders, plural, =1{1 subfolder} other{{subfolders} subfolders}}.\n\nThis action cannot be undone.'**
  String vaultManagerPurgeFolderWithBoth(
    String folder,
    int entries,
    int subfolders,
  );

  /// No description provided for @vaultManagerFolderPurged.
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted \"{folder}\".'**
  String vaultManagerFolderPurged(String folder);

  /// No description provided for @vaultManagerPurgeFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to permanently delete folder: {error}'**
  String vaultManagerPurgeFolderFailed(Object error);

  /// No description provided for @vaultManagerFolderRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored \"{folder}\" to root.'**
  String vaultManagerFolderRestored(String folder);

  /// No description provided for @vaultManagerRestoreFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore folder: {error}'**
  String vaultManagerRestoreFolderFailed(Object error);

  /// No description provided for @vaultManagerEmptyTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash?'**
  String get vaultManagerEmptyTrashTitle;

  /// No description provided for @vaultManagerEmptyTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete all folders and entries in Trash? This action cannot be undone.'**
  String get vaultManagerEmptyTrashMessage;

  /// No description provided for @vaultManagerTrashEmptied.
  ///
  /// In en, this message translates to:
  /// **'Trash emptied permanently.'**
  String get vaultManagerTrashEmptied;

  /// No description provided for @vaultManagerEmptyTrashFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to empty trash: {error}'**
  String vaultManagerEmptyTrashFailed(Object error);

  /// No description provided for @vaultManagerAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add KDBX Vault'**
  String get vaultManagerAddTitle;

  /// No description provided for @vaultManagerCreateNew.
  ///
  /// In en, this message translates to:
  /// **'Create New Vault'**
  String get vaultManagerCreateNew;

  /// No description provided for @vaultManagerCreateNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up a new encrypted KDBX database with a master password'**
  String get vaultManagerCreateNewSubtitle;

  /// No description provided for @vaultManagerOpenExisting.
  ///
  /// In en, this message translates to:
  /// **'Open Existing Vault'**
  String get vaultManagerOpenExisting;

  /// No description provided for @vaultManagerOpenExistingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a .kdbx file from your device and unlock with master password'**
  String get vaultManagerOpenExistingSubtitle;

  /// No description provided for @vaultManagerUnnamedFile.
  ///
  /// In en, this message translates to:
  /// **'database'**
  String get vaultManagerUnnamedFile;

  /// No description provided for @vaultManagerEmptyFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty File'**
  String get vaultManagerEmptyFileTitle;

  /// No description provided for @vaultManagerEmptyFileMessage.
  ///
  /// In en, this message translates to:
  /// **'The selected file \"{fileName}\" is empty (0 bytes).'**
  String vaultManagerEmptyFileMessage(String fileName);

  /// No description provided for @vaultManagerInvalidFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid File'**
  String get vaultManagerInvalidFileTitle;

  /// No description provided for @vaultManagerInvalidFileMessage.
  ///
  /// In en, this message translates to:
  /// **'The file \"{fileName}\" is not a valid KeePass (.kdbx) database.'**
  String vaultManagerInvalidFileMessage(String fileName);

  /// No description provided for @vaultManagerInvalidSelectedFile.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not a valid KeePass (.kdbx) database.'**
  String get vaultManagerInvalidSelectedFile;

  /// No description provided for @vaultManagerAlreadyOpen.
  ///
  /// In en, this message translates to:
  /// **'Vault \"{vault}\" is already open.'**
  String vaultManagerAlreadyOpen(String vault);

  /// No description provided for @vaultManagerCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create KDBX Vault'**
  String get vaultManagerCreateTitle;

  /// No description provided for @vaultManagerVaultName.
  ///
  /// In en, this message translates to:
  /// **'Vault Name'**
  String get vaultManagerVaultName;

  /// No description provided for @vaultManagerVaultNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter a vault name'**
  String get vaultManagerVaultNameMissing;

  /// No description provided for @vaultManagerPasswordMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter a master password'**
  String get vaultManagerPasswordMissing;

  /// No description provided for @vaultManagerPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get vaultManagerPasswordTooShort;

  /// No description provided for @vaultManagerConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Master Password'**
  String get vaultManagerConfirmPassword;

  /// No description provided for @vaultManagerPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get vaultManagerPasswordMismatch;

  /// No description provided for @vaultManagerBiometricDetail.
  ///
  /// In en, this message translates to:
  /// **'Unlock this vault quickly with biometrics'**
  String get vaultManagerBiometricDetail;

  /// No description provided for @vaultManagerSaveLocation.
  ///
  /// In en, this message translates to:
  /// **'Save Location'**
  String get vaultManagerSaveLocation;

  /// No description provided for @vaultManagerAppStorageDefault.
  ///
  /// In en, this message translates to:
  /// **'App Storage (Default)'**
  String get vaultManagerAppStorageDefault;

  /// No description provided for @vaultManagerResetLocation.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get vaultManagerResetLocation;

  /// No description provided for @vaultManagerChangeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change Location'**
  String get vaultManagerChangeLocation;

  /// No description provided for @vaultManagerCustomLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose Custom Location'**
  String get vaultManagerCustomLocation;

  /// No description provided for @vaultManagerCreateFootnote.
  ///
  /// In en, this message translates to:
  /// **'This creates a 100% standard KDBX file with Argon2/AES encryption, compatible with all KeePass applications.'**
  String get vaultManagerCreateFootnote;

  /// No description provided for @vaultManagerCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Vault'**
  String get vaultManagerCreate;

  /// No description provided for @vaultManagerCreated.
  ///
  /// In en, this message translates to:
  /// **'Vault \"{fileName}\" created and opened!'**
  String vaultManagerCreated(String fileName);

  /// No description provided for @vaultManagerCreationFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Creation Failed'**
  String get vaultManagerCreationFailedTitle;

  /// No description provided for @vaultManagerNameTaken.
  ///
  /// In en, this message translates to:
  /// **'There already is a vault with this name. Choose another name or location.'**
  String get vaultManagerNameTaken;

  /// No description provided for @vaultManagerCreationFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create vault: {error}'**
  String vaultManagerCreationFailed(Object error);

  /// No description provided for @cloudBrowserKeyNestDocuments.
  ///
  /// In en, this message translates to:
  /// **'KeyNest Documents'**
  String get cloudBrowserKeyNestDocuments;

  /// No description provided for @cloudBrowserKeyNestStorage.
  ///
  /// In en, this message translates to:
  /// **'KeyNest Storage'**
  String get cloudBrowserKeyNestStorage;

  /// No description provided for @cloudBrowserDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get cloudBrowserDocuments;

  /// No description provided for @cloudBrowserAppStorage.
  ///
  /// In en, this message translates to:
  /// **'App Storage'**
  String get cloudBrowserAppStorage;

  /// No description provided for @cloudBrowserSelectDirectoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not select directory: {error}'**
  String cloudBrowserSelectDirectoryFailed(Object error);

  /// No description provided for @cloudBrowserDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Cloud Vault?'**
  String get cloudBrowserDeleteTitle;

  /// No description provided for @cloudBrowserDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete \"{vault}\" from {provider}?'**
  String cloudBrowserDeleteMessage(String vault, String provider);

  /// No description provided for @cloudBrowserVaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Vault:'**
  String get cloudBrowserVaultLabel;

  /// No description provided for @cloudBrowserSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size:'**
  String get cloudBrowserSizeLabel;

  /// No description provided for @cloudBrowserLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location:'**
  String get cloudBrowserLocationLabel;

  /// No description provided for @cloudBrowserDeleteWarning.
  ///
  /// In en, this message translates to:
  /// **'WARNING: This action deletes the vault file directly from your cloud storage. Depending on your cloud provider, this may be irreversible or unrecoverable through KeyNest.'**
  String get cloudBrowserDeleteWarning;

  /// No description provided for @cloudBrowserDeleteOpenNote.
  ///
  /// In en, this message translates to:
  /// **'Note: This vault is currently open in KeyNest. Deleting it will safely close and detach the active session.'**
  String get cloudBrowserDeleteOpenNote;

  /// No description provided for @cloudBrowserDeleteFromCloud.
  ///
  /// In en, this message translates to:
  /// **'Delete from Cloud'**
  String get cloudBrowserDeleteFromCloud;

  /// No description provided for @cloudBrowserDeleted.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted \"{vault}\" from {provider}.'**
  String cloudBrowserDeleted(String vault, String provider);

  /// No description provided for @cloudBrowserDeletedSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted \"{vault}\" from {provider}. Sync was turned off for the linked local vault.'**
  String cloudBrowserDeletedSyncOff(String vault, String provider);

  /// No description provided for @cloudBrowserDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete vault: {error}'**
  String cloudBrowserDeleteFailed(Object error);

  /// No description provided for @cloudBrowserDeleteSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected Vaults?'**
  String get cloudBrowserDeleteSelectedTitle;

  /// No description provided for @cloudBrowserDeleteSelectedMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete {count, plural, =1{1 vault} other{{count} vaults}} from {provider}?'**
  String cloudBrowserDeleteSelectedMessage(int count, String provider);

  /// No description provided for @cloudBrowserDeleteSelectedWarning.
  ///
  /// In en, this message translates to:
  /// **'WARNING: This action deletes the files directly from your cloud storage. This operation cannot be undone through KeyNest.'**
  String get cloudBrowserDeleteSelectedWarning;

  /// No description provided for @cloudBrowserDeletedSelected.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count, plural, =1{1 vault} other{{count} vaults}} from {provider}.'**
  String cloudBrowserDeletedSelected(int count, String provider);

  /// No description provided for @cloudBrowserDeletedSelectedSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count, plural, =1{1 vault} other{{count} vaults}} from {provider}. Sync was turned off for {detached, plural, =1{1 linked local vault} other{{detached} linked local vaults}}.'**
  String cloudBrowserDeletedSelectedSyncOff(
    int count,
    String provider,
    int detached,
  );

  /// No description provided for @cloudBrowserDeleteSelectedFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete vaults: {error}'**
  String cloudBrowserDeleteSelectedFailed(Object error);

  /// No description provided for @cloudBrowserImportToLocal.
  ///
  /// In en, this message translates to:
  /// **'Import to Local'**
  String get cloudBrowserImportToLocal;

  /// No description provided for @cloudBrowserImportMessage.
  ///
  /// In en, this message translates to:
  /// **'Import {count, plural, =1{1 vault} other{{count} vaults}} to local storage? Original cloud vaults will not be modified or deleted.'**
  String cloudBrowserImportMessage(int count);

  /// No description provided for @cloudBrowserDestinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Destination Directory:'**
  String get cloudBrowserDestinationLabel;

  /// No description provided for @cloudBrowserChangeDestination.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get cloudBrowserChangeDestination;

  /// No description provided for @cloudBrowserStartImport.
  ///
  /// In en, this message translates to:
  /// **'Start Import'**
  String get cloudBrowserStartImport;

  /// No description provided for @cloudBrowserAuthorizeFolder.
  ///
  /// In en, this message translates to:
  /// **'Please authorize access to the destination folder.'**
  String get cloudBrowserAuthorizeFolder;

  /// No description provided for @cloudBrowserDirectoryInaccessible.
  ///
  /// In en, this message translates to:
  /// **'Destination directory is inaccessible: {error}'**
  String cloudBrowserDirectoryInaccessible(Object error);

  /// No description provided for @cloudBrowserInvalidDownload.
  ///
  /// In en, this message translates to:
  /// **'The downloaded file \"{fileName}\" is not a valid encrypted KDBX vault.'**
  String cloudBrowserInvalidDownload(String fileName);

  /// No description provided for @cloudBrowserFileExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'File Already Exists'**
  String get cloudBrowserFileExistsTitle;

  /// No description provided for @cloudBrowserFileExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'A local vault named \"{fileName}\" already exists in \"{destination}\". Would you like to overwrite it or save with a new name?'**
  String cloudBrowserFileExistsMessage(String fileName, String destination);

  /// No description provided for @cloudBrowserKeepBoth.
  ///
  /// In en, this message translates to:
  /// **'Keep Both (Rename)'**
  String get cloudBrowserKeepBoth;

  /// No description provided for @cloudBrowserOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get cloudBrowserOverwrite;

  /// No description provided for @cloudBrowserNothingImported.
  ///
  /// In en, this message translates to:
  /// **'Nothing was imported.'**
  String get cloudBrowserNothingImported;

  /// No description provided for @cloudBrowserImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, =1{1 vault} other{{count} vaults}} to {destination}.'**
  String cloudBrowserImported(int count, String destination);

  /// No description provided for @cloudBrowserImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import vault: {error}'**
  String cloudBrowserImportFailed(Object error);

  /// No description provided for @cloudBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse {provider}'**
  String cloudBrowserTitle(String provider);

  /// No description provided for @cloudBrowserDeleteSelected.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected from Cloud'**
  String get cloudBrowserDeleteSelected;

  /// No description provided for @cloudBrowserLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load vaults from {provider}: {error}'**
  String cloudBrowserLoadFailed(String provider, Object error);

  /// No description provided for @cloudBrowserAvailableVaults.
  ///
  /// In en, this message translates to:
  /// **'Available Vaults ({count})'**
  String cloudBrowserAvailableVaults(int count);

  /// No description provided for @cloudBrowserEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No .kdbx vault files found'**
  String get cloudBrowserEmptyTitle;

  /// No description provided for @cloudBrowserEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Create or upload vaults into the \"KeyNest\" folder in {provider}.'**
  String cloudBrowserEmptyMessage(String provider);

  /// No description provided for @cloudBrowserInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Storage & Portability'**
  String get cloudBrowserInfoTitle;

  /// No description provided for @cloudBrowserInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'• Open from Cloud: Opens the vault directly from {provider}. Changes synchronize automatically.\n• Import Local Copy: Downloads an independent, encrypted .kdbx copy to your device storage.'**
  String cloudBrowserInfoMessage(String provider);

  /// No description provided for @cloudBrowserOpenInKeyNest.
  ///
  /// In en, this message translates to:
  /// **'Open in KeyNest'**
  String get cloudBrowserOpenInKeyNest;

  /// No description provided for @cloudBrowserSize.
  ///
  /// In en, this message translates to:
  /// **'Size: {size}'**
  String cloudBrowserSize(String size);

  /// No description provided for @cloudBrowserModified.
  ///
  /// In en, this message translates to:
  /// **'Modified: {date}'**
  String cloudBrowserModified(String date);

  /// No description provided for @cloudBrowserLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked / Open'**
  String get cloudBrowserLinked;

  /// No description provided for @cloudManagementDisconnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Account?'**
  String get cloudManagementDisconnectTitle;

  /// No description provided for @cloudManagementDisconnectMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disconnect {provider}? Your local vaults will remain completely intact.'**
  String cloudManagementDisconnectMessage(String provider);

  /// No description provided for @cloudManagementDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get cloudManagementDisconnect;

  /// No description provided for @cloudManagementNothingToSync.
  ///
  /// In en, this message translates to:
  /// **'No vaults currently open to synchronize.'**
  String get cloudManagementNothingToSync;

  /// No description provided for @cloudManagementNoneChecked.
  ///
  /// In en, this message translates to:
  /// **'No vaults were checked for sync. Check at least one vault below.'**
  String get cloudManagementNoneChecked;

  /// No description provided for @cloudManagementSynced.
  ///
  /// In en, this message translates to:
  /// **'Successfully synchronized {count, plural, =1{1 vault} other{{count} vaults}}.'**
  String cloudManagementSynced(int count);

  /// No description provided for @cloudManagementSyncedWithErrors.
  ///
  /// In en, this message translates to:
  /// **'Sync completed: {succeeded} succeeded, {failed} encountered errors.'**
  String cloudManagementSyncedWithErrors(int succeeded, int failed);

  /// No description provided for @cloudManagementSyncError.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String cloudManagementSyncError(Object error);

  /// No description provided for @cloudManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'{provider} Sync'**
  String cloudManagementTitle(String provider);

  /// No description provided for @cloudManagementBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse Cloud Vaults'**
  String get cloudManagementBrowse;

  /// No description provided for @cloudManagementConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get cloudManagementConnected;

  /// No description provided for @cloudManagementFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder: {folder}'**
  String cloudManagementFolder(String folder);

  /// No description provided for @cloudManagementPerVaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Per-Vault Synchronization'**
  String get cloudManagementPerVaultTitle;

  /// No description provided for @cloudManagementPerVaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Select the vaults you want to synchronize with your {provider} account. Unchecked vaults will never be uploaded.'**
  String cloudManagementPerVaultMessage(String provider);

  /// No description provided for @cloudManagementEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No vaults are currently open.'**
  String get cloudManagementEmptyTitle;

  /// No description provided for @cloudManagementEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Open or import a vault in KeyNest to configure its cloud synchronization.'**
  String get cloudManagementEmptyMessage;

  /// No description provided for @cloudManagementSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get cloudManagementSyncing;

  /// No description provided for @cloudManagementSyncSelected.
  ///
  /// In en, this message translates to:
  /// **'Sync Selected Vaults'**
  String get cloudManagementSyncSelected;

  /// No description provided for @cloudManagementSyncedAt.
  ///
  /// In en, this message translates to:
  /// **'Synced {date}'**
  String cloudManagementSyncedAt(String date);

  /// No description provided for @cloudManagementSyncedStatus.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get cloudManagementSyncedStatus;

  /// No description provided for @cloudManagementConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get cloudManagementConflict;

  /// No description provided for @cloudManagementSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get cloudManagementSyncFailed;

  /// No description provided for @cloudManagementConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured to sync'**
  String get cloudManagementConfigured;

  /// No description provided for @cloudManagementSyncDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sync disabled'**
  String get cloudManagementSyncDisabled;

  /// No description provided for @cloudManagementCloudVault.
  ///
  /// In en, this message translates to:
  /// **'Cloud Vault'**
  String get cloudManagementCloudVault;

  /// No description provided for @cloudManagementSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync this vault now'**
  String get cloudManagementSyncNow;

  /// No description provided for @cloudManagementSynchronized.
  ///
  /// In en, this message translates to:
  /// **'Synchronized.'**
  String get cloudManagementSynchronized;

  /// No description provided for @cloudConnectFieldsMissing.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all server and login fields.'**
  String get cloudConnectFieldsMissing;

  /// No description provided for @cloudConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String cloudConnectFailed(Object error);

  /// No description provided for @cloudConnectNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Cloud connection is not configured correctly. Please contact the app administrator.'**
  String get cloudConnectNotConfigured;

  /// No description provided for @cloudConnectDropboxOpened.
  ///
  /// In en, this message translates to:
  /// **'Dropbox opened in your browser. Log in and tap \"Allow\". Dropbox will display an authorization code on the screen.'**
  String get cloudConnectDropboxOpened;

  /// No description provided for @cloudConnectDropboxLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to launch Dropbox authorization browser: {error}'**
  String cloudConnectDropboxLaunchFailed(Object error);

  /// No description provided for @cloudConnectDropboxCancelled.
  ///
  /// In en, this message translates to:
  /// **'Dropbox authorization was cancelled: {error}'**
  String cloudConnectDropboxCancelled(String error);

  /// No description provided for @cloudConnectSuccess.
  ///
  /// In en, this message translates to:
  /// **'Connected to {provider} successfully!'**
  String cloudConnectSuccess(String provider);

  /// No description provided for @cloudConnectDropboxFailed.
  ///
  /// In en, this message translates to:
  /// **'Dropbox authorization failed: {error}'**
  String cloudConnectDropboxFailed(Object error);

  /// No description provided for @cloudConnectDropboxCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'Authorization code expired or invalid. Please click \"Connect with Dropbox\" to get a fresh code.'**
  String get cloudConnectDropboxCodeExpired;

  /// No description provided for @cloudConnectDropboxTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Dropbox Access Token.'**
  String get cloudConnectDropboxTokenMissing;

  /// No description provided for @cloudConnectDropboxTokenFailed.
  ///
  /// In en, this message translates to:
  /// **'Dropbox authentication failed: {error}'**
  String cloudConnectDropboxTokenFailed(Object error);

  /// No description provided for @cloudConnectGoogleCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In was cancelled.'**
  String get cloudConnectGoogleCancelled;

  /// No description provided for @cloudConnectGoogleError10.
  ///
  /// In en, this message translates to:
  /// **'Google Cloud configuration error (Developer Error 10). The Android package name ({packageName}) and SHA-1 signing fingerprint must be added to your Google Cloud Console OAuth client.'**
  String cloudConnectGoogleError10(String packageName);

  /// No description provided for @cloudConnectGoogleError12500.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In error (12500). Please check that the OAuth consent screen is configured and test users are added in Google Cloud Console.'**
  String get cloudConnectGoogleError12500;

  /// No description provided for @cloudConnectGoogleDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive account disconnected successfully. Local vaults are preserved.'**
  String get cloudConnectGoogleDisconnected;

  /// No description provided for @cloudConnectDropboxDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Dropbox account disconnected successfully.'**
  String get cloudConnectDropboxDisconnected;

  /// No description provided for @cloudConnectDisconnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to disconnect {provider}: {error}'**
  String cloudConnectDisconnectFailed(String provider, Object error);

  /// No description provided for @cloudConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect {provider}'**
  String cloudConnectTitle(String provider);

  /// No description provided for @cloudConnectWebDavSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronize your vault with Nextcloud, ownCloud, or custom WebDAV'**
  String get cloudConnectWebDavSubtitle;

  /// No description provided for @cloudConnectDropboxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronize your password vault with your Dropbox account'**
  String get cloudConnectDropboxSubtitle;

  /// No description provided for @cloudConnectGoogleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Store and sync password databases directly in Google Drive'**
  String get cloudConnectGoogleSubtitle;

  /// No description provided for @cloudConnectOtherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Setup cloud synchronization for {provider}'**
  String cloudConnectOtherSubtitle(String provider);

  /// No description provided for @cloudConnectWebDavUrl.
  ///
  /// In en, this message translates to:
  /// **'Server WebDAV URL'**
  String get cloudConnectWebDavUrl;

  /// No description provided for @cloudConnectWebDavUser.
  ///
  /// In en, this message translates to:
  /// **'Username / Email'**
  String get cloudConnectWebDavUser;

  /// No description provided for @cloudConnectWebDavPassword.
  ///
  /// In en, this message translates to:
  /// **'Password / App Password'**
  String get cloudConnectWebDavPassword;

  /// No description provided for @cloudConnectShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get cloudConnectShowPassword;

  /// No description provided for @cloudConnectHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get cloudConnectHidePassword;

  /// No description provided for @cloudConnectWebDavButton.
  ///
  /// In en, this message translates to:
  /// **'Connect & Verify WebDAV'**
  String get cloudConnectWebDavButton;

  /// No description provided for @cloudConnectDropboxModeBrowser.
  ///
  /// In en, this message translates to:
  /// **'OAuth 2.0 (Browser)'**
  String get cloudConnectDropboxModeBrowser;

  /// No description provided for @cloudConnectDropboxModeToken.
  ///
  /// In en, this message translates to:
  /// **'Access Token'**
  String get cloudConnectDropboxModeToken;

  /// No description provided for @cloudConnectDropboxInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'OAuth 2.0 PKCE Authorization'**
  String get cloudConnectDropboxInfoTitle;

  /// No description provided for @cloudConnectDropboxInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'Connect your Dropbox account securely to sync your encrypted KDBX vaults. KeyNest opens Dropbox in your browser where you sign in and grant access.'**
  String get cloudConnectDropboxInfoMessage;

  /// No description provided for @cloudConnectDropboxButton.
  ///
  /// In en, this message translates to:
  /// **'Connect with Dropbox'**
  String get cloudConnectDropboxButton;

  /// No description provided for @cloudConnectDropboxStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dropbox Opened in Browser'**
  String get cloudConnectDropboxStepsTitle;

  /// No description provided for @cloudConnectDropboxSteps.
  ///
  /// In en, this message translates to:
  /// **'1. In your browser, log in and tap \"Allow\".\n2. Dropbox will display an authorization code on the screen.\n3. Copy the code and paste it below to complete connection:'**
  String get cloudConnectDropboxSteps;

  /// No description provided for @cloudConnectDropboxCode.
  ///
  /// In en, this message translates to:
  /// **'Dropbox Authorization Code'**
  String get cloudConnectDropboxCode;

  /// No description provided for @cloudConnectDropboxCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Paste authorization code from Dropbox...'**
  String get cloudConnectDropboxCodeHint;

  /// No description provided for @cloudConnectPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get cloudConnectPaste;

  /// No description provided for @cloudConnectReopenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Reopen Browser'**
  String get cloudConnectReopenBrowser;

  /// No description provided for @cloudConnectStartOver.
  ///
  /// In en, this message translates to:
  /// **'Cancel / Start Over'**
  String get cloudConnectStartOver;

  /// No description provided for @cloudConnectComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete Connection'**
  String get cloudConnectComplete;

  /// No description provided for @cloudConnectDropboxTokenInfo.
  ///
  /// In en, this message translates to:
  /// **'Generate an access token in your Dropbox Developer Console (App Console -> Permissions -> Generate Token).'**
  String get cloudConnectDropboxTokenInfo;

  /// No description provided for @cloudConnectDropboxToken.
  ///
  /// In en, this message translates to:
  /// **'Dropbox Access Token'**
  String get cloudConnectDropboxToken;

  /// No description provided for @cloudConnectShowToken.
  ///
  /// In en, this message translates to:
  /// **'Show token'**
  String get cloudConnectShowToken;

  /// No description provided for @cloudConnectHideToken.
  ///
  /// In en, this message translates to:
  /// **'Hide token'**
  String get cloudConnectHideToken;

  /// No description provided for @cloudConnectDropboxConsole.
  ///
  /// In en, this message translates to:
  /// **'Open Dropbox App Console'**
  String get cloudConnectDropboxConsole;

  /// No description provided for @cloudConnectDropboxTokenButton.
  ///
  /// In en, this message translates to:
  /// **'Connect with Access Token'**
  String get cloudConnectDropboxTokenButton;

  /// No description provided for @cloudConnectGoogleInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Google Drive Synchronization'**
  String get cloudConnectGoogleInfoTitle;

  /// No description provided for @cloudConnectGoogleInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'Connect your Google Drive account to securely store and synchronize your encrypted password vaults across devices. Tapping connect will open Google\'s official sign-in screen to grant access.'**
  String get cloudConnectGoogleInfoMessage;

  /// No description provided for @cloudConnectConnectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {provider}'**
  String cloudConnectConnectedTo(String provider);

  /// No description provided for @cloudConnectStorageLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage Location: {folder} in {provider}'**
  String cloudConnectStorageLocation(String folder, String provider);

  /// No description provided for @cloudConnectReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to synchronize vaults'**
  String get cloudConnectReady;

  /// No description provided for @cloudConnectDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get cloudConnectDisconnect;

  /// No description provided for @cloudConnectManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Management'**
  String get cloudConnectManagementTitle;

  /// No description provided for @cloudConnectManageSync.
  ///
  /// In en, this message translates to:
  /// **'Manage Vault Synchronization'**
  String get cloudConnectManageSync;

  /// No description provided for @cloudConnectManageSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which vaults sync and run manual sync'**
  String get cloudConnectManageSyncSubtitle;

  /// No description provided for @cloudConnectBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse & Import Cloud Vaults'**
  String get cloudConnectBrowse;

  /// No description provided for @cloudConnectBrowseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and import KDBX files stored in your cloud'**
  String get cloudConnectBrowseSubtitle;

  /// No description provided for @vaultSyncUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Up to date: {vaults}'**
  String vaultSyncUpToDate(String vaults);

  /// No description provided for @vaultSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Not synchronized: {vaults}'**
  String vaultSyncFailed(String vaults);

  /// No description provided for @selectFileIntro.
  ///
  /// In en, this message translates to:
  /// **'Open a KeePass (.kdbx) vault or create a new one.'**
  String get selectFileIntro;

  /// No description provided for @selectFileOnComputer.
  ///
  /// In en, this message translates to:
  /// **'On this computer'**
  String get selectFileOnComputer;

  /// No description provided for @selectFileOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get selectFileOnDevice;

  /// No description provided for @selectFileOpenComputerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A .kdbx file on this computer'**
  String get selectFileOpenComputerSubtitle;

  /// No description provided for @selectFileOpenDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A .kdbx file from phone storage or documents'**
  String get selectFileOpenDeviceSubtitle;

  /// No description provided for @selectFileCreateComputerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A new encrypted database on your computer'**
  String get selectFileCreateComputerSubtitle;

  /// No description provided for @selectFileCreateDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A new encrypted database on your device'**
  String get selectFileCreateDeviceSubtitle;

  /// No description provided for @selectFileCloudStorage.
  ///
  /// In en, this message translates to:
  /// **'Cloud storage'**
  String get selectFileCloudStorage;

  /// No description provided for @selectFileRecentVaults.
  ///
  /// In en, this message translates to:
  /// **'Recent vaults'**
  String get selectFileRecentVaults;

  /// No description provided for @selectFileVaultOptions.
  ///
  /// In en, this message translates to:
  /// **'Vault options'**
  String get selectFileVaultOptions;

  /// No description provided for @selectFileFileType.
  ///
  /// In en, this message translates to:
  /// **'KeePass Databases (*.kdbx)'**
  String get selectFileFileType;

  /// No description provided for @selectFileUnnamedFile.
  ///
  /// In en, this message translates to:
  /// **'database'**
  String get selectFileUnnamedFile;

  /// No description provided for @selectFileEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty File'**
  String get selectFileEmptyTitle;

  /// No description provided for @selectFileEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'The selected file \"{fileName}\" is empty (0 bytes). Please select a valid KeePass (.kdbx) file.'**
  String selectFileEmptyMessage(String fileName);

  /// No description provided for @selectFileIncompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Incomplete / Corrupted File'**
  String get selectFileIncompleteTitle;

  /// No description provided for @selectFileIncompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'The selected file \"{fileName}\" contains placeholder data from an incomplete file creation or save. Please select a valid .kdbx file or create a new database.'**
  String selectFileIncompleteMessage(String fileName);

  /// No description provided for @selectFileInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid KeePass File'**
  String get selectFileInvalidTitle;

  /// No description provided for @selectFileInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'The file \"{fileName}\" does not have a valid KeePass header structure. Please verify this is a genuine .kdbx database file.'**
  String selectFileInvalidMessage(String fileName);

  /// No description provided for @selectFilePickerErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error Opening File'**
  String get selectFilePickerErrorTitle;

  /// No description provided for @selectFilePickerErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not access the selected file: {error}'**
  String selectFilePickerErrorMessage(Object error);

  /// No description provided for @credentialsKeyFileDamaged.
  ///
  /// In en, this message translates to:
  /// **'Key file \"{fileName}\" is damaged or invalid. Please locate and select the correct file.'**
  String credentialsKeyFileDamaged(String fileName);

  /// No description provided for @credentialsKeyFileConfigured.
  ///
  /// In en, this message translates to:
  /// **'Vault is configured with key file \"{fileName}\". Please locate and select it.'**
  String credentialsKeyFileConfigured(String fileName);

  /// No description provided for @credentialsKeyFileRequired.
  ///
  /// In en, this message translates to:
  /// **'This vault is protected with key file \"{fileName}\". Please locate and select the key file to unlock.'**
  String credentialsKeyFileRequired(String fileName);

  /// No description provided for @credentialsInvalidKeyFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid Key File'**
  String get credentialsInvalidKeyFileTitle;

  /// No description provided for @credentialsDeselectKeyFile.
  ///
  /// In en, this message translates to:
  /// **'Deselect key file'**
  String get credentialsDeselectKeyFile;

  /// No description provided for @credentialsInvalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid master password or missing key file. If this vault requires a key file, please select it below.'**
  String get credentialsInvalidPassword;

  /// No description provided for @credentialsDecryptionFailed.
  ///
  /// In en, this message translates to:
  /// **'Decryption failed. The master password or key file is incorrect.'**
  String get credentialsDecryptionFailed;

  /// No description provided for @credentialsAlreadyOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Already Open'**
  String get credentialsAlreadyOpenTitle;

  /// No description provided for @credentialsAlreadyOpenMessage.
  ///
  /// In en, this message translates to:
  /// **'The database \"{vault}\" is already open in KeyNest.'**
  String credentialsAlreadyOpenMessage(String vault);

  /// No description provided for @manageFileUpgradeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Upgrading to KDBX 4 (Argon2) is irreversible and older KDBX 3 clients will not be able to open this database. Continue?'**
  String get manageFileUpgradeConfirm;

  /// No description provided for @createFilePasswordFirst.
  ///
  /// In en, this message translates to:
  /// **'Please enter a master password first before choosing file location.'**
  String get createFilePasswordFirst;

  /// No description provided for @createFileConfirmFirst.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your master password so both fields match.'**
  String get createFileConfirmFirst;

  /// No description provided for @createFileConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Master Password'**
  String get createFileConfirmPassword;

  /// No description provided for @createFileConfirmPasswordMissing.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your master password.'**
  String get createFileConfirmPasswordMissing;

  /// No description provided for @createFilePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get createFilePasswordMismatch;

  /// No description provided for @createFileLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to save it'**
  String get createFileLocationTitle;

  /// No description provided for @createFileThisComputer.
  ///
  /// In en, this message translates to:
  /// **'This computer'**
  String get createFileThisComputer;

  /// No description provided for @createFilePhoneFolder.
  ///
  /// In en, this message translates to:
  /// **'Phone folder'**
  String get createFilePhoneFolder;

  /// No description provided for @createFileSelectedPath.
  ///
  /// In en, this message translates to:
  /// **'Selected: {path}'**
  String createFileSelectedPath(String path);

  /// No description provided for @createFileComputerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Documents, Desktop or any folder you choose'**
  String get createFileComputerSubtitle;

  /// No description provided for @createFilePhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Phone storage, Documents or SD card'**
  String get createFilePhoneSubtitle;

  /// No description provided for @createFilePathLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder Path or File Name'**
  String get createFilePathLabel;

  /// No description provided for @createFilePathHint.
  ///
  /// In en, this message translates to:
  /// **'Enter folder path...'**
  String get createFilePathHint;

  /// No description provided for @createFileBrowsePicker.
  ///
  /// In en, this message translates to:
  /// **'Browse with System File Picker'**
  String get createFileBrowsePicker;

  /// No description provided for @createFileDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get createFileDocuments;

  /// No description provided for @createFilePhoneStorage.
  ///
  /// In en, this message translates to:
  /// **'Phone Storage'**
  String get createFilePhoneStorage;

  /// No description provided for @createFileBrowseFilesystem.
  ///
  /// In en, this message translates to:
  /// **'Browse Filesystem'**
  String get createFileBrowseFilesystem;

  /// No description provided for @createFileAppStorage.
  ///
  /// In en, this message translates to:
  /// **'App storage'**
  String get createFileAppStorage;

  /// No description provided for @createFileAppStorageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kept inside KeyNest, hidden from file managers'**
  String get createFileAppStorageSubtitle;

  /// No description provided for @createFileCloudStorage.
  ///
  /// In en, this message translates to:
  /// **'Cloud storage'**
  String get createFileCloudStorage;

  /// No description provided for @createFileCloudTarget.
  ///
  /// In en, this message translates to:
  /// **'Target: {destination}'**
  String createFileCloudTarget(String destination);

  /// No description provided for @createFileCloudSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Dropbox, Google Drive, Nextcloud or WebDAV'**
  String get createFileCloudSubtitle;

  /// No description provided for @createFileConnectProvider.
  ///
  /// In en, this message translates to:
  /// **'{provider} (Connect)'**
  String createFileConnectProvider(String provider);

  /// No description provided for @createFilePathMissing.
  ///
  /// In en, this message translates to:
  /// **'Please select or enter a valid file path.'**
  String get createFilePathMissing;

  /// No description provided for @createFileCloudTargetMissing.
  ///
  /// In en, this message translates to:
  /// **'Please select a cloud storage destination.'**
  String get createFileCloudTargetMissing;

  /// No description provided for @lockedScreenUnlockFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not unlock KeyNest. Try again, or enter your master password.'**
  String get lockedScreenUnlockFailed;

  /// No description provided for @lockedScreenBiometricFailed.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication was cancelled or failed.'**
  String get lockedScreenBiometricFailed;

  /// No description provided for @lockedScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'KeyNest is locked'**
  String get lockedScreenTitle;

  /// No description provided for @lockedScreenMessage.
  ///
  /// In en, this message translates to:
  /// **'Unlock to see your passwords and items.'**
  String get lockedScreenMessage;

  /// No description provided for @lockedScreenUnlockBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Biometrics'**
  String get lockedScreenUnlockBiometrics;

  /// No description provided for @lockedScreenEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Master Password'**
  String get lockedScreenEnterPassword;

  /// No description provided for @lockedScreenOpenOther.
  ///
  /// In en, this message translates to:
  /// **'Open a different vault'**
  String get lockedScreenOpenOther;

  /// No description provided for @cloudStorageBrowseFolders.
  ///
  /// In en, this message translates to:
  /// **'Browse Folders'**
  String get cloudStorageBrowseFolders;

  /// No description provided for @cloudStorageSearchFiles.
  ///
  /// In en, this message translates to:
  /// **'Search Files'**
  String get cloudStorageSearchFiles;

  /// No description provided for @cloudStorageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load files from {provider}. Check your connection and try again.\n\n{error}'**
  String cloudStorageLoadFailed(String provider, Object error);

  /// No description provided for @preferencesSecurityHeader.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get preferencesSecurityHeader;

  /// No description provided for @preferencesChangeMasterPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update master password for open vaults'**
  String get preferencesChangeMasterPasswordSubtitle;

  /// No description provided for @preferencesLockAllSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Instantly lock and secure all open vaults'**
  String get preferencesLockAllSubtitle;

  /// No description provided for @preferencesClearQuickUnlockConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear Quick Unlock credentials and close all open vaults?'**
  String get preferencesClearQuickUnlockConfirm;

  /// No description provided for @preferencesAllowScreenshotsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Disabled by default for security'**
  String get preferencesAllowScreenshotsSubtitle;

  /// No description provided for @preferencesVaultStorageHeader.
  ///
  /// In en, this message translates to:
  /// **'Vault & Storage'**
  String get preferencesVaultStorageHeader;

  /// No description provided for @preferencesManageVaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Vaults & Folders'**
  String get preferencesManageVaultsTitle;

  /// No description provided for @preferencesManageVaultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active vault} other{{count} active vaults}} • Organize hierarchy'**
  String preferencesManageVaultsSubtitle(int count);

  /// No description provided for @preferencesVaultMergeHeader.
  ///
  /// In en, this message translates to:
  /// **'Vault Merge'**
  String get preferencesVaultMergeHeader;

  /// No description provided for @preferencesMergeVaultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Combine entries and folder hierarchies from multiple open vaults'**
  String get preferencesMergeVaultsSubtitle;

  /// No description provided for @preferencesCloudHeader.
  ///
  /// In en, this message translates to:
  /// **'Your Own Cloud'**
  String get preferencesCloudHeader;

  /// No description provided for @preferencesGoogleDriveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync vault databases seamlessly with Google Drive'**
  String get preferencesGoogleDriveSubtitle;

  /// No description provided for @preferencesDropboxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect and synchronize with your Dropbox account'**
  String get preferencesDropboxSubtitle;

  /// No description provided for @preferencesWebDavSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Nextcloud, ownCloud, or custom WebDAV server'**
  String get preferencesWebDavSubtitle;

  /// No description provided for @preferencesSyncOpenVaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Open Vaults Now'**
  String get preferencesSyncOpenVaultsTitle;

  /// No description provided for @preferencesSyncOpenVaultsBusy.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing open vaults with storage, please wait…'**
  String get preferencesSyncOpenVaultsBusy;

  /// No description provided for @preferencesSyncOpenVaultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Force sync remote cloud storage with local cache'**
  String get preferencesSyncOpenVaultsSubtitle;

  /// No description provided for @preferencesAutoLockHeader.
  ///
  /// In en, this message translates to:
  /// **'Security & Auto-Lock'**
  String get preferencesAutoLockHeader;

  /// No description provided for @preferencesAutoLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Lock Vault'**
  String get preferencesAutoLockTitle;

  /// No description provided for @preferencesAutoLockTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timeout: {duration}'**
  String preferencesAutoLockTimeout(String duration);

  /// No description provided for @preferencesClipboardClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clipboard Auto-Clear'**
  String get preferencesClipboardClearTitle;

  /// No description provided for @preferencesClipboardClearAfter.
  ///
  /// In en, this message translates to:
  /// **'Clear copied secrets after: {duration}'**
  String preferencesClipboardClearAfter(String duration);

  /// No description provided for @preferencesDataHeader.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get preferencesDataHeader;

  /// No description provided for @preferencesImportExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export KDBX, CSV, JSON • Import Bitwarden, LastPass, CSV'**
  String get preferencesImportExportSubtitle;

  /// No description provided for @preferencesVaultHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Health Overview'**
  String get preferencesVaultHealthTitle;

  /// No description provided for @preferencesVaultHealthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check weak passwords, duplicates, 2FA, and card expiry'**
  String get preferencesVaultHealthSubtitle;

  /// No description provided for @preferencesDuplicatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Find & Clean Duplicates'**
  String get preferencesDuplicatesTitle;

  /// No description provided for @preferencesDuplicatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan for matching logins, websites, and usernames'**
  String get preferencesDuplicatesSubtitle;

  /// No description provided for @preferencesCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get preferencesCategoriesTitle;

  /// No description provided for @preferencesCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Custom labels, colors, and organization'**
  String get preferencesCategoriesSubtitle;

  /// No description provided for @preferencesRecentlyDeletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently Deleted'**
  String get preferencesRecentlyDeletedTitle;

  /// No description provided for @preferencesRecentlyDeletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recycle bin • Restore or purge items'**
  String get preferencesRecentlyDeletedSubtitle;

  /// No description provided for @preferencesToolsHeader.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get preferencesToolsHeader;

  /// No description provided for @preferencesGeneratePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate strong passwords and passphrases'**
  String get preferencesGeneratePasswordSubtitle;

  /// No description provided for @preferencesAppearanceHeader.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get preferencesAppearanceHeader;

  /// No description provided for @preferencesWebsiteIconsTitle.
  ///
  /// In en, this message translates to:
  /// **'Fetch website icons'**
  String get preferencesWebsiteIconsTitle;

  /// No description provided for @preferencesWebsiteIconsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When enabled, requests website icons from external services (Google, DuckDuckGo) using domain names in the {fieldName} field.'**
  String preferencesWebsiteIconsSubtitle(String fieldName);

  /// No description provided for @preferencesAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'KeyNest Password Manager'**
  String get preferencesAboutTitle;

  /// No description provided for @preferencesAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Help, About, and Contact'**
  String get preferencesAboutSubtitle;

  /// No description provided for @preferencesAutoLockImmediate.
  ///
  /// In en, this message translates to:
  /// **'Immediate on background'**
  String get preferencesAutoLockImmediate;

  /// No description provided for @preferencesNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get preferencesNever;

  /// No description provided for @preferencesNeverNotRecommended.
  ///
  /// In en, this message translates to:
  /// **'Never (Not Recommended)'**
  String get preferencesNeverNotRecommended;

  /// No description provided for @preferencesMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String preferencesMinutes(int count);

  /// No description provided for @preferencesMinutesRecommended.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute (Recommended)} other{{count} minutes (Recommended)}}'**
  String preferencesMinutesRecommended(int count);

  /// No description provided for @preferencesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second} other{{count} seconds}}'**
  String preferencesSeconds(int count);

  /// No description provided for @preferencesSecondsRecommended.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second (Recommended)} other{{count} seconds (Recommended)}}'**
  String preferencesSecondsRecommended(int count);

  /// No description provided for @preferencesAutoLockMessage.
  ///
  /// In en, this message translates to:
  /// **'Lock database when KeyNest is sent to background.'**
  String get preferencesAutoLockMessage;

  /// No description provided for @preferencesClipboardClearMessage.
  ///
  /// In en, this message translates to:
  /// **'Automatically wipe sensitive credentials from the clipboard after copying.'**
  String get preferencesClipboardClearMessage;

  /// No description provided for @preferencesCloudConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get preferencesCloudConnected;

  /// No description provided for @preferencesCloudConnectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connected and ready to sync'**
  String get preferencesCloudConnectedSubtitle;

  /// No description provided for @preferencesCloudConfigure.
  ///
  /// In en, this message translates to:
  /// **'Configure {provider}'**
  String preferencesCloudConfigure(String provider);

  /// No description provided for @preferencesCloudDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect {provider}'**
  String preferencesCloudDisconnect(String provider);

  /// No description provided for @preferencesCloudDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disconnect {provider}? Your local vault files will not be deleted.'**
  String preferencesCloudDisconnectConfirm(String provider);

  /// No description provided for @preferencesCloudDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected from {provider}. Your local vault was not deleted.'**
  String preferencesCloudDisconnected(String provider);

  /// No description provided for @preferencesCloudConnectSuccess.
  ///
  /// In en, this message translates to:
  /// **'Connected to {provider} successfully!'**
  String preferencesCloudConnectSuccess(String provider);

  /// No description provided for @preferencesCloudConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get preferencesCloudConnect;

  /// No description provided for @preferencesCloudSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync Vault with {provider}'**
  String preferencesCloudSyncTitle(String provider);

  /// No description provided for @preferencesCloudRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from {provider} Backup'**
  String preferencesCloudRestoreTitle(String provider);

  /// No description provided for @preferencesCloudBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'{provider} Backups (Last 5)'**
  String preferencesCloudBackupsTitle(String provider);

  /// No description provided for @preferencesCloudNoOpenVaults.
  ///
  /// In en, this message translates to:
  /// **'Please unlock or open your vault first before synchronizing with {provider}.'**
  String preferencesCloudNoOpenVaults(String provider);

  /// No description provided for @preferencesCloudSyncing.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing with {provider}...'**
  String preferencesCloudSyncing(String provider);

  /// No description provided for @preferencesCloudNoBackups.
  ///
  /// In en, this message translates to:
  /// **'No local backups have been created yet. Backups are created automatically before every {provider} sync (keeping the last 5).'**
  String preferencesCloudNoBackups(String provider);

  /// No description provided for @preferencesNoBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Backups Available'**
  String get preferencesNoBackupsTitle;

  /// No description provided for @preferencesCloudSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to synchronize open vault now'**
  String get preferencesCloudSyncHint;

  /// No description provided for @preferencesCloudSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get preferencesCloudSyncNow;

  /// No description provided for @preferencesCloudRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and restore from the last 5 automatic pre-sync backups'**
  String get preferencesCloudRestoreSubtitle;

  /// No description provided for @preferencesNoOpenVaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Open Vaults'**
  String get preferencesNoOpenVaultsTitle;

  /// No description provided for @preferencesSyncCompleted.
  ///
  /// In en, this message translates to:
  /// **'Sync completed.'**
  String get preferencesSyncCompleted;

  /// No description provided for @preferencesSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed.'**
  String get preferencesSyncFailed;

  /// No description provided for @preferencesSyncError.
  ///
  /// In en, this message translates to:
  /// **'Sync error: {error}'**
  String preferencesSyncError(String error);

  /// No description provided for @preferencesSyncFailedError.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String preferencesSyncFailedError(String error);

  /// No description provided for @preferencesBackupsMessage.
  ///
  /// In en, this message translates to:
  /// **'A snapshot is saved automatically before each sync.'**
  String get preferencesBackupsMessage;

  /// No description provided for @preferencesBackupVaultNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Open its vault to restore it'**
  String get preferencesBackupVaultNotOpen;

  /// No description provided for @preferencesRestoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get preferencesRestoreBackupTitle;

  /// No description provided for @preferencesRestoreBackupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Everything in \"{vault}\" will be replaced with the contents of {backup}. The current state is kept as a new backup.'**
  String preferencesRestoreBackupConfirm(String vault, String backup);

  /// No description provided for @preferencesRestoreBackupSuccess.
  ///
  /// In en, this message translates to:
  /// **'\"{vault}\" was restored from the backup'**
  String preferencesRestoreBackupSuccess(String vault);

  /// No description provided for @preferencesRestoreBackupNotPossible.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. {reason}'**
  String preferencesRestoreBackupNotPossible(String reason);

  /// No description provided for @preferencesRestoreBackupError.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed. The backup could not be restored: {error}'**
  String preferencesRestoreBackupError(String error);

  /// No description provided for @preferencesNoOpenVaultsToSync.
  ///
  /// In en, this message translates to:
  /// **'There are no vaults currently unlocked or open to synchronize. Please open or unlock your database first, then use this option to sync.'**
  String get preferencesNoOpenVaultsToSync;

  /// No description provided for @preferencesSyncVaultMerged.
  ///
  /// In en, this message translates to:
  /// **'{vault}: Merged updates from storage'**
  String preferencesSyncVaultMerged(String vault);

  /// No description provided for @preferencesSyncVaultUpToDate.
  ///
  /// In en, this message translates to:
  /// **'{vault}: Up to date'**
  String preferencesSyncVaultUpToDate(String vault);

  /// No description provided for @preferencesSyncVaultError.
  ///
  /// In en, this message translates to:
  /// **'{vault}: Error ({error})'**
  String preferencesSyncVaultError(String vault, String error);

  /// No description provided for @preferencesSyncAllSuccess.
  ///
  /// In en, this message translates to:
  /// **'All open vaults ({count}) synchronized successfully!\n{details}'**
  String preferencesSyncAllSuccess(int count, String details);

  /// No description provided for @preferencesSyncIssues.
  ///
  /// In en, this message translates to:
  /// **'Sync completed with issues:\n{details}'**
  String preferencesSyncIssues(String details);

  /// No description provided for @preferencesClearQuickUnlockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Biometric Storage?'**
  String get preferencesClearQuickUnlockConfirmTitle;

  /// No description provided for @preferencesClearQuickUnlockLocksVaults.
  ///
  /// In en, this message translates to:
  /// **'All vaults are locked, and you will need the master password to open them again.'**
  String get preferencesClearQuickUnlockLocksVaults;

  /// No description provided for @aboutBrowserError.
  ///
  /// In en, this message translates to:
  /// **'Could not open browser. Link copied: {url}'**
  String aboutBrowserError(String url);

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About KeyNest'**
  String get aboutTitle;

  /// No description provided for @aboutRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh Repository Info'**
  String get aboutRefreshTooltip;

  /// No description provided for @aboutRateLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'GitHub API Rate Limit'**
  String get aboutRateLimitTitle;

  /// No description provided for @aboutRateLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'Showing cached repository details. Rate limit resets shortly.'**
  String get aboutRateLimitMessage;

  /// No description provided for @aboutOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline / Cached View'**
  String get aboutOfflineTitle;

  /// No description provided for @aboutFooter.
  ///
  /// In en, this message translates to:
  /// **'KeyNest • Secure KeePass Password Manager\nZero-Knowledge Architecture'**
  String get aboutFooter;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Free, open-source, cross-platform password manager built on the KeePass KDBX format.'**
  String get aboutDescription;

  /// No description provided for @aboutProjectHeader.
  ///
  /// In en, this message translates to:
  /// **'Project Information'**
  String get aboutProjectHeader;

  /// No description provided for @aboutRepositoryTitle.
  ///
  /// In en, this message translates to:
  /// **'GitHub Repository'**
  String get aboutRepositoryTitle;

  /// No description provided for @aboutUserGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'User Guide & Documentation'**
  String get aboutUserGuideTitle;

  /// No description provided for @aboutUserGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read the official handbook'**
  String get aboutUserGuideSubtitle;

  /// No description provided for @aboutIssuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Issue Tracker'**
  String get aboutIssuesTitle;

  /// No description provided for @aboutIssuesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Report bugs and feature requests'**
  String get aboutIssuesSubtitle;

  /// No description provided for @aboutContributingTitle.
  ///
  /// In en, this message translates to:
  /// **'Contribution Guidelines'**
  String get aboutContributingTitle;

  /// No description provided for @aboutContributingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn how to contribute to KeyNest'**
  String get aboutContributingSubtitle;

  /// No description provided for @aboutReleaseHeader.
  ///
  /// In en, this message translates to:
  /// **'Latest Release'**
  String get aboutReleaseHeader;

  /// No description provided for @aboutReleaseNoDescription.
  ///
  /// In en, this message translates to:
  /// **'The release notes on GitHub describe what changed.'**
  String get aboutReleaseNoDescription;

  /// No description provided for @aboutReleaseNotes.
  ///
  /// In en, this message translates to:
  /// **'Release Notes'**
  String get aboutReleaseNotes;

  /// No description provided for @aboutReleaseApk.
  ///
  /// In en, this message translates to:
  /// **'APK Asset'**
  String get aboutReleaseApk;

  /// No description provided for @aboutLicensesHeader.
  ///
  /// In en, this message translates to:
  /// **'Open-Source Licenses'**
  String get aboutLicensesHeader;

  /// No description provided for @aboutProjectLicenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Project License'**
  String get aboutProjectLicenseTitle;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'What KeyNest stores and what leaves your device'**
  String get aboutPrivacySubtitle;

  /// No description provided for @aboutDependencyLicensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Third-Party Dependency Licenses'**
  String get aboutDependencyLicensesTitle;

  /// No description provided for @aboutDependencyLicensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View bundled open-source package licenses'**
  String get aboutDependencyLicensesSubtitle;

  /// No description provided for @aboutSupportHeader.
  ///
  /// In en, this message translates to:
  /// **'Help & Contact'**
  String get aboutSupportHeader;

  /// No description provided for @aboutEmailSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Email KeyNest Support'**
  String get aboutEmailSupportTitle;

  /// No description provided for @aboutSendLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Diagnostic Logs'**
  String get aboutSendLogsTitle;

  /// No description provided for @aboutSendLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Safely prepare and share diagnostic info'**
  String get aboutSendLogsSubtitle;

  /// No description provided for @aboutLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading KeyNest project data from GitHub...'**
  String get aboutLoading;

  /// No description provided for @appBarMenuThemeSelection.
  ///
  /// In en, this message translates to:
  /// **'Theme Selection'**
  String get appBarMenuThemeSelection;

  /// No description provided for @appBarMenuLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get appBarMenuLightTheme;

  /// No description provided for @appBarMenuDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get appBarMenuDarkTheme;

  /// No description provided for @appBarMenuSendLogs.
  ///
  /// In en, this message translates to:
  /// **'Send Logs'**
  String get appBarMenuSendLogs;

  /// No description provided for @importExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import & Export'**
  String get importExportTitle;

  /// No description provided for @appBarMenuVaultHealth.
  ///
  /// In en, this message translates to:
  /// **'Vault Health'**
  String get appBarMenuVaultHealth;

  /// No description provided for @appBarMenuFindDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Find Duplicates'**
  String get appBarMenuFindDuplicates;

  /// No description provided for @appBarMenuSyncOpenVaults.
  ///
  /// In en, this message translates to:
  /// **'Sync Open Vaults'**
  String get appBarMenuSyncOpenVaults;

  /// No description provided for @appBarMenuSendLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share diagnostic logs'**
  String get appBarMenuSendLogsSubtitle;

  /// No description provided for @importExportNoVaultForImport.
  ///
  /// In en, this message translates to:
  /// **'Please unlock or open a vault before importing.'**
  String get importExportNoVaultForImport;

  /// No description provided for @importExportVaultUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected vault is no longer available.'**
  String get importExportVaultUnavailable;

  /// No description provided for @importExportTrashSelected.
  ///
  /// In en, this message translates to:
  /// **'Cannot import into Trash. Please select an active folder.'**
  String get importExportTrashSelected;

  /// No description provided for @importExportNoVaultForExport.
  ///
  /// In en, this message translates to:
  /// **'No active vault open to export.'**
  String get importExportNoVaultForExport;

  /// No description provided for @importExportExportingKdbx.
  ///
  /// In en, this message translates to:
  /// **'Encrypting and exporting KDBX vault...'**
  String get importExportExportingKdbx;

  /// No description provided for @importExportKdbxExported.
  ///
  /// In en, this message translates to:
  /// **'Encrypted KDBX backup exported successfully ({count, plural, =1{1 item} other{{count} items}})!'**
  String importExportKdbxExported(int count);

  /// No description provided for @importExportExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get importExportExportFailed;

  /// No description provided for @importExportExportingCsv.
  ///
  /// In en, this message translates to:
  /// **'Exporting passwords to CSV...'**
  String get importExportExportingCsv;

  /// No description provided for @importExportCsvExported.
  ///
  /// In en, this message translates to:
  /// **'Exported {count, plural, =1{1 credential} other{{count} credentials}} to CSV.'**
  String importExportCsvExported(int count);

  /// No description provided for @importExportExportingJson.
  ///
  /// In en, this message translates to:
  /// **'Exporting passwords to JSON...'**
  String get importExportExportingJson;

  /// No description provided for @importExportJsonExported.
  ///
  /// In en, this message translates to:
  /// **'Exported {count, plural, =1{1 credential} other{{count} credentials}} to JSON.'**
  String importExportJsonExported(int count);

  /// No description provided for @importExportFileTypeKdbx.
  ///
  /// In en, this message translates to:
  /// **'KeePass Database'**
  String get importExportFileTypeKdbx;

  /// No description provided for @importExportCredentialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Credentials for {fileName}'**
  String importExportCredentialsTitle(String fileName);

  /// No description provided for @importExportImportingKdbx.
  ///
  /// In en, this message translates to:
  /// **'Decrypting and importing KDBX...'**
  String get importExportImportingKdbx;

  /// No description provided for @importExportKdbxImported.
  ///
  /// In en, this message translates to:
  /// **'Successfully merged {count, plural, =1{1 entry} other{{count} entries}} from KDBX!'**
  String importExportKdbxImported(int count);

  /// No description provided for @importExportImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importExportImportFailed;

  /// No description provided for @importExportImportError.
  ///
  /// In en, this message translates to:
  /// **'Import error: {error}'**
  String importExportImportError(String error);

  /// No description provided for @importExportFileTypeCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV or Text File'**
  String get importExportFileTypeCsv;

  /// No description provided for @importExportReadingCsv.
  ///
  /// In en, this message translates to:
  /// **'Reading CSV file...'**
  String get importExportReadingCsv;

  /// No description provided for @importExportCsvEmpty.
  ///
  /// In en, this message translates to:
  /// **'CSV file is empty or does not have headers.'**
  String get importExportCsvEmpty;

  /// No description provided for @importExportCsvImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, =1{1 credential} other{{count} credentials}} successfully!'**
  String importExportCsvImported(int count);

  /// No description provided for @importExportJsonDocument.
  ///
  /// In en, this message translates to:
  /// **'JSON Document'**
  String get importExportJsonDocument;

  /// No description provided for @importExportImportingJson.
  ///
  /// In en, this message translates to:
  /// **'Importing credentials from JSON...'**
  String get importExportImportingJson;

  /// No description provided for @importExportJsonImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, =1{1 credential} other{{count} credentials}} from JSON!'**
  String importExportJsonImported(int count);

  /// No description provided for @importExportCredentialsMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter master password and/or select key file:'**
  String get importExportCredentialsMessage;

  /// No description provided for @importExportNoKeyFile.
  ///
  /// In en, this message translates to:
  /// **'No Key File Selected'**
  String get importExportNoKeyFile;

  /// No description provided for @importExportKeyFileSelected.
  ///
  /// In en, this message translates to:
  /// **'Key File Selected'**
  String get importExportKeyFileSelected;

  /// No description provided for @importExportRemoveKeyFile.
  ///
  /// In en, this message translates to:
  /// **'Remove key file'**
  String get importExportRemoveKeyFile;

  /// No description provided for @importExportInvalidKeyFile.
  ///
  /// In en, this message translates to:
  /// **'Invalid Key File'**
  String get importExportInvalidKeyFile;

  /// No description provided for @importExportFileTypeKeyFiles.
  ///
  /// In en, this message translates to:
  /// **'Key Files (*.key, *.keyx, *.xml)'**
  String get importExportFileTypeKeyFiles;

  /// No description provided for @importExportBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get importExportBrowse;

  /// No description provided for @importExportUnlockAndMerge.
  ///
  /// In en, this message translates to:
  /// **'Unlock & Merge'**
  String get importExportUnlockAndMerge;

  /// No description provided for @importExportExportKdbxTitle.
  ///
  /// In en, this message translates to:
  /// **'Export KeePass (.kdbx)'**
  String get importExportExportKdbxTitle;

  /// No description provided for @importExportBadgeEncrypted.
  ///
  /// In en, this message translates to:
  /// **'ENCRYPTED'**
  String get importExportBadgeEncrypted;

  /// No description provided for @importExportExportKdbxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A KDBX 4.0 copy protected by a master password. The safe choice for backups.'**
  String get importExportExportKdbxSubtitle;

  /// No description provided for @importExportExportKdbx.
  ///
  /// In en, this message translates to:
  /// **'Export KDBX'**
  String get importExportExportKdbx;

  /// No description provided for @importExportExportCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'Export CSV Spreadsheet'**
  String get importExportExportCsvTitle;

  /// No description provided for @importExportBadgeUnencrypted.
  ///
  /// In en, this message translates to:
  /// **'UNENCRYPTED'**
  String get importExportBadgeUnencrypted;

  /// No description provided for @importExportExportCsvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Titles, logins, passwords, URLs and TOTP secrets as plain text.'**
  String get importExportExportCsvSubtitle;

  /// No description provided for @importExportExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get importExportExportCsv;

  /// No description provided for @importExportExportJsonTitle.
  ///
  /// In en, this message translates to:
  /// **'Export JSON Document'**
  String get importExportExportJsonTitle;

  /// No description provided for @importExportExportJsonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All entry fields and custom attributes as plain text.'**
  String get importExportExportJsonSubtitle;

  /// No description provided for @importExportExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get importExportExportJson;

  /// No description provided for @importExportImportKdbxTitle.
  ///
  /// In en, this message translates to:
  /// **'KeePass Database (.kdbx)'**
  String get importExportImportKdbxTitle;

  /// No description provided for @importExportImportKdbxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Merge entries from another KeePass 3.x / 4.x vault into your current database.'**
  String get importExportImportKdbxSubtitle;

  /// No description provided for @importExportSelectKdbx.
  ///
  /// In en, this message translates to:
  /// **'Select .kdbx'**
  String get importExportSelectKdbx;

  /// No description provided for @importExportImportCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'CSV Spreadsheet (.csv)'**
  String get importExportImportCsvTitle;

  /// No description provided for @importExportBadgeUnified.
  ///
  /// In en, this message translates to:
  /// **'UNIFIED IMPORT'**
  String get importExportBadgeUnified;

  /// No description provided for @importExportImportCsvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import credentials from Bitwarden, LastPass, or any CSV with Quick Import or Custom Field Mapping.'**
  String get importExportImportCsvSubtitle;

  /// No description provided for @importExportImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get importExportImportCsv;

  /// No description provided for @importExportImportJsonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import credentials from KeyNest or Bitwarden JSON export files.'**
  String get importExportImportJsonSubtitle;

  /// No description provided for @importExportImportJson.
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get importExportImportJson;

  /// No description provided for @importExportProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get importExportProcessing;

  /// No description provided for @csvImportVaultUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Selected vault is no longer available.'**
  String get csvImportVaultUnavailable;

  /// No description provided for @csvImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed.'**
  String get csvImportFailed;

  /// No description provided for @importExportRootFolder.
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get importExportRootFolder;

  /// No description provided for @csvImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import CSV Spreadsheet'**
  String get csvImportTitle;

  /// No description provided for @csvImportFileSummary.
  ///
  /// In en, this message translates to:
  /// **'{fileName} • {count, plural, =1{1 entry} other{{count} entries}}'**
  String csvImportFileSummary(String fileName, int count);

  /// No description provided for @csvImportImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing and encrypting entries...'**
  String get csvImportImporting;

  /// No description provided for @csvImportDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination Vault'**
  String get csvImportDestination;

  /// No description provided for @csvImportChangeDestination.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get csvImportChangeDestination;

  /// No description provided for @csvImportModeQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick Import'**
  String get csvImportModeQuick;

  /// No description provided for @csvImportModeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Mapping'**
  String get csvImportModeCustom;

  /// No description provided for @csvImportModeQuickHint.
  ///
  /// In en, this message translates to:
  /// **'Quick Import automatically detects headers from Bitwarden, LastPass, KeePass, and generic CSV tables.'**
  String get csvImportModeQuickHint;

  /// No description provided for @csvImportSwitchToCustom.
  ///
  /// In en, this message translates to:
  /// **'Switch to Custom Mapping to choose the columns yourself.'**
  String get csvImportSwitchToCustom;

  /// No description provided for @csvImportDetectedColumns.
  ///
  /// In en, this message translates to:
  /// **'Detected columns ({count})'**
  String csvImportDetectedColumns(int count);

  /// No description provided for @csvImportCustomize.
  ///
  /// In en, this message translates to:
  /// **'Customize column assignments →'**
  String get csvImportCustomize;

  /// No description provided for @csvImportModeCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Manually map each column to any KeyNest field or create a custom field. Your manual selections override original column names.'**
  String get csvImportModeCustomHint;

  /// No description provided for @csvImportColumnAssignments.
  ///
  /// In en, this message translates to:
  /// **'Column assignments ({count})'**
  String csvImportColumnAssignments(int count);

  /// No description provided for @csvImportColumnNumber.
  ///
  /// In en, this message translates to:
  /// **'Col {number}'**
  String csvImportColumnNumber(int number);

  /// No description provided for @csvImportSample.
  ///
  /// In en, this message translates to:
  /// **'Sample: \"{value}\"'**
  String csvImportSample(String value);

  /// No description provided for @csvImportMapTo.
  ///
  /// In en, this message translates to:
  /// **'Map to:'**
  String get csvImportMapTo;

  /// No description provided for @csvImportCustomFieldName.
  ///
  /// In en, this message translates to:
  /// **'Custom Field Name'**
  String get csvImportCustomFieldName;

  /// No description provided for @csvImportMapToCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Field (User Defined)'**
  String get csvImportMapToCustom;

  /// No description provided for @csvImportMapToSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip (Do not import)'**
  String get csvImportMapToSkip;

  /// No description provided for @csvImportDuplicatesHeader.
  ///
  /// In en, this message translates to:
  /// **'Duplicates'**
  String get csvImportDuplicatesHeader;

  /// No description provided for @csvImportDuplicatesSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip duplicate entries (Recommended)'**
  String get csvImportDuplicatesSkip;

  /// No description provided for @csvImportDuplicatesUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update existing entries with new values'**
  String get csvImportDuplicatesUpdate;

  /// No description provided for @csvImportDuplicatesKeepBoth.
  ///
  /// In en, this message translates to:
  /// **'Keep both (Create duplicate records)'**
  String get csvImportDuplicatesKeepBoth;

  /// No description provided for @csvImportPreviewHeader.
  ///
  /// In en, this message translates to:
  /// **'Record preview'**
  String get csvImportPreviewHeader;

  /// No description provided for @csvImportHideSecrets.
  ///
  /// In en, this message translates to:
  /// **'Hide Secrets'**
  String get csvImportHideSecrets;

  /// No description provided for @csvImportRevealSecrets.
  ///
  /// In en, this message translates to:
  /// **'Reveal Secrets'**
  String get csvImportRevealSecrets;

  /// No description provided for @csvImportHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get csvImportHide;

  /// No description provided for @csvImportReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get csvImportReveal;

  /// No description provided for @csvImportValidCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Valid Record} other{{count} Valid Records}} (Sample)'**
  String csvImportValidCount(int count);

  /// No description provided for @csvImportIssueCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Issue Found} other{{count} Issues Found}}'**
  String csvImportIssueCount(int count);

  /// No description provided for @csvImportNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records found in CSV file.'**
  String get csvImportNoRecords;

  /// No description provided for @csvImportRowNumber.
  ///
  /// In en, this message translates to:
  /// **'Row #{number}'**
  String csvImportRowNumber(int number);

  /// No description provided for @csvImportRowValid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get csvImportRowValid;

  /// No description provided for @csvImportRowInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get csvImportRowInvalid;

  /// No description provided for @csvImportEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get csvImportEmptyValue;

  /// No description provided for @csvImportMappingErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Mapping Conflict / Incomplete Mapping'**
  String get csvImportMappingErrorTitle;

  /// No description provided for @csvImportButtonBusy.
  ///
  /// In en, this message translates to:
  /// **'Importing...'**
  String get csvImportButtonBusy;

  /// No description provided for @csvImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import {count, plural, =1{1 Entry} other{{count} Entries}}'**
  String csvImportButton(int count);

  /// No description provided for @mergeVaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge KDBX Vaults'**
  String get mergeVaultsTitle;

  /// No description provided for @mergeVaultsMerging.
  ///
  /// In en, this message translates to:
  /// **'Merging vaults...'**
  String get mergeVaultsMerging;

  /// No description provided for @mergeVaultsMergingDetails.
  ///
  /// In en, this message translates to:
  /// **'Preserving folders, attachments, and entry fields'**
  String get mergeVaultsMergingDetails;

  /// No description provided for @mergeVaultsDestinationHeader.
  ///
  /// In en, this message translates to:
  /// **'Merge into'**
  String get mergeVaultsDestinationHeader;

  /// No description provided for @mergeVaultsDestinationHint.
  ///
  /// In en, this message translates to:
  /// **'The vault that will receive all merged folders and entries.'**
  String get mergeVaultsDestinationHint;

  /// No description provided for @mergeVaultsSourcesHeader.
  ///
  /// In en, this message translates to:
  /// **'Merge from'**
  String get mergeVaultsSourcesHeader;

  /// No description provided for @mergeVaultsSourcesHint.
  ///
  /// In en, this message translates to:
  /// **'Select the vaults whose folders and items will be merged into destination.'**
  String get mergeVaultsSourcesHint;

  /// No description provided for @mergeVaultsStrategyHeader.
  ///
  /// In en, this message translates to:
  /// **'When an entry exists in both'**
  String get mergeVaultsStrategyHeader;

  /// No description provided for @mergeVaultsStrategyHint.
  ///
  /// In en, this message translates to:
  /// **'How to handle entries with identical titles, credentials, or folders.'**
  String get mergeVaultsStrategyHint;

  /// No description provided for @mergeVaultsPreservationHeader.
  ///
  /// In en, this message translates to:
  /// **'Source vaults'**
  String get mergeVaultsPreservationHeader;

  /// No description provided for @mergeVaultsPreservationHint.
  ///
  /// In en, this message translates to:
  /// **'Source vaults are never modified or deleted.'**
  String get mergeVaultsPreservationHint;

  /// No description provided for @mergeVaultsStart.
  ///
  /// In en, this message translates to:
  /// **'Start Vault Merge'**
  String get mergeVaultsStart;

  /// No description provided for @mergeVaultsInsufficientTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a second vault first'**
  String get mergeVaultsInsufficientTitle;

  /// No description provided for @mergeVaultsOneOpen.
  ///
  /// In en, this message translates to:
  /// **'Merging needs two open vaults. You have one open.'**
  String get mergeVaultsOneOpen;

  /// No description provided for @mergeVaultsNoneOpen.
  ///
  /// In en, this message translates to:
  /// **'Merging needs two open vaults. You have none open.'**
  String get mergeVaultsNoneOpen;

  /// No description provided for @mergeVaultsOpenManager.
  ///
  /// In en, this message translates to:
  /// **'Open Vault Manager'**
  String get mergeVaultsOpenManager;

  /// No description provided for @mergeVaultsOverview.
  ///
  /// In en, this message translates to:
  /// **'Copies folders, entries, attachments and protected fields from one or more vaults into another. The source vaults are not changed.'**
  String get mergeVaultsOverview;

  /// No description provided for @mergeVaultsVaultSize.
  ///
  /// In en, this message translates to:
  /// **'{entryCount, plural, =1{1 item} other{{entryCount} items}} • {folderCount, plural, =1{1 folder} other{{folderCount} folders}}'**
  String mergeVaultsVaultSize(int entryCount, int folderCount);

  /// No description provided for @mergeVaultsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount} of {count} selected'**
  String mergeVaultsSelectedCount(int selectedCount, int count);

  /// No description provided for @mergeVaultsStrategySmartTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Merge (Recommended)'**
  String get mergeVaultsStrategySmartTitle;

  /// No description provided for @mergeVaultsStrategySmartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skips exact duplicates. For modified entries, keeps newer revision and archives older to history.'**
  String get mergeVaultsStrategySmartSubtitle;

  /// No description provided for @mergeVaultsStrategyKeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep Everything (Duplicate-Safe)'**
  String get mergeVaultsStrategyKeepTitle;

  /// No description provided for @mergeVaultsStrategyKeepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Never overwrites. Conflicting entries are cloned with \"(Merged)\" suffix so all versions exist.'**
  String get mergeVaultsStrategyKeepSubtitle;

  /// No description provided for @mergeVaultsStrategySkipTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip Conflicting Entries'**
  String get mergeVaultsStrategySkipTitle;

  /// No description provided for @mergeVaultsStrategySkipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only imports entries that do not already exist in destination vault.'**
  String get mergeVaultsStrategySkipSubtitle;

  /// No description provided for @mergeVaultsPreservedTitle.
  ///
  /// In en, this message translates to:
  /// **'Source vaults preserved intact'**
  String get mergeVaultsPreservedTitle;

  /// No description provided for @mergeVaultsPreservedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Source KDBX files on disk remain completely unmodified.'**
  String get mergeVaultsPreservedSubtitle;

  /// No description provided for @mergeVaultsCloseSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Close source vaults after merge'**
  String get mergeVaultsCloseSourcesTitle;

  /// No description provided for @mergeVaultsCloseSourcesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes source vaults from the active session after merging into target.'**
  String get mergeVaultsCloseSourcesSubtitle;

  /// No description provided for @mergeVaultsNoDestination.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get mergeVaultsNoDestination;

  /// No description provided for @mergeVaultsSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge Preview Summary'**
  String get mergeVaultsSummaryTitle;

  /// No description provided for @mergeVaultsSummaryDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination:'**
  String get mergeVaultsSummaryDestination;

  /// No description provided for @mergeVaultsSummarySources.
  ///
  /// In en, this message translates to:
  /// **'Source Vaults ({count}):'**
  String mergeVaultsSummarySources(int count);

  /// No description provided for @mergeVaultsNoSources.
  ///
  /// In en, this message translates to:
  /// **'None selected'**
  String get mergeVaultsNoSources;

  /// No description provided for @mergeVaultsSummaryItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items to Merge:'**
  String get mergeVaultsSummaryItems;

  /// No description provided for @mergeVaultsSummaryItemCount.
  ///
  /// In en, this message translates to:
  /// **'{itemCount, plural, =1{1 item} other{{itemCount} items}} across {vaultCount, plural, =1{1 vault} other{{vaultCount} vaults}}'**
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount);

  /// No description provided for @mergeVaultsConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Vault Merge'**
  String get mergeVaultsConfirmTitle;

  /// No description provided for @mergeVaultsConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Merge {count, plural, =1{1 vault} other{{count} vaults}} into \"{vault}\"?\n\nAll folder hierarchies and entries will be safely combined according to the selected strategy.'**
  String mergeVaultsConfirmMessage(int count, String vault);

  /// No description provided for @mergeVaultsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Merge Now'**
  String get mergeVaultsConfirm;

  /// No description provided for @mergeVaultsSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge Successful'**
  String get mergeVaultsSuccessTitle;

  /// No description provided for @mergeVaultsSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Successfully merged into \"{vault}\":'**
  String mergeVaultsSuccessMessage(String vault);

  /// No description provided for @mergeVaultsStatAdded.
  ///
  /// In en, this message translates to:
  /// **'New Entries Added'**
  String get mergeVaultsStatAdded;

  /// No description provided for @mergeVaultsStatUpdated.
  ///
  /// In en, this message translates to:
  /// **'Existing Entries Updated'**
  String get mergeVaultsStatUpdated;

  /// No description provided for @mergeVaultsStatDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Duplicates Handled / Skipped'**
  String get mergeVaultsStatDuplicates;

  /// No description provided for @mergeVaultsStatFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders Created'**
  String get mergeVaultsStatFolders;

  /// No description provided for @mergeVaultsFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge Failed'**
  String get mergeVaultsFailedTitle;

  /// No description provided for @mergeVaultsFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during merge.'**
  String get mergeVaultsFailedMessage;

  /// No description provided for @destinationPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Save Destination'**
  String get destinationPickerTitle;

  /// No description provided for @destinationPickerFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get destinationPickerFolderName;

  /// No description provided for @destinationPickerNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get destinationPickerNewFolder;

  /// No description provided for @destinationPickerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the destination vault and folder'**
  String get destinationPickerSubtitle;

  /// No description provided for @destinationPickerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm Destination'**
  String get destinationPickerConfirm;

  /// No description provided for @destinationPickerRootFolder.
  ///
  /// In en, this message translates to:
  /// **'Root Folder'**
  String get destinationPickerRootFolder;

  /// No description provided for @destinationPickerSavedIn.
  ///
  /// In en, this message translates to:
  /// **'Saved in'**
  String get destinationPickerSavedIn;

  /// No description provided for @destinationPickerChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get destinationPickerChange;

  /// No description provided for @exportOptionsVaultEmpty.
  ///
  /// In en, this message translates to:
  /// **'Vault has no eligible entries to export.'**
  String get exportOptionsVaultEmpty;

  /// No description provided for @exportOptionsNoFolder.
  ///
  /// In en, this message translates to:
  /// **'Please select a folder to export.'**
  String get exportOptionsNoFolder;

  /// No description provided for @exportOptionsFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'Selected folder has no eligible entries to export.'**
  String get exportOptionsFolderEmpty;

  /// No description provided for @exportOptionsNoEntries.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one entry to export.'**
  String get exportOptionsNoEntries;

  /// No description provided for @exportOptionsNoCredentials.
  ///
  /// In en, this message translates to:
  /// **'Please set a master password or configure a key file for the exported KDBX vault.'**
  String get exportOptionsNoCredentials;

  /// No description provided for @exportOptionsPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Export master password and confirmation do not match.'**
  String get exportOptionsPasswordMismatch;

  /// No description provided for @exportOptionsPasswordMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter the master password for \"{vault}\" to authorize unencrypted export.'**
  String exportOptionsPasswordMissing(String vault);

  /// No description provided for @exportOptionsPasswordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect master password for \"{vault}\".'**
  String exportOptionsPasswordIncorrect(String vault);

  /// No description provided for @exportOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure scope, items, and export security'**
  String get exportOptionsSubtitle;

  /// No description provided for @exportOptionsAllOpenVaults.
  ///
  /// In en, this message translates to:
  /// **'All Open Vaults ({count, plural, =1{1 vault} other{{count} vaults}})'**
  String exportOptionsAllOpenVaults(int count);

  /// No description provided for @exportOptionsAllOpenVaultsSelected.
  ///
  /// In en, this message translates to:
  /// **'All Open Vaults ({count, plural, =1{1 vault} other{{count} vaults}} • {selectedCount} selected)'**
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount);

  /// No description provided for @exportOptionsVaultSelected.
  ///
  /// In en, this message translates to:
  /// **'{vault} ({count} selected)'**
  String exportOptionsVaultSelected(String vault, int count);

  /// No description provided for @exportOptionsScopeHeader.
  ///
  /// In en, this message translates to:
  /// **'What to export'**
  String get exportOptionsScopeHeader;

  /// No description provided for @exportOptionsScopeAllVaults.
  ///
  /// In en, this message translates to:
  /// **'All Vaults'**
  String get exportOptionsScopeAllVaults;

  /// No description provided for @exportOptionsScopeEntireVault.
  ///
  /// In en, this message translates to:
  /// **'Entire Vault'**
  String get exportOptionsScopeEntireVault;

  /// No description provided for @exportOptionsItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String exportOptionsItemCount(int count);

  /// No description provided for @exportOptionsScopeFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Folder & subfolders'**
  String get exportOptionsScopeFolderSubtitle;

  /// No description provided for @exportOptionsScopeSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get exportOptionsScopeSelected;

  /// No description provided for @exportOptionsChosenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chosen'**
  String exportOptionsChosenCount(int count);

  /// No description provided for @exportOptionsFolderItemCount.
  ///
  /// In en, this message translates to:
  /// **'{folder} ({count, plural, =1{1 item} other{{count} items}})'**
  String exportOptionsFolderItemCount(String folder, int count);

  /// No description provided for @exportOptionsEntriesHeader.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get exportOptionsEntriesHeader;

  /// No description provided for @exportOptionsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search entries...'**
  String get exportOptionsSearchHint;

  /// No description provided for @exportOptionsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No entries found'**
  String get exportOptionsNoResults;

  /// No description provided for @exportOptionsUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get exportOptionsUntitled;

  /// No description provided for @exportOptionsUnencryptedTitle.
  ///
  /// In en, this message translates to:
  /// **'This file will not be encrypted'**
  String get exportOptionsUnencryptedTitle;

  /// No description provided for @exportOptionsUnencryptedCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV files are completely unencrypted. All usernames, passwords, and 2FA secrets will be stored in plain text readable by any application.'**
  String get exportOptionsUnencryptedCsv;

  /// No description provided for @exportOptionsUnencryptedJson.
  ///
  /// In en, this message translates to:
  /// **'JSON exports are stored as unencrypted plain text. Keep this file strictly in secure offline storage.'**
  String get exportOptionsUnencryptedJson;

  /// No description provided for @exportOptionsConfirmHeader.
  ///
  /// In en, this message translates to:
  /// **'Confirm your master password'**
  String get exportOptionsConfirmHeader;

  /// No description provided for @exportOptionsConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Master password of \"{vault}\"'**
  String exportOptionsConfirmLabel(String vault);

  /// No description provided for @exportOptionsNewPasswordHeader.
  ///
  /// In en, this message translates to:
  /// **'Password for the exported file'**
  String get exportOptionsNewPasswordHeader;

  /// No description provided for @exportOptionsNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a new master password to encrypt the exported KDBX database. Never reuse credentials blindly.'**
  String get exportOptionsNewPasswordHint;

  /// No description provided for @exportOptionsNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Master Password for Export'**
  String get exportOptionsNewPasswordLabel;

  /// No description provided for @exportOptionsConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Export Master Password'**
  String get exportOptionsConfirmPasswordLabel;

  /// No description provided for @exportOptionsShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get exportOptionsShowPassword;

  /// No description provided for @exportOptionsHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get exportOptionsHidePassword;

  /// No description provided for @onboardingFactOffline.
  ///
  /// In en, this message translates to:
  /// **'100% Offline & Private'**
  String get onboardingFactOffline;

  /// No description provided for @onboardingFactStandard.
  ///
  /// In en, this message translates to:
  /// **'Open KDBX 4.0 Standard'**
  String get onboardingFactStandard;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to KeyNest'**
  String get onboardingWelcome;

  /// No description provided for @onboardingIntro.
  ///
  /// In en, this message translates to:
  /// **'A local-first password manager for KeePass vaults. Your data stays in a file you control.'**
  String get onboardingIntro;

  /// No description provided for @onboardingSetupHeader.
  ///
  /// In en, this message translates to:
  /// **'Set up your vault'**
  String get onboardingSetupHeader;

  /// No description provided for @onboardingCreateVault.
  ///
  /// In en, this message translates to:
  /// **'Create New Vault'**
  String get onboardingCreateVault;

  /// No description provided for @onboardingCreateSubtitleComputer.
  ///
  /// In en, this message translates to:
  /// **'A new encrypted database on this computer'**
  String get onboardingCreateSubtitleComputer;

  /// No description provided for @onboardingCreateSubtitleDevice.
  ///
  /// In en, this message translates to:
  /// **'A new encrypted database on this device'**
  String get onboardingCreateSubtitleDevice;

  /// No description provided for @onboardingOpenVault.
  ///
  /// In en, this message translates to:
  /// **'Open Existing Vault'**
  String get onboardingOpenVault;

  /// No description provided for @onboardingOpenVaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A .kdbx file from this device or cloud storage'**
  String get onboardingOpenVaultSubtitle;

  /// No description provided for @onboardingCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Works with KeePass, KeePassXC and other KDBX 4.0 apps.'**
  String get onboardingCompatibility;

  /// No description provided for @supportBrowserError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser.'**
  String get supportBrowserError;

  /// No description provided for @supportContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get supportContactTitle;

  /// No description provided for @supportContactMessage.
  ///
  /// In en, this message translates to:
  /// **'No default email application was detected. You can reach out directly at:'**
  String get supportContactMessage;

  /// No description provided for @supportCopyEmailTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy Email'**
  String get supportCopyEmailTooltip;

  /// No description provided for @supportEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Support email copied to clipboard.'**
  String get supportEmailCopied;

  /// No description provided for @supportCopyAddress.
  ///
  /// In en, this message translates to:
  /// **'Copy Address'**
  String get supportCopyAddress;

  /// No description provided for @supportLogsEmailPrompt.
  ///
  /// In en, this message translates to:
  /// **'Attached are the sanitized diagnostic logs.\nPlease describe the issue or behavior you observed below:'**
  String get supportLogsEmailPrompt;

  /// No description provided for @supportLogsEmailOpened.
  ///
  /// In en, this message translates to:
  /// **'Email composer opened with diagnostic logs attached.'**
  String get supportLogsEmailOpened;

  /// No description provided for @supportLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic Logs Prepared'**
  String get supportLogsTitle;

  /// No description provided for @supportLogsMessage.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic logs have been sanitized (all secrets and passwords redacted). You can copy the logs or email them to support:'**
  String get supportLogsMessage;

  /// No description provided for @supportLogsSavedFile.
  ///
  /// In en, this message translates to:
  /// **'Saved file: {fileName}'**
  String supportLogsSavedFile(String fileName);

  /// No description provided for @supportLogsPreviewTruncated.
  ///
  /// In en, this message translates to:
  /// **'[...truncated in preview...]'**
  String get supportLogsPreviewTruncated;

  /// No description provided for @supportCopyLogs.
  ///
  /// In en, this message translates to:
  /// **'Copy Logs'**
  String get supportCopyLogs;

  /// No description provided for @supportLogsCopied.
  ///
  /// In en, this message translates to:
  /// **'Sanitized diagnostic logs copied to clipboard.'**
  String get supportLogsCopied;

  /// No description provided for @supportSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send via Email'**
  String get supportSendEmail;

  /// No description provided for @supportEmailClientError.
  ///
  /// In en, this message translates to:
  /// **'Could not open email client. Logs copied to clipboard.'**
  String get supportEmailClientError;

  /// No description provided for @manageCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get manageCategoriesTitle;

  /// No description provided for @manageCategoriesCreated.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" created.'**
  String manageCategoriesCreated(String name);

  /// No description provided for @manageCategoriesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" updated.'**
  String manageCategoriesUpdated(String name);

  /// No description provided for @manageCategoriesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String manageCategoriesDeleteTitle(String name);

  /// No description provided for @manageCategoriesDeleteWithItems.
  ///
  /// In en, this message translates to:
  /// **'This category currently contains {count, plural, =1{1 item} other{{count} items}}.\n\nItems will be automatically reassigned to \"{targetCategory}\" so no credentials are lost.'**
  String manageCategoriesDeleteWithItems(int count, String targetCategory);

  /// No description provided for @manageCategoriesDeleteEmpty.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this custom category?'**
  String get manageCategoriesDeleteEmpty;

  /// No description provided for @manageCategoriesMoveAndDelete.
  ///
  /// In en, this message translates to:
  /// **'Move & Delete'**
  String get manageCategoriesMoveAndDelete;

  /// No description provided for @manageCategoriesDeletedAndMoved.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" deleted. {count, plural, =1{1 item} other{{count} items}} moved to {targetCategory}.'**
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  );

  /// No description provided for @manageCategoriesDeleted.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" deleted.'**
  String manageCategoriesDeleted(String name);

  /// No description provided for @manageCategoriesNoVaultTitle.
  ///
  /// In en, this message translates to:
  /// **'No vault open'**
  String get manageCategoriesNoVaultTitle;

  /// No description provided for @manageCategoriesNoVaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Open or unlock a vault to manage its categories.'**
  String get manageCategoriesNoVaultMessage;

  /// No description provided for @manageCategoriesSortByName.
  ///
  /// In en, this message translates to:
  /// **'Sort by Name'**
  String get manageCategoriesSortByName;

  /// No description provided for @manageCategoriesSortByItemCount.
  ///
  /// In en, this message translates to:
  /// **'Sort by Item Count'**
  String get manageCategoriesSortByItemCount;

  /// No description provided for @manageCategoriesNewCategory.
  ///
  /// In en, this message translates to:
  /// **'New Category'**
  String get manageCategoriesNewCategory;

  /// No description provided for @manageCategoriesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories...'**
  String get manageCategoriesSearchHint;

  /// No description provided for @manageCategoriesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get manageCategoriesFilterAll;

  /// No description provided for @manageCategoriesFilterCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get manageCategoriesFilterCustom;

  /// No description provided for @manageCategoriesFilterDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get manageCategoriesFilterDefault;

  /// No description provided for @manageCategoriesFilterWithItems.
  ///
  /// In en, this message translates to:
  /// **'With Items'**
  String get manageCategoriesFilterWithItems;

  /// No description provided for @manageCategoriesSummary.
  ///
  /// In en, this message translates to:
  /// **'{categoryCount} categories, {customCount} custom, {itemCount} items'**
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  );

  /// No description provided for @manageCategoriesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No categories matching \"{query}\"'**
  String manageCategoriesNoMatch(String query);

  /// No description provided for @manageCategoriesNoneInFilter.
  ///
  /// In en, this message translates to:
  /// **'No categories in this filter'**
  String get manageCategoriesNoneInFilter;

  /// No description provided for @manageCategoriesItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String manageCategoriesItemCount(int count);

  /// No description provided for @manageCategoriesItemCountCustom.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item, custom} other{{count} items, custom}}'**
  String manageCategoriesItemCountCustom(int count);

  /// No description provided for @manageCategoriesEditCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get manageCategoriesEditCategory;

  /// No description provided for @manageCategoriesDeleteCategory.
  ///
  /// In en, this message translates to:
  /// **'Delete Category'**
  String get manageCategoriesDeleteCategory;

  /// No description provided for @categoryDetailMovedItem.
  ///
  /// In en, this message translates to:
  /// **'Moved item to \"{category}\".'**
  String categoryDetailMovedItem(String category);

  /// No description provided for @categoryDetailAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get categoryDetailAddItem;

  /// No description provided for @categoryDetailCredentialCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 credential assigned} other{{count} credentials assigned}}'**
  String categoryDetailCredentialCount(int count);

  /// No description provided for @categoryDetailEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No items in this category'**
  String get categoryDetailEmptyTitle;

  /// No description provided for @categoryDetailEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add items to \"{category}\" to organize your vault.'**
  String categoryDetailEmptyMessage(String category);

  /// No description provided for @categoryDetailAddFirstItem.
  ///
  /// In en, this message translates to:
  /// **'Add First Item'**
  String get categoryDetailAddFirstItem;

  /// No description provided for @categoryDetailUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get categoryDetailUntitled;

  /// No description provided for @categoryDetailOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open Details'**
  String get categoryDetailOpenDetails;

  /// No description provided for @categoryDetailMoveToCategory.
  ///
  /// In en, this message translates to:
  /// **'Move to Category'**
  String get categoryDetailMoveToCategory;

  /// No description provided for @categoryDetailRemoveFromCategory.
  ///
  /// In en, this message translates to:
  /// **'Remove from Category'**
  String get categoryDetailRemoveFromCategory;

  /// No description provided for @recentlyDeletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently Deleted'**
  String get recentlyDeletedTitle;

  /// No description provided for @recentlyDeletedEmptyTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash?'**
  String get recentlyDeletedEmptyTrashTitle;

  /// No description provided for @recentlyDeletedEmptyTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete {count, plural, =1{1 item} other{all {count} items}}? This action cannot be undone.'**
  String recentlyDeletedEmptyTrashBody(int count);

  /// No description provided for @recentlyDeletedEmptyTrashAction.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash'**
  String get recentlyDeletedEmptyTrashAction;

  /// No description provided for @recentlyDeletedTrashEmptied.
  ///
  /// In en, this message translates to:
  /// **'Trash emptied permanently.'**
  String get recentlyDeletedTrashEmptied;

  /// No description provided for @recentlyDeletedEmptyButton.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get recentlyDeletedEmptyButton;

  /// No description provided for @recentlyDeletedPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Trash is Empty'**
  String get recentlyDeletedPlaceholderTitle;

  /// No description provided for @recentlyDeletedPlaceholderMessage.
  ///
  /// In en, this message translates to:
  /// **'Deleted items stay here until you remove them for good.'**
  String get recentlyDeletedPlaceholderMessage;

  /// No description provided for @recentlyDeletedRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored credential!'**
  String get recentlyDeletedRestored;

  /// No description provided for @recentlyDeletedDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently?'**
  String get recentlyDeletedDeleteTitle;

  /// No description provided for @recentlyDeletedDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{title}\"? This cannot be undone.'**
  String recentlyDeletedDeleteBody(String title);

  /// No description provided for @recentlyDeletedItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item permanently deleted.'**
  String get recentlyDeletedItemDeleted;

  /// No description provided for @archivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedTitle;

  /// No description provided for @archivedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Archived Items'**
  String get archivedEmptyTitle;

  /// No description provided for @archivedEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Archive items you no longer use to keep your vault tidy.'**
  String get archivedEmptyMessage;

  /// No description provided for @archivedUnarchived.
  ///
  /// In en, this message translates to:
  /// **'Unarchived credential!'**
  String get archivedUnarchived;

  /// No description provided for @archivedUnarchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get archivedUnarchiveAction;

  /// No description provided for @receiveItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Receive Item'**
  String get receiveItemTitle;

  /// No description provided for @receiveItemDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan a QR code from another KeyNest device or paste a shared credential payload.'**
  String get receiveItemDescription;

  /// No description provided for @receiveItemPasteLabel.
  ///
  /// In en, this message translates to:
  /// **'Or Paste Share Code'**
  String get receiveItemPasteLabel;

  /// No description provided for @receiveItemImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import Code'**
  String get receiveItemImportButton;

  /// No description provided for @receiveItemErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please scan a QR code or paste a share code first.'**
  String get receiveItemErrorEmpty;

  /// No description provided for @receiveItemErrorNoVault.
  ///
  /// In en, this message translates to:
  /// **'No unlocked vault is open. Please unlock a vault first.'**
  String get receiveItemErrorNoVault;

  /// No description provided for @receiveItemErrorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid or unsupported otpauth:// URI (only time-based TOTP is supported).'**
  String get receiveItemErrorInvalidOtp;

  /// No description provided for @receiveItemErrorMalformedLink.
  ///
  /// In en, this message translates to:
  /// **'Malformed keynest://share link.'**
  String get receiveItemErrorMalformedLink;

  /// No description provided for @receiveItemErrorNoData.
  ///
  /// In en, this message translates to:
  /// **'keynest://share link does not contain any credential data.'**
  String get receiveItemErrorNoData;

  /// No description provided for @receiveItemErrorUnrecognized.
  ///
  /// In en, this message translates to:
  /// **'Unrecognized share payload. Supported formats: keynest://share/..., otpauth://totp/..., or JSON.'**
  String get receiveItemErrorUnrecognized;

  /// No description provided for @receiveItemErrorCredentialImport.
  ///
  /// In en, this message translates to:
  /// **'Failed to import shared credential.'**
  String get receiveItemErrorCredentialImport;

  /// No description provided for @receiveItemErrorImport.
  ///
  /// In en, this message translates to:
  /// **'Failed to import shared item: {error}'**
  String receiveItemErrorImport(String error);

  /// No description provided for @receiveItemImported2fa.
  ///
  /// In en, this message translates to:
  /// **'Imported 2FA item \"{title}\".'**
  String receiveItemImported2fa(String title);

  /// No description provided for @receiveItemImported.
  ///
  /// In en, this message translates to:
  /// **'Shared credential imported.'**
  String get receiveItemImported;

  /// No description provided for @homeTabSecrets.
  ///
  /// In en, this message translates to:
  /// **'Secrets'**
  String get homeTabSecrets;

  /// No description provided for @homeTabRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get homeTabRecords;

  /// No description provided for @homeTabCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get homeTabCards;

  /// No description provided for @homeTabNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get homeTabNotes;

  /// No description provided for @homeTab2fa.
  ///
  /// In en, this message translates to:
  /// **'2FA'**
  String get homeTab2fa;

  /// No description provided for @homeAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get homeAddItem;

  /// No description provided for @homeSwitchVault.
  ///
  /// In en, this message translates to:
  /// **'Switch vault'**
  String get homeSwitchVault;

  /// No description provided for @homeManageVaults.
  ///
  /// In en, this message translates to:
  /// **'Manage Vaults'**
  String get homeManageVaults;

  /// No description provided for @homeLockVault.
  ///
  /// In en, this message translates to:
  /// **'Lock Vault'**
  String get homeLockVault;

  /// No description provided for @mainAllVaults.
  ///
  /// In en, this message translates to:
  /// **'All vaults'**
  String get mainAllVaults;

  /// No description provided for @mainSearchVaultHint.
  ///
  /// In en, this message translates to:
  /// **'Search {vault}'**
  String mainSearchVaultHint(String vault);

  /// No description provided for @mainSearchAllVaultsHint.
  ///
  /// In en, this message translates to:
  /// **'Search All vaults'**
  String get mainSearchAllVaultsHint;

  /// No description provided for @mainForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get mainForward;

  /// No description provided for @mainNewItem.
  ///
  /// In en, this message translates to:
  /// **'New Item'**
  String get mainNewItem;

  /// No description provided for @mainNewItemShortcut.
  ///
  /// In en, this message translates to:
  /// **'New Item (Ctrl+N)'**
  String get mainNewItemShortcut;

  /// No description provided for @mainNewItemButton.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get mainNewItemButton;

  /// No description provided for @mainMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get mainMoreActions;

  /// No description provided for @mainFilterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by category'**
  String get mainFilterByCategory;

  /// No description provided for @mainShowAllItems.
  ///
  /// In en, this message translates to:
  /// **'Show all items'**
  String get mainShowAllItems;

  /// No description provided for @mainShowFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Show favorites only'**
  String get mainShowFavoritesOnly;

  /// No description provided for @mainClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get mainClearFilter;

  /// No description provided for @mainSortEntriesBy.
  ///
  /// In en, this message translates to:
  /// **'Sort entries by'**
  String get mainSortEntriesBy;

  /// No description provided for @mainEmptyAddRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Record'**
  String get mainEmptyAddRecord;

  /// No description provided for @mainEmptyAddCard.
  ///
  /// In en, this message translates to:
  /// **'Add Card'**
  String get mainEmptyAddCard;

  /// No description provided for @mainEmptyAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get mainEmptyAddNote;

  /// No description provided for @mainEmptyAdd2fa.
  ///
  /// In en, this message translates to:
  /// **'Add 2FA Code'**
  String get mainEmptyAdd2fa;

  /// No description provided for @mainEmptySelectRecord.
  ///
  /// In en, this message translates to:
  /// **'Select a record from the list to view or edit details'**
  String get mainEmptySelectRecord;

  /// No description provided for @mainEmptySelectCard.
  ///
  /// In en, this message translates to:
  /// **'Select a card from the list to view or edit details'**
  String get mainEmptySelectCard;

  /// No description provided for @mainEmptySelectNote.
  ///
  /// In en, this message translates to:
  /// **'Select a note from the list to view or edit details'**
  String get mainEmptySelectNote;

  /// No description provided for @mainEmptySelect2fa.
  ///
  /// In en, this message translates to:
  /// **'Select a 2FA account from the list to view or edit details'**
  String get mainEmptySelect2fa;

  /// No description provided for @mainEmptySelectItem.
  ///
  /// In en, this message translates to:
  /// **'Select an item from the list to view or edit details'**
  String get mainEmptySelectItem;

  /// No description provided for @mainClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get mainClearSearch;

  /// No description provided for @navRailTooltipSecrets.
  ///
  /// In en, this message translates to:
  /// **'Secrets / Passwords (Ctrl+1)'**
  String get navRailTooltipSecrets;

  /// No description provided for @navRailTooltipRecords.
  ///
  /// In en, this message translates to:
  /// **'Personal Records & IDs (Ctrl+2)'**
  String get navRailTooltipRecords;

  /// No description provided for @navRailTooltipCards.
  ///
  /// In en, this message translates to:
  /// **'Payment Cards (Ctrl+3)'**
  String get navRailTooltipCards;

  /// No description provided for @navRailTooltipNotes.
  ///
  /// In en, this message translates to:
  /// **'Encrypted Notes (Ctrl+4)'**
  String get navRailTooltipNotes;

  /// No description provided for @navRailTooltip2fa.
  ///
  /// In en, this message translates to:
  /// **'Authenticator Codes (Ctrl+5)'**
  String get navRailTooltip2fa;

  /// No description provided for @navRailFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get navRailFolders;

  /// No description provided for @navRailVaults.
  ///
  /// In en, this message translates to:
  /// **'Vaults'**
  String get navRailVaults;

  /// No description provided for @navRailLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get navRailLock;

  /// No description provided for @topChipsSortNameAscending.
  ///
  /// In en, this message translates to:
  /// **'Sort: A-Z'**
  String get topChipsSortNameAscending;

  /// No description provided for @topChipsSortNameDescending.
  ///
  /// In en, this message translates to:
  /// **'Sort: Z-A'**
  String get topChipsSortNameDescending;

  /// No description provided for @topChipsSortModified.
  ///
  /// In en, this message translates to:
  /// **'Sort: Modified'**
  String get topChipsSortModified;

  /// No description provided for @topChipsSortCreated.
  ///
  /// In en, this message translates to:
  /// **'Sort: Created'**
  String get topChipsSortCreated;

  /// No description provided for @topChipsSelectVault.
  ///
  /// In en, this message translates to:
  /// **'Select Vault'**
  String get topChipsSelectVault;

  /// No description provided for @topChipsSelectVaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch active database or view all'**
  String get topChipsSelectVaultSubtitle;

  /// No description provided for @topChipsAllVaultItems.
  ///
  /// In en, this message translates to:
  /// **'All Vault Items'**
  String get topChipsAllVaultItems;

  /// No description provided for @topChipsAllVaultItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Displays items from all opened vaults ({count})'**
  String topChipsAllVaultItemsSubtitle(int count);

  /// No description provided for @topChipsVaultItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String topChipsVaultItemCount(int count);

  /// No description provided for @topChipsSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort Vault Items'**
  String get topChipsSortTitle;

  /// No description provided for @topChipsSortByTitleAscending.
  ///
  /// In en, this message translates to:
  /// **'Title (A → Z)'**
  String get topChipsSortByTitleAscending;

  /// No description provided for @topChipsSortByTitleAscendingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical order'**
  String get topChipsSortByTitleAscendingSubtitle;

  /// No description provided for @topChipsSortByTitleDescending.
  ///
  /// In en, this message translates to:
  /// **'Title (Z → A)'**
  String get topChipsSortByTitleDescending;

  /// No description provided for @topChipsSortByTitleDescendingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reverse alphabetical order'**
  String get topChipsSortByTitleDescendingSubtitle;

  /// No description provided for @topChipsSortByDateModified.
  ///
  /// In en, this message translates to:
  /// **'Date Modified'**
  String get topChipsSortByDateModified;

  /// No description provided for @topChipsSortByDateModifiedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recently updated items first'**
  String get topChipsSortByDateModifiedSubtitle;

  /// No description provided for @topChipsSortByDateCreated.
  ///
  /// In en, this message translates to:
  /// **'Date Created'**
  String get topChipsSortByDateCreated;

  /// No description provided for @topChipsSortByDateCreatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Newest items first'**
  String get topChipsSortByDateCreatedSubtitle;

  /// No description provided for @topChipsFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get topChipsFavorites;

  /// No description provided for @topChipsClearCategory.
  ///
  /// In en, this message translates to:
  /// **'Clear category'**
  String get topChipsClearCategory;

  /// No description provided for @headerFoldersAndGroups.
  ///
  /// In en, this message translates to:
  /// **'Folders & Groups'**
  String get headerFoldersAndGroups;

  /// No description provided for @searchBarHint.
  ///
  /// In en, this message translates to:
  /// **'Search vault...'**
  String get searchBarHint;

  /// No description provided for @searchBarSortItems.
  ///
  /// In en, this message translates to:
  /// **'Sort items'**
  String get searchBarSortItems;

  /// No description provided for @searchBarListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get searchBarListView;

  /// No description provided for @searchBarGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get searchBarGridView;

  /// No description provided for @categoryPickerFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get categoryPickerFilterTitle;

  /// No description provided for @categoryPickerChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a Category'**
  String get categoryPickerChooseTitle;

  /// No description provided for @categoryPickerAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryPickerAll;

  /// No description provided for @categoryEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New Custom Category'**
  String get categoryEditorNewTitle;

  /// No description provided for @categoryEditorName.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get categoryEditorName;

  /// No description provided for @categoryEditorEditing.
  ///
  /// In en, this message translates to:
  /// **'Editing Category'**
  String get categoryEditorEditing;

  /// No description provided for @categoryEditorPreview.
  ///
  /// In en, this message translates to:
  /// **'Live Preview'**
  String get categoryEditorPreview;

  /// No description provided for @categoryEditorBuiltInHelp.
  ///
  /// In en, this message translates to:
  /// **'Built-in categories keep their name'**
  String get categoryEditorBuiltInHelp;

  /// No description provided for @categoryEditorNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Gaming, Crypto, Taxes'**
  String get categoryEditorNameHint;

  /// No description provided for @categoryEditorColor.
  ///
  /// In en, this message translates to:
  /// **'Category Color'**
  String get categoryEditorColor;

  /// No description provided for @categoryEditorIcon.
  ///
  /// In en, this message translates to:
  /// **'Category Icon'**
  String get categoryEditorIcon;

  /// No description provided for @categoryEditorNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get categoryEditorNameMissing;

  /// No description provided for @categoryEditorNameTaken.
  ///
  /// In en, this message translates to:
  /// **'This category already exists'**
  String get categoryEditorNameTaken;

  /// No description provided for @categoryEditorSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get categoryEditorSaveChanges;

  /// No description provided for @categoryEditorCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Category'**
  String get categoryEditorCreate;

  /// No description provided for @duplicateWarningUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled Item'**
  String get duplicateWarningUntitled;

  /// No description provided for @duplicateWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Potential Duplicate'**
  String get duplicateWarningTitle;

  /// No description provided for @duplicateWarningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'An entry with matching details already exists'**
  String get duplicateWarningSubtitle;

  /// No description provided for @duplicateWarningUsername.
  ///
  /// In en, this message translates to:
  /// **'Username: {username}'**
  String duplicateWarningUsername(String username);

  /// No description provided for @duplicateWarningOpenExisting.
  ///
  /// In en, this message translates to:
  /// **'Open Existing Entry'**
  String get duplicateWarningOpenExisting;

  /// No description provided for @duplicateWarningSaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save as New Item Anyway'**
  String get duplicateWarningSaveAnyway;

  /// No description provided for @duplicateWarningKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get duplicateWarningKeepEditing;

  /// No description provided for @emptyStateAddPassword.
  ///
  /// In en, this message translates to:
  /// **'Add Password'**
  String get emptyStateAddPassword;

  /// No description provided for @emptyStateAddRecord.
  ///
  /// In en, this message translates to:
  /// **'Add record'**
  String get emptyStateAddRecord;

  /// No description provided for @emptyStateAddCard.
  ///
  /// In en, this message translates to:
  /// **'Add card'**
  String get emptyStateAddCard;

  /// No description provided for @emptyStateAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get emptyStateAddNote;

  /// No description provided for @emptyStateAdd2fa.
  ///
  /// In en, this message translates to:
  /// **'Add 2FA account'**
  String get emptyStateAdd2fa;

  /// No description provided for @emptyStateDesktopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Items will appear here once added'**
  String get emptyStateDesktopSubtitle;

  /// No description provided for @emptyStateNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items'**
  String get emptyStateNoItems;

  /// No description provided for @emptyStateItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your vault is empty'**
  String get emptyStateItemsTitle;

  /// No description provided for @emptyStateItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save a password and it will show up here.'**
  String get emptyStateItemsSubtitle;

  /// No description provided for @emptyStateNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records'**
  String get emptyStateNoRecords;

  /// No description provided for @emptyStateRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get emptyStateRecordsTitle;

  /// No description provided for @emptyStateRecordsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Passports, licences, bank accounts and memberships.'**
  String get emptyStateRecordsSubtitle;

  /// No description provided for @emptyStateNoCards.
  ///
  /// In en, this message translates to:
  /// **'No cards'**
  String get emptyStateNoCards;

  /// No description provided for @emptyStateCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wallet, secured'**
  String get emptyStateCardsTitle;

  /// No description provided for @emptyStateCardsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save a credit or debit card to use at checkout.'**
  String get emptyStateCardsSubtitle;

  /// No description provided for @emptyStateNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get emptyStateNoNotes;

  /// No description provided for @emptyStateNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'A safe place for your notes'**
  String get emptyStateNotesTitle;

  /// No description provided for @emptyStateNotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery codes, door codes, anything private.'**
  String get emptyStateNotesSubtitle;

  /// No description provided for @emptyStateNo2fa.
  ///
  /// In en, this message translates to:
  /// **'No 2FA accounts'**
  String get emptyStateNo2fa;

  /// No description provided for @emptyState2faTitle.
  ///
  /// In en, this message translates to:
  /// **'No 2FA accounts yet'**
  String get emptyState2faTitle;

  /// No description provided for @emptyState2faSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a QR code or enter a key to get sign-in codes here.'**
  String get emptyState2faSubtitle;

  /// No description provided for @popupMenuDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get popupMenuDismiss;

  /// No description provided for @totpTileLabel.
  ///
  /// In en, this message translates to:
  /// **'One-time password'**
  String get totpTileLabel;

  /// No description provided for @totpTileReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal TOTP'**
  String get totpTileReveal;

  /// No description provided for @totpTileHide.
  ///
  /// In en, this message translates to:
  /// **'Hide TOTP'**
  String get totpTileHide;

  /// No description provided for @totpTileDeleteField.
  ///
  /// In en, this message translates to:
  /// **'Delete field'**
  String get totpTileDeleteField;

  /// No description provided for @duplicatesScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {error}'**
  String duplicatesScanFailed(String error);

  /// No description provided for @duplicatesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Duplicate?'**
  String get duplicatesDeleteTitle;

  /// No description provided for @duplicatesDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Move \"{title}\" to the Recycle Bin?'**
  String duplicatesDeleteBody(String title);

  /// No description provided for @duplicatesItemFallback.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get duplicatesItemFallback;

  /// No description provided for @duplicatesMoveToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash'**
  String get duplicatesMoveToTrash;

  /// No description provided for @duplicatesMovedToTrash.
  ///
  /// In en, this message translates to:
  /// **'Moved duplicate to Trash'**
  String get duplicatesMovedToTrash;

  /// No description provided for @duplicatesDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete duplicate: {error}'**
  String duplicatesDeleteFailed(String error);

  /// No description provided for @duplicatesBatchTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 Duplicate?} other{Delete {count} Duplicates?}}'**
  String duplicatesBatchTitle(int count);

  /// No description provided for @duplicatesBatchBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 selected duplicate item to the Recycle Bin?} other{Move {count} selected duplicate items to the Recycle Bin?}}\n\nPrimary credentials will remain completely safe and untouched.'**
  String duplicatesBatchBody(int count);

  /// No description provided for @duplicatesBatchAction.
  ///
  /// In en, this message translates to:
  /// **'Delete Duplicates'**
  String get duplicatesBatchAction;

  /// No description provided for @duplicatesBatchMoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Moved 1 duplicate to Trash} other{Moved {count} duplicates to Trash}}'**
  String duplicatesBatchMoved(int count);

  /// No description provided for @duplicatesBatchFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete duplicates: {error}'**
  String duplicatesBatchFailed(String error);

  /// No description provided for @duplicatesMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge Items?'**
  String get duplicatesMergeTitle;

  /// No description provided for @duplicatesMergeBody.
  ///
  /// In en, this message translates to:
  /// **'Merge \"{duplicate}\" into \"{primary}\". Unique notes and custom fields will be copied to the primary item, and the duplicate will be moved to Trash.'**
  String duplicatesMergeBody(String duplicate, String primary);

  /// No description provided for @duplicatesDuplicateFallback.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicatesDuplicateFallback;

  /// No description provided for @duplicatesPrimaryFallback.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get duplicatesPrimaryFallback;

  /// No description provided for @duplicatesMergeAction.
  ///
  /// In en, this message translates to:
  /// **'Merge Items'**
  String get duplicatesMergeAction;

  /// No description provided for @duplicatesMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged successfully!'**
  String get duplicatesMerged;

  /// No description provided for @duplicatesMergeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to merge: {error}'**
  String duplicatesMergeFailed(String error);

  /// No description provided for @duplicatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Duplicates'**
  String get duplicatesTitle;

  /// No description provided for @duplicatesNoVault.
  ///
  /// In en, this message translates to:
  /// **'No active vault open.'**
  String get duplicatesNoVault;

  /// No description provided for @duplicatesVaultFallback.
  ///
  /// In en, this message translates to:
  /// **'Vault {number}'**
  String duplicatesVaultFallback(int number);

  /// No description provided for @duplicatesDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All Duplicates'**
  String get duplicatesDeleteAll;

  /// No description provided for @duplicatesDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 Duplicate?} other{Delete All {count} Duplicates?}}'**
  String duplicatesDeleteAllTitle(int count);

  /// No description provided for @duplicatesSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String duplicatesSelectedCount(int count);

  /// No description provided for @duplicatesDeleteSelected.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected ({count})'**
  String duplicatesDeleteSelected(int count);

  /// No description provided for @duplicatesDeleteSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 Selected Duplicate?} other{Delete {count} Selected Duplicates?}}'**
  String duplicatesDeleteSelectedTitle(int count);

  /// No description provided for @duplicatesScanningProgress.
  ///
  /// In en, this message translates to:
  /// **'Scanning vault for duplicates ({percent}%)...'**
  String duplicatesScanningProgress(int percent);

  /// No description provided for @duplicatesScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning vault for duplicates...'**
  String get duplicatesScanning;

  /// No description provided for @duplicatesSummary.
  ///
  /// In en, this message translates to:
  /// **'{groupCount, plural, =1{1 Duplicate Group ({duplicateCount} Total Duplicates)} other{{groupCount} Duplicate Groups ({duplicateCount} Total Duplicates)}}'**
  String duplicatesSummary(int groupCount, int duplicateCount);

  /// No description provided for @duplicatesExplanation.
  ///
  /// In en, this message translates to:
  /// **'Select duplicates to remove them in batch or delete all duplicates at once while preserving primary entries.'**
  String get duplicatesExplanation;

  /// No description provided for @duplicatesDeleteAllCount.
  ///
  /// In en, this message translates to:
  /// **'Delete All Duplicates ({count})'**
  String duplicatesDeleteAllCount(int count);

  /// No description provided for @duplicatesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Duplicates Found'**
  String get duplicatesEmptyTitle;

  /// No description provided for @duplicatesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Every entry in this vault has its own login and website.'**
  String get duplicatesEmptyMessage;

  /// No description provided for @duplicatesGroupItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String duplicatesGroupItemCount(int count);

  /// No description provided for @duplicatesDeleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get duplicatesDeleteGroup;

  /// No description provided for @duplicatesDeleteGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {count, plural, =1{1 Duplicate} other{{count} Duplicates}} in Group?'**
  String duplicatesDeleteGroupTitle(int count);

  /// No description provided for @duplicatesPrimaryKept.
  ///
  /// In en, this message translates to:
  /// **'Primary (Kept)'**
  String get duplicatesPrimaryKept;

  /// No description provided for @duplicatesViewPrimary.
  ///
  /// In en, this message translates to:
  /// **'View Primary Item'**
  String get duplicatesViewPrimary;

  /// No description provided for @duplicatesMergeIntoPrimary.
  ///
  /// In en, this message translates to:
  /// **'Merge into Primary'**
  String get duplicatesMergeIntoPrimary;

  /// No description provided for @duplicatesDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Duplicate'**
  String get duplicatesDeleteTooltip;

  /// No description provided for @vaultHealthNoPassword.
  ///
  /// In en, this message translates to:
  /// **'No Password'**
  String get vaultHealthNoPassword;

  /// No description provided for @vaultHealthVeryWeak.
  ///
  /// In en, this message translates to:
  /// **'Very Weak'**
  String get vaultHealthVeryWeak;

  /// No description provided for @vaultHealthWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get vaultHealthWeak;

  /// No description provided for @vaultHealthFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get vaultHealthFair;

  /// No description provided for @vaultHealthRatingStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong Health'**
  String get vaultHealthRatingStrong;

  /// No description provided for @vaultHealthRatingModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate Health'**
  String get vaultHealthRatingModerate;

  /// No description provided for @vaultHealthRatingAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get vaultHealthRatingAttention;

  /// No description provided for @vaultHealthRatingAction.
  ///
  /// In en, this message translates to:
  /// **'Action Recommended'**
  String get vaultHealthRatingAction;

  /// No description provided for @vaultHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Health Overview'**
  String get vaultHealthTitle;

  /// No description provided for @vaultHealthRescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan Vault'**
  String get vaultHealthRescan;

  /// No description provided for @vaultHealthNoVaultTitle.
  ///
  /// In en, this message translates to:
  /// **'No vault open.'**
  String get vaultHealthNoVaultTitle;

  /// No description provided for @vaultHealthNoVaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Open a vault to check its passwords, codes and cards.'**
  String get vaultHealthNoVaultMessage;

  /// No description provided for @vaultHealthAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing vault security ({percent}%)...'**
  String vaultHealthAnalyzing(int percent);

  /// No description provided for @vaultHealthNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get vaultHealthNoDataTitle;

  /// No description provided for @vaultHealthNoDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Use the button at the top to check the vault again.'**
  String get vaultHealthNoDataMessage;

  /// No description provided for @vaultHealthWeakTitle.
  ///
  /// In en, this message translates to:
  /// **'Weak Passwords'**
  String get vaultHealthWeakTitle;

  /// No description provided for @vaultHealthWeakNone.
  ///
  /// In en, this message translates to:
  /// **'All passwords meet strength criteria'**
  String get vaultHealthWeakNone;

  /// No description provided for @vaultHealthWeakCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 password is easy to guess} other{{count} passwords are easy to guess}}'**
  String vaultHealthWeakCount(int count);

  /// No description provided for @vaultHealthNoUsername.
  ///
  /// In en, this message translates to:
  /// **'No username'**
  String get vaultHealthNoUsername;

  /// No description provided for @vaultHealthReusedTitle.
  ///
  /// In en, this message translates to:
  /// **'Reused Passwords'**
  String get vaultHealthReusedTitle;

  /// No description provided for @vaultHealthReusedNone.
  ///
  /// In en, this message translates to:
  /// **'No shared passwords detected'**
  String get vaultHealthReusedNone;

  /// No description provided for @vaultHealthReusedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 password set} other{{count} password sets}} shared across multiple accounts'**
  String vaultHealthReusedCount(int count);

  /// No description provided for @vaultHealthOpenDuplicateCleaner.
  ///
  /// In en, this message translates to:
  /// **'Open Duplicate Cleaner'**
  String get vaultHealthOpenDuplicateCleaner;

  /// No description provided for @vaultHealthReusedBadge.
  ///
  /// In en, this message translates to:
  /// **'Reused ({count})'**
  String vaultHealthReusedBadge(int count);

  /// No description provided for @vaultHealthMissing2faTitle.
  ///
  /// In en, this message translates to:
  /// **'Missing Two-Factor (2FA)'**
  String get vaultHealthMissing2faTitle;

  /// No description provided for @vaultHealthMissing2faNone.
  ///
  /// In en, this message translates to:
  /// **'All logins have active TOTP / 2FA protection'**
  String get vaultHealthMissing2faNone;

  /// No description provided for @vaultHealthMissing2faCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account} other{{count} accounts}} without one-time codes'**
  String vaultHealthMissing2faCount(int count);

  /// No description provided for @vaultHealthNo2faBadge.
  ///
  /// In en, this message translates to:
  /// **'No 2FA'**
  String get vaultHealthNo2faBadge;

  /// No description provided for @vaultHealthExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Expired Payment Cards'**
  String get vaultHealthExpiredTitle;

  /// No description provided for @vaultHealthExpiredNone.
  ///
  /// In en, this message translates to:
  /// **'No expired credit or debit cards'**
  String get vaultHealthExpiredNone;

  /// No description provided for @vaultHealthExpiredCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card passed its expiration date} other{{count} cards passed their expiration date}}'**
  String vaultHealthExpiredCount(int count);

  /// No description provided for @vaultHealthPaymentCardFallback.
  ///
  /// In en, this message translates to:
  /// **'Payment Card'**
  String get vaultHealthPaymentCardFallback;

  /// No description provided for @vaultHealthCardHolderAndExpiry.
  ///
  /// In en, this message translates to:
  /// **'{holder} • Exp: {expiry}'**
  String vaultHealthCardHolderAndExpiry(String holder, String expiry);

  /// No description provided for @vaultHealthCardExpiry.
  ///
  /// In en, this message translates to:
  /// **'Exp: {expiry}'**
  String vaultHealthCardExpiry(String expiry);

  /// No description provided for @vaultHealthExpiredBadge.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get vaultHealthExpiredBadge;

  /// No description provided for @vaultHealthNoIssues.
  ///
  /// In en, this message translates to:
  /// **'No security issues found across {total} items.'**
  String vaultHealthNoIssues(int total);

  /// No description provided for @vaultHealthNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 of {total} items needs attention.} other{{count} of {total} items need attention.}}'**
  String vaultHealthNeedAttention(int count, int total);

  /// No description provided for @vaultHealthCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get vaultHealthCollapse;

  /// No description provided for @vaultHealthExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get vaultHealthExpand;

  /// No description provided for @entryCountEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String entryCountEntries(int count);

  /// No description provided for @cardsTabSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cards...'**
  String get cardsTabSearchHint;

  /// No description provided for @cardsTabCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get cardsTabCredit;

  /// No description provided for @cardsTabDebit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get cardsTabDebit;

  /// No description provided for @cardsTabNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No cards found matching \"{query}\"'**
  String cardsTabNoMatch(String query);

  /// No description provided for @cardsTabNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite cards found'**
  String get cardsTabNoFavorites;

  /// No description provided for @cardsTabNoCards.
  ///
  /// In en, this message translates to:
  /// **'No cards found'**
  String get cardsTabNoCards;

  /// No description provided for @cardsTabCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card} other{{count} cards}}'**
  String cardsTabCount(int count);

  /// No description provided for @notesTabSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes...'**
  String get notesTabSearchHint;

  /// No description provided for @notesTabNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No notes found matching \"{query}\"'**
  String notesTabNoMatch(String query);

  /// No description provided for @notesTabNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite notes found'**
  String get notesTabNoFavorites;

  /// No description provided for @notesTabNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes found'**
  String get notesTabNoNotes;

  /// No description provided for @notesTabCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note} other{{count} notes}}'**
  String notesTabCount(int count);

  /// No description provided for @notesTabUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled Note'**
  String get notesTabUntitled;

  /// No description provided for @notesTabNoContent.
  ///
  /// In en, this message translates to:
  /// **'No content'**
  String get notesTabNoContent;

  /// No description provided for @recordsTabSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search records...'**
  String get recordsTabSearchHint;

  /// No description provided for @recordsTabNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No records found for \"{query}\"'**
  String recordsTabNoMatch(String query);

  /// No description provided for @recordsTabNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite records found'**
  String get recordsTabNoFavorites;

  /// No description provided for @recordsTabNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records found'**
  String get recordsTabNoRecords;

  /// No description provided for @recordsTabCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 record} other{{count} records}}'**
  String recordsTabCount(int count);

  /// No description provided for @authenticatorAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Two-Factor Account'**
  String get authenticatorAddTitle;

  /// No description provided for @authenticatorScanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan standard TOTP QR code'**
  String get authenticatorScanSubtitle;

  /// No description provided for @authenticatorEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter Key Manually'**
  String get authenticatorEnterManually;

  /// No description provided for @authenticatorEnterManuallySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Input secret key and account details'**
  String get authenticatorEnterManuallySubtitle;

  /// No description provided for @authenticatorScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan TOTP QR Code'**
  String get authenticatorScanTitle;

  /// No description provided for @authenticatorInvalidQrCode.
  ///
  /// In en, this message translates to:
  /// **'Not a valid TOTP QR code. Align a TOTP QR code within the frame.'**
  String get authenticatorInvalidQrCode;

  /// No description provided for @authenticatorScanNotParsed.
  ///
  /// In en, this message translates to:
  /// **'Scanned code could not be fully parsed. You can edit the fields manually.'**
  String get authenticatorScanNotParsed;

  /// No description provided for @authenticatorSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search 2FA accounts...'**
  String get authenticatorSearchHint;

  /// No description provided for @authenticatorAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get authenticatorAddAccount;

  /// No description provided for @authenticatorNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No 2FA accounts found for \"{query}\"'**
  String authenticatorNoMatch(String query);

  /// No description provided for @authenticatorNoFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite 2FA accounts found'**
  String get authenticatorNoFavorites;

  /// No description provided for @authenticatorNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No 2FA accounts found'**
  String get authenticatorNoAccounts;

  /// No description provided for @authenticatorCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account} other{{count} accounts}}'**
  String authenticatorCount(int count);

  /// No description provided for @authenticatorAccountFallback.
  ///
  /// In en, this message translates to:
  /// **'2FA Account'**
  String get authenticatorAccountFallback;

  /// No description provided for @authenticatorOtpCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'OTP code'**
  String get authenticatorOtpCodeLabel;

  /// No description provided for @authenticatorViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get authenticatorViewDetails;

  /// No description provided for @authenticatorEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get authenticatorEditEntry;

  /// No description provided for @groupListNewGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get groupListNewGroup;

  /// No description provided for @groupListMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get groupListMoreOptions;

  /// No description provided for @groupEditFolderIcon.
  ///
  /// In en, this message translates to:
  /// **'Folder Glyph / Icon'**
  String get groupEditFolderIcon;

  /// No description provided for @groupEditNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Folder name is required'**
  String get groupEditNameRequired;

  /// No description provided for @passwordListCopyTo.
  ///
  /// In en, this message translates to:
  /// **'Copy to'**
  String get passwordListCopyTo;

  /// No description provided for @passwordListMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get passwordListMoveTo;

  /// No description provided for @passwordListFolderFallback.
  ///
  /// In en, this message translates to:
  /// **'folder'**
  String get passwordListFolderFallback;

  /// No description provided for @passwordListItemsCopied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item copied to \"{folder}\" in {vault}.} other{{count} items copied to \"{folder}\" in {vault}.}}'**
  String passwordListItemsCopied(int count, String folder, String vault);

  /// No description provided for @passwordListCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to copy items: {error}'**
  String passwordListCopyFailed(String error);

  /// No description provided for @passwordListItemsMoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item moved to \"{folder}\" in {vault}.} other{{count} items moved to \"{folder}\" in {vault}.}}'**
  String passwordListItemsMoved(int count, String folder, String vault);

  /// No description provided for @passwordListMoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to move items: {error}'**
  String passwordListMoveFailed(String error);

  /// No description provided for @passwordListBulkDeletePermanentlyTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Permanently Delete 1 Entry?} other{Permanently Delete {count} Entries?}}'**
  String passwordListBulkDeletePermanentlyTitle(int count);

  /// No description provided for @passwordListBulkDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 Entry?} other{Delete {count} Entries?}}'**
  String passwordListBulkDeleteTitle(int count);

  /// No description provided for @passwordListBulkDeletePermanentlyBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Are you sure you want to permanently delete 1 selected item? This action cannot be undone.} other{Are you sure you want to permanently delete {count} selected items? This action cannot be undone.}}'**
  String passwordListBulkDeletePermanentlyBody(int count);

  /// No description provided for @passwordListBulkDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Are you sure you want to delete 1 selected item? They will be moved to the Recycle Bin (or permanently deleted if recycle bin is disabled).} other{Are you sure you want to delete {count} selected items? They will be moved to the Recycle Bin (or permanently deleted if recycle bin is disabled).}}'**
  String passwordListBulkDeleteBody(int count);

  /// No description provided for @passwordListItemsDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item permanently deleted.} other{{count} items permanently deleted.}}'**
  String passwordListItemsDeletedPermanently(int count);

  /// No description provided for @passwordListItemsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item deleted.} other{{count} items deleted.}}'**
  String passwordListItemsDeleted(int count);

  /// No description provided for @passwordListDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete items: {error}'**
  String passwordListDeleteFailed(String error);

  /// No description provided for @passwordListSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String passwordListSelectedCount(int count);

  /// No description provided for @passwordListUpOneFolder.
  ///
  /// In en, this message translates to:
  /// **'Up one folder'**
  String get passwordListUpOneFolder;

  /// No description provided for @passwordListFolderOptions.
  ///
  /// In en, this message translates to:
  /// **'Folder options'**
  String get passwordListFolderOptions;

  /// No description provided for @passwordListRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename Folder'**
  String get passwordListRenameFolder;

  /// No description provided for @passwordListAddSubfolder.
  ///
  /// In en, this message translates to:
  /// **'Add Subfolder'**
  String get passwordListAddSubfolder;

  /// No description provided for @passwordListDeleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder'**
  String get passwordListDeleteFolder;

  /// No description provided for @passwordListFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get passwordListFolderName;

  /// No description provided for @passwordListFolderRenamed.
  ///
  /// In en, this message translates to:
  /// **'Renamed folder to \"{name}\".'**
  String passwordListFolderRenamed(String name);

  /// No description provided for @passwordListErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get passwordListErrorTitle;

  /// No description provided for @passwordListRenameFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to rename folder: {error}'**
  String passwordListRenameFolderFailed(String error);

  /// No description provided for @passwordListNewSubfolder.
  ///
  /// In en, this message translates to:
  /// **'New Subfolder'**
  String get passwordListNewSubfolder;

  /// No description provided for @passwordListFolderNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Work, Banking, Social'**
  String get passwordListFolderNameHint;

  /// No description provided for @passwordListSubfolderCreated.
  ///
  /// In en, this message translates to:
  /// **'Created subfolder \"{name}\".'**
  String passwordListSubfolderCreated(String name);

  /// No description provided for @passwordListCreateSubfolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create subfolder: {error}'**
  String passwordListCreateSubfolderFailed(String error);

  /// No description provided for @passwordListDeleteFolderPermanentlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete Folder?'**
  String get passwordListDeleteFolderPermanentlyTitle;

  /// No description provided for @passwordListDeleteFolderPermanentlyBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete folder \"{folder}\" and all its items?\n\nThis action cannot be undone.'**
  String passwordListDeleteFolderPermanentlyBody(String folder);

  /// No description provided for @passwordListFolderDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'Permanently deleted folder \"{folder}\".'**
  String passwordListFolderDeletedPermanently(String folder);

  /// No description provided for @passwordListDeleteFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete folder: {error}'**
  String passwordListDeleteFolderFailed(String error);

  /// No description provided for @passwordListDeleteFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder?'**
  String get passwordListDeleteFolderTitle;

  /// No description provided for @passwordListDeleteFolderBody.
  ///
  /// In en, this message translates to:
  /// **'Delete folder \"{folder}\" and move its contents to Trash?'**
  String passwordListDeleteFolderBody(String folder);

  /// No description provided for @passwordListFolderMovedToTrash.
  ///
  /// In en, this message translates to:
  /// **'Moved folder \"{folder}\" to Trash.'**
  String passwordListFolderMovedToTrash(String folder);

  /// No description provided for @passwordListEmptyTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete all items in the Trash ({entryCount, plural, =1{1 entry} other{{entryCount} entries}}, {subfolderCount, plural, =1{1 subfolder} other{{subfolderCount} subfolders}})?\n\nThis action cannot be undone.'**
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount);

  /// No description provided for @passwordListTrashEmptied.
  ///
  /// In en, this message translates to:
  /// **'Trash emptied successfully.'**
  String get passwordListTrashEmptied;

  /// No description provided for @passwordListEmptyTrashFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to empty trash: {error}'**
  String passwordListEmptyTrashFailed(String error);

  /// No description provided for @passwordListFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get passwordListFolderEmpty;

  /// No description provided for @passwordListFolderItemsAndSubfolders.
  ///
  /// In en, this message translates to:
  /// **'{itemCount, plural, =1{1 item} other{{itemCount} items}} · {subfolderCount, plural, =1{1 subfolder} other{{subfolderCount} subfolders}}'**
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  );

  /// No description provided for @passwordListTrashIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty.'**
  String get passwordListTrashIsEmpty;

  /// No description provided for @passwordListNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching secrets found'**
  String get passwordListNoMatch;

  /// No description provided for @passwordListFolderIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get passwordListFolderIsEmpty;

  /// No description provided for @passwordListAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add Entry'**
  String get passwordListAddEntry;

  /// No description provided for @passwordListSecureNote.
  ///
  /// In en, this message translates to:
  /// **'Secure Note'**
  String get passwordListSecureNote;

  /// No description provided for @passwordListAuthenticator.
  ///
  /// In en, this message translates to:
  /// **'2FA Authenticator'**
  String get passwordListAuthenticator;

  /// No description provided for @passwordListAuthenticatorCode.
  ///
  /// In en, this message translates to:
  /// **'Authenticator Code'**
  String get passwordListAuthenticatorCode;

  /// No description provided for @passwordListRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get passwordListRemoveFromFavorites;

  /// No description provided for @passwordListAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get passwordListAddToFavorites;

  /// No description provided for @passwordListCopyPassword.
  ///
  /// In en, this message translates to:
  /// **'Copy password'**
  String get passwordListCopyPassword;

  /// No description provided for @passwordListFavoriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save favorite: {error}'**
  String passwordListFavoriteFailed(String error);

  /// No description provided for @itemDetailMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to Folder'**
  String get itemDetailMoveToFolder;

  /// No description provided for @itemDetailDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get itemDetailDuplicate;

  /// No description provided for @itemDetailHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get itemDetailHistory;

  /// No description provided for @itemDetailHistoryCount.
  ///
  /// In en, this message translates to:
  /// **'History ({count})'**
  String itemDetailHistoryCount(int count);

  /// No description provided for @itemDetailPlacedIn.
  ///
  /// In en, this message translates to:
  /// **'Placed in \"{folder}\"'**
  String itemDetailPlacedIn(String folder);

  /// No description provided for @itemDetailDuplicatedInto.
  ///
  /// In en, this message translates to:
  /// **'Duplicated \"{title}\" into {vault} » {folder}'**
  String itemDetailDuplicatedInto(String title, String vault, String folder);

  /// No description provided for @itemDetailDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard Changes?'**
  String get itemDetailDiscardTitle;

  /// No description provided for @itemDetailDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get itemDetailDiscardAction;

  /// No description provided for @itemDetailKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get itemDetailKeepEditing;

  /// No description provided for @itemDetailAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get itemDetailAttachments;

  /// No description provided for @itemDetailMoreDetails.
  ///
  /// In en, this message translates to:
  /// **'More details'**
  String get itemDetailMoreDetails;

  /// No description provided for @itemDetailScanTotpTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan TOTP QR Code'**
  String get itemDetailScanTotpTitle;

  /// No description provided for @itemDetailTotpSecretMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter a secret key'**
  String get itemDetailTotpSecretMissing;

  /// No description provided for @itemDetailTotpDigits.
  ///
  /// In en, this message translates to:
  /// **'Digits'**
  String get itemDetailTotpDigits;

  /// No description provided for @itemDetailTotpAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get itemDetailTotpAlgorithm;

  /// No description provided for @itemDetailTotpAlgorithmDefault.
  ///
  /// In en, this message translates to:
  /// **'{algorithm} (Default)'**
  String itemDetailTotpAlgorithmDefault(String algorithm);

  /// No description provided for @itemDetailMoveToAnotherFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to another folder'**
  String get itemDetailMoveToAnotherFolder;

  /// No description provided for @itemDetailRemoveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get itemDetailRemoveFavorite;

  /// No description provided for @itemDetailAddFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get itemDetailAddFavorite;

  /// No description provided for @itemDetailShowValue.
  ///
  /// In en, this message translates to:
  /// **'Show value'**
  String get itemDetailShowValue;

  /// No description provided for @itemDetailHideValue.
  ///
  /// In en, this message translates to:
  /// **'Hide value'**
  String get itemDetailHideValue;

  /// No description provided for @itemDetailYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get itemDetailYes;

  /// No description provided for @itemDetailNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get itemDetailNo;

  /// No description provided for @itemDetailTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get itemDetailTags;

  /// No description provided for @itemDetailLastModified.
  ///
  /// In en, this message translates to:
  /// **'Last modified {date}'**
  String itemDetailLastModified(String date);

  /// No description provided for @itemDetailCreated.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String itemDetailCreated(String date);

  /// No description provided for @itemDetailViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View history ({count})'**
  String itemDetailViewHistory(int count);

  /// No description provided for @entryDetailsChangesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get entryDetailsChangesSaved;

  /// No description provided for @entryDetailsFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get entryDetailsFallbackName;

  /// No description provided for @entryDetailsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry'**
  String get entryDetailsDeleteTitle;

  /// No description provided for @entryDetailsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this entry?'**
  String get entryDetailsDeleteConfirm;

  /// No description provided for @entryDetailsDeletePermanentlyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this entry? This action cannot be undone.'**
  String get entryDetailsDeletePermanentlyConfirm;

  /// No description provided for @entryDetailsDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'Entry permanently deleted.'**
  String get entryDetailsDeletedPermanently;

  /// No description provided for @entryDetailsTitleRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Title is required.'**
  String get entryDetailsTitleRequiredMessage;

  /// No description provided for @entryDetailsTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get entryDetailsTitleRequired;

  /// No description provided for @entryDetailsUsernameOrEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'At least one of Username or Email is required.'**
  String get entryDetailsUsernameOrEmailRequired;

  /// No description provided for @entryDetailsSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get entryDetailsSelection;

  /// No description provided for @entryDetailsFieldExists.
  ///
  /// In en, this message translates to:
  /// **'Field \"{fieldName}\" already exists.'**
  String entryDetailsFieldExists(String fieldName);

  /// No description provided for @entryDetailsProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get entryDetailsProtected;

  /// No description provided for @entryDetailsDeleteFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Field'**
  String get entryDetailsDeleteFieldTitle;

  /// No description provided for @entryDetailsDeleteFieldConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{fieldName}\"?'**
  String entryDetailsDeleteFieldConfirm(String fieldName);

  /// No description provided for @entryDetailsPasswordHistory.
  ///
  /// In en, this message translates to:
  /// **'Password History'**
  String get entryDetailsPasswordHistory;

  /// No description provided for @entryDetailsPickDate.
  ///
  /// In en, this message translates to:
  /// **'Tap to pick date (YYYY-MM-DD)'**
  String get entryDetailsPickDate;

  /// No description provided for @entryDetailsSwitchEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get entryDetailsSwitchEnabled;

  /// No description provided for @entryDetailsSwitchDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get entryDetailsSwitchDisabled;

  /// No description provided for @entryDetailsSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get entryDetailsSwitchOn;

  /// No description provided for @entryDetailsSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get entryDetailsSwitchOff;

  /// No description provided for @entryDetailsOtpNoData.
  ///
  /// In en, this message translates to:
  /// **'OTP Field contains no data.'**
  String get entryDetailsOtpNoData;

  /// No description provided for @entryDetailsOtpUnknownFormat.
  ///
  /// In en, this message translates to:
  /// **'Unknown format for OTP'**
  String get entryDetailsOtpUnknownFormat;

  /// No description provided for @entryDetailsOtpCode.
  ///
  /// In en, this message translates to:
  /// **'OTP code'**
  String get entryDetailsOtpCode;

  /// No description provided for @entryDetailsRawOtpSecret.
  ///
  /// In en, this message translates to:
  /// **'Raw OTP Secret'**
  String get entryDetailsRawOtpSecret;

  /// No description provided for @entryDetailsEditTotp.
  ///
  /// In en, this message translates to:
  /// **'Edit TOTP Settings'**
  String get entryDetailsEditTotp;

  /// No description provided for @entryDetailsTotpSecretLabel.
  ///
  /// In en, this message translates to:
  /// **'Secret Key or otpauth:// URI'**
  String get entryDetailsTotpSecretLabel;

  /// No description provided for @entryDetailsTotpInvalidUri.
  ///
  /// In en, this message translates to:
  /// **'Invalid otpauth:// URI'**
  String get entryDetailsTotpInvalidUri;

  /// No description provided for @entryDetailsTotpNotTimeBased.
  ///
  /// In en, this message translates to:
  /// **'Only time-based TOTP URIs (otpauth://totp/...) are supported'**
  String get entryDetailsTotpNotTimeBased;

  /// No description provided for @entryDetailsTotpMissingSecret.
  ///
  /// In en, this message translates to:
  /// **'Missing secret parameter in otpauth:// URI'**
  String get entryDetailsTotpMissingSecret;

  /// No description provided for @entryDetailsTotpPeriodSeconds.
  ///
  /// In en, this message translates to:
  /// **'Period (s)'**
  String get entryDetailsTotpPeriodSeconds;

  /// No description provided for @entryDetailsTotpInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get entryDetailsTotpInvalidNumber;

  /// No description provided for @entryDetailsTotpProtectHint.
  ///
  /// In en, this message translates to:
  /// **'Keep TOTP masked with dots in view mode until revealed'**
  String get entryDetailsTotpProtectHint;

  /// No description provided for @entryDetailsFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Add {fieldName}'**
  String entryDetailsFieldHint(String fieldName);

  /// No description provided for @entryDetailsHideField.
  ///
  /// In en, this message translates to:
  /// **'Hide field'**
  String get entryDetailsHideField;

  /// No description provided for @entryDetailsGeneratePasswordTooltip.
  ///
  /// In en, this message translates to:
  /// **'Generate Password ({shortcut})'**
  String entryDetailsGeneratePasswordTooltip(String shortcut);

  /// No description provided for @entryDetailsOpenUrlTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open URL ({shortcut})'**
  String entryDetailsOpenUrlTooltip(String shortcut);

  /// No description provided for @entryDetailsUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled Item'**
  String get entryDetailsUntitled;

  /// No description provided for @entryDetailsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get entryDetailsEmail;

  /// No description provided for @entryDetailsOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open website'**
  String get entryDetailsOpenWebsite;

  /// No description provided for @entryDetailsCopyPassword.
  ///
  /// In en, this message translates to:
  /// **'Copy password'**
  String get entryDetailsCopyPassword;

  /// No description provided for @entryDetailsCopyUsername.
  ///
  /// In en, this message translates to:
  /// **'Copy username'**
  String get entryDetailsCopyUsername;

  /// No description provided for @entryDetailsKindLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get entryDetailsKindLogin;

  /// No description provided for @entryDetailsKindLoginCategory.
  ///
  /// In en, this message translates to:
  /// **'Login · {category}'**
  String entryDetailsKindLoginCategory(String category);

  /// No description provided for @passwordHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Note History} card{Card Number History} other{Password History}}'**
  String passwordHistoryTitle(String type);

  /// No description provided for @passwordHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{No Previous Notes} card{No Previous Card Numbers} other{No Previous Passwords}}'**
  String passwordHistoryEmptyTitle(String type);

  /// No description provided for @passwordHistoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Previous versions are kept whenever this item is changed.'**
  String get passwordHistoryEmptyBody;

  /// No description provided for @passwordHistoryUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get passwordHistoryUnknownDate;

  /// No description provided for @passwordHistoryRevision.
  ///
  /// In en, this message translates to:
  /// **'v{number}'**
  String passwordHistoryRevision(int number);

  /// No description provided for @passwordHistoryEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get passwordHistoryEmptyValue;

  /// No description provided for @passwordHistoryHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get passwordHistoryHide;

  /// No description provided for @passwordHistoryReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get passwordHistoryReveal;

  /// No description provided for @passwordHistoryCopiedLabel.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Historical Note} card{Historical Card Number} other{Historical Password}}'**
  String passwordHistoryCopiedLabel(String type);

  /// No description provided for @passwordHistoryRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Restore This Note} card{Restore This Card Number} other{Restore This Password}}'**
  String passwordHistoryRestoreAction(String type);

  /// No description provided for @passwordHistoryRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Restore Note?} card{Restore Card Number?} other{Restore Password?}}'**
  String passwordHistoryRestoreTitle(String type);

  /// No description provided for @passwordHistoryRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Your current note will be archived to history, and this version will be restored in its place.} card{Your current card number will be archived to history, and this version will be restored in its place.} other{Your current password will be archived to history, and this version will be restored in its place.}}'**
  String passwordHistoryRestoreConfirm(String type);

  /// No description provided for @passwordHistoryRestored.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Note restored successfully!} card{Card Number restored successfully!} other{Password restored successfully!}}'**
  String passwordHistoryRestored(String type);

  /// No description provided for @passwordHistoryRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'{type, select, note{Failed to restore note: {error}} card{Failed to restore card number: {error}} other{Failed to restore password: {error}}}'**
  String passwordHistoryRestoreFailed(String type, Object error);

  /// No description provided for @noteDetailsNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteDetailsNote;

  /// No description provided for @noteDetailsDiscardConfirm.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes that will be lost. Discard them?'**
  String get noteDetailsDiscardConfirm;

  /// No description provided for @noteDetailsTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Note title is required.'**
  String get noteDetailsTitleRequired;

  /// No description provided for @noteDetailsContentRequired.
  ///
  /// In en, this message translates to:
  /// **'Note content is required.'**
  String get noteDetailsContentRequired;

  /// No description provided for @noteDetailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved to encrypted vault'**
  String get noteDetailsSaved;

  /// No description provided for @noteDetailsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Error saving note: {error}'**
  String noteDetailsSaveFailed(Object error);

  /// No description provided for @noteDetailsSaveBeforeAttaching.
  ///
  /// In en, this message translates to:
  /// **'Please save the note before adding attachments.'**
  String get noteDetailsSaveBeforeAttaching;

  /// No description provided for @noteDetailsAttached.
  ///
  /// In en, this message translates to:
  /// **'Attached \"{fileName}\"'**
  String noteDetailsAttached(String fileName);

  /// No description provided for @noteDetailsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New Note'**
  String get noteDetailsNewTitle;

  /// No description provided for @noteDetailsEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get noteDetailsEditTitle;

  /// No description provided for @noteDetailsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Note'**
  String get noteDetailsDeleteTitle;

  /// No description provided for @noteDetailsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this note?'**
  String get noteDetailsDeleteConfirm;

  /// No description provided for @noteDetailsDeletePermanentlyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this note? This action cannot be undone.'**
  String get noteDetailsDeletePermanentlyConfirm;

  /// No description provided for @noteDetailsDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'Note permanently deleted'**
  String get noteDetailsDeletedPermanently;

  /// No description provided for @noteDetailsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Note deleted successfully'**
  String get noteDetailsDeleted;

  /// No description provided for @noteDetailsUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled Note'**
  String get noteDetailsUntitled;

  /// No description provided for @noteDetailsKind.
  ///
  /// In en, this message translates to:
  /// **'Secure note'**
  String get noteDetailsKind;

  /// No description provided for @noteDetailsContentLabel.
  ///
  /// In en, this message translates to:
  /// **'Note content'**
  String get noteDetailsContentLabel;

  /// No description provided for @noteDetailsReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal note'**
  String get noteDetailsReveal;

  /// No description provided for @noteDetailsHide.
  ///
  /// In en, this message translates to:
  /// **'Hide note'**
  String get noteDetailsHide;

  /// No description provided for @noteDetailsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This note is empty.'**
  String get noteDetailsEmpty;

  /// No description provided for @noteDetailsAttachFile.
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get noteDetailsAttachFile;

  /// No description provided for @noteDetailsTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Recovery codes, door code'**
  String get noteDetailsTitleHint;

  /// No description provided for @noteDetailsBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Write your note'**
  String get noteDetailsBodyHint;

  /// No description provided for @noteDetailsRemoveAttachmentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get noteDetailsRemoveAttachmentTooltip;

  /// No description provided for @noteDetailsRemoveAttachmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Attachment'**
  String get noteDetailsRemoveAttachmentTitle;

  /// No description provided for @noteDetailsRemoveAttachmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{fileName}\" from note?'**
  String noteDetailsRemoveAttachmentConfirm(String fileName);

  /// No description provided for @noteDetailsAddFile.
  ///
  /// In en, this message translates to:
  /// **'Add File'**
  String get noteDetailsAddFile;

  /// No description provided for @noteDetailsSaveFirstToAttach.
  ///
  /// In en, this message translates to:
  /// **'Save the note first to attach files.'**
  String get noteDetailsSaveFirstToAttach;

  /// No description provided for @cardDetailsFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get cardDetailsFallbackName;

  /// No description provided for @cardDetailsUntitled.
  ///
  /// In en, this message translates to:
  /// **'Card Details'**
  String get cardDetailsUntitled;

  /// No description provided for @cardDetailsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Card'**
  String get cardDetailsDeleteTitle;

  /// No description provided for @cardDetailsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this payment card?'**
  String get cardDetailsDeleteConfirm;

  /// No description provided for @cardDetailsDeletePermanentlyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this card? This action cannot be undone.'**
  String get cardDetailsDeletePermanentlyConfirm;

  /// No description provided for @cardDetailsDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'Card permanently deleted'**
  String get cardDetailsDeletedPermanently;

  /// No description provided for @cardDetailsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Card deleted successfully'**
  String get cardDetailsDeleted;

  /// No description provided for @cardDetailsKind.
  ///
  /// In en, this message translates to:
  /// **'Payment card'**
  String get cardDetailsKind;

  /// No description provided for @cardDetailsCardholder.
  ///
  /// In en, this message translates to:
  /// **'Cardholder'**
  String get cardDetailsCardholder;

  /// No description provided for @cardDetailsNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get cardDetailsNotSpecified;

  /// No description provided for @cardDetailsNumber.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get cardDetailsNumber;

  /// No description provided for @cardDetailsExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get cardDetailsExpires;

  /// No description provided for @cardDetailsSecurityCode.
  ///
  /// In en, this message translates to:
  /// **'Security code'**
  String get cardDetailsSecurityCode;

  /// No description provided for @cardDetailsCvv.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cardDetailsCvv;

  /// No description provided for @cardDetailsPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get cardDetailsPin;

  /// No description provided for @paymentCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get paymentCardNumber;

  /// No description provided for @paymentCardType.
  ///
  /// In en, this message translates to:
  /// **'Card type'**
  String get paymentCardType;

  /// No description provided for @paymentCardNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get paymentCardNetwork;

  /// No description provided for @paymentCardExpiryPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'MM/YY'**
  String get paymentCardExpiryPlaceholder;

  /// No description provided for @paymentCardHolderPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'CARDHOLDER NAME'**
  String get paymentCardHolderPlaceholder;

  /// No description provided for @addPaymentCardDiscardConfirm.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved card changes that will be lost. Discard them?'**
  String get addPaymentCardDiscardConfirm;

  /// No description provided for @addPaymentCardNoVault.
  ///
  /// In en, this message translates to:
  /// **'No vault selected to save card.'**
  String get addPaymentCardNoVault;

  /// No description provided for @addPaymentCardHolderRequired.
  ///
  /// In en, this message translates to:
  /// **'Cardholder name is required.'**
  String get addPaymentCardHolderRequired;

  /// No description provided for @addPaymentCardNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Card number is required.'**
  String get addPaymentCardNumberRequired;

  /// No description provided for @addPaymentCardNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Card number must be 13 to 19 digits.'**
  String get addPaymentCardNumberInvalid;

  /// No description provided for @addPaymentCardExpiryRequired.
  ///
  /// In en, this message translates to:
  /// **'Expiration date is required.'**
  String get addPaymentCardExpiryRequired;

  /// No description provided for @addPaymentCardExpiryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid expiration date format (MM/YY expected).'**
  String get addPaymentCardExpiryInvalid;

  /// No description provided for @addPaymentCardExpired.
  ///
  /// In en, this message translates to:
  /// **'Card has expired.'**
  String get addPaymentCardExpired;

  /// No description provided for @addPaymentCardCvcRequired.
  ///
  /// In en, this message translates to:
  /// **'CVC is required.'**
  String get addPaymentCardCvcRequired;

  /// No description provided for @addPaymentCardCvcInvalid.
  ///
  /// In en, this message translates to:
  /// **'CVC must be a valid 3 or 4-digit code.'**
  String get addPaymentCardCvcInvalid;

  /// No description provided for @addPaymentCardSaved.
  ///
  /// In en, this message translates to:
  /// **'Card saved securely to vault'**
  String get addPaymentCardSaved;

  /// No description provided for @addPaymentCardSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save card: {error}'**
  String addPaymentCardSaveFailed(Object error);

  /// No description provided for @addPaymentCardExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get addPaymentCardExpiry;

  /// No description provided for @addPaymentCardPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get addPaymentCardPreviousYear;

  /// No description provided for @addPaymentCardNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get addPaymentCardNextYear;

  /// No description provided for @addPaymentCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Card'**
  String get addPaymentCardTitle;

  /// No description provided for @addPaymentCardEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Card'**
  String get addPaymentCardEditTitle;

  /// No description provided for @addPaymentCardSelectExpiry.
  ///
  /// In en, this message translates to:
  /// **'Select Expiry Date'**
  String get addPaymentCardSelectExpiry;

  /// No description provided for @addPaymentCardCvc.
  ///
  /// In en, this message translates to:
  /// **'CVV / CVC'**
  String get addPaymentCardCvc;

  /// No description provided for @addPaymentCardCvcHint.
  ///
  /// In en, this message translates to:
  /// **'3-4 digits'**
  String get addPaymentCardCvcHint;

  /// No description provided for @addPaymentCardTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Card Title (Optional)'**
  String get addPaymentCardTitleLabel;

  /// No description provided for @addPaymentCardTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Personal Amex, Travel Visa'**
  String get addPaymentCardTitleHint;

  /// No description provided for @addPaymentCardHolder.
  ///
  /// In en, this message translates to:
  /// **'Cardholder Name'**
  String get addPaymentCardHolder;

  /// No description provided for @addPaymentCardHolderHint.
  ///
  /// In en, this message translates to:
  /// **'Name on card'**
  String get addPaymentCardHolderHint;

  /// No description provided for @addPaymentCardNumberHint.
  ///
  /// In en, this message translates to:
  /// **'13 to 19 digits'**
  String get addPaymentCardNumberHint;

  /// No description provided for @addPaymentCardPin.
  ///
  /// In en, this message translates to:
  /// **'Card PIN (optional)'**
  String get addPaymentCardPin;

  /// No description provided for @addPaymentCardGeneratePin.
  ///
  /// In en, this message translates to:
  /// **'Generate Random PIN'**
  String get addPaymentCardGeneratePin;

  /// No description provided for @addPaymentCardPinHint.
  ///
  /// In en, this message translates to:
  /// **'4 to 6 digits'**
  String get addPaymentCardPinHint;

  /// No description provided for @addPaymentCardNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get addPaymentCardNotes;

  /// No description provided for @addPaymentCardNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Billing address, customer support number, etc.'**
  String get addPaymentCardNotesHint;

  /// No description provided for @addPaymentCardAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get addPaymentCardAppearance;

  /// No description provided for @addPaymentCardColor.
  ///
  /// In en, this message translates to:
  /// **'Card colour'**
  String get addPaymentCardColor;

  /// No description provided for @addPaymentCardSecondaryColor.
  ///
  /// In en, this message translates to:
  /// **'Secondary colour'**
  String get addPaymentCardSecondaryColor;

  /// No description provided for @addPaymentCardGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get addPaymentCardGradient;

  /// No description provided for @addPaymentCardGradientDiagonal.
  ///
  /// In en, this message translates to:
  /// **'Diagonal'**
  String get addPaymentCardGradientDiagonal;

  /// No description provided for @addPaymentCardGradientHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get addPaymentCardGradientHorizontal;

  /// No description provided for @addPaymentCardGradientVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get addPaymentCardGradientVertical;

  /// No description provided for @addPaymentCardFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get addPaymentCardFinish;

  /// No description provided for @addPaymentCardFinishMatte.
  ///
  /// In en, this message translates to:
  /// **'Matte'**
  String get addPaymentCardFinishMatte;

  /// No description provided for @addPaymentCardFinishMetal.
  ///
  /// In en, this message translates to:
  /// **'Metal'**
  String get addPaymentCardFinishMetal;

  /// No description provided for @addPaymentCardFinishPlastic.
  ///
  /// In en, this message translates to:
  /// **'Plastic'**
  String get addPaymentCardFinishPlastic;

  /// No description provided for @addPaymentCardOrientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get addPaymentCardOrientation;

  /// No description provided for @addPaymentCardLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get addPaymentCardLandscape;

  /// No description provided for @addPaymentCardPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get addPaymentCardPortrait;

  /// No description provided for @addPaymentCardNamePosition.
  ///
  /// In en, this message translates to:
  /// **'Name position'**
  String get addPaymentCardNamePosition;

  /// No description provided for @addPaymentCardNameLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get addPaymentCardNameLeft;

  /// No description provided for @addPaymentCardNameCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get addPaymentCardNameCenter;

  /// No description provided for @addPaymentCardNameRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get addPaymentCardNameRight;

  /// No description provided for @addPaymentCardSave.
  ///
  /// In en, this message translates to:
  /// **'Save Card'**
  String get addPaymentCardSave;

  /// No description provided for @addPaymentCardMonthJan.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get addPaymentCardMonthJan;

  /// No description provided for @addPaymentCardMonthFeb.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get addPaymentCardMonthFeb;

  /// No description provided for @addPaymentCardMonthMar.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get addPaymentCardMonthMar;

  /// No description provided for @addPaymentCardMonthApr.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get addPaymentCardMonthApr;

  /// No description provided for @addPaymentCardMonthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get addPaymentCardMonthMay;

  /// No description provided for @addPaymentCardMonthJun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get addPaymentCardMonthJun;

  /// No description provided for @addPaymentCardMonthJul.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get addPaymentCardMonthJul;

  /// No description provided for @addPaymentCardMonthAug.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get addPaymentCardMonthAug;

  /// No description provided for @addPaymentCardMonthSep.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get addPaymentCardMonthSep;

  /// No description provided for @addPaymentCardMonthOct.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get addPaymentCardMonthOct;

  /// No description provided for @addPaymentCardMonthNov.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get addPaymentCardMonthNov;

  /// No description provided for @addPaymentCardMonthDec.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get addPaymentCardMonthDec;

  /// No description provided for @addTwoFactorTitle.
  ///
  /// In en, this message translates to:
  /// **'Add 2FA Account'**
  String get addTwoFactorTitle;

  /// No description provided for @addTwoFactorPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste Key / URI'**
  String get addTwoFactorPaste;

  /// No description provided for @addTwoFactorScanInvalid.
  ///
  /// In en, this message translates to:
  /// **'Not a valid TOTP QR code. Align a TOTP QR code within the frame.'**
  String get addTwoFactorScanInvalid;

  /// No description provided for @addTwoFactorScanned.
  ///
  /// In en, this message translates to:
  /// **'QR Code scanned and populated successfully'**
  String get addTwoFactorScanned;

  /// No description provided for @addTwoFactorScanUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Scanned code is not a supported TOTP format'**
  String get addTwoFactorScanUnsupported;

  /// No description provided for @addTwoFactorClipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty'**
  String get addTwoFactorClipboardEmpty;

  /// No description provided for @addTwoFactorPasted.
  ///
  /// In en, this message translates to:
  /// **'Pasted TOTP data successfully'**
  String get addTwoFactorPasted;

  /// No description provided for @addTwoFactorClipboardInvalid.
  ///
  /// In en, this message translates to:
  /// **'Clipboard does not contain valid TOTP data'**
  String get addTwoFactorClipboardInvalid;

  /// No description provided for @addTwoFactorNoVault.
  ///
  /// In en, this message translates to:
  /// **'Please select a valid open destination vault'**
  String get addTwoFactorNoVault;

  /// No description provided for @addTwoFactorSecretNotBase32.
  ///
  /// In en, this message translates to:
  /// **'Secret key must be a valid Base32 string (A-Z, 2-7)'**
  String get addTwoFactorSecretNotBase32;

  /// No description provided for @addTwoFactorTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Entry Title *'**
  String get addTwoFactorTitleLabel;

  /// No description provided for @addTwoFactorTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. GitHub (work), Google, Slack'**
  String get addTwoFactorTitleHint;

  /// No description provided for @addTwoFactorTitleMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get addTwoFactorTitleMissing;

  /// No description provided for @addTwoFactorSecretLabel.
  ///
  /// In en, this message translates to:
  /// **'Secret Key (Base32) *'**
  String get addTwoFactorSecretLabel;

  /// No description provided for @addTwoFactorSecretHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. JBSWY3DPEHPK3PXP'**
  String get addTwoFactorSecretHint;

  /// No description provided for @addTwoFactorSecretInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid Base32 secret key'**
  String get addTwoFactorSecretInvalid;

  /// No description provided for @addTwoFactorAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account / Username (Optional)'**
  String get addTwoFactorAccountLabel;

  /// No description provided for @addTwoFactorAccountHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. alice@example.com or user123'**
  String get addTwoFactorAccountHint;

  /// No description provided for @addTwoFactorIssuerLabel.
  ///
  /// In en, this message translates to:
  /// **'Issuer / Service (Optional)'**
  String get addTwoFactorIssuerLabel;

  /// No description provided for @addTwoFactorIssuerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. GitHub, Google, Microsoft'**
  String get addTwoFactorIssuerHint;

  /// No description provided for @addTwoFactorAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced TOTP Settings'**
  String get addTwoFactorAdvanced;

  /// No description provided for @addTwoFactorPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get addTwoFactorPeriod;

  /// No description provided for @addTwoFactorCreated.
  ///
  /// In en, this message translates to:
  /// **'2FA Account \"{title}\" created'**
  String addTwoFactorCreated(String title);

  /// No description provided for @addTwoFactorSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save 2FA entry: {error}'**
  String addTwoFactorSaveFailed(Object error);

  /// No description provided for @addTwoFactorDigitCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Digit} other{{count} Digits}}'**
  String addTwoFactorDigitCount(int count);

  /// No description provided for @addTwoFactorSecondCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Second} other{{count} Seconds}}'**
  String addTwoFactorSecondCount(int count);

  /// No description provided for @addRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Record'**
  String get addRecordTitle;

  /// No description provided for @addRecordSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search record types...'**
  String get addRecordSearchHint;

  /// No description provided for @addRecordNothingFound.
  ///
  /// In en, this message translates to:
  /// **'No record types found'**
  String get addRecordNothingFound;

  /// No description provided for @addRecordCategorySecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get addRecordCategorySecurity;

  /// No description provided for @addRecordCategoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get addRecordCategoryPersonal;

  /// No description provided for @addRecordCategoryTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get addRecordCategoryTechnology;

  /// No description provided for @addRecordCategoryMemberships.
  ///
  /// In en, this message translates to:
  /// **'Memberships and services'**
  String get addRecordCategoryMemberships;

  /// No description provided for @addRecordCategoryAssets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get addRecordCategoryAssets;

  /// No description provided for @barcodeScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Barcode'**
  String get barcodeScanTitle;

  /// No description provided for @barcodeScanOpenSettingsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open settings automatically. Please enable camera permission in device Settings.'**
  String get barcodeScanOpenSettingsFailed;

  /// No description provided for @barcodeScanOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get barcodeScanOpenSettings;

  /// No description provided for @barcodeScanPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera Permission Required'**
  String get barcodeScanPermissionTitle;

  /// No description provided for @barcodeScanUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera Unavailable'**
  String get barcodeScanUnavailableTitle;

  /// No description provided for @barcodeScanUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get barcodeScanUnknownError;

  /// No description provided for @barcodeScanPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'KeyNest needs camera access to scan QR codes. Please allow camera permissions in your device settings, or tap \"Try Again\".'**
  String get barcodeScanPermissionBody;

  /// No description provided for @barcodeScanUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Could not access device camera. You can enter the secret key or paste the QR code URI manually.'**
  String get barcodeScanUnavailableBody;

  /// No description provided for @barcodeScanEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter Manually'**
  String get barcodeScanEnterManually;

  /// No description provided for @barcodeScanToggleFlashlight.
  ///
  /// In en, this message translates to:
  /// **'Toggle Flashlight'**
  String get barcodeScanToggleFlashlight;

  /// No description provided for @barcodeScanSwitchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch Camera'**
  String get barcodeScanSwitchCamera;

  /// No description provided for @barcodeScanAlign.
  ///
  /// In en, this message translates to:
  /// **'Align QR code within the frame'**
  String get barcodeScanAlign;

  /// No description provided for @paymentCardShowNumber.
  ///
  /// In en, this message translates to:
  /// **'Show card number'**
  String get paymentCardShowNumber;

  /// No description provided for @paymentCardHideNumber.
  ///
  /// In en, this message translates to:
  /// **'Hide card number'**
  String get paymentCardHideNumber;

  /// No description provided for @addFieldSwitchLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Switch Field Label'**
  String get addFieldSwitchLabelPrompt;

  /// No description provided for @addFieldDateLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Date Field Label'**
  String get addFieldDateLabelPrompt;

  /// No description provided for @addFieldNamePrompt.
  ///
  /// In en, this message translates to:
  /// **'Field Name'**
  String get addFieldNamePrompt;

  /// No description provided for @addFieldAuthenticatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Authenticator (2FA / TOTP)'**
  String get addFieldAuthenticatorTitle;

  /// No description provided for @addFieldAuthenticatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live 6-digit verification code token'**
  String get addFieldAuthenticatorSubtitle;

  /// No description provided for @addFieldSecretTitle.
  ///
  /// In en, this message translates to:
  /// **'Secret / Hidden Field'**
  String get addFieldSecretTitle;

  /// No description provided for @addFieldSecretSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Masked value for API keys, recovery phrases'**
  String get addFieldSecretSubtitle;

  /// No description provided for @addFieldSecretLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Field Label (e.g. API Secret, Security Key)'**
  String get addFieldSecretLabelPrompt;

  /// No description provided for @addFieldPinTitle.
  ///
  /// In en, this message translates to:
  /// **'PIN Code'**
  String get addFieldPinTitle;

  /// No description provided for @addFieldPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Numeric security PIN or pass-code'**
  String get addFieldPinSubtitle;

  /// No description provided for @addFieldTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Text Field'**
  String get addFieldTextTitle;

  /// No description provided for @addFieldTextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Custom single-line text (e.g. Account Number)'**
  String get addFieldTextSubtitle;

  /// No description provided for @addFieldTextLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Field Label (e.g. Account No, Member ID)'**
  String get addFieldTextLabelPrompt;

  /// No description provided for @addFieldNotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Additional notes or remarks'**
  String get addFieldNotesSubtitle;

  /// No description provided for @addFieldUrlTitle.
  ///
  /// In en, this message translates to:
  /// **'Secondary URL / Website'**
  String get addFieldUrlTitle;

  /// No description provided for @addFieldUrlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alternative login or portal address'**
  String get addFieldUrlSubtitle;

  /// No description provided for @addFieldDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Date / Expiration'**
  String get addFieldDateTitle;

  /// No description provided for @addFieldDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Renewal date or milestone calendar timestamp'**
  String get addFieldDateSubtitle;

  /// No description provided for @addFieldDateExampleLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Date Field Label (e.g. Expires, Renew Date)'**
  String get addFieldDateExampleLabelPrompt;

  /// No description provided for @addFieldSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch / Boolean'**
  String get addFieldSwitchTitle;

  /// No description provided for @addFieldSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On / off toggle switch for boolean settings'**
  String get addFieldSwitchSubtitle;

  /// No description provided for @addFieldSwitchExampleLabelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Field Label (e.g. 2FA Enabled, Auto-Pay)'**
  String get addFieldSwitchExampleLabelPrompt;

  /// No description provided for @addFieldTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags / Labels'**
  String get addFieldTagsTitle;

  /// No description provided for @addFieldTagsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Semicolon-separated tags (e.g. Personal; Finance)'**
  String get addFieldTagsSubtitle;

  /// No description provided for @addFieldSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Custom Field'**
  String get addFieldSheetTitle;

  /// No description provided for @addFieldSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a specialized field type or custom attribute'**
  String get addFieldSheetSubtitle;

  /// No description provided for @addFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get addFieldNameHint;

  /// No description provided for @addFieldSwitchDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Switch Field'**
  String get addFieldSwitchDialogTitle;

  /// No description provided for @addFieldSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2FA Enabled, Auto-Pay'**
  String get addFieldSwitchHint;

  /// No description provided for @addFieldDateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Date / Expiration'**
  String get addFieldDateDialogTitle;

  /// No description provided for @addFieldDateHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Expires, Renew Date'**
  String get addFieldDateHint;

  /// No description provided for @addFieldDateValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get addFieldDateValueLabel;

  /// No description provided for @addFieldDateValueHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to select date'**
  String get addFieldDateValueHint;

  /// No description provided for @customFieldSwitchStateOn.
  ///
  /// In en, this message translates to:
  /// **'State: On'**
  String get customFieldSwitchStateOn;

  /// No description provided for @customFieldSwitchStateOff.
  ///
  /// In en, this message translates to:
  /// **'State: Off'**
  String get customFieldSwitchStateOff;

  /// No description provided for @customFieldSwitchEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get customFieldSwitchEnabled;

  /// No description provided for @customFieldSwitchDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get customFieldSwitchDisabled;

  /// No description provided for @customFieldPinTitle.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get customFieldPinTitle;

  /// No description provided for @customFieldTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get customFieldTextTitle;

  /// No description provided for @customFieldTextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'e.g. account number, IFSC, notes'**
  String get customFieldTextSubtitle;

  /// No description provided for @customFieldHiddenTitle.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get customFieldHiddenTitle;

  /// No description provided for @customFieldHiddenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'masked like a password'**
  String get customFieldHiddenSubtitle;

  /// No description provided for @customFieldPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'digits only, masked'**
  String get customFieldPinSubtitle;

  /// No description provided for @customFieldDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get customFieldDateTitle;

  /// No description provided for @customFieldDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'pick a calendar date'**
  String get customFieldDateSubtitle;

  /// No description provided for @customFieldSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'an on-off switch'**
  String get customFieldSwitchSubtitle;

  /// No description provided for @customFieldAuthenticatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Authenticator (2FA)'**
  String get customFieldAuthenticatorTitle;

  /// No description provided for @customFieldAuthenticatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'TOTP secret key or token'**
  String get customFieldAuthenticatorSubtitle;

  /// No description provided for @customFieldNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Field name cannot be empty'**
  String get customFieldNameEmpty;

  /// No description provided for @customFieldNameReserved.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is used by the item itself. Choose another name.'**
  String customFieldNameReserved(String name);

  /// No description provided for @customFieldNameTaken.
  ///
  /// In en, this message translates to:
  /// **'Field \"{name}\" already exists'**
  String customFieldNameTaken(String name);

  /// No description provided for @customFieldTextNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Account Number, Billing Cycle, IBAN'**
  String get customFieldTextNameHint;

  /// No description provided for @customFieldHiddenNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Security Answer, Client Secret'**
  String get customFieldHiddenNameHint;

  /// No description provided for @customFieldPinNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ATM PIN, Door Code'**
  String get customFieldPinNameHint;

  /// No description provided for @customFieldDateNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Issue Date, Renewal Date'**
  String get customFieldDateNameHint;

  /// No description provided for @customFieldSwitchNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Contactless Enabled, Auto Pay'**
  String get customFieldSwitchNameHint;

  /// No description provided for @customFieldDateValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Date Value'**
  String get customFieldDateValueLabel;

  /// No description provided for @customFieldDateValueHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to pick date (YYYY-MM-DD)'**
  String get customFieldDateValueHint;

  /// No description provided for @customFieldTotpValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Secret Key (TOTP)'**
  String get customFieldTotpValueLabel;

  /// No description provided for @customFieldValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Field Value'**
  String get customFieldValueLabel;

  /// No description provided for @customFieldPinValueHint.
  ///
  /// In en, this message translates to:
  /// **'Digits only'**
  String get customFieldPinValueHint;

  /// No description provided for @customFieldTotpValueHint.
  ///
  /// In en, this message translates to:
  /// **'Base32 secret (e.g. JBSWY3DPEHPK3PXP)'**
  String get customFieldTotpValueHint;

  /// No description provided for @customFieldValueHint.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get customFieldValueHint;

  /// No description provided for @customFieldShowValue.
  ///
  /// In en, this message translates to:
  /// **'Show value'**
  String get customFieldShowValue;

  /// No description provided for @customFieldHideValue.
  ///
  /// In en, this message translates to:
  /// **'Hide value'**
  String get customFieldHideValue;

  /// No description provided for @customFieldScanTotpTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan TOTP QR Code'**
  String get customFieldScanTotpTitle;

  /// No description provided for @customFieldScanTotpInvalid.
  ///
  /// In en, this message translates to:
  /// **'Not a valid TOTP QR code. Align a TOTP QR code within the frame.'**
  String get customFieldScanTotpInvalid;

  /// No description provided for @customFieldTypeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Field Type'**
  String get customFieldTypeSheetTitle;

  /// No description provided for @customFieldAddTitle.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, authenticator{Add Authenticator (2FA)} hidden{Add Hidden Field} pin{Add PIN Field} day{Add Date Field} yesNo{Add Switch / Boolean Field} other{Add Text Field}}'**
  String customFieldAddTitle(String kind);

  /// No description provided for @customFieldEditTitle.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, authenticator{Edit Authenticator (2FA)} hidden{Edit Hidden Field} pin{Edit PIN Field} day{Edit Date Field} yesNo{Edit Switch / Boolean Field} other{Edit Text Field}}'**
  String customFieldEditTitle(String kind);

  /// No description provided for @customFieldUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get customFieldUpdate;

  /// No description provided for @customFieldsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Field'**
  String get customFieldsDeleteTitle;

  /// No description provided for @customFieldsDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String customFieldsDeleteMessage(String name);

  /// No description provided for @customFieldsValueYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get customFieldsValueYes;

  /// No description provided for @customFieldsValueNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get customFieldsValueNo;

  /// No description provided for @customFieldsRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove field'**
  String get customFieldsRemoveTooltip;

  /// No description provided for @customFieldsTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom fields'**
  String get customFieldsTitle;

  /// No description provided for @keyFileTypeGroup.
  ///
  /// In en, this message translates to:
  /// **'Key Files (*.key, *.keyx, *.xml)'**
  String get keyFileTypeGroup;

  /// No description provided for @keyFileReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read key file: {error}'**
  String keyFileReadFailed(Object error);

  /// No description provided for @keyFileRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove key file'**
  String get keyFileRemoveTooltip;

  /// No description provided for @keyFileAttached.
  ///
  /// In en, this message translates to:
  /// **'Key File Attached'**
  String get keyFileAttached;

  /// No description provided for @keyFileDialogChange.
  ///
  /// In en, this message translates to:
  /// **'Change Key File...'**
  String get keyFileDialogChange;

  /// No description provided for @keyFileDialogBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse Key File...'**
  String get keyFileDialogBrowse;

  /// No description provided for @keyFileDialogApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get keyFileDialogApply;

  /// No description provided for @keyFileSaveAndGenerate.
  ///
  /// In en, this message translates to:
  /// **'Save & Generate Key File (*.keyx)'**
  String get keyFileSaveAndGenerate;

  /// No description provided for @keyFileDialogBrowseExisting.
  ///
  /// In en, this message translates to:
  /// **'Browse Existing Key File...'**
  String get keyFileDialogBrowseExisting;

  /// No description provided for @keyFileDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Vault Key File'**
  String get keyFileDialogTitle;

  /// No description provided for @keyFileDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the key file required to decrypt this vault.'**
  String get keyFileDialogSubtitle;

  /// No description provided for @keyFileDialogNoneSelected.
  ///
  /// In en, this message translates to:
  /// **'No key file selected'**
  String get keyFileDialogNoneSelected;

  /// No description provided for @keyFileDialogProtectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Key File Protection'**
  String get keyFileDialogProtectionTitle;

  /// No description provided for @keyFileDialogProtectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protect your new vault with an encrypted key file in addition to your master password.'**
  String get keyFileDialogProtectionSubtitle;

  /// No description provided for @keyFileDialogGenerateNew.
  ///
  /// In en, this message translates to:
  /// **'Generate New (*.keyx)'**
  String get keyFileDialogGenerateNew;

  /// No description provided for @keyFileDialogUseExisting.
  ///
  /// In en, this message translates to:
  /// **'Use Existing Key File'**
  String get keyFileDialogUseExisting;

  /// No description provided for @keyFileDialogXmlFormat.
  ///
  /// In en, this message translates to:
  /// **'XML v2.0 Key File'**
  String get keyFileDialogXmlFormat;

  /// No description provided for @keyFileDialogRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get keyFileDialogRegenerate;

  /// No description provided for @keyFileDialogWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Important Security Requirement'**
  String get keyFileDialogWarningTitle;

  /// No description provided for @keyFileDialogWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'Both your master password and this key file are required to unlock your vault. If lost, your vault cannot be recovered.'**
  String get keyFileDialogWarningMessage;

  /// No description provided for @keyFileKeePassTypeGroup.
  ///
  /// In en, this message translates to:
  /// **'KeePass Key File (*.keyx)'**
  String get keyFileKeePassTypeGroup;

  /// No description provided for @keyFileErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Key File Error'**
  String get keyFileErrorTitle;

  /// No description provided for @keyFileGenerateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate or save key file: {error}'**
  String keyFileGenerateFailed(Object error);

  /// No description provided for @keyFileInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid Key File'**
  String get keyFileInvalidTitle;

  /// No description provided for @keyFileSaveFirst.
  ///
  /// In en, this message translates to:
  /// **'Please save your generated key file to create the protected vault.'**
  String get keyFileSaveFirst;

  /// No description provided for @keyFileSelectFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select an existing key file or switch to generate a new key file.'**
  String get keyFileSelectFirst;

  /// No description provided for @keyFileUnnamed.
  ///
  /// In en, this message translates to:
  /// **'keyfile'**
  String get keyFileUnnamed;

  /// No description provided for @keyFileChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get keyFileChange;

  /// No description provided for @keyFileConfigure.
  ///
  /// In en, this message translates to:
  /// **'Configure...'**
  String get keyFileConfigure;

  /// No description provided for @keyFileSaveAgain.
  ///
  /// In en, this message translates to:
  /// **'Re-save'**
  String get keyFileSaveAgain;

  /// No description provided for @keyFileSelectExisting.
  ///
  /// In en, this message translates to:
  /// **'Select Existing Key File'**
  String get keyFileSelectExisting;

  /// No description provided for @keyFileUse.
  ///
  /// In en, this message translates to:
  /// **'Use key file'**
  String get keyFileUse;

  /// No description provided for @keyFileUseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protect this vault with a key file in addition to the master password.'**
  String get keyFileUseSubtitle;

  /// No description provided for @keyFileNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Important Security Notice'**
  String get keyFileNoticeTitle;

  /// No description provided for @keyFileNoticeMessage.
  ///
  /// In en, this message translates to:
  /// **'Both your master password and this key file are required to unlock your vault. Keep the key file separate from your vault. If you lose this key file, your vault cannot be recovered.'**
  String get keyFileNoticeMessage;

  /// No description provided for @keyFileNotConfiguredTitle.
  ///
  /// In en, this message translates to:
  /// **'Key file not yet configured'**
  String get keyFileNotConfiguredTitle;

  /// No description provided for @keyFileNotConfiguredMessage.
  ///
  /// In en, this message translates to:
  /// **'Generate a new .keyx file or select an existing one.'**
  String get keyFileNotConfiguredMessage;

  /// No description provided for @keyFileGenerateNew.
  ///
  /// In en, this message translates to:
  /// **'Generate new key file'**
  String get keyFileGenerateNew;

  /// No description provided for @keyFileUseExisting.
  ///
  /// In en, this message translates to:
  /// **'Use existing key file'**
  String get keyFileUseExisting;

  /// No description provided for @iconSelectorChangeIcon.
  ///
  /// In en, this message translates to:
  /// **'Change icon'**
  String get iconSelectorChangeIcon;

  /// No description provided for @saveFileMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get saveFileMoreOptions;

  /// No description provided for @countdownSecondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second left} other{{count} seconds left}}'**
  String countdownSecondsLeft(int count);

  /// No description provided for @textFieldShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get textFieldShowPassword;

  /// No description provided for @textFieldHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get textFieldHidePassword;

  /// No description provided for @textFieldClear.
  ///
  /// In en, this message translates to:
  /// **'Clear text'**
  String get textFieldClear;

  /// No description provided for @textFieldSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get textFieldSearchHint;

  /// No description provided for @moveOrCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'Move or Copy to Vault?'**
  String get moveOrCopyTitle;

  /// No description provided for @moveOrCopyMessage.
  ///
  /// In en, this message translates to:
  /// **'The selected folder is in \"{vaultName}\".\n\nWould you like to move or copy this item to the other vault?'**
  String moveOrCopyMessage(String vaultName);

  /// No description provided for @moveOrCopyCopyItem.
  ///
  /// In en, this message translates to:
  /// **'Copy Item'**
  String get moveOrCopyCopyItem;

  /// No description provided for @moveOrCopyMoveItem.
  ///
  /// In en, this message translates to:
  /// **'Move Item'**
  String get moveOrCopyMoveItem;

  /// No description provided for @moveOrCopyCopied.
  ///
  /// In en, this message translates to:
  /// **'Item copied to \"{vaultName}\" folder \"{folderName}\".'**
  String moveOrCopyCopied(String vaultName, String folderName);

  /// No description provided for @masterPasswordChangeFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Password Change Failed'**
  String get masterPasswordChangeFailedTitle;

  /// No description provided for @masterPasswordChangeFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not update master password. The vault remains unchanged with your existing credentials.\n\nError: {error}'**
  String masterPasswordChangeFailedMessage(Object error);

  /// No description provided for @masterPasswordChangeVaultGroup.
  ///
  /// In en, this message translates to:
  /// **'Target vault'**
  String get masterPasswordChangeVaultGroup;

  /// No description provided for @masterPasswordChangeCurrentGroup.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get masterPasswordChangeCurrentGroup;

  /// No description provided for @masterPasswordChangeNewGroup.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get masterPasswordChangeNewGroup;

  /// No description provided for @masterPasswordChangeConfirmGroup.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get masterPasswordChangeConfirmGroup;

  /// No description provided for @masterPasswordChangeKeyFileGroup.
  ///
  /// In en, this message translates to:
  /// **'Key file'**
  String get masterPasswordChangeKeyFileGroup;

  /// No description provided for @masterPasswordChangeSubmit.
  ///
  /// In en, this message translates to:
  /// **'Update Master Password'**
  String get masterPasswordChangeSubmit;

  /// No description provided for @masterPasswordChangeKeyFileNew.
  ///
  /// In en, this message translates to:
  /// **'New Key File: {name}'**
  String masterPasswordChangeKeyFileNew(String name);

  /// No description provided for @masterPasswordChangeKeyFileNewUnnamed.
  ///
  /// In en, this message translates to:
  /// **'New Key File: selected'**
  String get masterPasswordChangeKeyFileNewUnnamed;

  /// No description provided for @masterPasswordChangeKeyFileAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Key File'**
  String get masterPasswordChangeKeyFileAdd;

  /// No description provided for @masterPasswordChangeVaultActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get masterPasswordChangeVaultActive;

  /// No description provided for @masterPasswordChangeOpenVault.
  ///
  /// In en, this message translates to:
  /// **'Open Vault'**
  String get masterPasswordChangeOpenVault;

  /// No description provided for @masterPasswordChangeCurrentMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current master password'**
  String get masterPasswordChangeCurrentMissing;

  /// No description provided for @masterPasswordChangeNewMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter a new master password'**
  String get masterPasswordChangeNewMissing;

  /// No description provided for @masterPasswordChangeNewTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get masterPasswordChangeNewTooShort;

  /// No description provided for @masterPasswordChangeConfirmMissing.
  ///
  /// In en, this message translates to:
  /// **'Please confirm the new master password'**
  String get masterPasswordChangeConfirmMissing;

  /// No description provided for @masterPasswordChangeMismatch.
  ///
  /// In en, this message translates to:
  /// **'New passwords do not match'**
  String get masterPasswordChangeMismatch;

  /// No description provided for @masterPasswordChangeUnchanged.
  ///
  /// In en, this message translates to:
  /// **'New password must be different from current password'**
  String get masterPasswordChangeUnchanged;

  /// No description provided for @masterPasswordChangeCurrentWrong.
  ///
  /// In en, this message translates to:
  /// **'Current master password is incorrect'**
  String get masterPasswordChangeCurrentWrong;

  /// No description provided for @masterPasswordChangeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Master password changed successfully'**
  String get masterPasswordChangeSuccess;

  /// No description provided for @masterPasswordChangeSuccessKeyFileForgotten.
  ///
  /// In en, this message translates to:
  /// **'Master password changed. Select the key file again the next time you unlock.'**
  String get masterPasswordChangeSuccessKeyFileForgotten;

  /// No description provided for @masterPasswordChangeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Update Vault Master Password'**
  String get masterPasswordChangeHeadline;

  /// No description provided for @masterPasswordChangeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your current password, then choose a new one.'**
  String get masterPasswordChangeSubtitle;

  /// No description provided for @masterPasswordChangeCurrentHint.
  ///
  /// In en, this message translates to:
  /// **'Enter current master password'**
  String get masterPasswordChangeCurrentHint;

  /// No description provided for @masterPasswordChangeNewHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new master password'**
  String get masterPasswordChangeNewHint;

  /// No description provided for @masterPasswordChangeConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm new master password'**
  String get masterPasswordChangeConfirmHint;

  /// No description provided for @masterPasswordChangeWarning.
  ///
  /// In en, this message translates to:
  /// **'Make sure to write down or memorize your new password. If you lose your master password, your vault cannot be recovered.'**
  String get masterPasswordChangeWarning;

  /// No description provided for @masterPasswordChangeKeyFileKept.
  ///
  /// In en, this message translates to:
  /// **'Current Key File Preserved'**
  String get masterPasswordChangeKeyFileKept;

  /// No description provided for @masterPasswordChangeKeyFileRemoved.
  ///
  /// In en, this message translates to:
  /// **'Key file will be removed (vault becomes password-only).'**
  String get masterPasswordChangeKeyFileRemoved;

  /// No description provided for @masterPasswordChangeKeyFileNone.
  ///
  /// In en, this message translates to:
  /// **'No key file (password only)'**
  String get masterPasswordChangeKeyFileNone;

  /// No description provided for @masterPasswordChangeNoVaultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Open Vaults'**
  String get masterPasswordChangeNoVaultsTitle;

  /// No description provided for @masterPasswordChangeNoVaultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Please open or unlock a vault first to change its master password.'**
  String get masterPasswordChangeNoVaultsMessage;

  /// No description provided for @passwordInputHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordInputHidePassword;

  /// No description provided for @iconSelectorAddImage.
  ///
  /// In en, this message translates to:
  /// **'Use your own image'**
  String get iconSelectorAddImage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
