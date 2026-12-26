// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get fieldUserName => 'ইউজার';

  @override
  String get fieldPassword => 'পাসওয়ার্ড';

  @override
  String get fieldWebsite => 'ওয়েবসাইট';

  @override
  String get fieldTitle => 'শিরোনাম';

  @override
  String get fieldTotp => 'ওয়ান টাইম পাসওয়ার্ড (সময়ভিত্তিক)';

  @override
  String get selectItem => 'বেছে নিন';

  @override
  String get selectKeepassFile => 'ভল্ট খুলুন';

  @override
  String get createNewFile => 'নতুন ফাইল তৈরি করুন';

  @override
  String get openLocalFile => 'লোকাল ফাইল খুলুন';

  @override
  String get openFile => 'ফাইল খুলুন';

  @override
  String get quickUnlockingFiles => 'ফাইল দ্রুত আনলক করা হচ্ছে …';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return '$fileName খোলা হচ্ছে … ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet => 'এখনও কোনো ফাইল খোলা হয়নি।';

  @override
  String get preferenceLanguage => 'ভাষা';

  @override
  String get preferenceTheme => 'থিম';

  @override
  String get preferenceThemeLight => 'হালকা';

  @override
  String get preferenceThemeDark => 'গাঢ়';

  @override
  String get preferenceSystemDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get lockAllFiles => 'খোলা সব ফাইল লক করুন';

  @override
  String get preferenceAllowScreenshots => 'অ্যাপের স্ক্রিনশট নিতে দিন';

  @override
  String get preferenceEnableAutoFill => 'অটোফিল চালু করুন';

  @override
  String get enableAutofillSuggestionBanner =>
      'অটোফিল চালু করলে অন্য অ্যাপের ফিল্ডও পূরণ করতে পারবেন!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'বাদ দিন';

  @override
  String get enableAutofillSuggestionBannerButton => 'চালু করুন';

  @override
  String get preferenceAutoFillDescription =>
      'শুধু Android Oreo (8.0) বা তার পরের ভার্সনে কাজ করে।';

  @override
  String get preferenceTitle => 'সেটিংস';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'পুরো সিস্টেমে শর্টকাট চালু করুন';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'সার্চ খোলার জন্য ctrl+alt+f-কে পুরো সিস্টেমের শর্টকাট হিসেবে রেজিস্টার করে।';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'URL খোলা যায়নি';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return '$url খোলা যায়নি: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler => 'এই URL খোলার মতো কোনো অ্যাপ নেই।';

  @override
  String launchedUrl(Object url) {
    return 'URL খোলা হয়েছে: $url';
  }

  @override
  String get menuItemGeneratePassword => 'পাসওয়ার্ড তৈরি করুন';

  @override
  String get menuItemPreferences => 'সেটিংস';

  @override
  String get menuItemOpenAnotherFile => 'আরেকটি ফাইল খুলুন';

  @override
  String get menuItemSupport => 'লগ পাঠান';

  @override
  String get menuItemForum => 'সাপোর্ট ফোরাম';

  @override
  String get menuItemForumSubtitle => 'সমস্যা জানান ও সাহায্য নিন';

  @override
  String get menuItemHelp => 'সহায়তা';

  @override
  String get menuItemHelpSubtitle => 'ডকুমেন্টেশন দেখুন';

  @override
  String get menuItemAbout => 'অ্যাপ সম্পর্কে';

  @override
  String get passwordPlainText => 'পাসওয়ার্ড দেখান';

  @override
  String get generatorPassword => 'পাসওয়ার্ড';

  @override
  String get generatePassword => 'পাসওয়ার্ড তৈরি করুন';

  @override
  String get doneButtonLabel => 'হয়ে গেছে';

  @override
  String get useAsDefault => 'ডিফল্ট হিসেবে ব্যবহার করুন';

  @override
  String get characterSetLowerCase => 'ছোট হাতের অক্ষর (a-z)';

  @override
  String get characterSetUpperCase => 'বড় হাতের অক্ষর (A-Z)';

  @override
  String get characterSetNumeric => 'সংখ্যা (0-9)';

  @override
  String get characterSetUmlauts => 'উমলাউট (ä)';

  @override
  String get characterSetSpecial => 'বিশেষ চিহ্ন (@%+)';

  @override
  String get length => 'দৈর্ঘ্য';

  @override
  String get customLength => 'কাস্টম দৈর্ঘ্য';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'শুধু দৈর্ঘ্য > $customMinLength হলে ব্যবহার হয়';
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
      other: '$numFilesStringটি ফাইল সেভ হয়েছে: $files',
      one: 'একটি ফাইল সেভ হয়েছে: $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'ফাইল লক করুন';

  @override
  String get searchHint => 'সার্চ করুন';

  @override
  String get searchButtonLabel => 'সার্চ করুন';

  @override
  String get clear => 'সাফ করুন';

  @override
  String get autofillFilterPrefix => 'ফিল্টার:';

  @override
  String get autofillMatchPrefix => 'মিলে যাওয়া এন্ট্রি:';

  @override
  String get autofillPrompt => 'অটোফিলের জন্য পাসওয়ার্ড এন্ট্রি বেছে নিন।';

  @override
  String get copiedToClipboard => 'ক্লিপবোর্ডে কপি করা হয়েছে।';

  @override
  String get noTitle => '(শিরোনাম নেই)';

  @override
  String get noUsername => '(ইউজারনেম নেই)';

  @override
  String get swipeCopyPassword => 'পাসওয়ার্ড কপি করুন';

  @override
  String get swipeCopyUsername => 'ইউজারনেম কপি করুন';

  @override
  String get copyUsernameNotExists => 'এই এন্ট্রিতে কোনো ইউজারনেম নেই।';

  @override
  String get copyPasswordNotExists => 'এই এন্ট্রিতে কোনো পাসওয়ার্ড নেই।';

  @override
  String get doneCopiedField => 'কপি করা হয়েছে।';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return '$fieldName খালি।';
  }

  @override
  String get loading => 'লোড হচ্ছে';

  @override
  String get loadingFile => 'ফাইল লোড হচ্ছে …';

  @override
  String get internalFile => 'ইন্টারনাল ফাইল';

  @override
  String get internalFileSubtitle => 'আগে KeyNest দিয়ে তৈরি করা ডেটাবেস';

  @override
  String get filePicker => 'ফাইল পিকার';

  @override
  String get filePickerSubtitle => 'ডিভাইস থেকে ফাইল খুলুন।';

  @override
  String get credentialsAppBarTitle => 'ক্রেডেনশিয়াল';

  @override
  String get masterPasswordInputLabel => 'পাসওয়ার্ড';

  @override
  String get masterPasswordIncorrectValidator => 'পাসওয়ার্ড ভুল';

  @override
  String get useKeyFile => 'কী ফাইল ব্যবহার করুন';

  @override
  String get saveMasterPasswordBiometric =>
      'বায়োমেট্রিক কী স্টোরে পাসওয়ার্ড সেভ করবেন?';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'ভুল ধরনের ফাইল খোলার চেষ্টা করা হয়েছে';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'ফাইলটি ($fileName) সঠিক KDBX ফাইল বলে মনে হচ্ছে না। একটি সঠিক KDBX ফাইল বেছে নিন অথবা নতুন পাসওয়ার্ড ডেটাবেস তৈরি করুন।';
  }

  @override
  String get loadFromUrl => 'URL থেকে ডাউনলোড করুন';

  @override
  String get loadFromUrlEnterUrl => 'URL লিখুন';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'http:// বা https:// দিয়ে শুরু হওয়া সম্পূর্ণ URL লিখুন';

  @override
  String get loadFromUrlErrorInvalidUrl => 'সঠিক URL লিখুন।';

  @override
  String get linuxAppArmorWarning =>
      'ক্লাউড স্টোরেজের ক্রেডেনশিয়াল সেভ করতে Secret Service-এর সাথে যোগাযোগ করার জন্য KeyNest-এর অনুমতি দরকার।\nনিচের কমান্ডটি চালান:';

  @override
  String get cancel => 'বাতিল';

  @override
  String get errorLoadFileFromSourceTitle => 'ফাইল খোলার সময় সমস্যা হয়েছে।';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return '$source খোলা যায়নি।\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'ফাইল খোলা যায়নি';

  @override
  String errorUnlockFileBody(Object error) {
    return 'ফাইল খোলার সময় অজানা সমস্যা হয়েছে। $error';
  }

  @override
  String get dialogContinue => 'চালিয়ে যান';

  @override
  String get dialogSendErrorReport => 'সমস্যার রিপোর্ট পাঠান';

  @override
  String get dialogReportErrorForum => 'ফোরাম/সহায়তায় সমস্যা জানান';

  @override
  String get groupFilterDescription =>
      'কোন কোন গ্রুপ দেখানো হবে বেছে নিন (ভেতরের গ্রুপসহ)';

  @override
  String get groupFilterSelectAll => 'সব বেছে নিন';

  @override
  String get groupFilterDeselectAll => 'সব বাছাই তুলে দিন';

  @override
  String get createSubgroup => 'সাবগ্রুপ তৈরি করুন';

  @override
  String get editAction => 'এডিট করুন';

  @override
  String get masterPasswordDescription =>
      'মাস্টার পাসওয়ার্ড দিয়ে আপনার পাসওয়ার্ড ডেটাবেস নিরাপদে এনক্রিপ্ট করা হয়। এটি অবশ্যই মনে রাখুন, এটি আর ফিরে পাওয়া যায় না।';

  @override
  String get unsavedChangesWarningTitle => 'সেভ না করা পরিবর্তন';

  @override
  String get unsavedChangesWarningBody =>
      'এখনও কিছু পরিবর্তন সেভ করা হয়নি। পরিবর্তনগুলো বাদ দিতে চান?';

  @override
  String get unsavedChangesDiscardActionLabel => 'পরিবর্তন বাদ দিন';

  @override
  String get deletePermanentlyAction => 'স্থায়ীভাবে মুছুন';

  @override
  String get deleteAction => 'মুছুন';

  @override
  String get deletedEntry => 'এন্ট্রি মোছা হয়েছে।';

  @override
  String get successfullyDeletedGroup => 'গ্রুপ মোছা হয়েছে।';

  @override
  String get undoButtonLabel => 'আনডু করুন';

  @override
  String get saveButtonLabel => 'সেভ করুন';

  @override
  String get webDavSettings => 'WebDAV সেটিংস';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'আপনার WebDAV সার্ভিসের বেস URL।';

  @override
  String get webDavUrlValidatorError => 'একটি URL লিখুন';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'http:// বা https:// সহ সঠিক URL লিখুন';

  @override
  String get webDavAuthUser => 'ইউজারনেম';

  @override
  String get webDavPassword => 'পাসওয়ার্ড';

  @override
  String get mergeSuccessDialogTitle => 'পাসওয়ার্ড ডেটাবেস মার্জ করা হয়েছে';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return '$fileName সেভ করার সময় কনফ্লিক্ট পাওয়া গেছে, এটি রিমোট ফাইলের সাথে সফলভাবে মার্জ করা হয়েছে: \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'এতে পাসওয়ার্ড এন্ট্রি $title স্থায়ীভাবে মুছে যাবে। এটি আর আগের অবস্থায় ফেরানো যাবে না। আপনি কি চালিয়ে যেতে চান?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar =>
      'এন্ট্রি স্থায়ীভাবে মোছা হয়েছে।';

  @override
  String get initialNewGroupName => 'নতুন গ্রুপ';

  @override
  String get deleteGroupErrorTitle => 'গ্রুপ মোছা যায়নি';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'এই গ্রুপে এখনও অন্য গ্রুপ আছে। বর্তমানে শুধু খালি গ্রুপ মোছা যায়।';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'এই গ্রুপে এখনও পাসওয়ার্ড এন্ট্রি আছে। বর্তমানে শুধু খালি গ্রুপ মোছা যায়।';

  @override
  String get groupListAppBarTitle => 'গ্রুপ';

  @override
  String get groupListFilterAppbarTitle => 'গ্রুপ দিয়ে ফিল্টার করুন';

  @override
  String get clearQuickUnlock => 'বায়োমেট্রিক স্টোরেজ সাফ করুন';

  @override
  String get clearQuickUnlockSubtitle => 'সেভ করা মাস্টার পাসওয়ার্ড সরান';

  @override
  String get unlock => 'ফাইল আনলক করুন';

  @override
  String get clearQuickUnlockSuccess =>
      'বায়োমেট্রিক স্টোরেজ থেকে সেভ করা মাস্টার পাসওয়ার্ড সরানো হয়েছে।';

  @override
  String get diacOptIn => 'অ্যাপের ভেতরে খবর ও জরিপ পেতে সম্মতি দিন।';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return '$browserName-এ অটোফিল চালু করুন';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName এখন নিজের পাসওয়ার্ড ম্যানেজার ব্যবহার করছে। ট্যাপ করে এর সেটিংস খুলুন, “Autofill using another service” বেছে নিন, তারপর $browserName রিস্টার্ট করুন।';
  }

  @override
  String get enableAutofillDebug => 'অটোফিল: ডিবাগ চালু করুন';

  @override
  String get enableAutofillDebugSubtitle =>
      'প্রতিটি ইনপুট ফিল্ডের ওপর তথ্যের ওভারলে দেখায়';

  @override
  String get createPasswordDatabase => 'পাসওয়ার্ড ডেটাবেস তৈরি করুন';

  @override
  String get nameNewPasswordDatabase => 'আপনার নতুন ডেটাবেসের নাম';

  @override
  String get validatorNameMissing => 'আপনার নতুন ডেটাবেসের একটি নাম লিখুন।';

  @override
  String get inputMasterPasswordText => 'মাস্টার পাসওয়ার্ড';

  @override
  String get masterPasswordMissingCreate =>
      'নিরাপদ ও মনে রাখার মতো একটি পাসওয়ার্ড লিখুন।';

  @override
  String get createDatabaseAction => 'ডেটাবেস তৈরি করুন';

  @override
  String get databaseExistsError => 'ফাইলটি আগে থেকেই আছে';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'ডেটাবেস $filePath তৈরি করার সময় সমস্যা হয়েছে। ফাইলটি আগে থেকেই আছে। অন্য একটি নাম বেছে নিন।';
  }

  @override
  String get databaseCreateDefaultName => 'PersonalPasswords';

  @override
  String passwordScore(Object score) {
    return 'শক্তি: 4-এর মধ্যে $score';
  }

  @override
  String get entryInfoGroup => 'গ্রুপ:';

  @override
  String sizeBytes(Object count) {
    return '$count বাইট';
  }

  @override
  String get entryAddAttachment => 'অ্যাটাচমেন্ট যোগ করুন';

  @override
  String get entryAttachmentSizeWarning =>
      'অ্যাটাচ করা ফাইল পাসওয়ার্ড ফাইলের ভেতরে রাখা হবে। এতে পাসওয়ার্ড খুলতে/সেভ করতে অনেক বেশি সময় লাগতে পারে।';

  @override
  String get iconPngSizeWarning =>
      'কাস্টম আইকন পাসওয়ার্ড ফাইলের ভেতরে রাখা হবে। এতে পাসওয়ার্ড খুলতে/সেভ করতে অনেক বেশি সময় লাগতে পারে।';

  @override
  String get notPngError => 'বেছে নেওয়া ফাইলটি PNG নয়।';

  @override
  String get entryAddField => 'ফিল্ড যোগ করুন';

  @override
  String get swipeCopyField => 'ফিল্ড কপি করুন';

  @override
  String get fieldRename => 'নাম বদলান';

  @override
  String get fieldProtect => 'মান সুরক্ষিত করুন';

  @override
  String get fieldUnprotect => 'মানের সুরক্ষা তুলে নিন';

  @override
  String get fieldPresent => 'বড় করে দেখান';

  @override
  String get backupButton => 'ক্লাউডে সেভ করুন';

  @override
  String get dismissBackupButton => 'বাদ দিন';

  @override
  String backupWarningMessage(Object databasename) {
    return '$databasename-এ থাকা আপনার পাসওয়ার্ড শুধু এই ডিভাইসে সেভ করা আছে!';
  }

  @override
  String get saveAs => 'এখানে সেভ করুন...';

  @override
  String get saving => 'সেভ হচ্ছে';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'ক্লাউড স্টোরেজ - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'আপনার ডেটা অ্যাক্সেস করতে KeyNest-কে অনুমতি দেওয়ার জন্য আপনাকে অন্য পৃষ্ঠায় নিয়ে যাওয়া হবে।';

  @override
  String get cloudStorageLogInCode => 'কোড লিখুন';

  @override
  String launchUrlError(Object url) {
    return 'URL খোলা যায়নি। $url-এ যান';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return '$cloudStorageName-এ লগ ইন করুন';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return '$cloudStorageName যাচাইকরণ';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'যাচাইকরণ কোড';

  @override
  String get cloudStorageAuthErrorTitle => 'যাচাই করার সময় সমস্যা হয়েছে';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return '$cloudStorageName-এ যাচাই করার সময় সমস্যা হয়েছে: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'কী সার্চ করবেন';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return 'এই ফোল্ডারে $itemCountটি আইটেম আছে।';
  }

  @override
  String get errorWhileSavingTitle => 'সেভ করার সময় সমস্যা হয়েছে';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'ফাইল সেভ করা যায়নি: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'দুঃখিত, এই ডেটাবেসে সেভ করা যায় না। একটি লোকাল ডেটাবেস ফাইল খুলুন। অথবা \"এখানে সেভ করুন\" ব্যবহার করুন।';

  @override
  String get otpInvalidKeyTitle => 'কী সঠিক নয়';

  @override
  String get otpInvalidKeyBody =>
      'আপনি যা লিখেছেন তা সঠিক base32 TOTP কোড নয়। আবার দেখে নিন।';

  @override
  String get otpUnsupportedMigrationTitle =>
      'এই OTP মাইগ্রেশন সাপোর্ট করা হয় না';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'বর্তমানে শুধু একটি আইটেমের মাইগ্রেশন সাপোর্ট করা হয়। পাওয়া গেছে $uriCountটি';
  }

  @override
  String get otpPromptTitle => 'সময়ভিত্তিক যাচাইকরণ';

  @override
  String get otpPromptHelperText => 'সময়ভিত্তিক কী লিখুন।';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'কোড দেখানো যাচ্ছে না: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'সিক্রেট কপি করুন';

  @override
  String get otpEntryLabel => 'ওয়ান টাইম টোকেন';

  @override
  String get entryFieldActionRevealField => 'সুরক্ষিত ফিল্ড দেখান';

  @override
  String get entryAttachmentOpenActionLabel => 'খুলুন';

  @override
  String get entryAttachmentShareActionLabel => 'শেয়ার করুন';

  @override
  String get entryAttachmentShareSubject => 'অ্যাটাচমেন্ট';

  @override
  String get entryAttachmentSaveActionLabel => 'ডিভাইসে সেভ করুন';

  @override
  String get entryAttachmentRemoveActionLabel => 'সরান';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'আপনি কি সত্যিই $attachmentLabel মুছতে চান?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'ফিল্ডের নাম বদল';

  @override
  String get removerecentfile => 'লুকান';

  @override
  String get entryRenameFieldPromptLabel => 'ফিল্ডের নতুন নাম লিখুন';

  @override
  String get promptDialogPasteActionTooltip => 'ক্লিপবোর্ড থেকে পেস্ট করুন';

  @override
  String get promptDialogPasteHint =>
      'টিপস: পেস্ট করতে হলে বাঁ দিকের বোতামটি ব্যবহার করে দেখুন ;-)';

  @override
  String get genericErrorDialogTitle => 'কাজটি করার সময় সমস্যা হয়েছে';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'একটি অপ্রত্যাশিত সমস্যা হয়েছে। $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'লোকাল ফাইল';

  @override
  String get fileTypePngs => 'ছবি (png)';

  @override
  String get selectIconDialogAction => 'আইকন বেছে নিন';

  @override
  String get passwordFilterHideDeleted => 'মোছা এন্ট্রি লুকান';

  @override
  String get passwordFilterOnlyDeleted => 'মোছা এন্ট্রি';

  @override
  String changesWithoutSaving(Object fileName) {
    return '\"$fileName\"-এ আপনার কিছু পরিবর্তন আছে, কিন্তু এই ফাইলে পরিবর্তন লেখা যায় না।';
  }

  @override
  String get changesSaveLocally => 'লোকালি সেভ করুন';

  @override
  String get databaseRenameInputLabel => 'ডেটাবেসের নাম লিখুন';

  @override
  String get databasePath => 'পাথ';

  @override
  String get databaseColor => 'রং';

  @override
  String get databaseColorChoose =>
      'ফাইলগুলো আলাদা করে চিনতে একটি রং বেছে নিন।';

  @override
  String get databaseAutofill => 'অটোফিল';

  @override
  String get databaseAutofillSubtitle =>
      'কোনো অ্যাপ বা ওয়েবসাইট পাসওয়ার্ড চাইলে এই ডেটাবেসের এন্ট্রি দেখান।';

  @override
  String get databaseAutofillCopyWarning =>
      'অটোফিলের জন্য এই ডেটাবেসের একটি এনক্রিপ্ট করা কপি রাখা হয়, যতক্ষণ না আপনি অটোফিল বন্ধ করেন বা ডেটাবেসটি বন্ধ করেন।';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'অটোফিলের জন্য KDBX 4 দরকার। এটি ব্যবহার করতে নিচে এই ডেটাবেস আপগ্রেড করুন।';

  @override
  String get databaseAutofillSystemHint =>
      'Settings › General › AutoFill & Passwords-এ গিয়ে KeyNest-ও চালু করুন।';

  @override
  String get databaseKdbxVersion => 'KDBX ফাইল ভার্সন';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return '$versionName-এ আপগ্রেড করুন';
  }

  @override
  String get databaseKdbxUpgradeSuccessful => 'ফাইল আপগ্রেড করে সেভ করা হয়েছে।';

  @override
  String get databaseReload => 'আবার লোড করে মার্জ করুন';

  @override
  String progressStatus(Object statusProgress) {
    return 'স্ট্যাটাস: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'মার্জ শেষ হয়েছে $status';
  }

  @override
  String get closeAndLockFile => 'বন্ধ/লক করুন';

  @override
  String get addNewPasswordButtonLabel => 'নতুন পাসওয়ার্ড যোগ করুন';

  @override
  String get unnamedGroupPlaceholder => '(নামহীন)';

  @override
  String get editGroupScreenTitle => 'গ্রুপ এডিট করুন';

  @override
  String get editGroupGroupNameLabel => 'গ্রুপের নাম';

  @override
  String get files => 'ফাইল';

  @override
  String get newGroupDialogTitle => 'নতুন গ্রুপ';

  @override
  String get newGroupDialogInputLabel => 'নতুন গ্রুপের নাম';

  @override
  String get groupActionShowPasswords => 'পাসওয়ার্ড দেখান';

  @override
  String get groupActionDelete => 'মুছুন';

  @override
  String get logoutTooltip => 'লগ আউট করুন';

  @override
  String get shareCodeInputDialogScan => 'QR কোড স্ক্যান করুন';

  @override
  String get changeMasterPasswordActionLabel => 'মাস্টার পাসওয়ার্ড বদলান';

  @override
  String get changeMasterPasswordScreenTitle => 'মাস্টার পাসওয়ার্ড বদলান';

  @override
  String get shortcutCopyUsername => 'ইউজারনেম কপি করুন';

  @override
  String get shortcutCopyPassword => 'পাসওয়ার্ড কপি করুন';

  @override
  String get shortcutCopyTotp => 'TOTP কপি করুন';

  @override
  String get shortcutMoveUp => 'আগের পাসওয়ার্ড বেছে নিন';

  @override
  String get shortcutMoveDown => 'পরের পাসওয়ার্ড বেছে নিন';

  @override
  String get shortcutGeneratePassword => 'পাসওয়ার্ড তৈরি করুন';

  @override
  String get shortcutCopyUrl => 'URL কপি করুন';

  @override
  String get shortcutOpenUrl => 'URL খুলুন';

  @override
  String get shortcutCancelSearch => 'সার্চ বাতিল করুন';

  @override
  String get shortcutShortcutHelp => 'কীবোর্ড শর্টকাট সহায়তা';

  @override
  String get shortcutHelpTitle => 'কীবোর্ড শর্টকাট';

  @override
  String unexpectedError(String error) {
    return 'অপ্রত্যাশিত সমস্যা: $error';
  }

  @override
  String get scanQrCodeTitle => 'QR কোড স্ক্যান করুন।';

  @override
  String get unsavedChangesKeptTitle => 'পরিবর্তন এখনও ফাইলে লেখা হয়নি';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest আপনার সর্বশেষ পরিবর্তনগুলো $fileName-এ লিখতে পারেনি। সেগুলো এই ডিভাইসে এনক্রিপ্ট করে রাখা আছে এবং পরের বার ফাইলটি খুললে যোগ করা হবে।';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'আগে সেভ করা যায়নি এমন পরিবর্তন $fileName-এ যোগ করা হয়েছে।';
  }

  @override
  String get commonOk => 'ঠিক আছে';

  @override
  String get commonAdd => 'যোগ করুন';

  @override
  String get commonBack => 'ফিরে যান';

  @override
  String get commonCopy => 'কপি করুন';

  @override
  String get commonRemove => 'সরান';

  @override
  String get commonTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get commonRefresh => 'রিফ্রেশ করুন';

  @override
  String get commonSelectAll => 'সব বেছে নিন';

  @override
  String get commonDeselectAll => 'সব বাছাই তুলে দিন';

  @override
  String get commonCreate => 'তৈরি করুন';

  @override
  String get commonImport => 'ইমপোর্ট করুন';

  @override
  String get commonExport => 'এক্সপোর্ট করুন';

  @override
  String get commonRename => 'নাম বদলান';

  @override
  String get commonMove => 'মুভ করুন';

  @override
  String get commonRestore => 'ফিরিয়ে আনুন';

  @override
  String get commonUsername => 'ইউজারনেম';

  @override
  String get commonPassword => 'পাসওয়ার্ড';

  @override
  String get commonNotes => 'নোট';

  @override
  String get commonVault => 'ভল্ট';

  @override
  String get commonCategory => 'ক্যাটাগরি';

  @override
  String get commonFolder => 'ফোল্ডার';

  @override
  String get vaultManagerBadgeLocal => 'লোকাল';

  @override
  String get vaultManagerBadgeVault => 'ভল্ট';

  @override
  String get vaultManagerTitle => 'ভল্ট ও ফোল্ডার';

  @override
  String get vaultManagerSyncAll => 'সব ভল্ট সিঙ্ক করুন';

  @override
  String get vaultManagerAddOrOpen => 'ভল্ট যোগ করুন / খুলুন';

  @override
  String get vaultManagerOpenVaultGroup => 'খোলা ভল্ট';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'খোলা ভল্ট ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'সব এন্ট্রি দেখান';

  @override
  String get vaultManagerNewVault => 'নতুন ভল্ট';

  @override
  String get vaultManagerOpenVault => 'ভল্ট খুলুন';

  @override
  String get vaultManagerEmptyTitle => 'কোনো ভল্ট খোলা নেই';

  @override
  String get vaultManagerEmptyMessage =>
      'আগের কোনো .kdbx ডেটাবেস খুলুন অথবা এনক্রিপ্ট করা নতুন ভল্ট তৈরি করুন।';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$itemsটি আইটেম',
      one: '$itemsটি আইটেম',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersটি ফোল্ডার',
      one: '$foldersটি ফোল্ডার',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'বড় করুন';

  @override
  String get vaultManagerCollapse => 'গুটিয়ে নিন';

  @override
  String get vaultManagerVaultOptions => 'ভল্টের বিকল্প';

  @override
  String get vaultManagerAddRootFolder => 'রুট ফোল্ডার যোগ করুন';

  @override
  String get vaultManagerSyncVault => 'ভল্ট সিঙ্ক করুন';

  @override
  String get vaultManagerFilterToVault => 'শুধু এই ভল্ট দেখান';

  @override
  String get vaultManagerMoveVault => 'ভল্ট মুভ করুন';

  @override
  String get vaultManagerCloseOrLock => 'ভল্ট বন্ধ / লক করুন';

  @override
  String get vaultManagerDisconnectOrRemove => 'ভল্ট ডিসকানেক্ট করুন / সরান';

  @override
  String get vaultManagerFolders => 'ফোল্ডার';

  @override
  String get vaultManagerNewFolderButton => 'নতুন ফোল্ডার';

  @override
  String get vaultManagerNoSubfolders =>
      'কোনো সাবফোল্ডার নেই। সব এন্ট্রি রুটে আছে।';

  @override
  String get vaultManagerViewEntries => 'এন্ট্রি দেখুন';

  @override
  String get vaultManagerRestoreFolder => 'ফোল্ডার ফিরিয়ে আনুন';

  @override
  String get vaultManagerPermanentlyDelete => 'স্থায়ীভাবে মুছুন';

  @override
  String get vaultManagerAddSubfolder => 'সাবফোল্ডার যোগ করুন';

  @override
  String get vaultManagerMoveFolder => 'ফোল্ডার মুভ করুন';

  @override
  String get vaultManagerDeleteFolder => 'ফোল্ডার মুছুন';

  @override
  String get vaultManagerEmptyTrash => 'ট্র্যাশ খালি করুন';

  @override
  String get vaultManagerMoveConfirm =>
      'আপনি কি সত্যিই এই ভল্ট মুভ করতে চান? ভল্ট ফাইলটি বেছে নেওয়া গন্তব্যে সরিয়ে নেওয়া হবে।';

  @override
  String get vaultManagerMoveChooseNext =>
      'এরপর ভল্টটি কোথায় রাখা হবে তা বেছে নিন। তারপর থেকে KeyNest নতুন ফাইলটিই ব্যবহার করবে।';

  @override
  String get vaultManagerCurrentLocation => 'বর্তমান লোকেশন:';

  @override
  String get vaultManagerNewDestination => 'নতুন গন্তব্য:';

  @override
  String get vaultManagerChooseLocation => 'লোকেশন বেছে নিন';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'শুধু লোকাল ভল্ট অন্য লোকেশনে মুভ করা যায়।';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'সিঙ্ক চলার সময় ভল্ট মুভ করা যায় না। সিঙ্ক শেষ হওয়া পর্যন্ত অপেক্ষা করুন।';

  @override
  String get vaultManagerMoveSameDestination =>
      'বেছে নেওয়া গন্তব্য আর বর্তমান লোকেশন একই।';

  @override
  String get vaultManagerSelectDestinationFolder => 'গন্তব্য ফোল্ডার বেছে নিন';

  @override
  String get vaultManagerFileType => 'KeePass ডেটাবেস (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'ফাইলটি আগে থেকেই আছে';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'এই গন্তব্যে \"$fileName\" নামের একটি ফাইল আগে থেকেই আছে। আপনি কি এটি ওভাররাইট করতে চান?';
  }

  @override
  String get vaultManagerOverwrite => 'ওভাররাইট করুন';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'গন্তব্য বেছে নেওয়া যায়নি: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'গন্তব্যের ফাইলটি অখণ্ডতা যাচাইয়ে পাস করেনি।';

  @override
  String get vaultManagerMoveNotCreated =>
      'গন্তব্যের ফাইলটি তৈরি করা যায়নি অথবা এটি খালি।';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'গন্তব্যের ফাইলটি সঠিক KDBX ফাইল নয়।';

  @override
  String get vaultManagerMoveNoPath => 'গন্তব্যের কোনো পাথ পাওয়া যায়নি।';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'ভল্ট $destination-এ মুভ করা হয়েছে। $source-এ পুরোনো ফাইলটি এখনও আছে, তবে সেটি আর ব্যবহার হয় না: দরকার না থাকলে সেটি মুছে ফেলুন।';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'ভল্ট $destination-এ মুভ করা হয়েছে';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'ভল্ট মুভ করা যায়নি: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'সমস্যা';

  @override
  String get vaultManagerCloseTitle => 'ভল্ট বন্ধ করবেন?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'আপনি কি সত্যিই \"$vault\" লক করে বন্ধ করতে চান? সেভ না করা পরিবর্তন থাকলে বন্ধ করার আগে সেভ করা হবে।';
  }

  @override
  String get vaultManagerClose => 'ভল্ট বন্ধ করুন';

  @override
  String vaultManagerClosed(String vault) {
    return '$vault ভল্ট বন্ধ করা হয়েছে।';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'ভল্ট বন্ধ করা যায়নি: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'ভল্ট ডিসকানেক্ট করবেন?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'আপনি কি সত্যিই KeyNest থেকে \"$vault\" ডিসকানেক্ট করতে চান?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'ডিস্কে থাকা আপনার আসল KDBX ডেটাবেস ফাইল মোছা বা বদলানো হবে না। এতে শুধু ভল্টটি KeyNest থেকে ডিসকানেক্ট করে সরানো হয়, যাতে এটি আর খোলা না থাকে বা সাম্প্রতিক ভল্টের তালিকায় না থাকে। \"আগের ভল্ট খুলুন\" ব্যবহার করে যেকোনো সময় এটি আবার খুলতে পারবেন।';

  @override
  String get vaultManagerDisconnect => 'ভল্ট ডিসকানেক্ট করুন';

  @override
  String vaultManagerDisconnected(String vault) {
    return '\"$vault\" ভল্ট ডিসকানেক্ট করা হয়েছে। আসল ফাইল ডিস্কে নিরাপদে আছে।';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'ভল্ট ডিসকানেক্ট করা যায়নি: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'নতুন ফোল্ডার';

  @override
  String get vaultManagerFolderName => 'ফোল্ডারের নাম';

  @override
  String get vaultManagerFolderNameHint => 'যেমন অফিস, ব্যাংকিং, সোশ্যাল';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'ফোল্ডার তৈরি করা যায়নি: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'ফোল্ডারের নাম বদলান';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'ফোল্ডারের নাম বদলানো যায়নি: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'রুট ফোল্ডার ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'ফোল্ডার মুভ করা যায়নি: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'ফোল্ডার মুছবেন?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return '\"$folder\" ফোল্ডার মুছে এর ভেতরের সবকিছু রিসাইকেল বিনে পাঠাবেন?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'ফোল্ডার মোছা যায়নি: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle => 'ফোল্ডার স্থায়ীভাবে মুছবেন?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return '\"$folder\" ফোল্ডার স্থায়ীভাবে মুছবেন?\n\nএতে এই ফোল্ডারটি স্থায়ীভাবে মুছে যাবে।\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entriesটি এন্ট্রি',
      one: '$entriesটি এন্ট্রি',
    );
    return '\"$folder\" ফোল্ডার স্থায়ীভাবে মুছবেন?\n\nএতে এই ফোল্ডার ও $_temp0 স্থায়ীভাবে মুছে যাবে।\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfoldersটি সাবফোল্ডার',
      one: '$subfoldersটি সাবফোল্ডার',
    );
    return '\"$folder\" ফোল্ডার স্থায়ীভাবে মুছবেন?\n\nএতে এই ফোল্ডার ও $_temp0 স্থায়ীভাবে মুছে যাবে।\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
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
      other: '$entriesটি এন্ট্রি',
      one: '$entriesটি এন্ট্রি',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfoldersটি সাবফোল্ডার',
      one: '$subfoldersটি সাবফোল্ডার',
    );
    return '\"$folder\" ফোল্ডার স্থায়ীভাবে মুছবেন?\n\nএতে এই ফোল্ডার, $_temp0 ও $_temp1 স্থায়ীভাবে মুছে যাবে।\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '\"$folder\" স্থায়ীভাবে মোছা হয়েছে।';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'ফোল্ডার স্থায়ীভাবে মোছা যায়নি: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '\"$folder\" রুটে ফিরিয়ে আনা হয়েছে।';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'ফোল্ডার ফিরিয়ে আনা যায়নি: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'ট্র্যাশ খালি করবেন?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'ট্র্যাশের সব ফোল্ডার ও এন্ট্রি স্থায়ীভাবে মুছবেন? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String get vaultManagerTrashEmptied => 'ট্র্যাশ স্থায়ীভাবে খালি করা হয়েছে।';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'ট্র্যাশ খালি করা যায়নি: $error';
  }

  @override
  String get vaultManagerAddTitle => 'KDBX ভল্ট যোগ করুন';

  @override
  String get vaultManagerCreateNew => 'নতুন ভল্ট তৈরি করুন';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'মাস্টার পাসওয়ার্ড দিয়ে এনক্রিপ্ট করা নতুন KDBX ডেটাবেস সেট আপ করুন';

  @override
  String get vaultManagerOpenExisting => 'আগের ভল্ট খুলুন';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'আপনার ডিভাইস থেকে একটি .kdbx ফাইল বেছে নিয়ে মাস্টার পাসওয়ার্ড দিয়ে আনলক করুন';

  @override
  String get vaultManagerUnnamedFile => 'ডেটাবেস';

  @override
  String get vaultManagerEmptyFileTitle => 'খালি ফাইল';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'বেছে নেওয়া ফাইল \"$fileName\" খালি (0 বাইট)।';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'ফাইল সঠিক নয়';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return '\"$fileName\" ফাইলটি সঠিক KeePass (.kdbx) ডেটাবেস নয়।';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'বেছে নেওয়া ফাইলটি সঠিক KeePass (.kdbx) ডেটাবেস নয়।';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return '\"$vault\" ভল্ট আগে থেকেই খোলা আছে।';
  }

  @override
  String get vaultManagerCreateTitle => 'KDBX ভল্ট তৈরি করুন';

  @override
  String get vaultManagerVaultName => 'ভল্টের নাম';

  @override
  String get vaultManagerVaultNameMissing => 'ভল্টের একটি নাম লিখুন';

  @override
  String get vaultManagerPasswordMissing => 'একটি মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get vaultManagerPasswordTooShort =>
      'পাসওয়ার্ডে অন্তত 6টি অক্ষর থাকতে হবে';

  @override
  String get vaultManagerConfirmPassword => 'মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get vaultManagerPasswordMismatch => 'পাসওয়ার্ড দুটি মিলছে না';

  @override
  String get vaultManagerBiometricDetail =>
      'বায়োমেট্রিক দিয়ে এই ভল্ট দ্রুত আনলক করুন';

  @override
  String get vaultManagerSaveLocation => 'সেভ করার লোকেশন';

  @override
  String get vaultManagerAppStorageDefault => 'অ্যাপ স্টোরেজ (ডিফল্ট)';

  @override
  String get vaultManagerResetLocation => 'রিসেট করুন';

  @override
  String get vaultManagerChangeLocation => 'লোকেশন বদলান';

  @override
  String get vaultManagerCustomLocation => 'কাস্টম লোকেশন বেছে নিন';

  @override
  String get vaultManagerCreateFootnote =>
      'এটি Argon2/AES এনক্রিপশনসহ 100% স্ট্যান্ডার্ড KDBX ফাইল তৈরি করে, যা সব KeePass অ্যাপে কাজ করে।';

  @override
  String get vaultManagerCreate => 'ভল্ট তৈরি করুন';

  @override
  String vaultManagerCreated(String fileName) {
    return '\"$fileName\" ভল্ট তৈরি করে খোলা হয়েছে!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'তৈরি করা যায়নি';

  @override
  String get vaultManagerNameTaken =>
      'এই নামে আগে থেকেই একটি ভল্ট আছে। অন্য নাম বা লোকেশন বেছে নিন।';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'ভল্ট তৈরি করা যায়নি: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'KeyNest ডকুমেন্ট';

  @override
  String get cloudBrowserKeyNestStorage => 'KeyNest স্টোরেজ';

  @override
  String get cloudBrowserDocuments => 'ডকুমেন্ট';

  @override
  String get cloudBrowserAppStorage => 'অ্যাপ স্টোরেজ';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'ডিরেক্টরি বেছে নেওয়া যায়নি: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'ক্লাউড ভল্ট মুছবেন?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'আপনি কি সত্যিই $provider থেকে \"$vault\" স্থায়ীভাবে মুছতে চান?';
  }

  @override
  String get cloudBrowserVaultLabel => 'ভল্ট:';

  @override
  String get cloudBrowserSizeLabel => 'সাইজ:';

  @override
  String get cloudBrowserLocationLabel => 'লোকেশন:';

  @override
  String get cloudBrowserDeleteWarning =>
      'সতর্কতা: এতে ভল্ট ফাইলটি সরাসরি আপনার ক্লাউড স্টোরেজ থেকে মুছে যাবে। আপনার ক্লাউড প্রোভাইডারের ওপর নির্ভর করে এটি হয়তো আর আগের অবস্থায় ফেরানো যাবে না বা KeyNest দিয়ে ফিরে পাওয়া যাবে না।';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'নোট: এই ভল্ট এখন KeyNest-এ খোলা আছে। এটি মুছলে চালু সেশনটি নিরাপদে বন্ধ ও বিচ্ছিন্ন করা হবে।';

  @override
  String get cloudBrowserDeleteFromCloud => 'ক্লাউড থেকে মুছুন';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '$provider থেকে \"$vault\" মোছা হয়েছে।';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '$provider থেকে \"$vault\" মোছা হয়েছে। লিঙ্ক করা লোকাল ভল্টের সিঙ্ক বন্ধ করা হয়েছে।';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'ভল্ট মোছা যায়নি: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle => 'বেছে নেওয়া ভল্ট মুছবেন?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return 'আপনি কি সত্যিই $provider থেকে $_temp0 স্থায়ীভাবে মুছতে চান?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'সতর্কতা: এতে ফাইলগুলো সরাসরি আপনার ক্লাউড স্টোরেজ থেকে মুছে যাবে। KeyNest দিয়ে এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return '$provider থেকে $_temp0 মোছা হয়েছে।';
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
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: 'লিঙ্ক করা $detachedটি লোকাল ভল্টের',
      one: 'লিঙ্ক করা $detachedটি লোকাল ভল্টের',
    );
    return '$provider থেকে $_temp0 মোছা হয়েছে। $_temp1 সিঙ্ক বন্ধ করা হয়েছে।';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'ভল্টগুলো মোছা যায়নি: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'লোকালে ইমপোর্ট করুন';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return '$_temp0 লোকাল স্টোরেজে ইমপোর্ট করবেন? ক্লাউডের আসল ভল্ট বদলানো বা মোছা হবে না।';
  }

  @override
  String get cloudBrowserDestinationLabel => 'গন্তব্য ডিরেক্টরি:';

  @override
  String get cloudBrowserChangeDestination => 'বদলান';

  @override
  String get cloudBrowserStartImport => 'ইমপোর্ট শুরু করুন';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'গন্তব্য ফোল্ডারে অ্যাক্সেসের অনুমতি দিন।';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'গন্তব্য ডিরেক্টরি অ্যাক্সেস করা যাচ্ছে না: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'ডাউনলোড করা ফাইল \"$fileName\" সঠিক এনক্রিপ্ট করা KDBX ভল্ট নয়।';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'ফাইলটি আগে থেকেই আছে';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return '\"$destination\"-এ \"$fileName\" নামের একটি লোকাল ভল্ট আগে থেকেই আছে। আপনি কি এটি ওভাররাইট করবেন, নাকি নতুন নামে সেভ করবেন?';
  }

  @override
  String get cloudBrowserKeepBoth => 'দুটিই রাখুন (নাম বদলে)';

  @override
  String get cloudBrowserOverwrite => 'ওভাররাইট করুন';

  @override
  String get cloudBrowserNothingImported => 'কিছুই ইমপোর্ট করা হয়নি।';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return '$destination-এ $_temp0 ইমপোর্ট করা হয়েছে।';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'ভল্ট ইমপোর্ট করা যায়নি: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return '$provider ব্রাউজ করুন';
  }

  @override
  String get cloudBrowserDeleteSelected => 'বেছে নেওয়াগুলো ক্লাউড থেকে মুছুন';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return '$provider থেকে ভল্ট লোড করা যায়নি: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'উপলভ্য ভল্ট ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle => 'কোনো .kdbx ভল্ট ফাইল পাওয়া যায়নি';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return '$provider-এর \"KeyNest\" ফোল্ডারে ভল্ট তৈরি করুন বা আপলোড করুন।';
  }

  @override
  String get cloudBrowserInfoTitle => 'ভল্ট স্টোরেজ ও বহনযোগ্যতা';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• KeyNest-এ খুলুন: $provider থেকে সরাসরি ভল্ট খোলে। পরিবর্তন নিজে থেকেই সিঙ্ক হয়।\n• লোকালে ইমপোর্ট করুন: আপনার ডিভাইসের স্টোরেজে একটি আলাদা, এনক্রিপ্ট করা .kdbx কপি ডাউনলোড করে।';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'KeyNest-এ খুলুন';

  @override
  String cloudBrowserSize(String size) {
    return 'সাইজ: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'পরিবর্তিত: $date';
  }

  @override
  String get cloudBrowserLinked => 'লিঙ্ক করা / খোলা';

  @override
  String get cloudManagementDisconnectTitle => 'অ্যাকাউন্ট ডিসকানেক্ট করবেন?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'আপনি কি সত্যিই $provider ডিসকানেক্ট করতে চান? আপনার লোকাল ভল্ট সম্পূর্ণ অক্ষত থাকবে।';
  }

  @override
  String get cloudManagementDisconnect => 'ডিসকানেক্ট করুন';

  @override
  String get cloudManagementNothingToSync =>
      'সিঙ্ক করার মতো কোনো ভল্ট এখন খোলা নেই।';

  @override
  String get cloudManagementNoneChecked =>
      'সিঙ্কের জন্য কোনো ভল্টে টিক দেওয়া হয়নি। নিচে অন্তত একটি ভল্টে টিক দিন।';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return '$_temp0 সিঙ্ক করা হয়েছে।';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'সিঙ্ক শেষ হয়েছে: $succeededটি সফল, $failedটিতে সমস্যা হয়েছে।';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'সিঙ্ক করা যায়নি: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return '$provider সিঙ্ক';
  }

  @override
  String get cloudManagementBrowse => 'ক্লাউড ভল্ট ব্রাউজ করুন';

  @override
  String get cloudManagementConnected => 'কানেক্ট করা আছে';

  @override
  String cloudManagementFolder(String folder) {
    return 'ফোল্ডার: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'ভল্ট অনুযায়ী সিঙ্ক';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'আপনার $provider অ্যাকাউন্টের সাথে যেসব ভল্ট সিঙ্ক করতে চান সেগুলো বেছে নিন। টিক না দেওয়া ভল্ট কখনও আপলোড করা হবে না।';
  }

  @override
  String get cloudManagementEmptyTitle => 'এখন কোনো ভল্ট খোলা নেই।';

  @override
  String get cloudManagementEmptyMessage =>
      'ক্লাউড সিঙ্ক কনফিগার করতে KeyNest-এ একটি ভল্ট খুলুন বা ইমপোর্ট করুন।';

  @override
  String get cloudManagementSyncing => 'সিঙ্ক হচ্ছে...';

  @override
  String get cloudManagementSyncSelected => 'বেছে নেওয়া ভল্ট সিঙ্ক করুন';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'সিঙ্ক হয়েছে $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'সিঙ্ক হয়েছে';

  @override
  String get cloudManagementConflict => 'কনফ্লিক্ট';

  @override
  String get cloudManagementSyncFailed => 'সিঙ্ক করা যায়নি';

  @override
  String get cloudManagementConfigured => 'সিঙ্কের জন্য কনফিগার করা আছে';

  @override
  String get cloudManagementSyncDisabled => 'সিঙ্ক বন্ধ আছে';

  @override
  String get cloudManagementCloudVault => 'ক্লাউড ভল্ট';

  @override
  String get cloudManagementSyncNow => 'এই ভল্ট এখনই সিঙ্ক করুন';

  @override
  String get cloudManagementSynchronized => 'সিঙ্ক করা হয়েছে।';

  @override
  String get cloudConnectFieldsMissing =>
      'সার্ভার ও লগ ইনের সব ফিল্ড পূরণ করুন।';

  @override
  String cloudConnectFailed(Object error) {
    return 'কানেক্ট করা যায়নি: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'ক্লাউড কানেকশন ঠিকমতো কনফিগার করা নেই। অ্যাপের অ্যাডমিনের সাথে যোগাযোগ করুন।';

  @override
  String get cloudConnectDropboxOpened =>
      'আপনার ব্রাউজারে Dropbox খোলা হয়েছে। লগ ইন করে \"Allow\"-এ ট্যাপ করুন। Dropbox স্ক্রিনে একটি অনুমোদন কোড দেখাবে।';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Dropbox অনুমোদনের জন্য ব্রাউজার খোলা যায়নি: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'Dropbox অনুমোদন বাতিল করা হয়েছে: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return '$provider-এ কানেক্ট করা হয়েছে!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Dropbox অনুমোদন করা যায়নি: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'অনুমোদন কোডের মেয়াদ শেষ অথবা কোডটি সঠিক নয়। নতুন কোড পেতে \"Dropbox-এ কানেক্ট করুন\"-এ ক্লিক করুন।';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'আপনার Dropbox অ্যাক্সেস টোকেন লিখুন।';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Dropbox যাচাই করা যায়নি: $error';
  }

  @override
  String get cloudConnectGoogleCancelled => 'Google সাইন-ইন বাতিল করা হয়েছে।';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Google Cloud কনফিগারেশনে সমস্যা (Developer Error 10)। আপনার Google Cloud Console-এর OAuth ক্লায়েন্টে Android প্যাকেজের নাম ($packageName) ও SHA-1 সাইনিং ফিঙ্গারপ্রিন্ট যোগ করতে হবে।';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Google সাইন-ইনে সমস্যা (12500)। Google Cloud Console-এ OAuth consent screen কনফিগার করা আছে কি না এবং টেস্ট ইউজার যোগ করা আছে কি না দেখে নিন।';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Google Drive অ্যাকাউন্ট ডিসকানেক্ট করা হয়েছে। লোকাল ভল্ট অক্ষত আছে।';

  @override
  String get cloudConnectDropboxDisconnected =>
      'Dropbox অ্যাকাউন্ট ডিসকানেক্ট করা হয়েছে।';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return '$provider ডিসকানেক্ট করা যায়নি: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return '$provider কানেক্ট করুন';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Nextcloud, ownCloud বা নিজের WebDAV-এর সাথে আপনার ভল্ট সিঙ্ক করুন';

  @override
  String get cloudConnectDropboxSubtitle =>
      'আপনার Dropbox অ্যাকাউন্টের সাথে পাসওয়ার্ড ভল্ট সিঙ্ক করুন';

  @override
  String get cloudConnectGoogleSubtitle =>
      'সরাসরি Google Drive-এ পাসওয়ার্ড ডেটাবেস রাখুন ও সিঙ্ক করুন';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return '$provider-এর জন্য ক্লাউড সিঙ্ক সেট আপ করুন';
  }

  @override
  String get cloudConnectWebDavUrl => 'সার্ভারের WebDAV URL';

  @override
  String get cloudConnectWebDavUser => 'ইউজারনেম / ইমেইল';

  @override
  String get cloudConnectWebDavPassword => 'পাসওয়ার্ড / অ্যাপ পাসওয়ার্ড';

  @override
  String get cloudConnectShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get cloudConnectHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get cloudConnectWebDavButton => 'WebDAV কানেক্ট ও যাচাই করুন';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (ব্রাউজার)';

  @override
  String get cloudConnectDropboxModeToken => 'অ্যাক্সেস টোকেন';

  @override
  String get cloudConnectDropboxInfoTitle => 'OAuth 2.0 PKCE অনুমোদন';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'আপনার এনক্রিপ্ট করা KDBX ভল্ট সিঙ্ক করতে Dropbox অ্যাকাউন্ট নিরাপদে কানেক্ট করুন। KeyNest আপনার ব্রাউজারে Dropbox খুলবে, সেখানে সাইন ইন করে অ্যাক্সেসের অনুমতি দিন।';

  @override
  String get cloudConnectDropboxButton => 'Dropbox-এ কানেক্ট করুন';

  @override
  String get cloudConnectDropboxStepsTitle => 'ব্রাউজারে Dropbox খোলা হয়েছে';

  @override
  String get cloudConnectDropboxSteps =>
      '1. ব্রাউজারে লগ ইন করে \"Allow\"-এ ট্যাপ করুন।\n2. Dropbox স্ক্রিনে একটি অনুমোদন কোড দেখাবে।\n3. কানেকশন সম্পূর্ণ করতে কোডটি কপি করে নিচে পেস্ট করুন:';

  @override
  String get cloudConnectDropboxCode => 'Dropbox অনুমোদন কোড';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Dropbox থেকে পাওয়া অনুমোদন কোড পেস্ট করুন...';

  @override
  String get cloudConnectPaste => 'ক্লিপবোর্ড থেকে পেস্ট করুন';

  @override
  String get cloudConnectReopenBrowser => 'আবার ব্রাউজার খুলুন';

  @override
  String get cloudConnectStartOver => 'বাতিল / আবার শুরু করুন';

  @override
  String get cloudConnectComplete => 'কানেকশন সম্পূর্ণ করুন';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'আপনার Dropbox Developer Console-এ একটি অ্যাক্সেস টোকেন তৈরি করুন (App Console -> Permissions -> Generate Token)।';

  @override
  String get cloudConnectDropboxToken => 'Dropbox অ্যাক্সেস টোকেন';

  @override
  String get cloudConnectShowToken => 'টোকেন দেখান';

  @override
  String get cloudConnectHideToken => 'টোকেন লুকান';

  @override
  String get cloudConnectDropboxConsole => 'Dropbox App Console খুলুন';

  @override
  String get cloudConnectDropboxTokenButton =>
      'অ্যাক্সেস টোকেন দিয়ে কানেক্ট করুন';

  @override
  String get cloudConnectGoogleInfoTitle => 'Google Drive সিঙ্ক';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'আপনার এনক্রিপ্ট করা পাসওয়ার্ড ভল্ট নিরাপদে রাখতে ও সব ডিভাইসে সিঙ্ক করতে Google Drive অ্যাকাউন্ট কানেক্ট করুন। কানেক্ট বোতামে ট্যাপ করলে অ্যাক্সেসের অনুমতি দেওয়ার জন্য Google-এর অফিসিয়াল সাইন-ইন স্ক্রিন খুলবে।';

  @override
  String cloudConnectConnectedTo(String provider) {
    return '$provider-এ কানেক্ট করা আছে';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'স্টোরেজ লোকেশন: $provider-এর $folder';
  }

  @override
  String get cloudConnectReady => 'ভল্ট সিঙ্ক করার জন্য প্রস্তুত';

  @override
  String get cloudConnectDisconnect => 'ডিসকানেক্ট করুন';

  @override
  String get cloudConnectManagementTitle => 'ভল্ট ম্যানেজমেন্ট';

  @override
  String get cloudConnectManageSync => 'ভল্ট সিঙ্ক ম্যানেজ করুন';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'কোন কোন ভল্ট সিঙ্ক হবে বেছে নিন ও নিজে সিঙ্ক চালান';

  @override
  String get cloudConnectBrowse => 'ক্লাউড ভল্ট ব্রাউজ ও ইমপোর্ট করুন';

  @override
  String get cloudConnectBrowseSubtitle =>
      'আপনার ক্লাউডে থাকা KDBX ফাইল দেখুন ও ইমপোর্ট করুন';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'আপ টু ডেট: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'সিঙ্ক হয়নি: $vaults';
  }

  @override
  String get selectFileIntro =>
      'একটি KeePass (.kdbx) ভল্ট খুলুন অথবা নতুন তৈরি করুন।';

  @override
  String get selectFileOnComputer => 'এই কম্পিউটারে';

  @override
  String get selectFileOnDevice => 'এই ডিভাইসে';

  @override
  String get selectFileOpenComputerSubtitle =>
      'এই কম্পিউটারে থাকা একটি .kdbx ফাইল';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'ফোন স্টোরেজ বা ডকুমেন্ট থেকে একটি .kdbx ফাইল';

  @override
  String get selectFileCreateComputerSubtitle =>
      'আপনার কম্পিউটারে এনক্রিপ্ট করা নতুন ডেটাবেস';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'আপনার ডিভাইসে এনক্রিপ্ট করা নতুন ডেটাবেস';

  @override
  String get selectFileCloudStorage => 'ক্লাউড স্টোরেজ';

  @override
  String get selectFileRecentVaults => 'সাম্প্রতিক ভল্ট';

  @override
  String get selectFileVaultOptions => 'ভল্টের বিকল্প';

  @override
  String get selectFileFileType => 'KeePass ডেটাবেস (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'ডেটাবেস';

  @override
  String get selectFileEmptyTitle => 'খালি ফাইল';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'বেছে নেওয়া ফাইল \"$fileName\" খালি (0 বাইট)। একটি সঠিক KeePass (.kdbx) ফাইল বেছে নিন।';
  }

  @override
  String get selectFileIncompleteTitle => 'অসম্পূর্ণ / নষ্ট ফাইল';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'বেছে নেওয়া ফাইল \"$fileName\"-এ অসম্পূর্ণভাবে তৈরি বা সেভ হওয়া ফাইলের প্লেসহোল্ডার ডেটা আছে। একটি সঠিক .kdbx ফাইল বেছে নিন অথবা নতুন ডেটাবেস তৈরি করুন।';
  }

  @override
  String get selectFileInvalidTitle => 'KeePass ফাইল সঠিক নয়';

  @override
  String selectFileInvalidMessage(String fileName) {
    return '\"$fileName\" ফাইলে সঠিক KeePass হেডার নেই। এটি আসল .kdbx ডেটাবেস ফাইল কি না দেখে নিন।';
  }

  @override
  String get selectFilePickerErrorTitle => 'ফাইল খুলতে সমস্যা হয়েছে';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'বেছে নেওয়া ফাইলটি অ্যাক্সেস করা যায়নি: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'কী ফাইল \"$fileName\" নষ্ট বা সঠিক নয়। সঠিক ফাইলটি খুঁজে বেছে নিন।';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'এই ভল্টে কী ফাইল \"$fileName\" কনফিগার করা আছে। ফাইলটি খুঁজে বেছে নিন।';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'এই ভল্ট কী ফাইল \"$fileName\" দিয়ে সুরক্ষিত। আনলক করতে কী ফাইলটি খুঁজে বেছে নিন।';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'কী ফাইল সঠিক নয়';

  @override
  String get credentialsDeselectKeyFile => 'কী ফাইলের বাছাই তুলে দিন';

  @override
  String get credentialsInvalidPassword =>
      'মাস্টার পাসওয়ার্ড ভুল অথবা কী ফাইল দেওয়া হয়নি। এই ভল্টে কী ফাইল দরকার হলে নিচে সেটি বেছে নিন।';

  @override
  String get credentialsDecryptionFailed =>
      'ডিক্রিপ্ট করা যায়নি। মাস্টার পাসওয়ার্ড বা কী ফাইল ভুল।';

  @override
  String get credentialsAlreadyOpenTitle => 'ভল্ট আগে থেকেই খোলা';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return '\"$vault\" ডেটাবেস আগে থেকেই KeyNest-এ খোলা আছে।';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'KDBX 4 (Argon2)-এ আপগ্রেড করলে তা আর আগের অবস্থায় ফেরানো যাবে না এবং পুরোনো KDBX 3 অ্যাপ এই ডেটাবেস খুলতে পারবে না। চালিয়ে যাবেন?';

  @override
  String get createFilePasswordFirst =>
      'ফাইলের লোকেশন বেছে নেওয়ার আগে একটি মাস্টার পাসওয়ার্ড লিখুন।';

  @override
  String get createFileConfirmFirst =>
      'মাস্টার পাসওয়ার্ড নিশ্চিত করুন, যাতে দুটি ফিল্ড মিলে যায়।';

  @override
  String get createFileConfirmPassword => 'মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get createFileConfirmPasswordMissing =>
      'আপনার মাস্টার পাসওয়ার্ড নিশ্চিত করুন।';

  @override
  String get createFilePasswordMismatch => 'পাসওয়ার্ড দুটি মিলছে না।';

  @override
  String get createFileLocationTitle => 'কোথায় সেভ করবেন';

  @override
  String get createFileThisComputer => 'এই কম্পিউটার';

  @override
  String get createFilePhoneFolder => 'ফোনের ফোল্ডার';

  @override
  String createFileSelectedPath(String path) {
    return 'বেছে নেওয়া হয়েছে: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'ডকুমেন্ট, ডেস্কটপ বা আপনার পছন্দের যেকোনো ফোল্ডার';

  @override
  String get createFilePhoneSubtitle => 'ফোন স্টোরেজ, ডকুমেন্ট বা SD কার্ড';

  @override
  String get createFilePathLabel => 'ফোল্ডারের পাথ বা ফাইলের নাম';

  @override
  String get createFilePathHint => 'ফোল্ডারের পাথ লিখুন...';

  @override
  String get createFileBrowsePicker => 'সিস্টেমের ফাইল পিকার দিয়ে ব্রাউজ করুন';

  @override
  String get createFileDocuments => 'ডকুমেন্ট';

  @override
  String get createFilePhoneStorage => 'ফোন স্টোরেজ';

  @override
  String get createFileBrowseFilesystem => 'ফাইল সিস্টেম ব্রাউজ করুন';

  @override
  String get createFileAppStorage => 'অ্যাপ স্টোরেজ';

  @override
  String get createFileAppStorageSubtitle =>
      'KeyNest-এর ভেতরে থাকে, ফাইল ম্যানেজারে দেখা যায় না';

  @override
  String get createFileCloudStorage => 'ক্লাউড স্টোরেজ';

  @override
  String createFileCloudTarget(String destination) {
    return 'গন্তব্য: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud বা WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (কানেক্ট করুন)';
  }

  @override
  String get createFilePathMissing => 'একটি সঠিক ফাইল পাথ বেছে নিন বা লিখুন।';

  @override
  String get createFileCloudTargetMissing =>
      'ক্লাউড স্টোরেজে একটি গন্তব্য বেছে নিন।';

  @override
  String get lockedScreenUnlockFailed =>
      'এতে KeyNest আনলক হয়নি। আবার চেষ্টা করুন অথবা মাস্টার পাসওয়ার্ড লিখুন।';

  @override
  String get lockedScreenBiometricFailed =>
      'বায়োমেট্রিক যাচাইকরণ বাতিল হয়েছে বা সফল হয়নি।';

  @override
  String get lockedScreenTitle => 'KeyNest লক করা আছে';

  @override
  String get lockedScreenMessage => 'আপনার পাসওয়ার্ড ও আইটেম দেখতে আনলক করুন।';

  @override
  String get lockedScreenUnlockBiometrics => 'বায়োমেট্রিক দিয়ে আনলক করুন';

  @override
  String get lockedScreenEnterPassword => 'মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get lockedScreenOpenOther => 'অন্য ভল্ট খুলুন';

  @override
  String get cloudStorageBrowseFolders => 'ফোল্ডার ব্রাউজ করুন';

  @override
  String get cloudStorageSearchFiles => 'ফাইল সার্চ করুন';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return '$provider থেকে ফাইল লোড করা যায়নি। কানেকশন দেখে আবার চেষ্টা করুন।\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'নিরাপত্তা';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'খোলা ভল্টের মাস্টার পাসওয়ার্ড আপডেট করুন';

  @override
  String get preferencesLockAllSubtitle =>
      'খোলা সব ভল্ট সাথে সাথে লক করে সুরক্ষিত করুন';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'আপনি কি সত্যিই দ্রুত আনলকের ক্রেডেনশিয়াল সাফ করে খোলা সব ভল্ট বন্ধ করতে চান?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'নিরাপত্তার জন্য ডিফল্ট হিসেবে বন্ধ থাকে';

  @override
  String get preferencesVaultStorageHeader => 'ভল্ট ও স্টোরেজ';

  @override
  String get preferencesManageVaultsTitle => 'ভল্ট ও ফোল্ডার ম্যানেজ করুন';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সক্রিয় ভল্ট',
      one: '$countটি সক্রিয় ভল্ট',
    );
    return '$_temp0 • ফোল্ডার সাজান';
  }

  @override
  String get preferencesVaultMergeHeader => 'ভল্ট মার্জ';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'খোলা একাধিক ভল্টের এন্ট্রি ও ফোল্ডার কাঠামো একসাথে করুন';

  @override
  String get preferencesCloudHeader => 'আপনার নিজের ক্লাউড';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Google Drive-এর সাথে সহজে ভল্ট ডেটাবেস সিঙ্ক করুন';

  @override
  String get preferencesDropboxSubtitle =>
      'আপনার Dropbox অ্যাকাউন্ট কানেক্ট করে সিঙ্ক করুন';

  @override
  String get preferencesWebDavSubtitle =>
      'Nextcloud, ownCloud বা নিজের WebDAV সার্ভার কানেক্ট করুন';

  @override
  String get preferencesSyncOpenVaultsTitle => 'খোলা ভল্ট এখনই সিঙ্ক করুন';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'খোলা ভল্ট স্টোরেজের সাথে সিঙ্ক করা হচ্ছে, অপেক্ষা করুন…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'লোকাল ক্যাশের সাথে রিমোট ক্লাউড স্টোরেজ জোর করে সিঙ্ক করুন';

  @override
  String get preferencesAutoLockHeader => 'নিরাপত্তা ও অটো-লক';

  @override
  String get preferencesAutoLockTitle => 'ভল্ট অটো-লক';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'টাইমআউট: $duration';
  }

  @override
  String get preferencesClipboardClearTitle => 'ক্লিপবোর্ড অটো-সাফ';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'কপি করা গোপন তথ্য সাফ করার সময়: $duration';
  }

  @override
  String get preferencesDataHeader => 'ডেটা';

  @override
  String get preferencesImportExportSubtitle =>
      'KDBX, CSV, JSON এক্সপোর্ট করুন • Bitwarden, LastPass, CSV ইমপোর্ট করুন';

  @override
  String get preferencesVaultHealthTitle => 'ভল্ট হেলথের সারসংক্ষেপ';

  @override
  String get preferencesVaultHealthSubtitle =>
      'দুর্বল পাসওয়ার্ড, ডুপ্লিকেট, 2FA ও কার্ডের মেয়াদ দেখে নিন';

  @override
  String get preferencesDuplicatesTitle => 'ডুপ্লিকেট খুঁজে পরিষ্কার করুন';

  @override
  String get preferencesDuplicatesSubtitle =>
      'একই রকম লগইন, ওয়েবসাইট ও ইউজারনেম খুঁজুন';

  @override
  String get preferencesCategoriesTitle => 'ক্যাটাগরি ম্যানেজ করুন';

  @override
  String get preferencesCategoriesSubtitle =>
      'কাস্টম লেবেল, রং ও সাজানোর ব্যবস্থা';

  @override
  String get preferencesRecentlyDeletedTitle => 'সম্প্রতি মোছা';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'রিসাইকেল বিন • আইটেম ফিরিয়ে আনুন বা স্থায়ীভাবে মুছুন';

  @override
  String get preferencesToolsHeader => 'টুল';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'শক্তিশালী পাসওয়ার্ড ও পাসফ্রেজ তৈরি করুন';

  @override
  String get preferencesAppearanceHeader => 'অ্যাপের চেহারা';

  @override
  String get preferencesWebsiteIconsTitle => 'ওয়েবসাইটের আইকন আনুন';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'চালু থাকলে $fieldName ফিল্ডের ডোমেইন নাম ব্যবহার করে বাইরের সার্ভিস (Google, DuckDuckGo) থেকে ওয়েবসাইটের আইকন চাওয়া হয়।';
  }

  @override
  String get preferencesAboutTitle => 'KeyNest পাসওয়ার্ড ম্যানেজার';

  @override
  String get preferencesAboutSubtitle => 'সহায়তা, অ্যাপ সম্পর্কে ও যোগাযোগ';

  @override
  String get preferencesAutoLockImmediate => 'ব্যাকগ্রাউন্ডে গেলে সাথে সাথে';

  @override
  String get preferencesNever => 'কখনও না';

  @override
  String get preferencesNeverNotRecommended => 'কখনও না (প্রস্তাবিত নয়)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '$count মিনিট',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট (প্রস্তাবিত)',
      one: '$count মিনিট (প্রস্তাবিত)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড',
      one: '$count সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড (প্রস্তাবিত)',
      one: '$count সেকেন্ড (প্রস্তাবিত)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'KeyNest ব্যাকগ্রাউন্ডে গেলে ডেটাবেস লক করুন।';

  @override
  String get preferencesClipboardClearMessage =>
      'কপি করার পর ক্লিপবোর্ড থেকে সংবেদনশীল ক্রেডেনশিয়াল নিজে থেকেই মুছে দিন।';

  @override
  String get preferencesCloudConnected => 'কানেক্ট করা আছে';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'কানেক্ট করা আছে, সিঙ্কের জন্য প্রস্তুত';

  @override
  String preferencesCloudConfigure(String provider) {
    return '$provider কনফিগার করুন';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return '$provider ডিসকানেক্ট করুন';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return 'আপনি কি সত্যিই $provider ডিসকানেক্ট করতে চান? আপনার লোকাল ভল্ট ফাইল মোছা হবে না।';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return '$provider ডিসকানেক্ট করা হয়েছে। আপনার লোকাল ভল্ট মোছা হয়নি।';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return '$provider-এ কানেক্ট করা হয়েছে!';
  }

  @override
  String get preferencesCloudConnect => 'কানেক্ট করুন';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return '$provider-এর সাথে ভল্ট সিঙ্ক করুন';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return '$provider ব্যাকআপ থেকে ফিরিয়ে আনুন';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return '$provider ব্যাকআপ (শেষ 5টি)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return '$provider-এর সাথে সিঙ্ক করার আগে আপনার ভল্ট আনলক করুন বা খুলুন।';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return '$provider-এর সাথে সিঙ্ক হচ্ছে...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'এখনও কোনো লোকাল ব্যাকআপ তৈরি হয়নি। প্রতিবার $provider সিঙ্কের আগে নিজে থেকেই ব্যাকআপ তৈরি হয় (শেষ 5টি রাখা হয়)।';
  }

  @override
  String get preferencesNoBackupsTitle => 'কোনো ব্যাকআপ নেই';

  @override
  String get preferencesCloudSyncHint => 'খোলা ভল্ট এখনই সিঙ্ক করতে ট্যাপ করুন';

  @override
  String get preferencesCloudSyncNow => 'এখনই সিঙ্ক করুন';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'সিঙ্কের আগে নিজে থেকে তৈরি হওয়া শেষ 5টি ব্যাকআপ দেখুন ও ফিরিয়ে আনুন';

  @override
  String get preferencesNoOpenVaultsTitle => 'কোনো ভল্ট খোলা নেই';

  @override
  String get preferencesSyncCompleted => 'সিঙ্ক শেষ হয়েছে।';

  @override
  String get preferencesSyncFailed => 'সিঙ্ক করা যায়নি।';

  @override
  String preferencesSyncError(String error) {
    return 'সিঙ্কে সমস্যা: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'সিঙ্ক করা যায়নি: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'প্রতিবার সিঙ্কের আগে নিজে থেকেই একটি স্ন্যাপশট সেভ হয়।';

  @override
  String get preferencesBackupVaultNotOpen => 'ফিরিয়ে আনতে এর ভল্টটি খুলুন';

  @override
  String get preferencesRestoreBackupTitle => 'ব্যাকআপ ফিরিয়ে আনুন';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return '\"$vault\"-এর সবকিছু $backup-এর কনটেন্ট দিয়ে বদলে দেওয়া হবে। বর্তমান অবস্থা নতুন ব্যাকআপ হিসেবে রাখা হবে।';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return 'ব্যাকআপ থেকে \"$vault\" ফিরিয়ে আনা হয়েছে';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'কিছুই বদলানো হয়নি। $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'কিছুই বদলানো হয়নি। ব্যাকআপ ফিরিয়ে আনা যায়নি: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'সিঙ্ক করার মতো কোনো আনলক করা বা খোলা ভল্ট এখন নেই। আগে আপনার ডেটাবেস খুলুন বা আনলক করুন, তারপর এই বিকল্প দিয়ে সিঙ্ক করুন।';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: স্টোরেজের আপডেট মার্জ করা হয়েছে';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: আপ টু ডেট';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: সমস্যা ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'খোলা সব ভল্ট ($countটি) সিঙ্ক করা হয়েছে!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'সিঙ্ক শেষ হয়েছে, তবে কিছু সমস্যা হয়েছে:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'বায়োমেট্রিক স্টোরেজ সাফ করবেন?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'সব ভল্ট লক হয়ে যাবে এবং আবার খুলতে মাস্টার পাসওয়ার্ড লাগবে।';

  @override
  String aboutBrowserError(String url) {
    return 'ব্রাউজার খোলা যায়নি। লিঙ্ক কপি করা হয়েছে: $url';
  }

  @override
  String get aboutTitle => 'KeyNest সম্পর্কে';

  @override
  String get aboutRefreshTooltip => 'রিপোজিটরির তথ্য রিফ্রেশ করুন';

  @override
  String get aboutRateLimitTitle => 'GitHub API রেট লিমিট';

  @override
  String get aboutRateLimitMessage =>
      'ক্যাশে থাকা রিপোজিটরির তথ্য দেখানো হচ্ছে। রেট লিমিট একটু পরেই রিসেট হবে।';

  @override
  String get aboutOfflineTitle => 'অফলাইন / ক্যাশের তথ্য';

  @override
  String get aboutFooter =>
      'KeyNest • নিরাপদ KeePass পাসওয়ার্ড ম্যানেজার\nজিরো-নলেজ আর্কিটেকচার';

  @override
  String get aboutDescription =>
      'KeePass KDBX ফরম্যাটে তৈরি ফ্রি, ওপেন সোর্স ও ক্রস-প্ল্যাটফর্ম পাসওয়ার্ড ম্যানেজার।';

  @override
  String get aboutProjectHeader => 'প্রজেক্টের তথ্য';

  @override
  String get aboutRepositoryTitle => 'GitHub রিপোজিটরি';

  @override
  String get aboutUserGuideTitle => 'ইউজার গাইড ও ডকুমেন্টেশন';

  @override
  String get aboutUserGuideSubtitle => 'অফিসিয়াল হ্যান্ডবুক পড়ুন';

  @override
  String get aboutIssuesTitle => 'ইস্যু ট্র্যাকার';

  @override
  String get aboutIssuesSubtitle => 'বাগ জানান ও নতুন ফিচারের অনুরোধ করুন';

  @override
  String get aboutContributingTitle => 'অবদান রাখার নির্দেশিকা';

  @override
  String get aboutContributingSubtitle =>
      'KeyNest-এ কীভাবে অবদান রাখবেন জেনে নিন';

  @override
  String get aboutReleaseHeader => 'সর্বশেষ রিলিজ';

  @override
  String get aboutReleaseNoDescription =>
      'কী কী বদলেছে তা GitHub-এর রিলিজ নোটে লেখা আছে।';

  @override
  String get aboutReleaseNotes => 'রিলিজ নোট';

  @override
  String get aboutReleaseApk => 'APK ফাইল';

  @override
  String get aboutLicensesHeader => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get aboutProjectLicenseTitle => 'প্রজেক্টের লাইসেন্স';

  @override
  String get aboutPrivacyTitle => 'গোপনীয়তা নীতি';

  @override
  String get aboutPrivacySubtitle =>
      'KeyNest কী কী সেভ করে এবং আপনার ডিভাইস থেকে কী বাইরে যায়';

  @override
  String get aboutDependencyLicensesTitle =>
      'থার্ড-পার্টি ডিপেন্ডেন্সির লাইসেন্স';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'অ্যাপে থাকা ওপেন সোর্স প্যাকেজের লাইসেন্স দেখুন';

  @override
  String get aboutSupportHeader => 'সহায়তা ও যোগাযোগ';

  @override
  String get aboutEmailSupportTitle => 'KeyNest সাপোর্টে ইমেইল করুন';

  @override
  String get aboutSendLogsTitle => 'ডায়াগনস্টিক লগ পাঠান';

  @override
  String get aboutSendLogsSubtitle =>
      'নিরাপদে ডায়াগনস্টিক তথ্য তৈরি করে শেয়ার করুন';

  @override
  String get aboutLoading => 'GitHub থেকে KeyNest প্রজেক্টের তথ্য লোড হচ্ছে...';

  @override
  String get appBarMenuThemeSelection => 'থিম বেছে নিন';

  @override
  String get appBarMenuLightTheme => 'হালকা থিম';

  @override
  String get appBarMenuDarkTheme => 'গাঢ় থিম';

  @override
  String get appBarMenuSendLogs => 'লগ পাঠান';

  @override
  String get importExportTitle => 'ইমপোর্ট ও এক্সপোর্ট';

  @override
  String get appBarMenuVaultHealth => 'ভল্ট হেলথ';

  @override
  String get appBarMenuFindDuplicates => 'ডুপ্লিকেট খুঁজুন';

  @override
  String get appBarMenuSyncOpenVaults => 'খোলা ভল্ট সিঙ্ক করুন';

  @override
  String get appBarMenuSendLogsSubtitle => 'ডায়াগনস্টিক লগ শেয়ার করুন';

  @override
  String get importExportNoVaultForImport =>
      'ইমপোর্ট করার আগে একটি ভল্ট আনলক করুন বা খুলুন।';

  @override
  String get importExportVaultUnavailable =>
      'বেছে নেওয়া ভল্টটি আর পাওয়া যাচ্ছে না।';

  @override
  String get importExportTrashSelected =>
      'ট্র্যাশে ইমপোর্ট করা যায় না। একটি সক্রিয় ফোল্ডার বেছে নিন।';

  @override
  String get importExportNoVaultForExport =>
      'এক্সপোর্ট করার মতো কোনো সক্রিয় ভল্ট খোলা নেই।';

  @override
  String get importExportExportingKdbx =>
      'KDBX ভল্ট এনক্রিপ্ট ও এক্সপোর্ট করা হচ্ছে...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return 'এনক্রিপ্ট করা KDBX ব্যাকআপ এক্সপোর্ট হয়েছে ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'এক্সপোর্ট করা যায়নি';

  @override
  String get importExportExportingCsv => 'CSV-তে পাসওয়ার্ড এক্সপোর্ট হচ্ছে...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্রেডেনশিয়াল',
      one: '$countটি ক্রেডেনশিয়াল',
    );
    return 'CSV-তে $_temp0 এক্সপোর্ট হয়েছে।';
  }

  @override
  String get importExportExportingJson => 'JSON-এ পাসওয়ার্ড এক্সপোর্ট হচ্ছে...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্রেডেনশিয়াল',
      one: '$countটি ক্রেডেনশিয়াল',
    );
    return 'JSON-এ $_temp0 এক্সপোর্ট হয়েছে।';
  }

  @override
  String get importExportFileTypeKdbx => 'KeePass ডেটাবেস';

  @override
  String importExportCredentialsTitle(String fileName) {
    return '$fileName-এর ক্রেডেনশিয়াল লিখুন';
  }

  @override
  String get importExportImportingKdbx =>
      'KDBX ডিক্রিপ্ট ও ইমপোর্ট করা হচ্ছে...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি',
      one: '$countটি এন্ট্রি',
    );
    return 'KDBX থেকে $_temp0 মার্জ করা হয়েছে!';
  }

  @override
  String get importExportImportFailed => 'ইমপোর্ট করা যায়নি';

  @override
  String importExportImportError(String error) {
    return 'ইমপোর্টে সমস্যা: $error';
  }

  @override
  String get importExportFileTypeCsv => 'CSV বা টেক্সট ফাইল';

  @override
  String get importExportReadingCsv => 'CSV ফাইল পড়া হচ্ছে...';

  @override
  String get importExportCsvEmpty => 'CSV ফাইলটি খালি অথবা এতে হেডার নেই।';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্রেডেনশিয়াল',
      one: '$countটি ক্রেডেনশিয়াল',
    );
    return '$_temp0 ইমপোর্ট হয়েছে!';
  }

  @override
  String get importExportJsonDocument => 'JSON ডকুমেন্ট';

  @override
  String get importExportImportingJson =>
      'JSON থেকে ক্রেডেনশিয়াল ইমপোর্ট হচ্ছে...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্রেডেনশিয়াল',
      one: '$countটি ক্রেডেনশিয়াল',
    );
    return 'JSON থেকে $_temp0 ইমপোর্ট হয়েছে!';
  }

  @override
  String get importExportCredentialsMessage =>
      'মাস্টার পাসওয়ার্ড লিখুন এবং/অথবা কী ফাইল বেছে নিন:';

  @override
  String get importExportNoKeyFile => 'কোনো কী ফাইল বেছে নেওয়া হয়নি';

  @override
  String get importExportKeyFileSelected => 'কী ফাইল বেছে নেওয়া হয়েছে';

  @override
  String get importExportRemoveKeyFile => 'কী ফাইল সরান';

  @override
  String get importExportInvalidKeyFile => 'কী ফাইল সঠিক নয়';

  @override
  String get importExportFileTypeKeyFiles => 'কী ফাইল (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'ব্রাউজ করুন';

  @override
  String get importExportUnlockAndMerge => 'আনলক ও মার্জ করুন';

  @override
  String get importExportExportKdbxTitle => 'KeePass (.kdbx) এক্সপোর্ট করুন';

  @override
  String get importExportBadgeEncrypted => 'এনক্রিপ্ট করা';

  @override
  String get importExportExportKdbxSubtitle =>
      'মাস্টার পাসওয়ার্ড দিয়ে সুরক্ষিত একটি KDBX 4.0 কপি। ব্যাকআপের জন্য নিরাপদ পছন্দ।';

  @override
  String get importExportExportKdbx => 'KDBX এক্সপোর্ট করুন';

  @override
  String get importExportExportCsvTitle => 'CSV স্প্রেডশিট এক্সপোর্ট করুন';

  @override
  String get importExportBadgeUnencrypted => 'এনক্রিপ্ট করা নয়';

  @override
  String get importExportExportCsvSubtitle =>
      'শিরোনাম, লগইন, পাসওয়ার্ড, URL ও TOTP সিক্রেট প্লেইন টেক্সট হিসেবে।';

  @override
  String get importExportExportCsv => 'CSV এক্সপোর্ট করুন';

  @override
  String get importExportExportJsonTitle => 'JSON ডকুমেন্ট এক্সপোর্ট করুন';

  @override
  String get importExportExportJsonSubtitle =>
      'এন্ট্রির সব ফিল্ড ও কাস্টম অ্যাট্রিবিউট প্লেইন টেক্সট হিসেবে।';

  @override
  String get importExportExportJson => 'JSON এক্সপোর্ট করুন';

  @override
  String get importExportImportKdbxTitle => 'KeePass ডেটাবেস (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'অন্য একটি KeePass 3.x / 4.x ভল্টের এন্ট্রি আপনার বর্তমান ডেটাবেসে মার্জ করুন।';

  @override
  String get importExportSelectKdbx => '.kdbx বেছে নিন';

  @override
  String get importExportImportCsvTitle => 'CSV স্প্রেডশিট (.csv)';

  @override
  String get importExportBadgeUnified => 'সমন্বিত ইমপোর্ট';

  @override
  String get importExportImportCsvSubtitle =>
      'Bitwarden, LastPass বা যেকোনো CSV থেকে দ্রুত ইমপোর্ট বা কাস্টম ফিল্ড ম্যাপিং দিয়ে ক্রেডেনশিয়াল ইমপোর্ট করুন।';

  @override
  String get importExportImportCsv => 'CSV ইমপোর্ট করুন';

  @override
  String get importExportImportJsonSubtitle =>
      'KeyNest বা Bitwarden-এর JSON এক্সপোর্ট ফাইল থেকে ক্রেডেনশিয়াল ইমপোর্ট করুন।';

  @override
  String get importExportImportJson => 'JSON ইমপোর্ট করুন';

  @override
  String get importExportProcessing => 'প্রসেস হচ্ছে...';

  @override
  String get csvImportVaultUnavailable =>
      'বেছে নেওয়া ভল্টটি আর পাওয়া যাচ্ছে না।';

  @override
  String get csvImportFailed => 'ইমপোর্ট করা যায়নি।';

  @override
  String get importExportRootFolder => 'রুট';

  @override
  String get csvImportTitle => 'CSV স্প্রেডশিট ইমপোর্ট করুন';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি',
      one: '$countটি এন্ট্রি',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'এন্ট্রি ইমপোর্ট ও এনক্রিপ্ট করা হচ্ছে...';

  @override
  String get csvImportDestination => 'গন্তব্য ভল্ট';

  @override
  String get csvImportChangeDestination => 'বদলান';

  @override
  String get csvImportModeQuick => 'দ্রুত ইমপোর্ট';

  @override
  String get csvImportModeCustom => 'কাস্টম ম্যাপিং';

  @override
  String get csvImportModeQuickHint =>
      'দ্রুত ইমপোর্ট নিজে থেকেই Bitwarden, LastPass, KeePass ও সাধারণ CSV টেবিলের হেডার চিনে নেয়।';

  @override
  String get csvImportSwitchToCustom =>
      'কলাম নিজে বেছে নিতে কাস্টম ম্যাপিংয়ে যান।';

  @override
  String csvImportDetectedColumns(int count) {
    return 'শনাক্ত করা কলাম ($count)';
  }

  @override
  String get csvImportCustomize => 'কলামের ম্যাপিং কাস্টমাইজ করুন →';

  @override
  String get csvImportModeCustomHint =>
      'প্রতিটি কলাম নিজে যেকোনো KeyNest ফিল্ডের সাথে ম্যাপ করুন অথবা কাস্টম ফিল্ড তৈরি করুন। কলামের আসল নামের বদলে আপনার বাছাই কাজ করবে।';

  @override
  String csvImportColumnAssignments(int count) {
    return 'কলামের ম্যাপিং ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'কলাম $number';
  }

  @override
  String csvImportSample(String value) {
    return 'নমুনা: \"$value\"';
  }

  @override
  String get csvImportMapTo => 'ম্যাপ করুন:';

  @override
  String get csvImportCustomFieldName => 'কাস্টম ফিল্ডের নাম';

  @override
  String get csvImportMapToCustom => 'কাস্টম ফিল্ড (নিজের দেওয়া)';

  @override
  String get csvImportMapToSkip => 'বাদ দিন (ইমপোর্ট করবেন না)';

  @override
  String get csvImportDuplicatesHeader => 'ডুপ্লিকেট';

  @override
  String get csvImportDuplicatesSkip =>
      'ডুপ্লিকেট এন্ট্রি বাদ দিন (প্রস্তাবিত)';

  @override
  String get csvImportDuplicatesUpdate =>
      'আগের এন্ট্রি নতুন মান দিয়ে আপডেট করুন';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'দুটিই রাখুন (ডুপ্লিকেট রেকর্ড তৈরি করুন)';

  @override
  String get csvImportPreviewHeader => 'রেকর্ডের প্রিভিউ';

  @override
  String get csvImportHideSecrets => 'গোপন তথ্য লুকান';

  @override
  String get csvImportRevealSecrets => 'গোপন তথ্য দেখান';

  @override
  String get csvImportHide => 'লুকান';

  @override
  String get csvImportReveal => 'দেখান';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সঠিক রেকর্ড',
      one: '$countটি সঠিক রেকর্ড',
    );
    return '$_temp0 (নমুনা)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সমস্যা পাওয়া গেছে',
      one: '$countটি সমস্যা পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords => 'CSV ফাইলে কোনো রেকর্ড পাওয়া যায়নি।';

  @override
  String csvImportRowNumber(int number) {
    return 'সারি #$number';
  }

  @override
  String get csvImportRowValid => 'সঠিক';

  @override
  String get csvImportRowInvalid => 'সঠিক নয়';

  @override
  String get csvImportEmptyValue => '(খালি)';

  @override
  String get csvImportMappingErrorTitle =>
      'ম্যাপিংয়ে কনফ্লিক্ট / অসম্পূর্ণ ম্যাপিং';

  @override
  String get csvImportButtonBusy => 'ইমপোর্ট হচ্ছে...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি',
      one: '$countটি এন্ট্রি',
    );
    return '$_temp0 ইমপোর্ট করুন';
  }

  @override
  String get mergeVaultsTitle => 'KDBX ভল্ট মার্জ করুন';

  @override
  String get mergeVaultsMerging => 'ভল্ট মার্জ হচ্ছে...';

  @override
  String get mergeVaultsMergingDetails =>
      'ফোল্ডার, অ্যাটাচমেন্ট ও এন্ট্রির ফিল্ড ঠিক রাখা হচ্ছে';

  @override
  String get mergeVaultsDestinationHeader => 'যে ভল্টে মার্জ হবে';

  @override
  String get mergeVaultsDestinationHint =>
      'মার্জ করা সব ফোল্ডার ও এন্ট্রি এই ভল্টে আসবে।';

  @override
  String get mergeVaultsSourcesHeader => 'যেসব ভল্ট থেকে মার্জ হবে';

  @override
  String get mergeVaultsSourcesHint =>
      'যেসব ভল্টের ফোল্ডার ও আইটেম গন্তব্যে মার্জ করা হবে সেগুলো বেছে নিন।';

  @override
  String get mergeVaultsStrategyHeader => 'কোনো এন্ট্রি দুই জায়গাতেই থাকলে';

  @override
  String get mergeVaultsStrategyHint =>
      'একই শিরোনাম, ক্রেডেনশিয়াল বা ফোল্ডারের এন্ট্রি নিয়ে কী করা হবে।';

  @override
  String get mergeVaultsPreservationHeader => 'সোর্স ভল্ট';

  @override
  String get mergeVaultsPreservationHint =>
      'সোর্স ভল্ট কখনও বদলানো বা মোছা হয় না।';

  @override
  String get mergeVaultsStart => 'ভল্ট মার্জ শুরু করুন';

  @override
  String get mergeVaultsInsufficientTitle => 'আগে আরেকটি ভল্ট খুলুন';

  @override
  String get mergeVaultsOneOpen =>
      'মার্জ করতে দুটি খোলা ভল্ট দরকার। আপনার একটি খোলা আছে।';

  @override
  String get mergeVaultsNoneOpen =>
      'মার্জ করতে দুটি খোলা ভল্ট দরকার। আপনার একটিও খোলা নেই।';

  @override
  String get mergeVaultsOpenManager => 'ভল্ট ম্যানেজার খুলুন';

  @override
  String get mergeVaultsOverview =>
      'এক বা একাধিক ভল্ট থেকে ফোল্ডার, এন্ট্রি, অ্যাটাচমেন্ট ও সুরক্ষিত ফিল্ড আরেকটি ভল্টে কপি করে। সোর্স ভল্ট বদলানো হয় না।';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCountটি আইটেম',
      one: '$entryCountটি আইটেম',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCountটি ফোল্ডার',
      one: '$folderCountটি ফোল্ডার',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return '$countটির মধ্যে $selectedCountটি বেছে নেওয়া হয়েছে';
  }

  @override
  String get mergeVaultsStrategySmartTitle => 'স্মার্ট মার্জ (প্রস্তাবিত)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'হুবহু ডুপ্লিকেট বাদ দেয়। বদলানো এন্ট্রির ক্ষেত্রে নতুন সংস্করণটি রাখে এবং পুরোনোটি ইতিহাসে জমা রাখে।';

  @override
  String get mergeVaultsStrategyKeepTitle => 'সবকিছু রাখুন (কিছু হারায় না)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'কখনও ওভাররাইট করে না। কনফ্লিক্ট থাকা এন্ট্রির নামের শেষে \"(Merged)\" যোগ করে কপি তৈরি করে, তাই সব সংস্করণ থাকে।';

  @override
  String get mergeVaultsStrategySkipTitle => 'কনফ্লিক্ট থাকা এন্ট্রি বাদ দিন';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'শুধু সেই এন্ট্রি ইমপোর্ট করে যেগুলো গন্তব্য ভল্টে আগে থেকে নেই।';

  @override
  String get mergeVaultsPreservedTitle => 'সোর্স ভল্ট অক্ষত থাকে';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'ডিস্কে থাকা সোর্স KDBX ফাইলে কোনো পরিবর্তন হয় না।';

  @override
  String get mergeVaultsCloseSourcesTitle => 'মার্জের পর সোর্স ভল্ট বন্ধ করুন';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'গন্তব্যে মার্জ করার পর চালু সেশন থেকে সোর্স ভল্ট সরিয়ে দেয়।';

  @override
  String get mergeVaultsNoDestination => 'নেই';

  @override
  String get mergeVaultsSummaryTitle => 'মার্জের প্রিভিউ';

  @override
  String get mergeVaultsSummaryDestination => 'গন্তব্য:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'সোর্স ভল্ট ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'কিছু বেছে নেওয়া হয়নি';

  @override
  String get mergeVaultsSummaryItems => 'মোট যত আইটেম মার্জ হবে:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCountটি ভল্টে',
      one: '$vaultCountটি ভল্টে',
    );
    String _temp1 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCountটি আইটেম',
      one: '$itemCountটি আইটেম',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'ভল্ট মার্জ নিশ্চিত করুন';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return '$_temp0 \"$vault\"-এ মার্জ করবেন?\n\nবেছে নেওয়া পদ্ধতি অনুযায়ী সব ফোল্ডার কাঠামো ও এন্ট্রি নিরাপদে একসাথে করা হবে।';
  }

  @override
  String get mergeVaultsConfirm => 'এখনই মার্জ করুন';

  @override
  String get mergeVaultsSuccessTitle => 'মার্জ সফল হয়েছে';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return '\"$vault\"-এ মার্জ করা হয়েছে:';
  }

  @override
  String get mergeVaultsStatAdded => 'নতুন এন্ট্রি যোগ হয়েছে';

  @override
  String get mergeVaultsStatUpdated => 'আগের এন্ট্রি আপডেট হয়েছে';

  @override
  String get mergeVaultsStatDuplicates => 'ডুপ্লিকেট সামলানো / বাদ দেওয়া হয়েছে';

  @override
  String get mergeVaultsStatFolders => 'ফোল্ডার তৈরি হয়েছে';

  @override
  String get mergeVaultsFailedTitle => 'মার্জ করা যায়নি';

  @override
  String get mergeVaultsFailedMessage => 'মার্জ করার সময় একটি সমস্যা হয়েছে।';

  @override
  String get destinationPickerTitle => 'সেভ করার গন্তব্য বেছে নিন';

  @override
  String get destinationPickerFolderName => 'ফোল্ডারের নাম';

  @override
  String get destinationPickerNewFolder => 'নতুন ফোল্ডার';

  @override
  String get destinationPickerSubtitle => 'গন্তব্য ভল্ট ও ফোল্ডার বেছে নিন';

  @override
  String get destinationPickerConfirm => 'গন্তব্য নিশ্চিত করুন';

  @override
  String get destinationPickerRootFolder => 'রুট ফোল্ডার';

  @override
  String get destinationPickerSavedIn => 'যেখানে সেভ হবে';

  @override
  String get destinationPickerChange => 'বদলান';

  @override
  String get exportOptionsVaultEmpty =>
      'এই ভল্টে এক্সপোর্ট করার মতো কোনো এন্ট্রি নেই।';

  @override
  String get exportOptionsNoFolder => 'এক্সপোর্ট করতে একটি ফোল্ডার বেছে নিন।';

  @override
  String get exportOptionsFolderEmpty =>
      'বেছে নেওয়া ফোল্ডারে এক্সপোর্ট করার মতো কোনো এন্ট্রি নেই।';

  @override
  String get exportOptionsNoEntries =>
      'এক্সপোর্ট করতে অন্তত একটি এন্ট্রি বেছে নিন।';

  @override
  String get exportOptionsNoCredentials =>
      'এক্সপোর্ট করা KDBX ভল্টের জন্য একটি মাস্টার পাসওয়ার্ড সেট করুন বা কী ফাইল কনফিগার করুন।';

  @override
  String get exportOptionsPasswordMismatch =>
      'এক্সপোর্টের মাস্টার পাসওয়ার্ড ও নিশ্চিতকরণের পাসওয়ার্ড মিলছে না।';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'এনক্রিপ্ট না করা এক্সপোর্টের অনুমতি দিতে \"$vault\"-এর মাস্টার পাসওয়ার্ড লিখুন।';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return '\"$vault\"-এর মাস্টার পাসওয়ার্ড ভুল।';
  }

  @override
  String get exportOptionsSubtitle =>
      'কী কী এক্সপোর্ট হবে ও এক্সপোর্টের নিরাপত্তা ঠিক করুন';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return 'খোলা সব ভল্ট ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভল্ট',
      one: '$countটি ভল্ট',
    );
    return 'খোলা সব ভল্ট ($_temp0 • $selectedCountটি বেছে নেওয়া)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault ($countটি বেছে নেওয়া)';
  }

  @override
  String get exportOptionsScopeHeader => 'কী এক্সপোর্ট করবেন';

  @override
  String get exportOptionsScopeAllVaults => 'সব ভল্ট';

  @override
  String get exportOptionsScopeEntireVault => 'পুরো ভল্ট';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'ফোল্ডার ও সাবফোল্ডার';

  @override
  String get exportOptionsScopeSelected => 'বেছে নেওয়া';

  @override
  String exportOptionsChosenCount(int count) {
    return '$countটি বেছে নেওয়া';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'এন্ট্রি';

  @override
  String get exportOptionsSearchHint => 'এন্ট্রি সার্চ করুন...';

  @override
  String get exportOptionsNoResults => 'কোনো এন্ট্রি পাওয়া যায়নি';

  @override
  String get exportOptionsUntitled => 'শিরোনামহীন';

  @override
  String get exportOptionsUnencryptedTitle => 'এই ফাইল এনক্রিপ্ট করা হবে না';

  @override
  String get exportOptionsUnencryptedCsv =>
      'CSV ফাইল একেবারেই এনক্রিপ্ট করা থাকে না। সব ইউজারনেম, পাসওয়ার্ড ও 2FA সিক্রেট প্লেইন টেক্সট হিসেবে সেভ হবে, যা যেকোনো অ্যাপ পড়তে পারে।';

  @override
  String get exportOptionsUnencryptedJson =>
      'JSON এক্সপোর্ট এনক্রিপ্ট না করা প্লেইন টেক্সট হিসেবে সেভ হয়। এই ফাইল শুধু নিরাপদ অফলাইন স্টোরেজে রাখুন।';

  @override
  String get exportOptionsConfirmHeader =>
      'আপনার মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return '\"$vault\"-এর মাস্টার পাসওয়ার্ড';
  }

  @override
  String get exportOptionsNewPasswordHeader => 'এক্সপোর্ট করা ফাইলের পাসওয়ার্ড';

  @override
  String get exportOptionsNewPasswordHint =>
      'এক্সপোর্ট করা KDBX ডেটাবেস এনক্রিপ্ট করতে একটি নতুন মাস্টার পাসওয়ার্ড তৈরি করুন। না ভেবে কখনও পুরোনো পাসওয়ার্ড আবার ব্যবহার করবেন না।';

  @override
  String get exportOptionsNewPasswordLabel =>
      'এক্সপোর্টের নতুন মাস্টার পাসওয়ার্ড';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'এক্সপোর্টের মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get exportOptionsShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get exportOptionsHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get onboardingFactOffline => '100% অফলাইন ও ব্যক্তিগত';

  @override
  String get onboardingFactStandard => 'উন্মুক্ত KDBX 4.0 স্ট্যান্ডার্ড';

  @override
  String get onboardingWelcome => 'KeyNest-এ স্বাগতম';

  @override
  String get onboardingIntro =>
      'KeePass ভল্টের জন্য লোকাল-ফার্স্ট পাসওয়ার্ড ম্যানেজার। আপনার ডেটা আপনার নিয়ন্ত্রণে থাকা একটি ফাইলেই থাকে।';

  @override
  String get onboardingSetupHeader => 'আপনার ভল্ট সেট আপ করুন';

  @override
  String get onboardingCreateVault => 'নতুন ভল্ট তৈরি করুন';

  @override
  String get onboardingCreateSubtitleComputer =>
      'এই কম্পিউটারে এনক্রিপ্ট করা নতুন ডেটাবেস';

  @override
  String get onboardingCreateSubtitleDevice =>
      'এই ডিভাইসে এনক্রিপ্ট করা নতুন ডেটাবেস';

  @override
  String get onboardingOpenVault => 'আগের ভল্ট খুলুন';

  @override
  String get onboardingOpenVaultSubtitle =>
      'এই ডিভাইস বা ক্লাউড স্টোরেজ থেকে একটি .kdbx ফাইল';

  @override
  String get onboardingCompatibility =>
      'KeePass, KeePassXC ও অন্যান্য KDBX 4.0 অ্যাপের সাথে কাজ করে।';

  @override
  String get supportBrowserError => 'ব্রাউজার খোলা যায়নি।';

  @override
  String get supportContactTitle => 'সাপোর্টে যোগাযোগ করুন';

  @override
  String get supportContactMessage =>
      'কোনো ডিফল্ট ইমেইল অ্যাপ পাওয়া যায়নি। সরাসরি এই ঠিকানায় যোগাযোগ করতে পারেন:';

  @override
  String get supportCopyEmailTooltip => 'ইমেইল কপি করুন';

  @override
  String get supportEmailCopied => 'সাপোর্টের ইমেইল ক্লিপবোর্ডে কপি করা হয়েছে।';

  @override
  String get supportCopyAddress => 'ঠিকানা কপি করুন';

  @override
  String get supportLogsEmailPrompt =>
      'গোপন তথ্য বাদ দেওয়া ডায়াগনস্টিক লগ অ্যাটাচ করা আছে।\nযে সমস্যা বা আচরণ দেখেছেন তা নিচে লিখুন:';

  @override
  String get supportLogsEmailOpened =>
      'ডায়াগনস্টিক লগ অ্যাটাচ করে ইমেইল লেখার স্ক্রিন খোলা হয়েছে।';

  @override
  String get supportLogsTitle => 'ডায়াগনস্টিক লগ প্রস্তুত';

  @override
  String get supportLogsMessage =>
      'ডায়াগনস্টিক লগ থেকে গোপন তথ্য বাদ দেওয়া হয়েছে (সব সিক্রেট ও পাসওয়ার্ড ঢেকে দেওয়া হয়েছে)। লগ কপি করতে পারেন বা সাপোর্টে ইমেইল করতে পারেন:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'সেভ করা ফাইল: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated =>
      '[...প্রিভিউতে ছোট করে দেখানো হয়েছে...]';

  @override
  String get supportCopyLogs => 'লগ কপি করুন';

  @override
  String get supportLogsCopied =>
      'গোপন তথ্য বাদ দেওয়া ডায়াগনস্টিক লগ ক্লিপবোর্ডে কপি করা হয়েছে।';

  @override
  String get supportSendEmail => 'ইমেইলে পাঠান';

  @override
  String get supportEmailClientError =>
      'ইমেইল অ্যাপ খোলা যায়নি। লগ ক্লিপবোর্ডে কপি করা হয়েছে।';

  @override
  String get manageCategoriesTitle => 'ক্যাটাগরি ম্যানেজ করুন';

  @override
  String manageCategoriesCreated(String name) {
    return '\"$name\" ক্যাটাগরি তৈরি করা হয়েছে।';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return '\"$name\" ক্যাটাগরি আপডেট করা হয়েছে।';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return '\"$name\" মুছবেন?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return 'এই ক্যাটাগরিতে এখন $_temp0 আছে।\n\nকোনো ক্রেডেনশিয়াল যাতে না হারায়, সেজন্য আইটেমগুলো নিজে থেকেই \"$targetCategory\" ক্যাটাগরিতে চলে যাবে।';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'আপনি কি সত্যিই এই কাস্টম ক্যাটাগরি মুছতে চান?';

  @override
  String get manageCategoriesMoveAndDelete => 'মুভ করে মুছুন';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '\"$name\" ক্যাটাগরি মোছা হয়েছে। $_temp0 $targetCategory-এ মুভ করা হয়েছে।';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return '\"$name\" ক্যাটাগরি মোছা হয়েছে।';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'কোনো ভল্ট খোলা নেই';

  @override
  String get manageCategoriesNoVaultMessage =>
      'ক্যাটাগরি ম্যানেজ করতে একটি ভল্ট খুলুন বা আনলক করুন।';

  @override
  String get manageCategoriesSortByName => 'নাম অনুযায়ী সাজান';

  @override
  String get manageCategoriesSortByItemCount => 'আইটেমের সংখ্যা অনুযায়ী সাজান';

  @override
  String get manageCategoriesNewCategory => 'নতুন ক্যাটাগরি';

  @override
  String get manageCategoriesSearchHint => 'ক্যাটাগরি সার্চ করুন...';

  @override
  String get manageCategoriesFilterAll => 'সব';

  @override
  String get manageCategoriesFilterCustom => 'কাস্টম';

  @override
  String get manageCategoriesFilterDefault => 'ডিফল্ট';

  @override
  String get manageCategoriesFilterWithItems => 'আইটেম আছে';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return '$categoryCountটি ক্যাটাগরি, $customCountটি কাস্টম, $itemCountটি আইটেম';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return '\"$query\"-এর সাথে মেলে এমন কোনো ক্যাটাগরি নেই';
  }

  @override
  String get manageCategoriesNoneInFilter => 'এই ফিল্টারে কোনো ক্যাটাগরি নেই';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম, কাস্টম',
      one: '$countটি আইটেম, কাস্টম',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'ক্যাটাগরি এডিট করুন';

  @override
  String get manageCategoriesDeleteCategory => 'ক্যাটাগরি মুছুন';

  @override
  String categoryDetailMovedItem(String category) {
    return 'আইটেমটি \"$category\"-এ মুভ করা হয়েছে।';
  }

  @override
  String get categoryDetailAddItem => 'আইটেম যোগ করুন';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ক্রেডেনশিয়াল আছে',
      one: '$countটি ক্রেডেনশিয়াল আছে',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'এই ক্যাটাগরিতে কোনো আইটেম নেই';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'ভল্ট গুছিয়ে রাখতে \"$category\"-এ আইটেম যোগ করুন।';
  }

  @override
  String get categoryDetailAddFirstItem => 'প্রথম আইটেম যোগ করুন';

  @override
  String get categoryDetailUntitled => 'শিরোনামহীন';

  @override
  String get categoryDetailOpenDetails => 'বিস্তারিত খুলুন';

  @override
  String get categoryDetailMoveToCategory => 'ক্যাটাগরিতে মুভ করুন';

  @override
  String get categoryDetailRemoveFromCategory => 'ক্যাটাগরি থেকে সরান';

  @override
  String get recentlyDeletedTitle => 'সম্প্রতি মোছা';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'ট্র্যাশ খালি করবেন?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেমের সবগুলো',
      one: '$countটি আইটেম',
    );
    return '$_temp0 স্থায়ীভাবে মুছবেন? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'ট্র্যাশ খালি করুন';

  @override
  String get recentlyDeletedTrashEmptied =>
      'ট্র্যাশ স্থায়ীভাবে খালি করা হয়েছে।';

  @override
  String get recentlyDeletedEmptyButton => 'খালি করুন';

  @override
  String get recentlyDeletedPlaceholderTitle => 'ট্র্যাশ খালি';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'মোছা আইটেম এখানে থাকে, যতক্ষণ না আপনি সেগুলো একেবারে সরিয়ে দেন।';

  @override
  String get recentlyDeletedRestored => 'ক্রেডেনশিয়াল ফিরিয়ে আনা হয়েছে!';

  @override
  String get recentlyDeletedDeleteTitle => 'স্থায়ীভাবে মুছবেন?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return '\"$title\" স্থায়ীভাবে মুছবেন? এটি আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String get recentlyDeletedItemDeleted => 'আইটেম স্থায়ীভাবে মোছা হয়েছে।';

  @override
  String get archivedTitle => 'আর্কাইভ করা';

  @override
  String get archivedEmptyTitle => 'আর্কাইভ করা কোনো আইটেম নেই';

  @override
  String get archivedEmptyMessage =>
      'ভল্ট গুছিয়ে রাখতে যেসব আইটেম আর ব্যবহার করেন না সেগুলো আর্কাইভ করুন।';

  @override
  String get archivedUnarchived => 'ক্রেডেনশিয়াল আনআর্কাইভ করা হয়েছে!';

  @override
  String get archivedUnarchiveAction => 'আনআর্কাইভ করুন';

  @override
  String get receiveItemTitle => 'আইটেম নিন';

  @override
  String get receiveItemDescription =>
      'অন্য একটি KeyNest ডিভাইসের QR কোড স্ক্যান করুন অথবা শেয়ার করা ক্রেডেনশিয়ালের কোড পেস্ট করুন।';

  @override
  String get receiveItemPasteLabel => 'অথবা শেয়ার কোড পেস্ট করুন';

  @override
  String get receiveItemImportButton => 'কোড ইমপোর্ট করুন';

  @override
  String get receiveItemErrorEmpty =>
      'আগে একটি QR কোড স্ক্যান করুন বা শেয়ার কোড পেস্ট করুন।';

  @override
  String get receiveItemErrorNoVault =>
      'আনলক করা কোনো ভল্ট খোলা নেই। আগে একটি ভল্ট আনলক করুন।';

  @override
  String get receiveItemErrorInvalidOtp =>
      'otpauth:// URI সঠিক নয় বা সাপোর্ট করা হয় না (শুধু সময়ভিত্তিক TOTP সাপোর্ট করা হয়)।';

  @override
  String get receiveItemErrorMalformedLink =>
      'keynest://share লিঙ্কের ফরম্যাট ভুল।';

  @override
  String get receiveItemErrorNoData =>
      'keynest://share লিঙ্কে কোনো ক্রেডেনশিয়াল ডেটা নেই।';

  @override
  String get receiveItemErrorUnrecognized =>
      'শেয়ার করা ডেটা চেনা যায়নি। যেসব ফরম্যাট সাপোর্ট করা হয়: keynest://share/..., otpauth://totp/... বা JSON।';

  @override
  String get receiveItemErrorCredentialImport =>
      'শেয়ার করা ক্রেডেনশিয়াল ইমপোর্ট করা যায়নি।';

  @override
  String receiveItemErrorImport(String error) {
    return 'শেয়ার করা আইটেম ইমপোর্ট করা যায়নি: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return '2FA আইটেম \"$title\" ইমপোর্ট করা হয়েছে।';
  }

  @override
  String get receiveItemImported => 'শেয়ার করা ক্রেডেনশিয়াল ইমপোর্ট করা হয়েছে।';

  @override
  String get homeTabSecrets => 'সিক্রেট';

  @override
  String get homeTabRecords => 'রেকর্ড';

  @override
  String get homeTabCards => 'কার্ড';

  @override
  String get homeTabNotes => 'নোট';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'আইটেম যোগ করুন';

  @override
  String get homeSwitchVault => 'ভল্ট বদলান';

  @override
  String get homeManageVaults => 'ভল্ট ম্যানেজ করুন';

  @override
  String get homeLockVault => 'ভল্ট লক করুন';

  @override
  String get mainAllVaults => 'সব ভল্ট';

  @override
  String mainSearchVaultHint(String vault) {
    return '$vault-এ সার্চ করুন';
  }

  @override
  String get mainSearchAllVaultsHint => 'সব ভল্টে সার্চ করুন';

  @override
  String get mainForward => 'সামনে যান';

  @override
  String get mainNewItem => 'নতুন আইটেম';

  @override
  String get mainNewItemShortcut => 'নতুন আইটেম (Ctrl+N)';

  @override
  String get mainNewItemButton => 'নতুন আইটেম';

  @override
  String get mainMoreActions => 'আরও কাজ';

  @override
  String get mainFilterByCategory => 'ক্যাটাগরি দিয়ে ফিল্টার করুন';

  @override
  String get mainShowAllItems => 'সব আইটেম দেখান';

  @override
  String get mainShowFavoritesOnly => 'শুধু পছন্দের আইটেম দেখান';

  @override
  String get mainClearFilter => 'ফিল্টার সাফ করুন';

  @override
  String get mainSortEntriesBy => 'এন্ট্রি যেভাবে সাজাবেন';

  @override
  String get mainEmptyAddRecord => 'রেকর্ড যোগ করুন';

  @override
  String get mainEmptyAddCard => 'কার্ড যোগ করুন';

  @override
  String get mainEmptyAddNote => 'নোট যোগ করুন';

  @override
  String get mainEmptyAdd2fa => '2FA কোড যোগ করুন';

  @override
  String get mainEmptySelectRecord =>
      'বিস্তারিত দেখতে বা এডিট করতে তালিকা থেকে একটি রেকর্ড বেছে নিন';

  @override
  String get mainEmptySelectCard =>
      'বিস্তারিত দেখতে বা এডিট করতে তালিকা থেকে একটি কার্ড বেছে নিন';

  @override
  String get mainEmptySelectNote =>
      'বিস্তারিত দেখতে বা এডিট করতে তালিকা থেকে একটি নোট বেছে নিন';

  @override
  String get mainEmptySelect2fa =>
      'বিস্তারিত দেখতে বা এডিট করতে তালিকা থেকে একটি 2FA অ্যাকাউন্ট বেছে নিন';

  @override
  String get mainEmptySelectItem =>
      'বিস্তারিত দেখতে বা এডিট করতে তালিকা থেকে একটি আইটেম বেছে নিন';

  @override
  String get mainClearSearch => 'সার্চ সাফ করুন';

  @override
  String get navRailTooltipSecrets => 'সিক্রেট / পাসওয়ার্ড (Ctrl+1)';

  @override
  String get navRailTooltipRecords => 'ব্যক্তিগত রেকর্ড ও আইডি (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'পেমেন্ট কার্ড (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'এনক্রিপ্ট করা নোট (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'অথেনটিকেটর কোড (Ctrl+5)';

  @override
  String get navRailFolders => 'ফোল্ডার';

  @override
  String get navRailVaults => 'ভল্ট';

  @override
  String get navRailLock => 'লক করুন';

  @override
  String get topChipsSortNameAscending => 'সাজান: A-Z';

  @override
  String get topChipsSortNameDescending => 'সাজান: Z-A';

  @override
  String get topChipsSortModified => 'সাজান: পরিবর্তন';

  @override
  String get topChipsSortCreated => 'সাজান: তৈরি';

  @override
  String get topChipsSelectVault => 'ভল্ট বেছে নিন';

  @override
  String get topChipsSelectVaultSubtitle => 'সক্রিয় ডেটাবেস বদলান বা সব দেখুন';

  @override
  String get topChipsAllVaultItems => 'সব ভল্টের আইটেম';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'খোলা সব ভল্টের আইটেম দেখায় ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'ভল্টের আইটেম সাজান';

  @override
  String get topChipsSortByTitleAscending => 'শিরোনাম (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'বর্ণানুক্রমে';

  @override
  String get topChipsSortByTitleDescending => 'শিরোনাম (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle => 'উল্টো বর্ণানুক্রমে';

  @override
  String get topChipsSortByDateModified => 'পরিবর্তনের তারিখ';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'সম্প্রতি আপডেট করা আইটেম আগে';

  @override
  String get topChipsSortByDateCreated => 'তৈরির তারিখ';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'নতুন আইটেম আগে';

  @override
  String get topChipsFavorites => 'পছন্দের';

  @override
  String get topChipsClearCategory => 'ক্যাটাগরি সাফ করুন';

  @override
  String get headerFoldersAndGroups => 'ফোল্ডার ও গ্রুপ';

  @override
  String get searchBarHint => 'ভল্টে সার্চ করুন...';

  @override
  String get searchBarSortItems => 'আইটেম সাজান';

  @override
  String get searchBarListView => 'তালিকা ভিউ';

  @override
  String get searchBarGridView => 'গ্রিড ভিউ';

  @override
  String get categoryPickerFilterTitle => 'ক্যাটাগরি দিয়ে ফিল্টার করুন';

  @override
  String get categoryPickerChooseTitle => 'একটি ক্যাটাগরি বেছে নিন';

  @override
  String get categoryPickerAll => 'সব';

  @override
  String get categoryEditorNewTitle => 'নতুন কাস্টম ক্যাটাগরি';

  @override
  String get categoryEditorName => 'ক্যাটাগরির নাম';

  @override
  String get categoryEditorEditing => 'ক্যাটাগরি এডিট করা হচ্ছে';

  @override
  String get categoryEditorPreview => 'লাইভ প্রিভিউ';

  @override
  String get categoryEditorBuiltInHelp =>
      'বিল্ট-ইন ক্যাটাগরির নাম বদলানো যায় না';

  @override
  String get categoryEditorNameHint => 'যেমন গেমিং, ক্রিপ্টো, ট্যাক্স';

  @override
  String get categoryEditorColor => 'ক্যাটাগরির রং';

  @override
  String get categoryEditorIcon => 'ক্যাটাগরির আইকন';

  @override
  String get categoryEditorNameMissing => 'একটি নাম লিখুন';

  @override
  String get categoryEditorNameTaken => 'এই ক্যাটাগরি আগে থেকেই আছে';

  @override
  String get categoryEditorSaveChanges => 'পরিবর্তন সেভ করুন';

  @override
  String get categoryEditorCreate => 'ক্যাটাগরি তৈরি করুন';

  @override
  String get duplicateWarningUntitled => 'শিরোনামহীন আইটেম';

  @override
  String get duplicateWarningTitle => 'সম্ভাব্য ডুপ্লিকেট';

  @override
  String get duplicateWarningSubtitle =>
      'একই তথ্যের একটি এন্ট্রি আগে থেকেই আছে';

  @override
  String duplicateWarningUsername(String username) {
    return 'ইউজারনেম: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'আগের এন্ট্রি খুলুন';

  @override
  String get duplicateWarningSaveAnyway => 'তবুও নতুন আইটেম হিসেবে সেভ করুন';

  @override
  String get duplicateWarningKeepEditing => 'এডিট চালিয়ে যান';

  @override
  String get emptyStateAddPassword => 'পাসওয়ার্ড যোগ করুন';

  @override
  String get emptyStateAddRecord => 'রেকর্ড যোগ করুন';

  @override
  String get emptyStateAddCard => 'কার্ড যোগ করুন';

  @override
  String get emptyStateAddNote => 'নোট যোগ করুন';

  @override
  String get emptyStateAdd2fa => '2FA অ্যাকাউন্ট যোগ করুন';

  @override
  String get emptyStateDesktopSubtitle => 'আইটেম যোগ করলে এখানে দেখা যাবে';

  @override
  String get emptyStateNoItems => 'কোনো আইটেম নেই';

  @override
  String get emptyStateItemsTitle => 'আপনার ভল্ট খালি';

  @override
  String get emptyStateItemsSubtitle =>
      'একটি পাসওয়ার্ড সেভ করলে এখানে দেখা যাবে।';

  @override
  String get emptyStateNoRecords => 'কোনো রেকর্ড নেই';

  @override
  String get emptyStateRecordsTitle => 'এখনও কোনো রেকর্ড নেই';

  @override
  String get emptyStateRecordsSubtitle =>
      'পাসপোর্ট, লাইসেন্স, ব্যাংক অ্যাকাউন্ট ও মেম্বারশিপ।';

  @override
  String get emptyStateNoCards => 'কোনো কার্ড নেই';

  @override
  String get emptyStateCardsTitle => 'আপনার ওয়ালেট, সুরক্ষিত';

  @override
  String get emptyStateCardsSubtitle =>
      'কেনাকাটার সময় ব্যবহারের জন্য ক্রেডিট বা ডেবিট কার্ড সেভ করুন।';

  @override
  String get emptyStateNoNotes => 'কোনো নোট নেই';

  @override
  String get emptyStateNotesTitle => 'আপনার নোটের নিরাপদ জায়গা';

  @override
  String get emptyStateNotesSubtitle =>
      'রিকভারি কোড, দরজার কোড, যেকোনো ব্যক্তিগত তথ্য।';

  @override
  String get emptyStateNo2fa => 'কোনো 2FA অ্যাকাউন্ট নেই';

  @override
  String get emptyState2faTitle => 'এখনও কোনো 2FA অ্যাকাউন্ট নেই';

  @override
  String get emptyState2faSubtitle =>
      'এখানে সাইন-ইন কোড পেতে QR কোড স্ক্যান করুন বা কী লিখুন।';

  @override
  String get popupMenuDismiss => 'বন্ধ করুন';

  @override
  String get totpTileLabel => 'ওয়ান টাইম পাসওয়ার্ড';

  @override
  String get totpTileReveal => 'TOTP দেখান';

  @override
  String get totpTileHide => 'TOTP লুকান';

  @override
  String get totpTileDeleteField => 'ফিল্ড মুছুন';

  @override
  String duplicatesScanFailed(String error) {
    return 'স্ক্যান করা যায়নি: $error';
  }

  @override
  String get duplicatesDeleteTitle => 'ডুপ্লিকেট মুছবেন?';

  @override
  String duplicatesDeleteBody(String title) {
    return '\"$title\" রিসাইকেল বিনে পাঠাবেন?';
  }

  @override
  String get duplicatesItemFallback => 'আইটেম';

  @override
  String get duplicatesMoveToTrash => 'ট্র্যাশে পাঠান';

  @override
  String get duplicatesMovedToTrash => 'ডুপ্লিকেট ট্র্যাশে পাঠানো হয়েছে';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'ডুপ্লিকেট মোছা যায়নি: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ডুপ্লিকেট মুছবেন?',
      one: '$countটি ডুপ্লিকেট মুছবেন?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বেছে নেওয়া $countটি ডুপ্লিকেট আইটেম রিসাইকেল বিনে পাঠাবেন?',
      one: 'বেছে নেওয়া $countটি ডুপ্লিকেট আইটেম রিসাইকেল বিনে পাঠাবেন?',
    );
    return '$_temp0\n\nমূল ক্রেডেনশিয়াল সম্পূর্ণ নিরাপদ ও অপরিবর্তিত থাকবে।';
  }

  @override
  String get duplicatesBatchAction => 'ডুপ্লিকেট মুছুন';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ডুপ্লিকেট ট্র্যাশে পাঠানো হয়েছে',
      one: '$countটি ডুপ্লিকেট ট্র্যাশে পাঠানো হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'ডুপ্লিকেটগুলো মোছা যায়নি: $error';
  }

  @override
  String get duplicatesMergeTitle => 'আইটেম মার্জ করবেন?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return '\"$duplicate\"-কে \"$primary\"-এর সাথে মার্জ করুন। আলাদা নোট ও কাস্টম ফিল্ড মূল আইটেমে কপি করা হবে এবং ডুপ্লিকেটটি ট্র্যাশে পাঠানো হবে।';
  }

  @override
  String get duplicatesDuplicateFallback => 'ডুপ্লিকেট';

  @override
  String get duplicatesPrimaryFallback => 'মূল';

  @override
  String get duplicatesMergeAction => 'আইটেম মার্জ করুন';

  @override
  String get duplicatesMerged => 'মার্জ করা হয়েছে!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'মার্জ করা যায়নি: $error';
  }

  @override
  String get duplicatesTitle => 'ডুপ্লিকেট খুঁজুন';

  @override
  String get duplicatesNoVault => 'কোনো সক্রিয় ভল্ট খোলা নেই।';

  @override
  String duplicatesVaultFallback(int number) {
    return 'ভল্ট $number';
  }

  @override
  String get duplicatesDeleteAll => 'সব ডুপ্লিকেট মুছুন';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ডুপ্লিকেটের সবগুলো মুছবেন?',
      one: '$countটি ডুপ্লিকেট মুছবেন?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return '$countটি বেছে নেওয়া';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'বেছে নেওয়াগুলো মুছুন ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বেছে নেওয়া $countটি ডুপ্লিকেট মুছবেন?',
      one: 'বেছে নেওয়া $countটি ডুপ্লিকেট মুছবেন?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'ভল্টে ডুপ্লিকেট খোঁজা হচ্ছে ($percent%)...';
  }

  @override
  String get duplicatesScanning => 'ভল্টে ডুপ্লিকেট খোঁজা হচ্ছে...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other:
          'ডুপ্লিকেটের $groupCountটি গ্রুপ (মোট $duplicateCountটি ডুপ্লিকেট)',
      one: 'ডুপ্লিকেটের $groupCountটি গ্রুপ (মোট $duplicateCountটি ডুপ্লিকেট)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'একসাথে কয়েকটি সরাতে ডুপ্লিকেট বেছে নিন, অথবা মূল এন্ট্রি রেখে সব ডুপ্লিকেট একবারে মুছুন।';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'সব ডুপ্লিকেট মুছুন ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'কোনো ডুপ্লিকেট পাওয়া যায়নি';

  @override
  String get duplicatesEmptyMessage =>
      'এই ভল্টের প্রতিটি এন্ট্রির লগইন ও ওয়েবসাইট আলাদা।';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'ডুপ্লিকেট মুছুন';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ডুপ্লিকেট',
      one: '$countটি ডুপ্লিকেট',
    );
    return 'গ্রুপের $_temp0 মুছবেন?';
  }

  @override
  String get duplicatesPrimaryKept => 'মূল (রাখা হবে)';

  @override
  String get duplicatesViewPrimary => 'মূল আইটেম দেখুন';

  @override
  String get duplicatesMergeIntoPrimary => 'মূল আইটেমে মার্জ করুন';

  @override
  String get duplicatesDeleteTooltip => 'ডুপ্লিকেট মুছুন';

  @override
  String get vaultHealthNoPassword => 'পাসওয়ার্ড নেই';

  @override
  String get vaultHealthVeryWeak => 'খুব দুর্বল';

  @override
  String get vaultHealthWeak => 'দুর্বল';

  @override
  String get vaultHealthFair => 'মোটামুটি';

  @override
  String get vaultHealthRatingStrong => 'ভালো অবস্থা';

  @override
  String get vaultHealthRatingModerate => 'মাঝারি অবস্থা';

  @override
  String get vaultHealthRatingAttention => 'মনোযোগ দরকার';

  @override
  String get vaultHealthRatingAction => 'ব্যবস্থা নেওয়া উচিত';

  @override
  String get vaultHealthTitle => 'ভল্ট হেলথের সারসংক্ষেপ';

  @override
  String get vaultHealthRescan => 'ভল্ট আবার স্ক্যান করুন';

  @override
  String get vaultHealthNoVaultTitle => 'কোনো ভল্ট খোলা নেই।';

  @override
  String get vaultHealthNoVaultMessage =>
      'পাসওয়ার্ড, কোড ও কার্ড যাচাই করতে একটি ভল্ট খুলুন।';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'ভল্টের নিরাপত্তা বিশ্লেষণ করা হচ্ছে ($percent%)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'কোনো ডেটা নেই';

  @override
  String get vaultHealthNoDataMessage =>
      'ভল্ট আবার যাচাই করতে ওপরের বোতামটি ব্যবহার করুন।';

  @override
  String get vaultHealthWeakTitle => 'দুর্বল পাসওয়ার্ড';

  @override
  String get vaultHealthWeakNone => 'সব পাসওয়ার্ড যথেষ্ট শক্তিশালী';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পাসওয়ার্ড সহজেই অনুমান করা যায়',
      one: '$countটি পাসওয়ার্ড সহজেই অনুমান করা যায়',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'ইউজারনেম নেই';

  @override
  String get vaultHealthReusedTitle => 'একাধিকবার ব্যবহার করা পাসওয়ার্ড';

  @override
  String get vaultHealthReusedNone => 'একই পাসওয়ার্ড একাধিক জায়গায় পাওয়া যায়নি';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেট পাসওয়ার্ড',
      one: '$count সেট পাসওয়ার্ড',
    );
    return '$_temp0 একাধিক অ্যাকাউন্টে ব্যবহার করা হয়েছে';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'ডুপ্লিকেট ক্লিনার খুলুন';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'বারবার ব্যবহার ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle => 'টু-ফ্যাক্টর (2FA) নেই';

  @override
  String get vaultHealthMissing2faNone =>
      'সব লগইনে TOTP / 2FA সুরক্ষা চালু আছে';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাকাউন্টে',
      one: '$countটি অ্যাকাউন্টে',
    );
    return '$_temp0 ওয়ান টাইম কোড নেই';
  }

  @override
  String get vaultHealthNo2faBadge => '2FA নেই';

  @override
  String get vaultHealthExpiredTitle => 'মেয়াদ শেষ হওয়া পেমেন্ট কার্ড';

  @override
  String get vaultHealthExpiredNone =>
      'মেয়াদ শেষ হওয়া কোনো ক্রেডিট বা ডেবিট কার্ড নেই';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কার্ডের মেয়াদ শেষ হয়ে গেছে',
      one: '$countটি কার্ডের মেয়াদ শেষ হয়ে গেছে',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'পেমেন্ট কার্ড';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • মেয়াদ: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'মেয়াদ: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'মেয়াদ শেষ';

  @override
  String vaultHealthNoIssues(int total) {
    return '$totalটি আইটেমে নিরাপত্তার কোনো সমস্যা পাওয়া যায়নি।';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$totalটি আইটেমের মধ্যে $countটিতে মনোযোগ দরকার।',
      one: '$totalটি আইটেমের মধ্যে $countটিতে মনোযোগ দরকার।',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'গুটিয়ে নিন';

  @override
  String get vaultHealthExpand => 'বড় করুন';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি',
      one: '$countটি এন্ট্রি',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'কার্ড সার্চ করুন...';

  @override
  String get cardsTabCredit => 'ক্রেডিট';

  @override
  String get cardsTabDebit => 'ডেবিট';

  @override
  String cardsTabNoMatch(String query) {
    return '\"$query\"-এর সাথে মেলে এমন কোনো কার্ড পাওয়া যায়নি';
  }

  @override
  String get cardsTabNoFavorites => 'পছন্দের কোনো কার্ড পাওয়া যায়নি';

  @override
  String get cardsTabNoCards => 'কোনো কার্ড পাওয়া যায়নি';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি কার্ড',
      one: '$countটি কার্ড',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'নোট সার্চ করুন...';

  @override
  String notesTabNoMatch(String query) {
    return '\"$query\"-এর সাথে মেলে এমন কোনো নোট পাওয়া যায়নি';
  }

  @override
  String get notesTabNoFavorites => 'পছন্দের কোনো নোট পাওয়া যায়নি';

  @override
  String get notesTabNoNotes => 'কোনো নোট পাওয়া যায়নি';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি নোট',
      one: '$countটি নোট',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'শিরোনামহীন নোট';

  @override
  String get notesTabNoContent => 'কিছু লেখা নেই';

  @override
  String get recordsTabSearchHint => 'রেকর্ড সার্চ করুন...';

  @override
  String recordsTabNoMatch(String query) {
    return '\"$query\"-এর জন্য কোনো রেকর্ড পাওয়া যায়নি';
  }

  @override
  String get recordsTabNoFavorites => 'পছন্দের কোনো রেকর্ড পাওয়া যায়নি';

  @override
  String get recordsTabNoRecords => 'কোনো রেকর্ড পাওয়া যায়নি';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রেকর্ড',
      one: '$countটি রেকর্ড',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'টু-ফ্যাক্টর অ্যাকাউন্ট যোগ করুন';

  @override
  String get authenticatorScanSubtitle =>
      'স্ট্যান্ডার্ড TOTP QR কোড স্ক্যান করুন';

  @override
  String get authenticatorEnterManually => 'নিজে কী লিখুন';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'সিক্রেট কী ও অ্যাকাউন্টের তথ্য লিখুন';

  @override
  String get authenticatorScanTitle => 'TOTP QR কোড স্ক্যান করুন';

  @override
  String get authenticatorInvalidQrCode =>
      'এটি সঠিক TOTP QR কোড নয়। ফ্রেমের ভেতরে একটি TOTP QR কোড ধরুন।';

  @override
  String get authenticatorScanNotParsed =>
      'স্ক্যান করা কোডটি পুরোপুরি পড়া যায়নি। আপনি নিজে ফিল্ডগুলো এডিট করতে পারেন।';

  @override
  String get authenticatorSearchHint => '2FA অ্যাকাউন্ট সার্চ করুন...';

  @override
  String get authenticatorAddAccount => 'অ্যাকাউন্ট যোগ করুন';

  @override
  String authenticatorNoMatch(String query) {
    return '\"$query\"-এর জন্য কোনো 2FA অ্যাকাউন্ট পাওয়া যায়নি';
  }

  @override
  String get authenticatorNoFavorites =>
      'পছন্দের কোনো 2FA অ্যাকাউন্ট পাওয়া যায়নি';

  @override
  String get authenticatorNoAccounts => 'কোনো 2FA অ্যাকাউন্ট পাওয়া যায়নি';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাকাউন্ট',
      one: '$countটি অ্যাকাউন্ট',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => '2FA অ্যাকাউন্ট';

  @override
  String get authenticatorOtpCodeLabel => 'OTP কোড';

  @override
  String get authenticatorViewDetails => 'বিস্তারিত দেখুন';

  @override
  String get authenticatorEditEntry => 'এন্ট্রি এডিট করুন';

  @override
  String get groupListNewGroup => 'নতুন গ্রুপ';

  @override
  String get groupListMoreOptions => 'আরও বিকল্প';

  @override
  String get groupEditFolderIcon => 'ফোল্ডারের চিহ্ন / আইকন';

  @override
  String get groupEditNameRequired => 'ফোল্ডারের নাম দিতে হবে';

  @override
  String get passwordListCopyTo => 'যেখানে কপি করবেন';

  @override
  String get passwordListMoveTo => 'যেখানে মুভ করবেন';

  @override
  String get passwordListFolderFallback => 'ফোল্ডার';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$vault-এর \"$folder\"-এ $countটি আইটেম কপি করা হয়েছে।',
      one: '$vault-এর \"$folder\"-এ $countটি আইটেম কপি করা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'আইটেম কপি করা যায়নি: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$vault-এর \"$folder\"-এ $countটি আইটেম মুভ করা হয়েছে।',
      one: '$vault-এর \"$folder\"-এ $countটি আইটেম মুভ করা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'আইটেম মুভ করা যায়নি: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি স্থায়ীভাবে মুছবেন?',
      one: '$countটি এন্ট্রি স্থায়ীভাবে মুছবেন?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এন্ট্রি মুছবেন?',
      one: '$countটি এন্ট্রি মুছবেন?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আপনি কি সত্যিই বেছে নেওয়া $countটি আইটেম স্থায়ীভাবে মুছতে চান? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।',
      one:
          'আপনি কি সত্যিই বেছে নেওয়া $countটি আইটেম স্থায়ীভাবে মুছতে চান? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আপনি কি সত্যিই বেছে নেওয়া $countটি আইটেম মুছতে চান? এগুলো রিসাইকেল বিনে পাঠানো হবে (রিসাইকেল বিন বন্ধ থাকলে স্থায়ীভাবে মুছে যাবে)।',
      one:
          'আপনি কি সত্যিই বেছে নেওয়া $countটি আইটেম মুছতে চান? এটি রিসাইকেল বিনে পাঠানো হবে (রিসাইকেল বিন বন্ধ থাকলে স্থায়ীভাবে মুছে যাবে)।',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম স্থায়ীভাবে মোছা হয়েছে।',
      one: '$countটি আইটেম স্থায়ীভাবে মোছা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম মোছা হয়েছে।',
      one: '$countটি আইটেম মোছা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'আইটেম মোছা যায়নি: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return '$countটি বেছে নেওয়া';
  }

  @override
  String get passwordListUpOneFolder => 'এক ফোল্ডার ওপরে যান';

  @override
  String get passwordListFolderOptions => 'ফোল্ডারের বিকল্প';

  @override
  String get passwordListRenameFolder => 'ফোল্ডারের নাম বদলান';

  @override
  String get passwordListAddSubfolder => 'সাবফোল্ডার যোগ করুন';

  @override
  String get passwordListDeleteFolder => 'ফোল্ডার মুছুন';

  @override
  String get passwordListFolderName => 'ফোল্ডারের নাম';

  @override
  String passwordListFolderRenamed(String name) {
    return 'ফোল্ডারের নাম বদলে \"$name\" করা হয়েছে।';
  }

  @override
  String get passwordListErrorTitle => 'সমস্যা';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'ফোল্ডারের নাম বদলানো যায়নি: $error';
  }

  @override
  String get passwordListNewSubfolder => 'নতুন সাবফোল্ডার';

  @override
  String get passwordListFolderNameHint => 'যেমন অফিস, ব্যাংকিং, সোশ্যাল';

  @override
  String passwordListSubfolderCreated(String name) {
    return '\"$name\" সাবফোল্ডার তৈরি করা হয়েছে।';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'সাবফোল্ডার তৈরি করা যায়নি: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'ফোল্ডার স্থায়ীভাবে মুছবেন?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return '\"$folder\" ফোল্ডার ও এর সব আইটেম স্থায়ীভাবে মুছবেন?\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return '\"$folder\" ফোল্ডার স্থায়ীভাবে মোছা হয়েছে।';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'ফোল্ডার মোছা যায়নি: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'ফোল্ডার মুছবেন?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return '\"$folder\" ফোল্ডার মুছে এর ভেতরের সবকিছু ট্র্যাশে পাঠাবেন?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return '\"$folder\" ফোল্ডার ট্র্যাশে পাঠানো হয়েছে।';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCountটি এন্ট্রি',
      one: '$entryCountটি এন্ট্রি',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCountটি সাবফোল্ডার',
      one: '$subfolderCountটি সাবফোল্ডার',
    );
    return 'আপনি কি সত্যিই ট্র্যাশের সব আইটেম স্থায়ীভাবে মুছতে চান ($_temp0, $_temp1)?\n\nএই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';
  }

  @override
  String get passwordListTrashEmptied => 'ট্র্যাশ খালি করা হয়েছে।';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'ট্র্যাশ খালি করা যায়নি: $error';
  }

  @override
  String get passwordListFolderEmpty => 'খালি';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCountটি আইটেম',
      one: '$itemCountটি আইটেম',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCountটি সাবফোল্ডার',
      one: '$subfolderCountটি সাবফোল্ডার',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'ট্র্যাশ খালি।';

  @override
  String get passwordListNoMatch => 'মিলে যাওয়া কোনো সিক্রেট পাওয়া যায়নি';

  @override
  String get passwordListFolderIsEmpty => 'এই ফোল্ডার খালি';

  @override
  String get passwordListAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get passwordListSecureNote => 'সুরক্ষিত নোট';

  @override
  String get passwordListAuthenticator => '2FA অথেনটিকেটর';

  @override
  String get passwordListAuthenticatorCode => 'অথেনটিকেটর কোড';

  @override
  String get passwordListRemoveFromFavorites => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get passwordListAddToFavorites => 'পছন্দের তালিকায় যোগ করুন';

  @override
  String get passwordListCopyPassword => 'পাসওয়ার্ড কপি করুন';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'পছন্দের তালিকায় সেভ করা যায়নি: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'ফোল্ডারে মুভ করুন';

  @override
  String get itemDetailDuplicate => 'ডুপ্লিকেট করুন';

  @override
  String get itemDetailHistory => 'ইতিহাস';

  @override
  String itemDetailHistoryCount(int count) {
    return 'ইতিহাস ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return '\"$folder\"-এ রাখা হয়েছে';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return '$vault » $folder-এ \"$title\"-এর ডুপ্লিকেট তৈরি করা হয়েছে';
  }

  @override
  String get itemDetailDiscardTitle => 'পরিবর্তন বাদ দেবেন?';

  @override
  String get itemDetailDiscardAction => 'বাদ দিন';

  @override
  String get itemDetailKeepEditing => 'এডিট চালিয়ে যান';

  @override
  String get itemDetailAttachments => 'অ্যাটাচমেন্ট';

  @override
  String get itemDetailMoreDetails => 'আরও তথ্য';

  @override
  String get itemDetailScanTotpTitle => 'TOTP QR কোড স্ক্যান করুন';

  @override
  String get itemDetailTotpSecretMissing => 'একটি সিক্রেট কী লিখুন';

  @override
  String get itemDetailTotpDigits => 'অঙ্কের সংখ্যা';

  @override
  String get itemDetailTotpAlgorithm => 'অ্যালগরিদম';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (ডিফল্ট)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'অন্য ফোল্ডারে মুভ করুন';

  @override
  String get itemDetailRemoveFavorite => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get itemDetailAddFavorite => 'পছন্দের তালিকায় যোগ করুন';

  @override
  String get itemDetailShowValue => 'মান দেখান';

  @override
  String get itemDetailHideValue => 'মান লুকান';

  @override
  String get itemDetailYes => 'হ্যাঁ';

  @override
  String get itemDetailNo => 'না';

  @override
  String get itemDetailTags => 'ট্যাগ';

  @override
  String itemDetailLastModified(String date) {
    return 'সর্বশেষ পরিবর্তন $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'তৈরি হয়েছে $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'ইতিহাস দেখুন ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'পরিবর্তন সেভ করা হয়েছে';

  @override
  String get entryDetailsFallbackName => 'এন্ট্রি';

  @override
  String get entryDetailsDeleteTitle => 'এন্ট্রি মুছুন';

  @override
  String get entryDetailsDeleteConfirm =>
      'আপনি কি সত্যিই এই এন্ট্রি মুছতে চান?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'আপনি কি সত্যিই এই এন্ট্রি স্থায়ীভাবে মুছতে চান? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String get entryDetailsDeletedPermanently => 'এন্ট্রি স্থায়ীভাবে মোছা হয়েছে।';

  @override
  String get entryDetailsTitleRequiredMessage => 'শিরোনাম দিতে হবে।';

  @override
  String get entryDetailsTitleRequired => 'শিরোনাম দিতে হবে';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'ইউজারনেম বা ইমেইলের অন্তত একটি দিতে হবে।';

  @override
  String get entryDetailsSelection => 'বেছে নেওয়া অংশ';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return '\"$fieldName\" ফিল্ড আগে থেকেই আছে।';
  }

  @override
  String get entryDetailsProtected => 'সুরক্ষিত';

  @override
  String get entryDetailsDeleteFieldTitle => 'ফিল্ড মুছুন';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'আপনি কি সত্যিই \"$fieldName\" মুছতে চান?';
  }

  @override
  String get entryDetailsPasswordHistory => 'পাসওয়ার্ডের ইতিহাস';

  @override
  String get entryDetailsPickDate => 'তারিখ বেছে নিতে ট্যাপ করুন (YYYY-MM-DD)';

  @override
  String get entryDetailsSwitchEnabled => 'চালু আছে';

  @override
  String get entryDetailsSwitchDisabled => 'বন্ধ আছে';

  @override
  String get entryDetailsSwitchOn => 'চালু';

  @override
  String get entryDetailsSwitchOff => 'বন্ধ';

  @override
  String get entryDetailsOtpNoData => 'OTP ফিল্ডে কোনো ডেটা নেই।';

  @override
  String get entryDetailsOtpUnknownFormat => 'OTP-এর ফরম্যাট অজানা';

  @override
  String get entryDetailsOtpCode => 'OTP কোড';

  @override
  String get entryDetailsRawOtpSecret => 'মূল OTP সিক্রেট';

  @override
  String get entryDetailsEditTotp => 'TOTP সেটিংস এডিট করুন';

  @override
  String get entryDetailsTotpSecretLabel => 'সিক্রেট কী বা otpauth:// URI';

  @override
  String get entryDetailsTotpInvalidUri => 'otpauth:// URI সঠিক নয়';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'শুধু সময়ভিত্তিক TOTP URI (otpauth://totp/...) সাপোর্ট করা হয়';

  @override
  String get entryDetailsTotpMissingSecret =>
      'otpauth:// URI-তে secret প্যারামিটার নেই';

  @override
  String get entryDetailsTotpPeriodSeconds => 'সময়কাল (সে.)';

  @override
  String get entryDetailsTotpInvalidNumber => 'সঠিক নয়';

  @override
  String get entryDetailsTotpProtectHint =>
      'দেখার মোডে TOTP ডট দিয়ে ঢেকে রাখুন, যতক্ষণ না দেখানো হয়';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return '$fieldName যোগ করুন';
  }

  @override
  String get entryDetailsHideField => 'ফিল্ড লুকান';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'পাসওয়ার্ড তৈরি করুন ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'URL খুলুন ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'শিরোনামহীন আইটেম';

  @override
  String get entryDetailsEmail => 'ইমেইল';

  @override
  String get entryDetailsOpenWebsite => 'ওয়েবসাইট খুলুন';

  @override
  String get entryDetailsCopyPassword => 'পাসওয়ার্ড কপি করুন';

  @override
  String get entryDetailsCopyUsername => 'ইউজারনেম কপি করুন';

  @override
  String get entryDetailsKindLogin => 'লগইন';

  @override
  String entryDetailsKindLoginCategory(String category) {
    return 'লগইন · $category';
  }

  @override
  String passwordHistoryTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'নোটের ইতিহাস',
        'card': 'কার্ড নম্বরের ইতিহাস',
        'other': 'পাসওয়ার্ডের ইতিহাস',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'আগের কোনো নোট নেই',
        'card': 'আগের কোনো কার্ড নম্বর নেই',
        'other': 'আগের কোনো পাসওয়ার্ড নেই',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'এই আইটেমে কোনো পরিবর্তন হলে আগের সংস্করণ রেখে দেওয়া হয়।';

  @override
  String get passwordHistoryUnknownDate => 'তারিখ অজানা';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(খালি)';

  @override
  String get passwordHistoryHide => 'লুকান';

  @override
  String get passwordHistoryReveal => 'দেখান';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'আগের নোট',
        'card': 'আগের কার্ড নম্বর',
        'other': 'আগের পাসওয়ার্ড',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'এই নোট ফিরিয়ে আনুন',
        'card': 'এই কার্ড নম্বর ফিরিয়ে আনুন',
        'other': 'এই পাসওয়ার্ড ফিরিয়ে আনুন',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'নোট ফিরিয়ে আনবেন?',
        'card': 'কার্ড নম্বর ফিরিয়ে আনবেন?',
        'other': 'পাসওয়ার্ড ফিরিয়ে আনবেন?',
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
            'আপনার বর্তমান নোট ইতিহাসে জমা রাখা হবে এবং তার জায়গায় এই সংস্করণ ফিরিয়ে আনা হবে।',
        'card':
            'আপনার বর্তমান কার্ড নম্বর ইতিহাসে জমা রাখা হবে এবং তার জায়গায় এই সংস্করণ ফিরিয়ে আনা হবে।',
        'other':
            'আপনার বর্তমান পাসওয়ার্ড ইতিহাসে জমা রাখা হবে এবং তার জায়গায় এই সংস্করণ ফিরিয়ে আনা হবে।',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'নোট ফিরিয়ে আনা হয়েছে!',
        'card': 'কার্ড নম্বর ফিরিয়ে আনা হয়েছে!',
        'other': 'পাসওয়ার্ড ফিরিয়ে আনা হয়েছে!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'নোট ফিরিয়ে আনা যায়নি: $error',
        'card': 'কার্ড নম্বর ফিরিয়ে আনা যায়নি: $error',
        'other': 'পাসওয়ার্ড ফিরিয়ে আনা যায়নি: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'নোট';

  @override
  String get noteDetailsDiscardConfirm =>
      'সেভ না করা পরিবর্তন আছে, সেগুলো হারিয়ে যাবে। এগুলো বাদ দেবেন?';

  @override
  String get noteDetailsTitleRequired => 'নোটের শিরোনাম দিতে হবে।';

  @override
  String get noteDetailsContentRequired => 'নোটে কিছু লিখতে হবে।';

  @override
  String get noteDetailsSaved => 'এনক্রিপ্ট করা ভল্টে নোট সেভ হয়েছে';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'নোট সেভ করতে সমস্যা হয়েছে: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'অ্যাটাচমেন্ট যোগ করার আগে নোটটি সেভ করুন।';

  @override
  String noteDetailsAttached(String fileName) {
    return '\"$fileName\" অ্যাটাচ করা হয়েছে';
  }

  @override
  String get noteDetailsNewTitle => 'নতুন নোট';

  @override
  String get noteDetailsEditTitle => 'নোট এডিট করুন';

  @override
  String get noteDetailsDeleteTitle => 'নোট মুছুন';

  @override
  String get noteDetailsDeleteConfirm => 'আপনি কি সত্যিই এই নোট মুছতে চান?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'আপনি কি সত্যিই এই নোট স্থায়ীভাবে মুছতে চান? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String get noteDetailsDeletedPermanently => 'নোট স্থায়ীভাবে মোছা হয়েছে';

  @override
  String get noteDetailsDeleted => 'নোট মোছা হয়েছে';

  @override
  String get noteDetailsUntitled => 'শিরোনামহীন নোট';

  @override
  String get noteDetailsKind => 'সুরক্ষিত নোট';

  @override
  String get noteDetailsContentLabel => 'নোটের লেখা';

  @override
  String get noteDetailsReveal => 'নোট দেখান';

  @override
  String get noteDetailsHide => 'নোট লুকান';

  @override
  String get noteDetailsEmpty => 'এই নোট খালি।';

  @override
  String get noteDetailsAttachFile => 'ফাইল অ্যাটাচ করুন';

  @override
  String get noteDetailsTitleHint => 'রিকভারি কোড, দরজার কোড';

  @override
  String get noteDetailsBodyHint => 'আপনার নোট লিখুন';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'অ্যাটাচমেন্ট সরান';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'অ্যাটাচমেন্ট সরান';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return 'নোট থেকে \"$fileName\" সরাবেন?';
  }

  @override
  String get noteDetailsAddFile => 'ফাইল যোগ করুন';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'ফাইল অ্যাটাচ করতে আগে নোটটি সেভ করুন।';

  @override
  String get cardDetailsFallbackName => 'কার্ড';

  @override
  String get cardDetailsUntitled => 'কার্ডের তথ্য';

  @override
  String get cardDetailsDeleteTitle => 'কার্ড মুছুন';

  @override
  String get cardDetailsDeleteConfirm =>
      'আপনি কি সত্যিই এই পেমেন্ট কার্ড মুছতে চান?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'আপনি কি সত্যিই এই কার্ড স্থায়ীভাবে মুছতে চান? এই কাজ আর আগের অবস্থায় ফেরানো যাবে না।';

  @override
  String get cardDetailsDeletedPermanently => 'কার্ড স্থায়ীভাবে মোছা হয়েছে';

  @override
  String get cardDetailsDeleted => 'কার্ড মোছা হয়েছে';

  @override
  String get cardDetailsKind => 'পেমেন্ট কার্ড';

  @override
  String get cardDetailsCardholder => 'কার্ডধারী';

  @override
  String get cardDetailsNotSpecified => 'দেওয়া হয়নি';

  @override
  String get cardDetailsNumber => 'কার্ড নম্বর';

  @override
  String get cardDetailsExpires => 'মেয়াদ শেষের তারিখ';

  @override
  String get cardDetailsSecurityCode => 'সিকিউরিটি কোড';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'কার্ড নম্বর';

  @override
  String get paymentCardType => 'কার্ডের ধরন';

  @override
  String get paymentCardNetwork => 'নেটওয়ার্ক';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/YY';

  @override
  String get paymentCardHolderPlaceholder => 'কার্ডধারীর নাম';

  @override
  String get addPaymentCardDiscardConfirm =>
      'কার্ডে সেভ না করা পরিবর্তন আছে, সেগুলো হারিয়ে যাবে। এগুলো বাদ দেবেন?';

  @override
  String get addPaymentCardNoVault =>
      'কার্ড সেভ করার জন্য কোনো ভল্ট বেছে নেওয়া হয়নি।';

  @override
  String get addPaymentCardHolderRequired => 'কার্ডধারীর নাম দিতে হবে।';

  @override
  String get addPaymentCardNumberRequired => 'কার্ড নম্বর দিতে হবে।';

  @override
  String get addPaymentCardNumberInvalid =>
      'কার্ড নম্বর 13 থেকে 19 অঙ্কের হতে হবে।';

  @override
  String get addPaymentCardExpiryRequired => 'মেয়াদ শেষের তারিখ দিতে হবে।';

  @override
  String get addPaymentCardExpiryInvalid =>
      'মেয়াদ শেষের তারিখের ফরম্যাট সঠিক নয় (MM/YY হতে হবে)।';

  @override
  String get addPaymentCardExpired => 'কার্ডের মেয়াদ শেষ হয়ে গেছে।';

  @override
  String get addPaymentCardCvcRequired => 'CVC দিতে হবে।';

  @override
  String get addPaymentCardCvcInvalid => 'CVC সঠিক 3 বা 4 অঙ্কের কোড হতে হবে।';

  @override
  String get addPaymentCardSaved => 'কার্ড ভল্টে নিরাপদে সেভ হয়েছে';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'কার্ড সেভ করা যায়নি: $error';
  }

  @override
  String get addPaymentCardExpiry => 'মেয়াদ শেষের তারিখ';

  @override
  String get addPaymentCardPreviousYear => 'আগের বছর';

  @override
  String get addPaymentCardNextYear => 'পরের বছর';

  @override
  String get addPaymentCardTitle => 'কার্ড যোগ করুন';

  @override
  String get addPaymentCardEditTitle => 'কার্ড এডিট করুন';

  @override
  String get addPaymentCardSelectExpiry => 'মেয়াদ শেষের তারিখ বেছে নিন';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 অঙ্ক';

  @override
  String get addPaymentCardTitleLabel => 'কার্ডের শিরোনাম (ঐচ্ছিক)';

  @override
  String get addPaymentCardTitleHint => 'যেমন ব্যক্তিগত Amex, ভ্রমণের Visa';

  @override
  String get addPaymentCardHolder => 'কার্ডধারীর নাম';

  @override
  String get addPaymentCardHolderHint => 'কার্ডে লেখা নাম';

  @override
  String get addPaymentCardNumberHint => '13 থেকে 19 অঙ্ক';

  @override
  String get addPaymentCardPin => 'কার্ডের PIN (ঐচ্ছিক)';

  @override
  String get addPaymentCardGeneratePin => 'এলোমেলো PIN তৈরি করুন';

  @override
  String get addPaymentCardPinHint => '4 থেকে 6 অঙ্ক';

  @override
  String get addPaymentCardNotes => 'নোট (ঐচ্ছিক)';

  @override
  String get addPaymentCardNotesHint =>
      'বিলিং ঠিকানা, কাস্টমার সাপোর্টের নম্বর ইত্যাদি।';

  @override
  String get addPaymentCardAppearance => 'চেহারা';

  @override
  String get addPaymentCardColor => 'কার্ডের রং';

  @override
  String get addPaymentCardSecondaryColor => 'দ্বিতীয় রং';

  @override
  String get addPaymentCardGradient => 'গ্রেডিয়েন্ট';

  @override
  String get addPaymentCardGradientDiagonal => 'কোনাকুনি';

  @override
  String get addPaymentCardGradientHorizontal => 'আড়াআড়ি';

  @override
  String get addPaymentCardGradientVertical => 'লম্বালম্বি';

  @override
  String get addPaymentCardFinish => 'ফিনিশ';

  @override
  String get addPaymentCardFinishMatte => 'ম্যাট';

  @override
  String get addPaymentCardFinishMetal => 'মেটাল';

  @override
  String get addPaymentCardFinishPlastic => 'প্লাস্টিক';

  @override
  String get addPaymentCardOrientation => 'ওরিয়েন্টেশন';

  @override
  String get addPaymentCardLandscape => 'ল্যান্ডস্কেপ';

  @override
  String get addPaymentCardPortrait => 'পোর্ট্রেট';

  @override
  String get addPaymentCardNamePosition => 'নামের অবস্থান';

  @override
  String get addPaymentCardNameLeft => 'বাঁয়ে';

  @override
  String get addPaymentCardNameCenter => 'মাঝখানে';

  @override
  String get addPaymentCardNameRight => 'ডানে';

  @override
  String get addPaymentCardSave => 'কার্ড সেভ করুন';

  @override
  String get addPaymentCardMonthJan => 'জানু';

  @override
  String get addPaymentCardMonthFeb => 'ফেব';

  @override
  String get addPaymentCardMonthMar => 'মার্চ';

  @override
  String get addPaymentCardMonthApr => 'এপ্রিল';

  @override
  String get addPaymentCardMonthMay => 'মে';

  @override
  String get addPaymentCardMonthJun => 'জুন';

  @override
  String get addPaymentCardMonthJul => 'জুলাই';

  @override
  String get addPaymentCardMonthAug => 'আগস্ট';

  @override
  String get addPaymentCardMonthSep => 'সেপ্ট';

  @override
  String get addPaymentCardMonthOct => 'অক্টো';

  @override
  String get addPaymentCardMonthNov => 'নভে';

  @override
  String get addPaymentCardMonthDec => 'ডিসে';

  @override
  String get addTwoFactorTitle => '2FA অ্যাকাউন্ট যোগ করুন';

  @override
  String get addTwoFactorPaste => 'কী / URI পেস্ট করুন';

  @override
  String get addTwoFactorScanInvalid =>
      'এটি সঠিক TOTP QR কোড নয়। ফ্রেমের ভেতরে একটি TOTP QR কোড ধরুন।';

  @override
  String get addTwoFactorScanned => 'QR কোড স্ক্যান করে তথ্য বসানো হয়েছে';

  @override
  String get addTwoFactorScanUnsupported =>
      'স্ক্যান করা কোডের TOTP ফরম্যাট সাপোর্ট করা হয় না';

  @override
  String get addTwoFactorClipboardEmpty => 'ক্লিপবোর্ড খালি';

  @override
  String get addTwoFactorPasted => 'TOTP ডেটা পেস্ট করা হয়েছে';

  @override
  String get addTwoFactorClipboardInvalid => 'ক্লিপবোর্ডে সঠিক TOTP ডেটা নেই';

  @override
  String get addTwoFactorNoVault =>
      'গন্তব্য হিসেবে একটি সঠিক খোলা ভল্ট বেছে নিন';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'সিক্রেট কী সঠিক Base32 টেক্সট হতে হবে (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'এন্ট্রির শিরোনাম *';

  @override
  String get addTwoFactorTitleHint => 'যেমন GitHub (অফিস), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'একটি শিরোনাম লিখুন';

  @override
  String get addTwoFactorSecretLabel => 'সিক্রেট কী (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'যেমন JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'Base32 সিক্রেট কী সঠিক নয়';

  @override
  String get addTwoFactorAccountLabel => 'অ্যাকাউন্ট / ইউজারনেম (ঐচ্ছিক)';

  @override
  String get addTwoFactorAccountHint => 'যেমন alice@example.com বা user123';

  @override
  String get addTwoFactorIssuerLabel => 'ইস্যুকারী / সার্ভিস (ঐচ্ছিক)';

  @override
  String get addTwoFactorIssuerHint => 'যেমন GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'অ্যাডভান্সড TOTP সেটিংস';

  @override
  String get addTwoFactorPeriod => 'সময়কাল';

  @override
  String addTwoFactorCreated(String title) {
    return '2FA অ্যাকাউন্ট \"$title\" তৈরি করা হয়েছে';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return '2FA এন্ট্রি সেভ করা যায়নি: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count অঙ্ক',
      one: '$count অঙ্ক',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড',
      one: '$count সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'রেকর্ড যোগ করুন';

  @override
  String get addRecordSearchHint => 'রেকর্ডের ধরন সার্চ করুন...';

  @override
  String get addRecordNothingFound => 'কোনো ধরনের রেকর্ড পাওয়া যায়নি';

  @override
  String get addRecordCategorySecurity => 'নিরাপত্তা';

  @override
  String get addRecordCategoryPersonal => 'ব্যক্তিগত';

  @override
  String get addRecordCategoryTechnology => 'প্রযুক্তি';

  @override
  String get addRecordCategoryMemberships => 'মেম্বারশিপ ও সার্ভিস';

  @override
  String get addRecordCategoryAssets => 'সম্পদ';

  @override
  String get barcodeScanTitle => 'বারকোড স্ক্যান করুন';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'সেটিংস নিজে থেকে খোলা যায়নি। ডিভাইসের সেটিংসে গিয়ে ক্যামেরার অনুমতি চালু করুন।';

  @override
  String get barcodeScanOpenSettings => 'সেটিংস খুলুন';

  @override
  String get barcodeScanPermissionTitle => 'ক্যামেরার অনুমতি দরকার';

  @override
  String get barcodeScanUnavailableTitle => 'ক্যামেরা পাওয়া যাচ্ছে না';

  @override
  String get barcodeScanUnknownError => 'সমস্যা';

  @override
  String get barcodeScanPermissionBody =>
      'QR কোড স্ক্যান করতে KeyNest-এর ক্যামেরা অ্যাক্সেস দরকার। ডিভাইসের সেটিংসে ক্যামেরার অনুমতি দিন অথবা \"আবার চেষ্টা করুন\"-এ ট্যাপ করুন।';

  @override
  String get barcodeScanUnavailableBody =>
      'ডিভাইসের ক্যামেরা অ্যাক্সেস করা যায়নি। আপনি নিজে সিক্রেট কী লিখতে বা QR কোডের URI পেস্ট করতে পারেন।';

  @override
  String get barcodeScanEnterManually => 'নিজে লিখুন';

  @override
  String get barcodeScanToggleFlashlight => 'ফ্ল্যাশলাইট চালু/বন্ধ করুন';

  @override
  String get barcodeScanSwitchCamera => 'ক্যামেরা বদলান';

  @override
  String get barcodeScanAlign => 'ফ্রেমের ভেতরে QR কোড ধরুন';

  @override
  String get paymentCardShowNumber => 'কার্ড নম্বর দেখান';

  @override
  String get paymentCardHideNumber => 'কার্ড নম্বর লুকান';

  @override
  String get addFieldSwitchLabelPrompt => 'সুইচ ফিল্ডের লেবেল';

  @override
  String get addFieldDateLabelPrompt => 'তারিখ ফিল্ডের লেবেল';

  @override
  String get addFieldNamePrompt => 'ফিল্ডের নাম';

  @override
  String get addFieldAuthenticatorTitle => 'অথেনটিকেটর (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle => 'লাইভ 6 অঙ্কের যাচাইকরণ কোড';

  @override
  String get addFieldSecretTitle => 'সিক্রেট / লুকানো ফিল্ড';

  @override
  String get addFieldSecretSubtitle =>
      'API কী, রিকভারি ফ্রেজের মতো ঢেকে রাখা মান';

  @override
  String get addFieldSecretLabelPrompt =>
      'ফিল্ডের লেবেল (যেমন API সিক্রেট, সিকিউরিটি কী)';

  @override
  String get addFieldPinTitle => 'PIN কোড';

  @override
  String get addFieldPinSubtitle => 'সংখ্যার সিকিউরিটি PIN বা পাসকোড';

  @override
  String get addFieldTextTitle => 'টেক্সট ফিল্ড';

  @override
  String get addFieldTextSubtitle =>
      'এক লাইনের কাস্টম টেক্সট (যেমন অ্যাকাউন্ট নম্বর)';

  @override
  String get addFieldTextLabelPrompt =>
      'ফিল্ডের লেবেল (যেমন অ্যাকাউন্ট নম্বর, মেম্বার আইডি)';

  @override
  String get addFieldNotesSubtitle => 'বাড়তি নোট বা মন্তব্য';

  @override
  String get addFieldUrlTitle => 'দ্বিতীয় URL / ওয়েবসাইট';

  @override
  String get addFieldUrlSubtitle => 'লগইন বা পোর্টালের বিকল্প ঠিকানা';

  @override
  String get addFieldDateTitle => 'তারিখ / মেয়াদ শেষ';

  @override
  String get addFieldDateSubtitle => 'নবায়নের তারিখ বা গুরুত্বপূর্ণ কোনো তারিখ';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'তারিখ ফিল্ডের লেবেল (যেমন মেয়াদ শেষ, নবায়নের তারিখ)';

  @override
  String get addFieldSwitchTitle => 'সুইচ / বুলিয়ান';

  @override
  String get addFieldSwitchSubtitle =>
      'হ্যাঁ/না সেটিংসের জন্য চালু / বন্ধ সুইচ';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'ফিল্ডের লেবেল (যেমন 2FA চালু, অটো-পে)';

  @override
  String get addFieldTagsTitle => 'ট্যাগ / লেবেল';

  @override
  String get addFieldTagsSubtitle =>
      'সেমিকোলন দিয়ে আলাদা করা ট্যাগ (যেমন ব্যক্তিগত; আর্থিক)';

  @override
  String get addFieldSheetTitle => 'কাস্টম ফিল্ড যোগ করুন';

  @override
  String get addFieldSheetSubtitle =>
      'বিশেষ ধরনের ফিল্ড বা কাস্টম অ্যাট্রিবিউট বেছে নিন';

  @override
  String get addFieldNameHint => 'নাম লিখুন';

  @override
  String get addFieldSwitchDialogTitle => 'সুইচ ফিল্ড যোগ করুন';

  @override
  String get addFieldSwitchHint => 'যেমন 2FA চালু, অটো-পে';

  @override
  String get addFieldDateDialogTitle => 'তারিখ / মেয়াদ শেষ যোগ করুন';

  @override
  String get addFieldDateHint => 'যেমন মেয়াদ শেষ, নবায়নের তারিখ';

  @override
  String get addFieldDateValueLabel => 'তারিখ বেছে নিন';

  @override
  String get addFieldDateValueHint => 'তারিখ বেছে নিতে ট্যাপ করুন';

  @override
  String get customFieldSwitchStateOn => 'অবস্থা: চালু';

  @override
  String get customFieldSwitchStateOff => 'অবস্থা: বন্ধ';

  @override
  String get customFieldSwitchEnabled => 'চালু আছে';

  @override
  String get customFieldSwitchDisabled => 'বন্ধ আছে';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'টেক্সট';

  @override
  String get customFieldTextSubtitle => 'যেমন অ্যাকাউন্ট নম্বর, IFSC, নোট';

  @override
  String get customFieldHiddenTitle => 'লুকানো';

  @override
  String get customFieldHiddenSubtitle => 'পাসওয়ার্ডের মতো ঢাকা থাকে';

  @override
  String get customFieldPinSubtitle => 'শুধু সংখ্যা, ঢাকা থাকে';

  @override
  String get customFieldDateTitle => 'তারিখ';

  @override
  String get customFieldDateSubtitle => 'ক্যালেন্ডার থেকে তারিখ বেছে নিন';

  @override
  String get customFieldSwitchSubtitle => 'চালু-বন্ধ করার সুইচ';

  @override
  String get customFieldAuthenticatorTitle => 'অথেনটিকেটর (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'TOTP সিক্রেট কী বা টোকেন';

  @override
  String get customFieldNameEmpty => 'ফিল্ডের নাম খালি রাখা যাবে না';

  @override
  String customFieldNameReserved(String name) {
    return '\"$name\" নামটি আইটেম নিজেই ব্যবহার করে। অন্য নাম বেছে নিন।';
  }

  @override
  String customFieldNameTaken(String name) {
    return '\"$name\" ফিল্ড আগে থেকেই আছে';
  }

  @override
  String get customFieldTextNameHint =>
      'যেমন অ্যাকাউন্ট নম্বর, বিলিং সাইকেল, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'যেমন সিকিউরিটি প্রশ্নের উত্তর, Client Secret';

  @override
  String get customFieldPinNameHint => 'যেমন ATM PIN, দরজার কোড';

  @override
  String get customFieldDateNameHint => 'যেমন ইস্যুর তারিখ, নবায়নের তারিখ';

  @override
  String get customFieldSwitchNameHint => 'যেমন কন্ট্যাক্টলেস চালু, অটো-পে';

  @override
  String get customFieldDateValueLabel => 'তারিখের মান';

  @override
  String get customFieldDateValueHint =>
      'তারিখ বেছে নিতে ট্যাপ করুন (YYYY-MM-DD)';

  @override
  String get customFieldTotpValueLabel => 'সিক্রেট কী (TOTP)';

  @override
  String get customFieldValueLabel => 'ফিল্ডের মান';

  @override
  String get customFieldPinValueHint => 'শুধু সংখ্যা';

  @override
  String get customFieldTotpValueHint =>
      'Base32 সিক্রেট (যেমন JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'মান';

  @override
  String get customFieldShowValue => 'মান দেখান';

  @override
  String get customFieldHideValue => 'মান লুকান';

  @override
  String get customFieldScanTotpTitle => 'TOTP QR কোড স্ক্যান করুন';

  @override
  String get customFieldScanTotpInvalid =>
      'এটি সঠিক TOTP QR কোড নয়। ফ্রেমের ভেতরে একটি TOTP QR কোড ধরুন।';

  @override
  String get customFieldTypeSheetTitle => 'ফিল্ডের ধরন বেছে নিন';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'অথেনটিকেটর (2FA) যোগ করুন',
        'hidden': 'লুকানো ফিল্ড যোগ করুন',
        'pin': 'PIN ফিল্ড যোগ করুন',
        'day': 'তারিখ ফিল্ড যোগ করুন',
        'yesNo': 'সুইচ / বুলিয়ান ফিল্ড যোগ করুন',
        'other': 'টেক্সট ফিল্ড যোগ করুন',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'অথেনটিকেটর (2FA) এডিট করুন',
        'hidden': 'লুকানো ফিল্ড এডিট করুন',
        'pin': 'PIN ফিল্ড এডিট করুন',
        'day': 'তারিখ ফিল্ড এডিট করুন',
        'yesNo': 'সুইচ / বুলিয়ান ফিল্ড এডিট করুন',
        'other': 'টেক্সট ফিল্ড এডিট করুন',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'আপডেট করুন';

  @override
  String get customFieldsDeleteTitle => 'ফিল্ড মুছুন';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'আপনি কি সত্যিই \"$name\" মুছতে চান?';
  }

  @override
  String get customFieldsValueYes => 'হ্যাঁ';

  @override
  String get customFieldsValueNo => 'না';

  @override
  String get customFieldsRemoveTooltip => 'ফিল্ড সরান';

  @override
  String get customFieldsTitle => 'কাস্টম ফিল্ড';

  @override
  String get keyFileTypeGroup => 'কী ফাইল (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'কী ফাইল পড়া যায়নি: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'কী ফাইল সরান';

  @override
  String get keyFileAttached => 'কী ফাইল যুক্ত আছে';

  @override
  String get keyFileDialogChange => 'কী ফাইল বদলান...';

  @override
  String get keyFileDialogBrowse => 'কী ফাইল ব্রাউজ করুন...';

  @override
  String get keyFileDialogApply => 'প্রয়োগ করুন';

  @override
  String get keyFileSaveAndGenerate => 'কী ফাইল তৈরি ও সেভ করুন (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting => 'আগের কী ফাইল ব্রাউজ করুন...';

  @override
  String get keyFileDialogTitle => 'ভল্টের কী ফাইল';

  @override
  String get keyFileDialogSubtitle =>
      'এই ভল্ট ডিক্রিপ্ট করতে যে কী ফাইল দরকার সেটি বেছে নিন।';

  @override
  String get keyFileDialogNoneSelected => 'কোনো কী ফাইল বেছে নেওয়া হয়নি';

  @override
  String get keyFileDialogProtectionTitle => 'কী ফাইলের সুরক্ষা';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'মাস্টার পাসওয়ার্ডের পাশাপাশি একটি কী ফাইল দিয়ে আপনার নতুন ভল্ট সুরক্ষিত করুন।';

  @override
  String get keyFileDialogGenerateNew => 'নতুন তৈরি করুন (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'আগের কী ফাইল ব্যবহার করুন';

  @override
  String get keyFileDialogXmlFormat => 'XML v2.0 কী ফাইল';

  @override
  String get keyFileDialogRegenerate => 'আবার তৈরি করুন';

  @override
  String get keyFileDialogWarningTitle => 'নিরাপত্তার গুরুত্বপূর্ণ শর্ত';

  @override
  String get keyFileDialogWarningMessage =>
      'আপনার ভল্ট আনলক করতে মাস্টার পাসওয়ার্ড ও এই কী ফাইল দুটিই লাগবে। হারিয়ে গেলে আপনার ভল্ট আর ফিরে পাওয়া যাবে না।';

  @override
  String get keyFileKeePassTypeGroup => 'KeePass কী ফাইল (*.keyx)';

  @override
  String get keyFileErrorTitle => 'কী ফাইলে সমস্যা';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'কী ফাইল তৈরি বা সেভ করা যায়নি: $error';
  }

  @override
  String get keyFileInvalidTitle => 'কী ফাইল সঠিক নয়';

  @override
  String get keyFileSaveFirst =>
      'সুরক্ষিত ভল্ট তৈরি করতে আপনার তৈরি করা কী ফাইলটি সেভ করুন।';

  @override
  String get keyFileSelectFirst =>
      'আগের একটি কী ফাইল বেছে নিন অথবা নতুন কী ফাইল তৈরির বিকল্পে যান।';

  @override
  String get keyFileUnnamed => 'কী ফাইল';

  @override
  String get keyFileChange => 'বদলান';

  @override
  String get keyFileConfigure => 'কনফিগার করুন...';

  @override
  String get keyFileSaveAgain => 'আবার সেভ করুন';

  @override
  String get keyFileSelectExisting => 'আগের কী ফাইল বেছে নিন';

  @override
  String get keyFileUse => 'কী ফাইল ব্যবহার করুন';

  @override
  String get keyFileUseSubtitle =>
      'মাস্টার পাসওয়ার্ডের পাশাপাশি একটি কী ফাইল দিয়ে এই ভল্ট সুরক্ষিত করুন।';

  @override
  String get keyFileNoticeTitle => 'নিরাপত্তার গুরুত্বপূর্ণ নোটিশ';

  @override
  String get keyFileNoticeMessage =>
      'আপনার ভল্ট আনলক করতে মাস্টার পাসওয়ার্ড ও এই কী ফাইল দুটিই লাগবে। কী ফাইলটি ভল্ট থেকে আলাদা জায়গায় রাখুন। এই কী ফাইল হারিয়ে গেলে আপনার ভল্ট আর ফিরে পাওয়া যাবে না।';

  @override
  String get keyFileNotConfiguredTitle => 'কী ফাইল এখনও কনফিগার করা হয়নি';

  @override
  String get keyFileNotConfiguredMessage =>
      'নতুন .keyx ফাইল তৈরি করুন অথবা আগের একটি বেছে নিন।';

  @override
  String get keyFileGenerateNew => 'নতুন কী ফাইল তৈরি করুন';

  @override
  String get keyFileUseExisting => 'আগের কী ফাইল ব্যবহার করুন';

  @override
  String get iconSelectorChangeIcon => 'আইকন বদলান';

  @override
  String get saveFileMoreOptions => 'আরও বিকল্প';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড বাকি',
      one: '$count সেকেন্ড বাকি',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get textFieldHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get textFieldClear => 'লেখা সাফ করুন';

  @override
  String get textFieldSearchHint => 'সার্চ করুন...';

  @override
  String get moveOrCopyTitle => 'ভল্টে মুভ বা কপি করবেন?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'বেছে নেওয়া ফোল্ডারটি \"$vaultName\"-এ আছে।\n\nআপনি কি এই আইটেম অন্য ভল্টে মুভ করতে চান, নাকি কপি করতে চান?';
  }

  @override
  String get moveOrCopyCopyItem => 'আইটেম কপি করুন';

  @override
  String get moveOrCopyMoveItem => 'আইটেম মুভ করুন';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'আইটেমটি \"$vaultName\"-এর \"$folderName\" ফোল্ডারে কপি করা হয়েছে।';
  }

  @override
  String get masterPasswordChangeFailedTitle => 'পাসওয়ার্ড বদলানো যায়নি';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'মাস্টার পাসওয়ার্ড আপডেট করা যায়নি। ভল্ট বদলায়নি, আপনার আগের ক্রেডেনশিয়ালই কাজ করবে।\n\nসমস্যা: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'যে ভল্টের জন্য';

  @override
  String get masterPasswordChangeCurrentGroup => 'বর্তমান পাসওয়ার্ড';

  @override
  String get masterPasswordChangeNewGroup => 'নতুন পাসওয়ার্ড';

  @override
  String get masterPasswordChangeConfirmGroup => 'নতুন পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get masterPasswordChangeKeyFileGroup => 'কী ফাইল';

  @override
  String get masterPasswordChangeSubmit => 'মাস্টার পাসওয়ার্ড আপডেট করুন';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'নতুন কী ফাইল: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed =>
      'নতুন কী ফাইল: বেছে নেওয়া হয়েছে';

  @override
  String get masterPasswordChangeKeyFileAdd => 'কী ফাইল যোগ করুন';

  @override
  String get masterPasswordChangeVaultActive => 'সক্রিয়';

  @override
  String get masterPasswordChangeOpenVault => 'ভল্ট খুলুন';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'আপনার বর্তমান মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get masterPasswordChangeNewMissing =>
      'একটি নতুন মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get masterPasswordChangeNewTooShort =>
      'পাসওয়ার্ডে অন্তত 8টি অক্ষর থাকতে হবে';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'নতুন মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get masterPasswordChangeMismatch => 'নতুন পাসওয়ার্ড দুটি মিলছে না';

  @override
  String get masterPasswordChangeUnchanged =>
      'নতুন পাসওয়ার্ড বর্তমান পাসওয়ার্ড থেকে আলাদা হতে হবে';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'বর্তমান মাস্টার পাসওয়ার্ড ভুল';

  @override
  String get masterPasswordChangeSuccess => 'মাস্টার পাসওয়ার্ড বদলানো হয়েছে';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'মাস্টার পাসওয়ার্ড বদলানো হয়েছে। পরের বার আনলক করার সময় কী ফাইল আবার বেছে নিন।';

  @override
  String get masterPasswordChangeHeadline =>
      'ভল্টের মাস্টার পাসওয়ার্ড আপডেট করুন';

  @override
  String get masterPasswordChangeSubtitle =>
      'বর্তমান পাসওয়ার্ড নিশ্চিত করুন, তারপর নতুন একটি বেছে নিন।';

  @override
  String get masterPasswordChangeCurrentHint =>
      'বর্তমান মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get masterPasswordChangeNewHint => 'নতুন মাস্টার পাসওয়ার্ড লিখুন';

  @override
  String get masterPasswordChangeConfirmHint =>
      'নতুন মাস্টার পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get masterPasswordChangeWarning =>
      'নতুন পাসওয়ার্ড অবশ্যই লিখে রাখুন বা মুখস্থ করুন। মাস্টার পাসওয়ার্ড হারিয়ে গেলে আপনার ভল্ট আর ফিরে পাওয়া যাবে না।';

  @override
  String get masterPasswordChangeKeyFileKept => 'বর্তমান কী ফাইল রাখা হয়েছে';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'কী ফাইল সরিয়ে দেওয়া হবে (ভল্ট শুধু পাসওয়ার্ড দিয়ে খুলবে)।';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'কোনো কী ফাইল নেই (শুধু পাসওয়ার্ড)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'কোনো ভল্ট খোলা নেই';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'মাস্টার পাসওয়ার্ড বদলাতে আগে একটি ভল্ট খুলুন বা আনলক করুন।';

  @override
  String get passwordInputHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get iconSelectorAddImage => 'নিজের ছবি ব্যবহার করুন';

  @override
  String get importExportNoCredential =>
      'এক্সপোর্ট করা KDBX ডেটাবেসের জন্য একটি মাস্টার পাসওয়ার্ড বা কী ফাইল দিতে হবে।';

  @override
  String get importExportNothingSelected =>
      'এক্সপোর্ট করার মতো কোনো এন্ট্রি বেছে নেওয়া হয়নি।';

  @override
  String get importExportCancelled => 'এক্সপোর্ট বাতিল করা হয়েছে।';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এনক্রিপ্ট করা KDBX-এ $countটি ক্রেডেনশিয়াল এক্সপোর্ট হয়েছে।',
      one: 'এনক্রিপ্ট করা KDBX-এ $countটি ক্রেডেনশিয়াল এক্সপোর্ট হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$format ফাইলে $countটি ক্রেডেনশিয়াল এক্সপোর্ট হয়েছে।',
      one: '$format ফাইলে $countটি ক্রেডেনশিয়াল এক্সপোর্ট হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return '$format এক্সপোর্ট করা যায়নি: $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return '$format ইমপোর্ট করা যায়নি: $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'ইমপোর্ট করা যায়নি: পাসওয়ার্ড ভুল অথবা KDBX ফাইল সঠিক নয় ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'ইমপোর্ট করা যায়নি। আপনার ভল্ট বদলানো হয়নি: $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'একই ভল্টের কপি মার্জ করা হয়েছে: $addedটি যোগ, $updatedটি আপডেট, $deletedটি মোছা হয়েছে।';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'KDBX মার্জ করা হয়েছে: $addedটি নতুন এন্ট্রি যোগ, $updatedটি এন্ট্রি আপডেট হয়েছে।';
  }

  @override
  String get importExportJsonEncrypted =>
      'এনক্রিপ্ট করা JSON এক্সপোর্ট তার এনক্রিপশন কী ছাড়া সরাসরি ইমপোর্ট করা যায় না।';

  @override
  String get importExportJsonEmpty =>
      'JSON-এ কোনো সঠিক ক্রেডেনশিয়াল আইটেম পাওয়া যায়নি।';

  @override
  String importExportComplete(String format, String details) {
    return '$format ইমপোর্ট শেষ হয়েছে: $details।';
  }

  @override
  String importExportCountAdded(int count) {
    return '$countটি যোগ হয়েছে';
  }

  @override
  String importExportCountUpdated(int count) {
    return '$countটি আপডেট হয়েছে';
  }

  @override
  String importExportCountSkipped(int count) {
    return '$countটি ডুপ্লিকেট বাদ দেওয়া হয়েছে';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return '$provider-এর সাথে সিঙ্ক করা হয়েছে।';
  }

  @override
  String get syncNothingToUpload =>
      'আপলোড করার কিছু নেই: এই ভল্টের কোনো লোকাল কপি পাওয়া যায়নি। ভল্ট সেভ করে আবার সিঙ্ক করুন।';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return '$provider-এর সাথে ভল্ট সিঙ্ক করা হয়েছে।';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'এই প্রোভাইডার সাপোর্ট করা হয় না: $provider';
  }

  @override
  String syncError(Object error) {
    return 'সিঙ্কে সমস্যা: $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return '$provider-এ ভল্ট আপলোড করা হয়েছে।';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return '$provider থেকে সর্বশেষ ভল্ট ডাউনলোড করা হয়েছে।';
  }

  @override
  String syncUpToDateOn(String provider) {
    return '$provider-এ ভল্ট আপ টু ডেট আছে।';
  }

  @override
  String syncOtherCredentials(String provider) {
    return '$provider-এ থাকা রিমোট ভল্টের মাস্টার ক্রেডেনশিয়াল আলাদা।';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return '$count বার চেষ্টার পরেও $provider-এ একই সময়ে অন্য পরিবর্তন হচ্ছিল।';
  }

  @override
  String syncFailedWith(String provider) {
    return '$provider-এর সাথে সিঙ্ক করা যায়নি।';
  }

  @override
  String get syncUpToDate => 'ভল্ট আপ টু ডেট আছে।';

  @override
  String get syncUploaded => 'ভল্ট আপলোড করা হয়েছে।';

  @override
  String get syncDownloaded => 'ভল্ট ডাউনলোড করে লোকালি আপডেট করা হয়েছে।';

  @override
  String get syncDriveUpToDate => 'Google Drive-এর ভল্ট আপ টু ডেট আছে।';

  @override
  String get syncDriveMigrated =>
      'ভল্টটি Google Drive-এর দৃশ্যমান KeyNest ফোল্ডারে নেওয়া হয়েছে।';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'মার্জ করা হয়েছে: $addedটি যোগ, $updatedটি আপডেট, $deletedটি মোছা হয়েছে।';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return '$label ক্লিপবোর্ডে কপি করা হয়েছে।';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return '$label কপি করা হয়েছে। $seconds সেকেন্ড পর নিজে থেকেই সাফ হবে।';
  }

  @override
  String get biometricEnableTitle => 'বায়োমেট্রিক চালু করুন';

  @override
  String get biometricEnableSubtitle =>
      'ভল্টের বায়োমেট্রিক আনলক চালু করতে পরিচয় যাচাই করুন';

  @override
  String get biometricEnableReason =>
      'আপনার ভল্টের জন্য বায়োমেট্রিক আনলক চালু করুন';

  @override
  String get biometricUpdateTitle => 'বায়োমেট্রিক ক্রেডেনশিয়াল আপডেট করুন';

  @override
  String get biometricUpdateSubtitle =>
      'বায়োমেট্রিক ক্রেডেনশিয়াল আপডেট করতে পরিচয় যাচাই করুন';

  @override
  String get biometricUpdateReason =>
      'আপনার ভল্টের বায়োমেট্রিক ক্রেডেনশিয়াল আপডেট করুন';

  @override
  String get biometricUnlockTitle => 'KeyNest আনলক করুন';

  @override
  String get biometricUnlockSubtitle => 'ভল্ট আনলক করতে বায়োমেট্রিক যাচাই করুন';

  @override
  String get biometricUnlockReason => 'বায়োমেট্রিক দিয়ে KeyNest আনলক করুন';

  @override
  String get vaultChangedOutside =>
      'শেষবার পড়ার পর ভল্ট ফাইলটি KeyNest-এর বাইরে থেকে বদলানো হয়েছে।';

  @override
  String get backupWrongPassword =>
      'বর্তমান মাস্টার পাসওয়ার্ড দিয়ে ব্যাকআপটি খোলা যায়নি।';

  @override
  String get backupOtherVault => 'ব্যাকআপটি অন্য একটি ভল্টের।';

  @override
  String get vaultWriteNotVerified =>
      'ভল্ট লেখা হয়েছে, কিন্তু যাচাই করার জন্য আবার পড়া যায়নি। আবার সেভ করুন।';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'ভল্ট পুরোপুরি সেভ হয়নি ($expected বাইটের মধ্যে $actual বাইট যাচাই হয়েছে)। আপনার পরিবর্তনগুলো এখনও অ্যাপে খোলা আছে - আবার সেভ করুন। আগের সংস্করণটি ইন্টারনাল ব্যাকআপ হিসেবে রাখা হয়েছে।';
  }

  @override
  String get duplicateReasonIdentical => 'হুবহু একই এন্ট্রি (সব ফিল্ড মিলেছে)';

  @override
  String get locationInternalStorage => 'ইন্টারনাল স্টোরেজ';

  @override
  String get locationSdCard => 'SD কার্ড';

  @override
  String get locationSelected => 'বেছে নেওয়া স্টোরেজ লোকেশন';

  @override
  String get locationCustom => 'কাস্টম স্টোরেজ লোকেশন';

  @override
  String get locationLocal => 'লোকাল স্টোরেজ';

  @override
  String get cloudConfigEmailNotClientId =>
      'এটি একটি ইমেইল ঠিকানা, OAuth Client ID নয়। .apps.googleusercontent.com দিয়ে শেষ হওয়া Client ID লিখুন';

  @override
  String get cloudConfigSecretNotClientId =>
      'এটি একটি Client Secret, Client ID নয়। .apps.googleusercontent.com দিয়ে শেষ হওয়া Client ID লিখুন';

  @override
  String get cloudConfigClientIdEnding =>
      'Client ID অবশ্যই \".apps.googleusercontent.com\" দিয়ে শেষ হতে হবে।';

  @override
  String get cloudConfigClientIdFormat =>
      'Client ID-এর ফরম্যাট সঠিক নয় (প্রজেক্ট নম্বর দিয়ে শুরু হতে হবে, যেমন 123456789-abcdef.apps.googleusercontent.com)।';

  @override
  String get categoryGeneral => 'সাধারণ';

  @override
  String get categorySocialMedia => 'সোশ্যাল মিডিয়া';

  @override
  String get categoryEmail => 'ইমেইল';

  @override
  String get categoryBanking => 'ব্যাংকিং';

  @override
  String get categoryMobileBanking => 'মোবাইল ব্যাংকিং';

  @override
  String get categoryShopping => 'কেনাকাটা';

  @override
  String get categoryEntertainment => 'বিনোদন';

  @override
  String get categoryWork => 'অফিস';

  @override
  String get categoryGaming => 'গেমিং';

  @override
  String get categoryCrypto => 'ক্রিপ্টো';

  @override
  String get categoryPersonal => 'ব্যক্তিগত';

  @override
  String get categoryOther => 'অন্যান্য';

  @override
  String get typePaymentCard => 'পেমেন্ট কার্ড';

  @override
  String get typeSecureNote => 'সুরক্ষিত নোট';

  @override
  String get typeTwoFactor => '2FA অথেনটিকেটর';

  @override
  String get typeRecord => 'রেকর্ড';

  @override
  String get recordWifiPassword => 'Wi-Fi পাসওয়ার্ড';

  @override
  String get recordSshKey => 'SSH কী';

  @override
  String get recordSoftwareLicense => 'সফটওয়্যার লাইসেন্স';

  @override
  String get recordApiCredential => 'API ক্রেডেনশিয়াল';

  @override
  String get recordCombinationLock => 'কম্বিনেশন লক';

  @override
  String get recordIdCard => 'আইডি কার্ড';

  @override
  String get recordPassport => 'পাসপোর্ট';

  @override
  String get recordSocialSecurityNumber => 'সোশ্যাল সিকিউরিটি নম্বর';

  @override
  String get recordNationalInsuranceNumber => 'ন্যাশনাল ইন্স্যুরেন্স নম্বর';

  @override
  String get recordTaxNumber => 'ট্যাক্স নম্বর';

  @override
  String get recordBirthCertificate => 'জন্ম সনদ';

  @override
  String get recordMarriageCertificate => 'বিবাহ সনদ';

  @override
  String get recordDatabase => 'ডেটাবেস';

  @override
  String get recordServer => 'সার্ভার';

  @override
  String get recordFtpInfo => 'FTP তথ্য';

  @override
  String get recordInternetProvider => 'ইন্টারনেট প্রোভাইডার';

  @override
  String get recordWebHosting => 'ওয়েব হোস্টিং';

  @override
  String get recordWirelessRouter => 'ওয়্যারলেস রাউটার';

  @override
  String get recordRewardProgram => 'রিওয়ার্ড প্রোগ্রাম';

  @override
  String get recordMembership => 'মেম্বারশিপ';

  @override
  String get recordVehicle => 'গাড়ি';

  @override
  String get preferencesLanguageMessage =>
      'টেকনিক্যাল শব্দগুলো ইংরেজিতেই থাকে।';

  @override
  String get recordDriversLicence => 'ড্রাইভিং লাইসেন্স';

  @override
  String get cardTypeCredit => 'ক্রেডিট';

  @override
  String get cardTypeDebit => 'ডেবিট';

  @override
  String get cardNetworkAuto => 'অটো';

  @override
  String get commonEmail => 'ইমেইল';

  @override
  String get vaultManagerTrash => 'ট্র্যাশ';

  @override
  String get csvFieldTotp => 'TOTP / 2FA সিক্রেট';

  @override
  String get csvFieldCategory => 'ফোল্ডার / ক্যাটাগরি';

  @override
  String get csvFieldExpiry => 'মেয়াদ শেষের তারিখ';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'একাধিক কলাম ($columns) \'$field\'-এর সাথে ম্যাপ করা আছে। প্রতিটি স্ট্যান্ডার্ড ফিল্ড শুধু একটি কলামে দিন।';
  }

  @override
  String csvErrorEmptyName(String column) {
    return '\'$column\' কলামের কাস্টম ফিল্ডের নাম খালি রাখা যাবে না।';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'কাস্টম ফিল্ডের নাম \'$name\' একাধিকবার আছে। ডেটা যাতে ওভাররাইট না হয়, সেজন্য প্রতিটি কাস্টম ফিল্ডের আলাদা নাম দিন।';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'অন্তত একটি কলাম \'$field\'-এর সাথে ম্যাপ করুন।';
  }

  @override
  String csvColumnNumber(int number) {
    return 'কলাম $number';
  }

  @override
  String get csvWarningNoUsername =>
      'ইউজারনেম বা ইমেইলের সাথে কোনো কলাম ম্যাপ করা নেই। লগইন এন্ট্রির জন্য ইউজারনেম বা ইমেইলের অন্তত একটি রাখা ভালো।';

  @override
  String get csvIssueEmptyRow => 'ম্যাপ করা সব কলামে এই সারি খালি।';

  @override
  String get csvIssueNoTitle => 'শিরোনাম নেই বা খালি।';

  @override
  String get csvIssueNoLogin => 'ইউজারনেম, ইমেইল ও পাসওয়ার্ড কোনোটিই নেই।';

  @override
  String csvUntitledRow(int number) {
    return 'শিরোনামহীন (সারি $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'কী ফাইল খালি (0 বাইট)। সঠিক কী ফাইলে কী-এর ডেটা থাকতে হবে।';

  @override
  String get keyFileErrorTooLarge =>
      'কী ফাইলটি সর্বোচ্চ অনুমোদিত সাইজ 32 MB-এর চেয়ে বড়।';

  @override
  String get keyFileErrorHash =>
      'নষ্ট XML কী ফাইল: যাচাইকরণ হ্যাশ কী-এর ডেটার সাথে মিলছে না। কী ফাইলটি ক্ষতিগ্রস্ত হয়ে থাকতে পারে।';

  @override
  String csvImportCustomDestination(String name) {
    return 'কাস্টম: $name';
  }
}
