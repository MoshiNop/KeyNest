// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get fieldUserName => 'यूज़रनेम';

  @override
  String get fieldPassword => 'पासवर्ड';

  @override
  String get fieldWebsite => 'वेबसाइट';

  @override
  String get fieldTitle => 'टाइटल';

  @override
  String get fieldTotp => 'वन-टाइम पासवर्ड (समय पर आधारित)';

  @override
  String get selectItem => 'चुनें';

  @override
  String get selectKeepassFile => 'वॉल्ट खोलें';

  @override
  String get createNewFile => 'नई फ़ाइल बनाएं';

  @override
  String get openLocalFile => 'लोकल फ़ाइल खोलें';

  @override
  String get openFile => 'फ़ाइल खोलें';

  @override
  String get quickUnlockingFiles => 'फ़ाइलें क्विक अनलॉक हो रही हैं …';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return '$fileName खुल रही है … ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet => 'अभी तक कोई फ़ाइल नहीं खोली गई है।';

  @override
  String get preferenceLanguage => 'भाषा';

  @override
  String get preferenceTheme => 'थीम';

  @override
  String get preferenceThemeLight => 'लाइट';

  @override
  String get preferenceThemeDark => 'डार्क';

  @override
  String get preferenceSystemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get lockAllFiles => 'खुली हुई सभी फ़ाइलें लॉक करें';

  @override
  String get preferenceAllowScreenshots =>
      'ऐप के स्क्रीनशॉट लेने की अनुमति दें';

  @override
  String get preferenceEnableAutoFill => 'ऑटोफ़िल चालू करें';

  @override
  String get enableAutofillSuggestionBanner =>
      'ऑटोफ़िल चालू करके, दूसरे ऐप में फ़ील्ड भरे जा सकते हैं!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'खारिज करें';

  @override
  String get enableAutofillSuggestionBannerButton => 'चालू करें';

  @override
  String get preferenceAutoFillDescription =>
      'यह सिर्फ़ Android Oreo (8.0) या उसके बाद के वर्शन पर काम करता है।';

  @override
  String get preferenceTitle => 'सेटिंग';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'पूरे सिस्टम में काम करने वाले शॉर्टकट चालू करें';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'खोज खोलने के लिए, ctrl+alt+f को पूरे सिस्टम के शॉर्टकट के तौर पर रजिस्टर करता है।';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'URL नहीं खोला जा सका';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return '$url नहीं खोला जा सका: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler =>
      'URL खोलने के लिए कोई ऐप्लिकेशन उपलब्ध नहीं है।';

  @override
  String launchedUrl(Object url) {
    return 'URL खोला गया: $url';
  }

  @override
  String get menuItemGeneratePassword => 'पासवर्ड जनरेट करें';

  @override
  String get menuItemPreferences => 'सेटिंग';

  @override
  String get menuItemOpenAnotherFile => 'दूसरी फ़ाइल खोलें';

  @override
  String get menuItemSupport => 'लॉग भेजें';

  @override
  String get menuItemForum => 'सहायता फ़ोरम';

  @override
  String get menuItemForumSubtitle => 'समस्याओं की शिकायत करें और मदद पाएं';

  @override
  String get menuItemHelp => 'सहायता';

  @override
  String get menuItemHelpSubtitle => 'दस्तावेज़ देखें';

  @override
  String get menuItemAbout => 'ऐप के बारे में';

  @override
  String get passwordPlainText => 'पासवर्ड दिखाएं';

  @override
  String get generatorPassword => 'पासवर्ड';

  @override
  String get generatePassword => 'पासवर्ड जनरेट करें';

  @override
  String get doneButtonLabel => 'हो गया';

  @override
  String get useAsDefault => 'डिफ़ॉल्ट के तौर पर इस्तेमाल करें';

  @override
  String get characterSetLowerCase => 'छोटे अक्षर (a-z)';

  @override
  String get characterSetUpperCase => 'बड़े अक्षर (A-Z)';

  @override
  String get characterSetNumeric => 'अंक (0-9)';

  @override
  String get characterSetUmlauts => 'उमलाउट (ä)';

  @override
  String get characterSetSpecial => 'खास वर्ण (@%+)';

  @override
  String get length => 'लंबाई';

  @override
  String get customLength => 'पसंद के मुताबिक लंबाई';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'सिर्फ़ $customMinLength से ज़्यादा लंबाई के लिए इस्तेमाल होता है';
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
      other: '$numFilesString फ़ाइलें सेव की गईं: $files',
      one: 'एक फ़ाइल सेव की गई: $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'फ़ाइलें लॉक करें';

  @override
  String get searchHint => 'खोजें';

  @override
  String get searchButtonLabel => 'खोजें';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get autofillFilterPrefix => 'फ़िल्टर:';

  @override
  String get autofillMatchPrefix => 'इससे मेल खाने वाली एंट्री:';

  @override
  String get autofillPrompt => 'ऑटोफ़िल के लिए पासवर्ड एंट्री चुनें।';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी किया गया।';

  @override
  String get noTitle => '(कोई टाइटल नहीं)';

  @override
  String get noUsername => '(कोई यूज़रनेम नहीं)';

  @override
  String get swipeCopyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get swipeCopyUsername => 'यूज़रनेम कॉपी करें';

  @override
  String get copyUsernameNotExists => 'एंट्री में कोई यूज़रनेम नहीं है।';

  @override
  String get copyPasswordNotExists => 'एंट्री में कोई पासवर्ड नहीं है।';

  @override
  String get doneCopiedField => 'कॉपी किया गया।';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return '$fieldName खाली है।';
  }

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get loadingFile => 'फ़ाइल लोड हो रही है …';

  @override
  String get internalFile => 'इंटरनल फ़ाइल';

  @override
  String get internalFileSubtitle => 'KeyNest से पहले बनाया गया डेटाबेस';

  @override
  String get filePicker => 'फ़ाइल पिकर';

  @override
  String get filePickerSubtitle => 'डिवाइस से फ़ाइल खोलें।';

  @override
  String get credentialsAppBarTitle => 'क्रेडेंशियल';

  @override
  String get masterPasswordInputLabel => 'पासवर्ड';

  @override
  String get masterPasswordIncorrectValidator => 'पासवर्ड गलत है';

  @override
  String get useKeyFile => 'कुंजी फ़ाइल इस्तेमाल करें';

  @override
  String get saveMasterPasswordBiometric =>
      'क्या पासवर्ड को बायोमेट्रिक की-स्टोर में सेव करना है?';

  @override
  String get close => 'बंद करें';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'अमान्य टाइप की फ़ाइल खोलने की कोशिश की गई';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'यह फ़ाइल ($fileName) मान्य KDBX फ़ाइल नहीं लगती। कृपया कोई मान्य KDBX फ़ाइल चुनें या नया पासवर्ड डेटाबेस बनाएं।';
  }

  @override
  String get loadFromUrl => 'URL से डाउनलोड करें';

  @override
  String get loadFromUrlEnterUrl => 'URL डालें';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'कृपया http:// या https:// से शुरू होने वाला पूरा URL डालें';

  @override
  String get loadFromUrlErrorInvalidUrl => 'कृपया मान्य URL डालें।';

  @override
  String get linuxAppArmorWarning =>
      'क्लाउड स्टोरेज के क्रेडेंशियल सेव करने के लिए, KeyNest को Secret Service से संपर्क करने की अनुमति चाहिए।\nकृपया यह कमांड चलाएं:';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get errorLoadFileFromSourceTitle => 'फ़ाइल खोलते समय गड़बड़ी हुई।';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return '$source को नहीं खोला जा सका।\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'फ़ाइल नहीं खोली जा सकी';

  @override
  String errorUnlockFileBody(Object error) {
    return 'फ़ाइल खोलते समय कोई अनजान गड़बड़ी हुई। $error';
  }

  @override
  String get dialogContinue => 'जारी रखें';

  @override
  String get dialogSendErrorReport => 'गड़बड़ी की रिपोर्ट भेजें';

  @override
  String get dialogReportErrorForum =>
      'फ़ोरम/सहायता में गड़बड़ी की शिकायत करें';

  @override
  String get groupFilterDescription =>
      'चुनें कि कौनसे ग्रुप दिखाने हैं (उनके अंदर के ग्रुप भी शामिल होंगे)';

  @override
  String get groupFilterSelectAll => 'सभी चुनें';

  @override
  String get groupFilterDeselectAll => 'सभी का चयन हटाएं';

  @override
  String get createSubgroup => 'सब-ग्रुप बनाएं';

  @override
  String get editAction => 'बदलाव करें';

  @override
  String get masterPasswordDescription =>
      'मास्टर पासवर्ड का इस्तेमाल, आपके पासवर्ड डेटाबेस को सुरक्षित तरीके से एन्क्रिप्ट करने के लिए किया जाता है। इसे ज़रूर याद रखें, इसे वापस नहीं पाया जा सकता।';

  @override
  String get unsavedChangesWarningTitle => 'सेव नहीं किए गए बदलाव';

  @override
  String get unsavedChangesWarningBody =>
      'कुछ बदलाव अभी सेव नहीं किए गए हैं। क्या आपको बदलाव खारिज करने हैं?';

  @override
  String get unsavedChangesDiscardActionLabel => 'बदलाव खारिज करें';

  @override
  String get deletePermanentlyAction => 'हमेशा के लिए मिटाएं';

  @override
  String get deleteAction => 'मिटाएं';

  @override
  String get deletedEntry => 'एंट्री मिटाई गई।';

  @override
  String get successfullyDeletedGroup => 'ग्रुप मिटाया गया।';

  @override
  String get undoButtonLabel => 'पहले जैसा करें';

  @override
  String get saveButtonLabel => 'सेव करें';

  @override
  String get webDavSettings => 'WebDAV सेटिंग';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'आपकी WebDAV सेवा का बेस URL।';

  @override
  String get webDavUrlValidatorError => 'कृपया URL डालें';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'कृपया http:// या https:// वाला मान्य URL डालें';

  @override
  String get webDavAuthUser => 'यूज़रनेम';

  @override
  String get webDavPassword => 'पासवर्ड';

  @override
  String get mergeSuccessDialogTitle => 'पासवर्ड डेटाबेस मर्ज किया गया';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return '$fileName को सेव करते समय टकराव मिला। इसे रिमोट फ़ाइल के साथ मर्ज कर दिया गया: \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'इससे पासवर्ड एंट्री $title हमेशा के लिए मिट जाएगी। इसे पहले जैसा नहीं किया जा सकता। क्या आपको जारी रखना है?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar => 'एंट्री हमेशा के लिए मिटाई गई।';

  @override
  String get initialNewGroupName => 'नया ग्रुप';

  @override
  String get deleteGroupErrorTitle => 'ग्रुप नहीं मिटाया जा सका';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'इस ग्रुप में अब भी दूसरे ग्रुप हैं। फ़िलहाल, सिर्फ़ खाली ग्रुप मिटाए जा सकते हैं।';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'इस ग्रुप में अब भी पासवर्ड एंट्री हैं। फ़िलहाल, सिर्फ़ खाली ग्रुप मिटाए जा सकते हैं।';

  @override
  String get groupListAppBarTitle => 'ग्रुप';

  @override
  String get groupListFilterAppbarTitle => 'ग्रुप के हिसाब से फ़िल्टर करें';

  @override
  String get clearQuickUnlock => 'बायोमेट्रिक स्टोरेज साफ़ करें';

  @override
  String get clearQuickUnlockSubtitle => 'सेव किए गए मास्टर पासवर्ड हटाएं';

  @override
  String get unlock => 'फ़ाइलें अनलॉक करें';

  @override
  String get clearQuickUnlockSuccess =>
      'सेव किए गए मास्टर पासवर्ड, बायोमेट्रिक स्टोरेज से हटाए गए।';

  @override
  String get diacOptIn => 'ऐप में खबरें और सर्वे पाने का विकल्प चुनें।';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return '$browserName में ऑटोफ़िल चालू करें';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName फ़िलहाल अपना पासवर्ड मैनेजर इस्तेमाल करता है। इसकी सेटिंग खोलने के लिए टैप करें और “Autofill using another service” चुनें। इसके बाद, $browserName को रीस्टार्ट करें।';
  }

  @override
  String get enableAutofillDebug => 'ऑटोफ़िल: डीबग चालू करें';

  @override
  String get enableAutofillDebugSubtitle =>
      'हर इनपुट फ़ील्ड के ऊपर जानकारी वाला ओवरले दिखाता है';

  @override
  String get createPasswordDatabase => 'पासवर्ड डेटाबेस बनाएं';

  @override
  String get nameNewPasswordDatabase => 'आपके नए डेटाबेस का नाम';

  @override
  String get validatorNameMissing => 'कृपया अपने नए डेटाबेस का नाम डालें।';

  @override
  String get inputMasterPasswordText => 'मास्टर पासवर्ड';

  @override
  String get masterPasswordMissingCreate =>
      'कृपया ऐसा सुरक्षित पासवर्ड डालें जो याद रह सके।';

  @override
  String get createDatabaseAction => 'डेटाबेस बनाएं';

  @override
  String get databaseExistsError => 'फ़ाइल पहले से मौजूद है';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'डेटाबेस $filePath बनाते समय गड़बड़ी हुई। फ़ाइल पहले से मौजूद है। कृपया कोई दूसरा नाम चुनें।';
  }

  @override
  String get databaseCreateDefaultName => 'PersonalPasswords';

  @override
  String passwordScore(Object score) {
    return 'मज़बूती: 4 में से $score';
  }

  @override
  String get entryInfoGroup => 'ग्रुप:';

  @override
  String sizeBytes(Object count) {
    return '$count बाइट';
  }

  @override
  String get entryAddAttachment => 'अटैचमेंट जोड़ें';

  @override
  String get entryAttachmentSizeWarning =>
      'अटैच की गई फ़ाइलें, पासवर्ड फ़ाइल में ही जोड़ी जाएंगी। इससे पासवर्ड खोलने/सेव करने में काफ़ी ज़्यादा समय लग सकता है।';

  @override
  String get iconPngSizeWarning =>
      'कस्टम आइकॉन, पासवर्ड फ़ाइल में ही जोड़े जाएंगे। इससे पासवर्ड खोलने/सेव करने में काफ़ी ज़्यादा समय लग सकता है।';

  @override
  String get notPngError => 'चुनी गई फ़ाइल PNG नहीं है।';

  @override
  String get entryAddField => 'फ़ील्ड जोड़ें';

  @override
  String get swipeCopyField => 'फ़ील्ड कॉपी करें';

  @override
  String get fieldRename => 'नाम बदलें';

  @override
  String get fieldProtect => 'वैल्यू सुरक्षित करें';

  @override
  String get fieldUnprotect => 'वैल्यू से सुरक्षा हटाएं';

  @override
  String get fieldPresent => 'फ़ुल स्क्रीन पर दिखाएं';

  @override
  String get backupButton => 'क्लाउड में सेव करें';

  @override
  String get dismissBackupButton => 'खारिज करें';

  @override
  String backupWarningMessage(Object databasename) {
    return '$databasename में मौजूद आपके पासवर्ड सिर्फ़ इस डिवाइस पर सेव हैं!';
  }

  @override
  String get saveAs => 'यहां सेव करें...';

  @override
  String get saving => 'सेव हो रहा है';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'क्लाउड स्टोरेज - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'आपको दूसरे पेज पर भेजा जाएगा, जहां आप KeyNest को अपना डेटा ऐक्सेस करने की मंज़ूरी दे सकते हैं।';

  @override
  String get cloudStorageLogInCode => 'कोड डालें';

  @override
  String launchUrlError(Object url) {
    return 'URL नहीं खोला जा सका। कृपया $url पर जाएं';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return '$cloudStorageName में लॉग इन करें';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return '$cloudStorageName की पुष्टि';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'पुष्टि करने वाला कोड';

  @override
  String get cloudStorageAuthErrorTitle => 'पुष्टि करते समय गड़बड़ी हुई';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return '$cloudStorageName पर पुष्टि करते समय गड़बड़ी हुई: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'खोज क्वेरी';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return 'इस फ़ोल्डर में $itemCount आइटम हैं।';
  }

  @override
  String get errorWhileSavingTitle => 'सेव करते समय गड़बड़ी हुई';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'फ़ाइल सेव नहीं की जा सकी: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'माफ़ करें, इस डेटाबेस में सेव नहीं किया जा सकता। कृपया कोई लोकल डेटाबेस फ़ाइल खोलें। या \"यहां सेव करें\" का इस्तेमाल करें।';

  @override
  String get otpInvalidKeyTitle => 'अमान्य कुंजी';

  @override
  String get otpInvalidKeyBody =>
      'डाला गया इनपुट, मान्य base32 TOTP कोड नहीं है। कृपया अपना इनपुट जांचें।';

  @override
  String get otpUnsupportedMigrationTitle => 'यह OTP माइग्रेशन काम नहीं करता';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'फ़िलहाल, एक बार में सिर्फ़ एक आइटम का माइग्रेशन किया जा सकता है। $uriCount मिले';
  }

  @override
  String get otpPromptTitle => 'समय पर आधारित पुष्टि';

  @override
  String get otpPromptHelperText => 'कृपया समय पर आधारित कुंजी डालें।';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'कोड नहीं दिखाया जा सका: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'सीक्रेट कॉपी करें';

  @override
  String get otpEntryLabel => 'वन-टाइम टोकन';

  @override
  String get entryFieldActionRevealField => 'सुरक्षित फ़ील्ड दिखाएं';

  @override
  String get entryAttachmentOpenActionLabel => 'खोलें';

  @override
  String get entryAttachmentShareActionLabel => 'शेयर करें';

  @override
  String get entryAttachmentShareSubject => 'अटैचमेंट';

  @override
  String get entryAttachmentSaveActionLabel => 'डिवाइस पर सेव करें';

  @override
  String get entryAttachmentRemoveActionLabel => 'हटाएं';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'क्या आपको वाकई $attachmentLabel को मिटाना है?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'फ़ील्ड का नाम बदलें';

  @override
  String get removerecentfile => 'छिपाएं';

  @override
  String get entryRenameFieldPromptLabel => 'फ़ील्ड का नया नाम डालें';

  @override
  String get promptDialogPasteActionTooltip => 'क्लिपबोर्ड से चिपकाएं';

  @override
  String get promptDialogPasteHint =>
      'सलाह: अगर चिपकाना है, तो बाईं ओर मौजूद बटन आज़माएं ;-)';

  @override
  String get genericErrorDialogTitle => 'कार्रवाई करते समय गड़बड़ी हुई';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'अचानक कोई गड़बड़ी हुई। $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'लोकल फ़ाइल';

  @override
  String get fileTypePngs => 'इमेज (png)';

  @override
  String get selectIconDialogAction => 'आइकॉन चुनें';

  @override
  String get passwordFilterHideDeleted => 'मिटाई गई एंट्री छिपाएं';

  @override
  String get passwordFilterOnlyDeleted => 'मिटाई गई एंट्री';

  @override
  String changesWithoutSaving(Object fileName) {
    return '\"$fileName\" में आपके कुछ बदलाव हैं, लेकिन इसमें बदलाव सेव नहीं किए जा सकते।';
  }

  @override
  String get changesSaveLocally => 'डिवाइस पर सेव करें';

  @override
  String get databaseRenameInputLabel => 'डेटाबेस का नाम डालें';

  @override
  String get databasePath => 'पाथ';

  @override
  String get databaseColor => 'रंग';

  @override
  String get databaseColorChoose =>
      'फ़ाइलों को अलग-अलग पहचानने के लिए कोई रंग चुनें।';

  @override
  String get databaseAutofill => 'ऑटोफ़िल';

  @override
  String get databaseAutofillSubtitle =>
      'जब ऐप और वेबसाइटें पासवर्ड मांगें, तब इस डेटाबेस की एंट्री के सुझाव दें।';

  @override
  String get databaseAutofillCopyWarning =>
      'ऑटोफ़िल के लिए, इस डेटाबेस की एन्क्रिप्ट की गई एक कॉपी तब तक रखी जाती है, जब तक आप ऑटोफ़िल या डेटाबेस बंद नहीं करते।';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'ऑटोफ़िल के लिए KDBX 4 ज़रूरी है। इसे इस्तेमाल करने के लिए, नीचे इस डेटाबेस को अपग्रेड करें।';

  @override
  String get databaseAutofillSystemHint =>
      'सेटिंग्ज़ › सामान्य › ऑटोफ़िल और पासवर्ड में जाकर भी KeyNest को चालू करें।';

  @override
  String get databaseKdbxVersion => 'KDBX फ़ाइल का वर्शन';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return '$versionName में अपग्रेड करें';
  }

  @override
  String get databaseKdbxUpgradeSuccessful => 'फ़ाइल अपग्रेड करके सेव की गई।';

  @override
  String get databaseReload => 'फिर से लोड करके मर्ज करें';

  @override
  String progressStatus(Object statusProgress) {
    return 'स्थिति: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'मर्ज पूरा हुआ $status';
  }

  @override
  String get closeAndLockFile => 'बंद/लॉक करें';

  @override
  String get addNewPasswordButtonLabel => 'नया पासवर्ड जोड़ें';

  @override
  String get unnamedGroupPlaceholder => '(कोई नाम नहीं)';

  @override
  String get editGroupScreenTitle => 'ग्रुप में बदलाव करें';

  @override
  String get editGroupGroupNameLabel => 'ग्रुप का नाम';

  @override
  String get files => 'फ़ाइलें';

  @override
  String get newGroupDialogTitle => 'नया ग्रुप';

  @override
  String get newGroupDialogInputLabel => 'नए ग्रुप का नाम';

  @override
  String get groupActionShowPasswords => 'पासवर्ड दिखाएं';

  @override
  String get groupActionDelete => 'मिटाएं';

  @override
  String get logoutTooltip => 'लॉग आउट करें';

  @override
  String get shareCodeInputDialogScan => 'QR कोड स्कैन करें';

  @override
  String get changeMasterPasswordActionLabel => 'मास्टर पासवर्ड बदलें';

  @override
  String get changeMasterPasswordScreenTitle => 'मास्टर पासवर्ड बदलें';

  @override
  String get shortcutCopyUsername => 'यूज़रनेम कॉपी करें';

  @override
  String get shortcutCopyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get shortcutCopyTotp => 'TOTP कॉपी करें';

  @override
  String get shortcutMoveUp => 'पिछला पासवर्ड चुनें';

  @override
  String get shortcutMoveDown => 'अगला पासवर्ड चुनें';

  @override
  String get shortcutGeneratePassword => 'पासवर्ड जनरेट करें';

  @override
  String get shortcutCopyUrl => 'URL कॉपी करें';

  @override
  String get shortcutOpenUrl => 'URL खोलें';

  @override
  String get shortcutCancelSearch => 'खोज रद्द करें';

  @override
  String get shortcutShortcutHelp => 'कीबोर्ड शॉर्टकट की सहायता';

  @override
  String get shortcutHelpTitle => 'कीबोर्ड शॉर्टकट';

  @override
  String unexpectedError(String error) {
    return 'अचानक हुई गड़बड़ी: $error';
  }

  @override
  String get scanQrCodeTitle => 'QR कोड स्कैन करें।';

  @override
  String get unsavedChangesKeptTitle => 'बदलाव अभी फ़ाइल में सेव नहीं हुए';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest आपके सबसे नए बदलाव $fileName में सेव नहीं कर सका। उन्हें इस डिवाइस पर एन्क्रिप्ट करके रखा गया है। अगली बार यह फ़ाइल खोलने पर, उन्हें इसमें जोड़ दिया जाएगा।';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'जो बदलाव पहले सेव नहीं हो सके थे, उन्हें $fileName में जोड़ दिया गया।';
  }

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get commonBack => 'वापस जाएं';

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonRemove => 'हटाएं';

  @override
  String get commonTryAgain => 'फिर से कोशिश करें';

  @override
  String get commonRefresh => 'रीफ़्रेश करें';

  @override
  String get commonSelectAll => 'सभी चुनें';

  @override
  String get commonDeselectAll => 'सभी का चयन हटाएं';

  @override
  String get commonCreate => 'बनाएं';

  @override
  String get commonImport => 'इंपोर्ट करें';

  @override
  String get commonExport => 'एक्सपोर्ट करें';

  @override
  String get commonRename => 'नाम बदलें';

  @override
  String get commonMove => 'ले जाएं';

  @override
  String get commonRestore => 'वापस लाएं';

  @override
  String get commonUsername => 'यूज़रनेम';

  @override
  String get commonPassword => 'पासवर्ड';

  @override
  String get commonNotes => 'नोट';

  @override
  String get commonVault => 'वॉल्ट';

  @override
  String get commonCategory => 'कैटगरी';

  @override
  String get commonFolder => 'फ़ोल्डर';

  @override
  String get vaultManagerBadgeLocal => 'लोकल';

  @override
  String get vaultManagerBadgeVault => 'वॉल्ट';

  @override
  String get vaultManagerTitle => 'वॉल्ट और फ़ोल्डर';

  @override
  String get vaultManagerSyncAll => 'सभी वॉल्ट सिंक करें';

  @override
  String get vaultManagerAddOrOpen => 'वॉल्ट जोड़ें / खोलें';

  @override
  String get vaultManagerOpenVaultGroup => 'खुला हुआ वॉल्ट';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'खुले हुए वॉल्ट ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'सभी एंट्री दिखाएं';

  @override
  String get vaultManagerNewVault => 'नया वॉल्ट';

  @override
  String get vaultManagerOpenVault => 'वॉल्ट खोलें';

  @override
  String get vaultManagerEmptyTitle => 'कोई वॉल्ट खुला नहीं है';

  @override
  String get vaultManagerEmptyMessage =>
      'कोई मौजूदा .kdbx डेटाबेस खोलें या एन्क्रिप्ट किया गया नया वॉल्ट बनाएं।';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items आइटम',
      one: '$items आइटम',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders फ़ोल्डर',
      one: '$folders फ़ोल्डर',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'बड़ा करें';

  @override
  String get vaultManagerCollapse => 'छोटा करें';

  @override
  String get vaultManagerVaultOptions => 'वॉल्ट के विकल्प';

  @override
  String get vaultManagerAddRootFolder => 'रूट फ़ोल्डर जोड़ें';

  @override
  String get vaultManagerSyncVault => 'वॉल्ट सिंक करें';

  @override
  String get vaultManagerFilterToVault => 'सिर्फ़ यह वॉल्ट दिखाएं';

  @override
  String get vaultManagerMoveVault => 'वॉल्ट दूसरी जगह ले जाएं';

  @override
  String get vaultManagerCloseOrLock => 'वॉल्ट बंद / लॉक करें';

  @override
  String get vaultManagerDisconnectOrRemove => 'वॉल्ट डिसकनेक्ट करें / हटाएं';

  @override
  String get vaultManagerFolders => 'फ़ोल्डर';

  @override
  String get vaultManagerNewFolderButton => 'नया फ़ोल्डर';

  @override
  String get vaultManagerNoSubfolders =>
      'कोई सब-फ़ोल्डर नहीं है। सभी एंट्री रूट में हैं।';

  @override
  String get vaultManagerViewEntries => 'एंट्री देखें';

  @override
  String get vaultManagerRestoreFolder => 'फ़ोल्डर वापस लाएं';

  @override
  String get vaultManagerPermanentlyDelete => 'हमेशा के लिए मिटाएं';

  @override
  String get vaultManagerAddSubfolder => 'सब-फ़ोल्डर जोड़ें';

  @override
  String get vaultManagerMoveFolder => 'फ़ोल्डर दूसरी जगह ले जाएं';

  @override
  String get vaultManagerDeleteFolder => 'फ़ोल्डर मिटाएं';

  @override
  String get vaultManagerEmptyTrash => 'ट्रैश खाली करें';

  @override
  String get vaultManagerMoveConfirm =>
      'क्या आपको वाकई यह वॉल्ट दूसरी जगह ले जाना है? वॉल्ट फ़ाइल चुनी गई जगह पर ले जाई जाएगी।';

  @override
  String get vaultManagerMoveChooseNext =>
      'इसके बाद, चुनें कि वॉल्ट को कहां सेव करना है। तब से KeyNest नई फ़ाइल इस्तेमाल करेगा।';

  @override
  String get vaultManagerCurrentLocation => 'मौजूदा जगह:';

  @override
  String get vaultManagerNewDestination => 'नई जगह:';

  @override
  String get vaultManagerChooseLocation => 'जगह चुनें';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'सिर्फ़ लोकल वॉल्ट दूसरी जगह ले जाए जा सकते हैं।';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'सिंक होने के दौरान वॉल्ट को दूसरी जगह नहीं ले जाया जा सकता। कृपया सिंक पूरा होने का इंतज़ार करें।';

  @override
  String get vaultManagerMoveSameDestination =>
      'चुनी गई जगह और मौजूदा जगह एक ही है।';

  @override
  String get vaultManagerSelectDestinationFolder => 'डेस्टिनेशन फ़ोल्डर चुनें';

  @override
  String get vaultManagerFileType => 'KeePass डेटाबेस (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'फ़ाइल पहले से मौजूद है';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'इस जगह पर \"$fileName\" नाम की फ़ाइल पहले से मौजूद है। क्या आपको इसे ओवरराइट करना है?';
  }

  @override
  String get vaultManagerOverwrite => 'ओवरराइट करें';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'जगह नहीं चुनी जा सकी: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'नई जगह पर मौजूद फ़ाइल, इंटिग्रिटी की जांच में सही नहीं पाई गई।';

  @override
  String get vaultManagerMoveNotCreated =>
      'नई जगह पर फ़ाइल नहीं बनाई जा सकी या वह खाली है।';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'नई जगह पर मौजूद फ़ाइल, मान्य KDBX फ़ाइल नहीं है।';

  @override
  String get vaultManagerMoveNoPath => 'नई जगह का कोई पाथ उपलब्ध नहीं है।';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'वॉल्ट को $destination में ले जाया गया। $source में पुरानी फ़ाइल अब भी मौजूद है और उसका इस्तेमाल अब नहीं होता: जब उसकी ज़रूरत न हो, तो उसे मिटा दें।';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'वॉल्ट को $destination में ले जाया गया';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'वॉल्ट को दूसरी जगह नहीं ले जाया जा सका: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'गड़बड़ी';

  @override
  String get vaultManagerCloseTitle => 'वॉल्ट बंद करना है?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'क्या आपको वाकई \"$vault\" को लॉक और बंद करना है? सेव नहीं किए गए बदलाव, बंद करने से पहले सेव कर दिए जाएंगे।';
  }

  @override
  String get vaultManagerClose => 'वॉल्ट बंद करें';

  @override
  String vaultManagerClosed(String vault) {
    return 'वॉल्ट $vault बंद किया गया।';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'वॉल्ट बंद नहीं किया जा सका: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'वॉल्ट डिसकनेक्ट करना है?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'क्या आपको वाकई \"$vault\" को KeyNest से डिसकनेक्ट करना है?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'डिस्क पर मौजूद आपकी मूल KDBX डेटाबेस फ़ाइल न तो मिटाई जाएगी और न ही उसमें कोई बदलाव होगा। इससे वॉल्ट सिर्फ़ KeyNest से डिसकनेक्ट होकर हट जाता है, ताकि वह अब न खुले और न ही आपके हाल ही के वॉल्ट में दिखे। \"मौजूदा वॉल्ट खोलें\" का इस्तेमाल करके, इसे कभी भी दोबारा खोला जा सकता है।';

  @override
  String get vaultManagerDisconnect => 'वॉल्ट डिसकनेक्ट करें';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'वॉल्ट \"$vault\" डिसकनेक्ट किया गया। मूल फ़ाइल डिस्क पर सुरक्षित है।';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'वॉल्ट डिसकनेक्ट नहीं किया जा सका: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'नया फ़ोल्डर';

  @override
  String get vaultManagerFolderName => 'फ़ोल्डर का नाम';

  @override
  String get vaultManagerFolderNameHint => 'जैसे, काम, बैंकिंग, सोशल';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'फ़ोल्डर नहीं बनाया जा सका: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'फ़ोल्डर का नाम बदलें';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'फ़ोल्डर का नाम नहीं बदला जा सका: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'रूट फ़ोल्डर ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'फ़ोल्डर को दूसरी जगह नहीं ले जाया जा सका: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'फ़ोल्डर मिटाना है?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return 'क्या फ़ोल्डर \"$folder\" को मिटाकर, उसमें मौजूद सब कुछ रीसायकल बिन में डालना है?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'फ़ोल्डर नहीं मिटाया जा सका: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle => 'फ़ोल्डर हमेशा के लिए मिटाना है?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return 'फ़ोल्डर \"$folder\" को हमेशा के लिए मिटाना है?\n\nइससे यह फ़ोल्डर हमेशा के लिए हट जाएगा।\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries एंट्री',
      one: '$entries एंट्री',
    );
    return 'फ़ोल्डर \"$folder\" को हमेशा के लिए मिटाना है?\n\nइससे यह फ़ोल्डर और $_temp0 हमेशा के लिए हट जाएंगे।\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders सब-फ़ोल्डर',
      one: '$subfolders सब-फ़ोल्डर',
    );
    return 'फ़ोल्डर \"$folder\" को हमेशा के लिए मिटाना है?\n\nइससे यह फ़ोल्डर और $_temp0 हमेशा के लिए हट जाएंगे।\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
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
      other: '$entries एंट्री',
      one: '$entries एंट्री',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders सब-फ़ोल्डर',
      one: '$subfolders सब-फ़ोल्डर',
    );
    return 'फ़ोल्डर \"$folder\" को हमेशा के लिए मिटाना है?\n\nइससे यह फ़ोल्डर, $_temp0 और $_temp1 हमेशा के लिए हट जाएंगे।\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '\"$folder\" को हमेशा के लिए मिटा दिया गया।';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'फ़ोल्डर हमेशा के लिए नहीं मिटाया जा सका: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '\"$folder\" को रूट में वापस लाया गया।';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'फ़ोल्डर वापस नहीं लाया जा सका: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'ट्रैश खाली करना है?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'क्या ट्रैश में मौजूद सभी फ़ोल्डर और एंट्री हमेशा के लिए मिटानी हैं? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।';

  @override
  String get vaultManagerTrashEmptied => 'ट्रैश हमेशा के लिए खाली किया गया।';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'ट्रैश खाली नहीं किया जा सका: $error';
  }

  @override
  String get vaultManagerAddTitle => 'KDBX वॉल्ट जोड़ें';

  @override
  String get vaultManagerCreateNew => 'नया वॉल्ट बनाएं';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'मास्टर पासवर्ड के साथ, एन्क्रिप्ट किया गया नया KDBX डेटाबेस सेट अप करें';

  @override
  String get vaultManagerOpenExisting => 'मौजूदा वॉल्ट खोलें';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'अपने डिवाइस से कोई .kdbx फ़ाइल चुनें और मास्टर पासवर्ड से अनलॉक करें';

  @override
  String get vaultManagerUnnamedFile => 'डेटाबेस';

  @override
  String get vaultManagerEmptyFileTitle => 'खाली फ़ाइल';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'चुनी गई फ़ाइल \"$fileName\" खाली है (0 बाइट)।';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'अमान्य फ़ाइल';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'फ़ाइल \"$fileName\" मान्य KeePass (.kdbx) डेटाबेस नहीं है।';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'चुनी गई फ़ाइल मान्य KeePass (.kdbx) डेटाबेस नहीं है।';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'वॉल्ट \"$vault\" पहले से खुला है।';
  }

  @override
  String get vaultManagerCreateTitle => 'KDBX वॉल्ट बनाएं';

  @override
  String get vaultManagerVaultName => 'वॉल्ट का नाम';

  @override
  String get vaultManagerVaultNameMissing => 'कृपया वॉल्ट का नाम डालें';

  @override
  String get vaultManagerPasswordMissing => 'कृपया मास्टर पासवर्ड डालें';

  @override
  String get vaultManagerPasswordTooShort =>
      'पासवर्ड में कम से कम 6 वर्ण होने चाहिए';

  @override
  String get vaultManagerConfirmPassword => 'मास्टर पासवर्ड की पुष्टि करें';

  @override
  String get vaultManagerPasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get vaultManagerBiometricDetail =>
      'बायोमेट्रिक से इस वॉल्ट को जल्दी अनलॉक करें';

  @override
  String get vaultManagerSaveLocation => 'सेव करने की जगह';

  @override
  String get vaultManagerAppStorageDefault => 'ऐप स्टोरेज (डिफ़ॉल्ट)';

  @override
  String get vaultManagerResetLocation => 'रीसेट करें';

  @override
  String get vaultManagerChangeLocation => 'जगह बदलें';

  @override
  String get vaultManagerCustomLocation => 'अपनी पसंद की जगह चुनें';

  @override
  String get vaultManagerCreateFootnote =>
      'इससे Argon2/AES एन्क्रिप्शन वाली 100% स्टैंडर्ड KDBX फ़ाइल बनती है, जो सभी KeePass ऐप्लिकेशन के साथ काम करती है।';

  @override
  String get vaultManagerCreate => 'वॉल्ट बनाएं';

  @override
  String vaultManagerCreated(String fileName) {
    return 'वॉल्ट \"$fileName\" बनाया और खोला गया!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'वॉल्ट नहीं बना';

  @override
  String get vaultManagerNameTaken =>
      'इस नाम का वॉल्ट पहले से मौजूद है। कोई दूसरा नाम या जगह चुनें।';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'वॉल्ट नहीं बनाया जा सका: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'KeyNest के दस्तावेज़';

  @override
  String get cloudBrowserKeyNestStorage => 'KeyNest स्टोरेज';

  @override
  String get cloudBrowserDocuments => 'दस्तावेज़';

  @override
  String get cloudBrowserAppStorage => 'ऐप स्टोरेज';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'फ़ोल्डर नहीं चुना जा सका: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'क्लाउड वॉल्ट मिटाना है?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'क्या आपको वाकई \"$vault\" को $provider से हमेशा के लिए मिटाना है?';
  }

  @override
  String get cloudBrowserVaultLabel => 'वॉल्ट:';

  @override
  String get cloudBrowserSizeLabel => 'साइज़:';

  @override
  String get cloudBrowserLocationLabel => 'जगह:';

  @override
  String get cloudBrowserDeleteWarning =>
      'चेतावनी: इस कार्रवाई से वॉल्ट फ़ाइल सीधे आपके क्लाउड स्टोरेज से मिट जाती है। आपके क्लाउड प्रोवाइडर के हिसाब से, हो सकता है कि इसे पहले जैसा न किया जा सके या KeyNest से वापस न पाया जा सके।';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'ध्यान दें: यह वॉल्ट फ़िलहाल KeyNest में खुला है। इसे मिटाने पर, चालू सेशन सुरक्षित तरीके से बंद और अलग हो जाएगा।';

  @override
  String get cloudBrowserDeleteFromCloud => 'क्लाउड से मिटाएं';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '\"$vault\" को $provider से मिटाया गया।';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '\"$vault\" को $provider से मिटाया गया। लिंक किए गए लोकल वॉल्ट के लिए सिंक बंद कर दिया गया।';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'वॉल्ट नहीं मिटाया जा सका: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle => 'चुने गए वॉल्ट मिटाने हैं?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट हमेशा के लिए मिटाने हैं',
      one: '$count वॉल्ट हमेशा के लिए मिटाना है',
    );
    return 'क्या आपको वाकई $provider से $_temp0?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'चेतावनी: इस कार्रवाई से फ़ाइलें सीधे आपके क्लाउड स्टोरेज से मिट जाती हैं। इस कार्रवाई को KeyNest से पहले जैसा नहीं किया जा सकता।';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट मिटाए गए',
      one: '$count वॉल्ट मिटाया गया',
    );
    return '$provider से $_temp0।';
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
      other: '$count वॉल्ट मिटाए गए',
      one: '$count वॉल्ट मिटाया गया',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: 'लिंक किए गए $detached लोकल वॉल्ट',
      one: 'लिंक किए गए $detached लोकल वॉल्ट',
    );
    return '$provider से $_temp0। $_temp1 के लिए सिंक बंद कर दिया गया।';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'वॉल्ट नहीं मिटाए जा सके: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'डिवाइस में इंपोर्ट करें';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट',
      one: '$count वॉल्ट',
    );
    return '$_temp0 को लोकल स्टोरेज में इंपोर्ट करना है? क्लाउड पर मौजूद मूल वॉल्ट में न तो कोई बदलाव होगा और न ही उन्हें मिटाया जाएगा।';
  }

  @override
  String get cloudBrowserDestinationLabel => 'डेस्टिनेशन फ़ोल्डर:';

  @override
  String get cloudBrowserChangeDestination => 'बदलें';

  @override
  String get cloudBrowserStartImport => 'इंपोर्ट शुरू करें';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'कृपया डेस्टिनेशन फ़ोल्डर को ऐक्सेस करने की अनुमति दें।';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'डेस्टिनेशन फ़ोल्डर ऐक्सेस नहीं किया जा सकता: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'डाउनलोड की गई फ़ाइल \"$fileName\", एन्क्रिप्ट किया गया मान्य KDBX वॉल्ट नहीं है।';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'फ़ाइल पहले से मौजूद है';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return '\"$fileName\" नाम का लोकल वॉल्ट \"$destination\" में पहले से मौजूद है। क्या आपको इसे ओवरराइट करना है या नए नाम से सेव करना है?';
  }

  @override
  String get cloudBrowserKeepBoth => 'दोनों रखें (नाम बदलें)';

  @override
  String get cloudBrowserOverwrite => 'ओवरराइट करें';

  @override
  String get cloudBrowserNothingImported => 'कुछ भी इंपोर्ट नहीं हुआ।';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट इंपोर्ट किए गए',
      one: '$count वॉल्ट इंपोर्ट किया गया',
    );
    return '$destination में $_temp0।';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'वॉल्ट इंपोर्ट नहीं किया जा सका: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return '$provider ब्राउज़ करें';
  }

  @override
  String get cloudBrowserDeleteSelected => 'चुने गए वॉल्ट क्लाउड से मिटाएं';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return '$provider से वॉल्ट लोड नहीं किए जा सके: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'उपलब्ध वॉल्ट ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle => 'कोई .kdbx वॉल्ट फ़ाइल नहीं मिली';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return '$provider में \"KeyNest\" फ़ोल्डर के अंदर वॉल्ट बनाएं या अपलोड करें।';
  }

  @override
  String get cloudBrowserInfoTitle => 'वॉल्ट का स्टोरेज और पोर्टेबिलिटी';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• KeyNest में खोलें: वॉल्ट सीधे $provider से खुलता है। बदलाव अपने-आप सिंक होते हैं।\n• डिवाइस में इंपोर्ट करें: एन्क्रिप्ट की गई एक अलग .kdbx कॉपी आपके डिवाइस के स्टोरेज में डाउनलोड होती है।';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'KeyNest में खोलें';

  @override
  String cloudBrowserSize(String size) {
    return 'साइज़: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'बदलाव की तारीख: $date';
  }

  @override
  String get cloudBrowserLinked => 'लिंक है / खुला है';

  @override
  String get cloudManagementDisconnectTitle => 'खाता डिसकनेक्ट करना है?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'क्या आपको वाकई $provider को डिसकनेक्ट करना है? आपके लोकल वॉल्ट पूरी तरह सुरक्षित रहेंगे।';
  }

  @override
  String get cloudManagementDisconnect => 'डिसकनेक्ट करें';

  @override
  String get cloudManagementNothingToSync =>
      'सिंक करने के लिए फ़िलहाल कोई वॉल्ट खुला नहीं है।';

  @override
  String get cloudManagementNoneChecked =>
      'सिंक के लिए कोई वॉल्ट नहीं चुना गया है। नीचे कम से कम एक वॉल्ट चुनें।';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट सिंक किए गए',
      one: '$count वॉल्ट सिंक किया गया',
    );
    return '$_temp0।';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'सिंक पूरा हुआ: $succeeded सिंक हुए, $failed में गड़बड़ी हुई।';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'सिंक नहीं हो सका: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return '$provider सिंक';
  }

  @override
  String get cloudManagementBrowse => 'क्लाउड वॉल्ट ब्राउज़ करें';

  @override
  String get cloudManagementConnected => 'कनेक्ट है';

  @override
  String cloudManagementFolder(String folder) {
    return 'फ़ोल्डर: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'हर वॉल्ट का अलग सिंक';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'वे वॉल्ट चुनें जिन्हें आपको अपने $provider खाते के साथ सिंक करना है। जो वॉल्ट नहीं चुने गए हैं उन्हें कभी अपलोड नहीं किया जाएगा।';
  }

  @override
  String get cloudManagementEmptyTitle => 'फ़िलहाल कोई वॉल्ट खुला नहीं है।';

  @override
  String get cloudManagementEmptyMessage =>
      'क्लाउड सिंक सेट अप करने के लिए, KeyNest में कोई वॉल्ट खोलें या इंपोर्ट करें।';

  @override
  String get cloudManagementSyncing => 'सिंक हो रहा है...';

  @override
  String get cloudManagementSyncSelected => 'चुने गए वॉल्ट सिंक करें';

  @override
  String cloudManagementSyncedAt(String date) {
    return '$date को सिंक हुआ';
  }

  @override
  String get cloudManagementSyncedStatus => 'सिंक हो गया';

  @override
  String get cloudManagementConflict => 'टकराव';

  @override
  String get cloudManagementSyncFailed => 'सिंक नहीं हो सका';

  @override
  String get cloudManagementConfigured => 'सिंक के लिए सेट है';

  @override
  String get cloudManagementSyncDisabled => 'सिंक बंद है';

  @override
  String get cloudManagementCloudVault => 'क्लाउड वॉल्ट';

  @override
  String get cloudManagementSyncNow => 'यह वॉल्ट अभी सिंक करें';

  @override
  String get cloudManagementSynchronized => 'सिंक हो गया।';

  @override
  String get cloudConnectFieldsMissing =>
      'कृपया सर्वर और लॉगिन के सभी फ़ील्ड भरें।';

  @override
  String cloudConnectFailed(Object error) {
    return 'कनेक्ट नहीं किया जा सका: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'क्लाउड कनेक्शन सही तरीके से कॉन्फ़िगर नहीं किया गया है। कृपया ऐप के एडमिन से संपर्क करें।';

  @override
  String get cloudConnectDropboxOpened =>
      'Dropbox आपके ब्राउज़र में खुल गया है। लॉग इन करें और \"Allow\" पर टैप करें। Dropbox स्क्रीन पर एक ऑथराइज़ेशन कोड दिखाएगा।';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Dropbox के ऑथराइज़ेशन के लिए ब्राउज़र नहीं खोला जा सका: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'Dropbox का ऑथराइज़ेशन रद्द किया गया: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return '$provider से कनेक्ट हो गया!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Dropbox का ऑथराइज़ेशन नहीं हो सका: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'ऑथराइज़ेशन कोड अमान्य है या उसकी समयसीमा खत्म हो गई है। नया कोड पाने के लिए, कृपया \"Dropbox से कनेक्ट करें\" पर क्लिक करें।';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'कृपया अपना Dropbox ऐक्सेस टोकन डालें।';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Dropbox पर पुष्टि नहीं हो सकी: $error';
  }

  @override
  String get cloudConnectGoogleCancelled => 'Google साइन-इन रद्द किया गया।';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Google Cloud के कॉन्फ़िगरेशन में गड़बड़ी (Developer Error 10)। Android पैकेज का नाम ($packageName) और SHA-1 साइनिंग फ़िंगरप्रिंट, आपके Google Cloud Console के OAuth क्लाइंट में जोड़ा जाना ज़रूरी है।';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Google साइन-इन में गड़बड़ी (12500)। कृपया जांचें कि Google Cloud Console में OAuth कंसेंट स्क्रीन कॉन्फ़िगर है और टेस्ट यूज़र जोड़े गए हैं।';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Google Drive खाता डिसकनेक्ट किया गया। लोकल वॉल्ट सुरक्षित हैं।';

  @override
  String get cloudConnectDropboxDisconnected =>
      'Dropbox खाता डिसकनेक्ट किया गया।';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return '$provider को डिसकनेक्ट नहीं किया जा सका: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return '$provider कनेक्ट करें';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'अपने वॉल्ट को Nextcloud, ownCloud या कस्टम WebDAV के साथ सिंक करें';

  @override
  String get cloudConnectDropboxSubtitle =>
      'अपने पासवर्ड वॉल्ट को अपने Dropbox खाते के साथ सिंक करें';

  @override
  String get cloudConnectGoogleSubtitle =>
      'पासवर्ड डेटाबेस सीधे Google Drive में सेव और सिंक करें';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return '$provider के लिए क्लाउड सिंक सेट अप करें';
  }

  @override
  String get cloudConnectWebDavUrl => 'सर्वर का WebDAV URL';

  @override
  String get cloudConnectWebDavUser => 'यूज़रनेम / ईमेल';

  @override
  String get cloudConnectWebDavPassword => 'पासवर्ड / ऐप पासवर्ड';

  @override
  String get cloudConnectShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get cloudConnectHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get cloudConnectWebDavButton => 'WebDAV कनेक्ट करें और जांचें';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (ब्राउज़र)';

  @override
  String get cloudConnectDropboxModeToken => 'ऐक्सेस टोकन';

  @override
  String get cloudConnectDropboxInfoTitle => 'OAuth 2.0 PKCE ऑथराइज़ेशन';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'एन्क्रिप्ट किए गए अपने KDBX वॉल्ट सिंक करने के लिए, अपना Dropbox खाता सुरक्षित तरीके से कनेक्ट करें। KeyNest आपके ब्राउज़र में Dropbox खोलता है, जहां आप साइन इन करके ऐक्सेस देते हैं।';

  @override
  String get cloudConnectDropboxButton => 'Dropbox से कनेक्ट करें';

  @override
  String get cloudConnectDropboxStepsTitle => 'Dropbox ब्राउज़र में खुल गया है';

  @override
  String get cloudConnectDropboxSteps =>
      '1. अपने ब्राउज़र में लॉग इन करें और \"Allow\" पर टैप करें।\n2. Dropbox स्क्रीन पर एक ऑथराइज़ेशन कोड दिखाएगा।\n3. कनेक्शन पूरा करने के लिए, कोड कॉपी करके नीचे चिपकाएं:';

  @override
  String get cloudConnectDropboxCode => 'Dropbox ऑथराइज़ेशन कोड';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Dropbox से मिला ऑथराइज़ेशन कोड चिपकाएं...';

  @override
  String get cloudConnectPaste => 'क्लिपबोर्ड से चिपकाएं';

  @override
  String get cloudConnectReopenBrowser => 'ब्राउज़र फिर से खोलें';

  @override
  String get cloudConnectStartOver => 'रद्द करें / फिर से शुरू करें';

  @override
  String get cloudConnectComplete => 'कनेक्शन पूरा करें';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'अपने Dropbox Developer Console में ऐक्सेस टोकन जनरेट करें (App Console -> Permissions -> Generate Token)।';

  @override
  String get cloudConnectDropboxToken => 'Dropbox ऐक्सेस टोकन';

  @override
  String get cloudConnectShowToken => 'टोकन दिखाएं';

  @override
  String get cloudConnectHideToken => 'टोकन छिपाएं';

  @override
  String get cloudConnectDropboxConsole => 'Dropbox App Console खोलें';

  @override
  String get cloudConnectDropboxTokenButton => 'ऐक्सेस टोकन से कनेक्ट करें';

  @override
  String get cloudConnectGoogleInfoTitle => 'Google Drive सिंक';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'एन्क्रिप्ट किए गए अपने पासवर्ड वॉल्ट को सुरक्षित तरीके से सेव करने और अपने सभी डिवाइस पर सिंक करने के लिए, अपना Google Drive खाता कनेक्ट करें। कनेक्ट करें पर टैप करने से, ऐक्सेस देने के लिए Google की आधिकारिक साइन-इन स्क्रीन खुलेगी।';

  @override
  String cloudConnectConnectedTo(String provider) {
    return '$provider से कनेक्ट है';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'सेव करने की जगह: $provider में $folder';
  }

  @override
  String get cloudConnectReady => 'वॉल्ट सिंक करने के लिए तैयार';

  @override
  String get cloudConnectDisconnect => 'डिसकनेक्ट करें';

  @override
  String get cloudConnectManagementTitle => 'वॉल्ट मैनेजमेंट';

  @override
  String get cloudConnectManageSync => 'वॉल्ट का सिंक मैनेज करें';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'चुनें कि कौनसे वॉल्ट सिंक होंगे और मैन्युअल तरीके से सिंक करें';

  @override
  String get cloudConnectBrowse => 'क्लाउड वॉल्ट ब्राउज़ और इंपोर्ट करें';

  @override
  String get cloudConnectBrowseSubtitle =>
      'अपने क्लाउड में सेव की गई KDBX फ़ाइलें देखें और इंपोर्ट करें';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'अप-टू-डेट: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'सिंक नहीं हुए: $vaults';
  }

  @override
  String get selectFileIntro => 'कोई KeePass (.kdbx) वॉल्ट खोलें या नया बनाएं।';

  @override
  String get selectFileOnComputer => 'इस कंप्यूटर पर';

  @override
  String get selectFileOnDevice => 'इस डिवाइस पर';

  @override
  String get selectFileOpenComputerSubtitle =>
      'इस कंप्यूटर पर मौजूद .kdbx फ़ाइल';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'फ़ोन स्टोरेज या दस्तावेज़ में मौजूद .kdbx फ़ाइल';

  @override
  String get selectFileCreateComputerSubtitle =>
      'आपके कंप्यूटर पर एन्क्रिप्ट किया गया नया डेटाबेस';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'आपके डिवाइस पर एन्क्रिप्ट किया गया नया डेटाबेस';

  @override
  String get selectFileCloudStorage => 'क्लाउड स्टोरेज';

  @override
  String get selectFileRecentVaults => 'हाल ही के वॉल्ट';

  @override
  String get selectFileVaultOptions => 'वॉल्ट के विकल्प';

  @override
  String get selectFileFileType => 'KeePass डेटाबेस (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'डेटाबेस';

  @override
  String get selectFileEmptyTitle => 'खाली फ़ाइल';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'चुनी गई फ़ाइल \"$fileName\" खाली है (0 बाइट)। कृपया कोई मान्य KeePass (.kdbx) फ़ाइल चुनें।';
  }

  @override
  String get selectFileIncompleteTitle => 'अधूरी / खराब फ़ाइल';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'चुनी गई फ़ाइल \"$fileName\" में सिर्फ़ प्लेसहोल्डर डेटा है, क्योंकि उसे बनाने या सेव करने का काम पूरा नहीं हुआ था। कृपया कोई मान्य .kdbx फ़ाइल चुनें या नया डेटाबेस बनाएं।';
  }

  @override
  String get selectFileInvalidTitle => 'अमान्य KeePass फ़ाइल';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'फ़ाइल \"$fileName\" के हेडर का स्ट्रक्चर, मान्य KeePass हेडर जैसा नहीं है। कृपया पक्का करें कि यह असली .kdbx डेटाबेस फ़ाइल है।';
  }

  @override
  String get selectFilePickerErrorTitle => 'फ़ाइल खोलने में गड़बड़ी';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'चुनी गई फ़ाइल ऐक्सेस नहीं की जा सकी: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'कुंजी फ़ाइल \"$fileName\" खराब या अमान्य है। कृपया सही फ़ाइल ढूंढकर चुनें।';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'यह वॉल्ट कुंजी फ़ाइल \"$fileName\" के साथ सेट अप किया गया है। कृपया उसे ढूंढकर चुनें।';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'यह वॉल्ट कुंजी फ़ाइल \"$fileName\" से सुरक्षित है। अनलॉक करने के लिए, कृपया कुंजी फ़ाइल ढूंढकर चुनें।';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'अमान्य कुंजी फ़ाइल';

  @override
  String get credentialsDeselectKeyFile => 'कुंजी फ़ाइल का चयन हटाएं';

  @override
  String get credentialsInvalidPassword =>
      'मास्टर पासवर्ड गलत है या कुंजी फ़ाइल नहीं चुनी गई है। अगर इस वॉल्ट के लिए कुंजी फ़ाइल ज़रूरी है, तो कृपया उसे नीचे चुनें।';

  @override
  String get credentialsDecryptionFailed =>
      'डिक्रिप्ट नहीं किया जा सका। मास्टर पासवर्ड या कुंजी फ़ाइल गलत है।';

  @override
  String get credentialsAlreadyOpenTitle => 'वॉल्ट पहले से खुला है';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'डेटाबेस \"$vault\" KeyNest में पहले से खुला है।';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'KDBX 4 (Argon2) में अपग्रेड करने के बाद, इसे पहले जैसा नहीं किया जा सकता। साथ ही, KDBX 3 वाले पुराने ऐप इस डेटाबेस को नहीं खोल पाएंगे। क्या जारी रखना है?';

  @override
  String get createFilePasswordFirst =>
      'फ़ाइल की जगह चुनने से पहले, कृपया मास्टर पासवर्ड डालें।';

  @override
  String get createFileConfirmFirst =>
      'कृपया अपने मास्टर पासवर्ड की पुष्टि करें, ताकि दोनों फ़ील्ड मेल खाएं।';

  @override
  String get createFileConfirmPassword => 'मास्टर पासवर्ड की पुष्टि करें';

  @override
  String get createFileConfirmPasswordMissing =>
      'कृपया अपने मास्टर पासवर्ड की पुष्टि करें।';

  @override
  String get createFilePasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get createFileLocationTitle => 'इसे कहां सेव करना है';

  @override
  String get createFileThisComputer => 'यह कंप्यूटर';

  @override
  String get createFilePhoneFolder => 'फ़ोन का फ़ोल्डर';

  @override
  String createFileSelectedPath(String path) {
    return 'चुना गया: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'दस्तावेज़, डेस्कटॉप या आपका चुना हुआ कोई भी फ़ोल्डर';

  @override
  String get createFilePhoneSubtitle => 'फ़ोन स्टोरेज, दस्तावेज़ या SD कार्ड';

  @override
  String get createFilePathLabel => 'फ़ोल्डर का पाथ या फ़ाइल का नाम';

  @override
  String get createFilePathHint => 'फ़ोल्डर का पाथ डालें...';

  @override
  String get createFileBrowsePicker => 'सिस्टम के फ़ाइल पिकर से ब्राउज़ करें';

  @override
  String get createFileDocuments => 'दस्तावेज़';

  @override
  String get createFilePhoneStorage => 'फ़ोन स्टोरेज';

  @override
  String get createFileBrowseFilesystem => 'फ़ाइल सिस्टम ब्राउज़ करें';

  @override
  String get createFileAppStorage => 'ऐप स्टोरेज';

  @override
  String get createFileAppStorageSubtitle =>
      'KeyNest के अंदर रहती है और फ़ाइल मैनेजर में नहीं दिखती';

  @override
  String get createFileCloudStorage => 'क्लाउड स्टोरेज';

  @override
  String createFileCloudTarget(String destination) {
    return 'डेस्टिनेशन: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud या WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (कनेक्ट करें)';
  }

  @override
  String get createFilePathMissing => 'कृपया मान्य फ़ाइल पाथ चुनें या डालें।';

  @override
  String get createFileCloudTargetMissing =>
      'कृपया क्लाउड स्टोरेज में कोई जगह चुनें।';

  @override
  String get lockedScreenUnlockFailed =>
      'इससे KeyNest अनलॉक नहीं हुआ। फिर से कोशिश करें या अपना मास्टर पासवर्ड डालें।';

  @override
  String get lockedScreenBiometricFailed =>
      'बायोमेट्रिक पुष्टि रद्द की गई या नहीं हो सकी।';

  @override
  String get lockedScreenTitle => 'KeyNest लॉक है';

  @override
  String get lockedScreenMessage =>
      'अपने पासवर्ड और आइटम देखने के लिए अनलॉक करें।';

  @override
  String get lockedScreenUnlockBiometrics => 'बायोमेट्रिक से अनलॉक करें';

  @override
  String get lockedScreenEnterPassword => 'मास्टर पासवर्ड डालें';

  @override
  String get lockedScreenOpenOther => 'कोई दूसरा वॉल्ट खोलें';

  @override
  String get cloudStorageBrowseFolders => 'फ़ोल्डर ब्राउज़ करें';

  @override
  String get cloudStorageSearchFiles => 'फ़ाइलें खोजें';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return '$provider से फ़ाइलें लोड नहीं की जा सकीं। अपना कनेक्शन जांचें और फिर से कोशिश करें।\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'सुरक्षा';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'खुले हुए वॉल्ट का मास्टर पासवर्ड बदलें';

  @override
  String get preferencesLockAllSubtitle =>
      'खुले हुए सभी वॉल्ट तुरंत लॉक और सुरक्षित करें';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'क्या आपको वाकई क्विक अनलॉक के क्रेडेंशियल मिटाने हैं और खुले हुए सभी वॉल्ट बंद करने हैं?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'सुरक्षा के लिए डिफ़ॉल्ट रूप से बंद है';

  @override
  String get preferencesVaultStorageHeader => 'वॉल्ट और स्टोरेज';

  @override
  String get preferencesManageVaultsTitle => 'वॉल्ट और फ़ोल्डर मैनेज करें';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालू वॉल्ट',
      one: '$count चालू वॉल्ट',
    );
    return '$_temp0 • फ़ोल्डर व्यवस्थित करें';
  }

  @override
  String get preferencesVaultMergeHeader => 'वॉल्ट मर्ज';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'खुले हुए कई वॉल्ट की एंट्री और फ़ोल्डर एक साथ मिलाएं';

  @override
  String get preferencesCloudHeader => 'आपका अपना क्लाउड';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Google Drive के साथ वॉल्ट डेटाबेस आसानी से सिंक करें';

  @override
  String get preferencesDropboxSubtitle =>
      'अपना Dropbox खाता कनेक्ट करके सिंक करें';

  @override
  String get preferencesWebDavSubtitle =>
      'Nextcloud, ownCloud या कस्टम WebDAV सर्वर कनेक्ट करें';

  @override
  String get preferencesSyncOpenVaultsTitle => 'खुले हुए वॉल्ट अभी सिंक करें';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'खुले हुए वॉल्ट स्टोरेज के साथ सिंक हो रहे हैं, कृपया इंतज़ार करें…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'रिमोट क्लाउड स्टोरेज को लोकल कैश के साथ तुरंत सिंक करें';

  @override
  String get preferencesAutoLockHeader => 'सुरक्षा और ऑटो-लॉक';

  @override
  String get preferencesAutoLockTitle => 'वॉल्ट ऑटो-लॉक करें';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'टाइमआउट: $duration';
  }

  @override
  String get preferencesClipboardClearTitle => 'क्लिपबोर्ड अपने-आप साफ़ करें';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'कॉपी की गई गोपनीय जानकारी मिटाने का समय: $duration';
  }

  @override
  String get preferencesDataHeader => 'डेटा';

  @override
  String get preferencesImportExportSubtitle =>
      'KDBX, CSV, JSON एक्सपोर्ट करें • Bitwarden, LastPass, CSV इंपोर्ट करें';

  @override
  String get preferencesVaultHealthTitle => 'वॉल्ट हेल्थ की खास जानकारी';

  @override
  String get preferencesVaultHealthSubtitle =>
      'कमज़ोर पासवर्ड, डुप्लीकेट, 2FA और कार्ड की समयसीमा जांचें';

  @override
  String get preferencesDuplicatesTitle => 'डुप्लीकेट ढूंढें और हटाएं';

  @override
  String get preferencesDuplicatesSubtitle =>
      'एक जैसे लॉगिन, वेबसाइट और यूज़रनेम ढूंढने के लिए स्कैन करें';

  @override
  String get preferencesCategoriesTitle => 'कैटगरी मैनेज करें';

  @override
  String get preferencesCategoriesSubtitle => 'कस्टम लेबल, रंग और व्यवस्था';

  @override
  String get preferencesRecentlyDeletedTitle => 'हाल ही में मिटाए गए';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'रीसायकल बिन • आइटम वापस लाएं या हमेशा के लिए मिटाएं';

  @override
  String get preferencesToolsHeader => 'टूल';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'मज़बूत पासवर्ड और पासफ़्रेज़ जनरेट करें';

  @override
  String get preferencesAppearanceHeader => 'दिखने का तरीका';

  @override
  String get preferencesWebsiteIconsTitle => 'वेबसाइट के आइकॉन डाउनलोड करें';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'इसे चालू करने पर, $fieldName फ़ील्ड में मौजूद डोमेन नेम का इस्तेमाल करके, बाहरी सेवाओं (Google, DuckDuckGo) से वेबसाइट के आइकॉन का अनुरोध किया जाता है।';
  }

  @override
  String get preferencesAboutTitle => 'KeyNest पासवर्ड मैनेजर';

  @override
  String get preferencesAboutSubtitle =>
      'सहायता, ऐप के बारे में जानकारी और संपर्क';

  @override
  String get preferencesAutoLockImmediate => 'बैकग्राउंड में जाते ही तुरंत';

  @override
  String get preferencesNever => 'कभी नहीं';

  @override
  String get preferencesNeverNotRecommended =>
      'कभी नहीं (सुझाव नहीं दिया जाता)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '$count मिनट',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट (सुझाया गया)',
      one: '$count मिनट (सुझाया गया)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '$count सेकंड',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड (सुझाया गया)',
      one: '$count सेकंड (सुझाया गया)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'KeyNest के बैकग्राउंड में जाने पर डेटाबेस लॉक करें।';

  @override
  String get preferencesClipboardClearMessage =>
      'कॉपी करने के बाद, संवेदनशील क्रेडेंशियल को क्लिपबोर्ड से अपने-आप मिटाएं।';

  @override
  String get preferencesCloudConnected => 'कनेक्ट है';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'कनेक्ट है और सिंक करने के लिए तैयार है';

  @override
  String preferencesCloudConfigure(String provider) {
    return '$provider कॉन्फ़िगर करें';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return '$provider डिसकनेक्ट करें';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return 'क्या आपको वाकई $provider को डिसकनेक्ट करना है? आपकी लोकल वॉल्ट फ़ाइलें नहीं मिटाई जाएंगी।';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return '$provider से डिसकनेक्ट किया गया। आपका लोकल वॉल्ट नहीं मिटाया गया।';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return '$provider से कनेक्ट हो गया!';
  }

  @override
  String get preferencesCloudConnect => 'कनेक्ट करें';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'वॉल्ट को $provider के साथ सिंक करें';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return '$provider बैकअप से वापस लाएं';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return '$provider बैकअप (पिछले 5)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return '$provider के साथ सिंक करने से पहले, कृपया अपना वॉल्ट अनलॉक करें या खोलें।';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return '$provider के साथ सिंक हो रहा है...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'अभी तक कोई लोकल बैकअप नहीं बनाया गया है। $provider के हर सिंक से पहले बैकअप अपने-आप बनते हैं (पिछले 5 बैकअप रखे जाते हैं)।';
  }

  @override
  String get preferencesNoBackupsTitle => 'कोई बैकअप उपलब्ध नहीं है';

  @override
  String get preferencesCloudSyncHint =>
      'खुला हुआ वॉल्ट अभी सिंक करने के लिए टैप करें';

  @override
  String get preferencesCloudSyncNow => 'अभी सिंक करें';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'सिंक से पहले अपने-आप बने पिछले 5 बैकअप देखें और उनसे डेटा वापस लाएं';

  @override
  String get preferencesNoOpenVaultsTitle => 'कोई वॉल्ट खुला नहीं है';

  @override
  String get preferencesSyncCompleted => 'सिंक पूरा हुआ।';

  @override
  String get preferencesSyncFailed => 'सिंक नहीं हो सका।';

  @override
  String preferencesSyncError(String error) {
    return 'सिंक में गड़बड़ी: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'सिंक नहीं हो सका: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'हर सिंक से पहले एक स्नैपशॉट अपने-आप सेव होता है।';

  @override
  String get preferencesBackupVaultNotOpen =>
      'इसे वापस लाने के लिए, इसका वॉल्ट खोलें';

  @override
  String get preferencesRestoreBackupTitle => 'बैकअप वापस लाएं';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return '\"$vault\" में मौजूद सब कुछ $backup के डेटा से बदल दिया जाएगा। मौजूदा स्थिति को नए बैकअप के तौर पर रखा जाता है।';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '\"$vault\" को बैकअप से वापस लाया गया';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'कुछ भी नहीं बदला गया। $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'कुछ भी नहीं बदला गया। बैकअप वापस नहीं लाया जा सका: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'सिंक करने के लिए फ़िलहाल कोई वॉल्ट अनलॉक या खुला नहीं है। कृपया पहले अपना डेटाबेस खोलें या अनलॉक करें। इसके बाद, सिंक करने के लिए इस विकल्प का इस्तेमाल करें।';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: स्टोरेज से मिले अपडेट मर्ज किए गए';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: अप-टू-डेट';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: गड़बड़ी ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'खुले हुए सभी वॉल्ट ($count) सिंक हो गए!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'सिंक पूरा हुआ, लेकिन कुछ समस्याएं आईं:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'बायोमेट्रिक स्टोरेज साफ़ करना है?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'सभी वॉल्ट लॉक हो जाते हैं और उन्हें दोबारा खोलने के लिए आपको मास्टर पासवर्ड की ज़रूरत होगी।';

  @override
  String aboutBrowserError(String url) {
    return 'ब्राउज़र नहीं खोला जा सका। लिंक कॉपी किया गया: $url';
  }

  @override
  String get aboutTitle => 'KeyNest के बारे में';

  @override
  String get aboutRefreshTooltip => 'रिपॉज़िटरी की जानकारी रीफ़्रेश करें';

  @override
  String get aboutRateLimitTitle => 'GitHub API की रेट लिमिट';

  @override
  String get aboutRateLimitMessage =>
      'रिपॉज़िटरी की कैश की गई जानकारी दिखाई जा रही है। रेट लिमिट थोड़ी देर में रीसेट हो जाएगी।';

  @override
  String get aboutOfflineTitle => 'ऑफ़लाइन / कैश किया गया व्यू';

  @override
  String get aboutFooter =>
      'KeyNest • सुरक्षित KeePass पासवर्ड मैनेजर\nज़ीरो-नॉलेज आर्किटेक्चर';

  @override
  String get aboutDescription =>
      'मुफ़्त, ओपन सोर्स और कई प्लैटफ़ॉर्म पर चलने वाला पासवर्ड मैनेजर, जो KeePass KDBX फ़ॉर्मैट पर बना है।';

  @override
  String get aboutProjectHeader => 'प्रोजेक्ट की जानकारी';

  @override
  String get aboutRepositoryTitle => 'GitHub रिपॉज़िटरी';

  @override
  String get aboutUserGuideTitle => 'यूज़र गाइड और दस्तावेज़';

  @override
  String get aboutUserGuideSubtitle => 'आधिकारिक हैंडबुक पढ़ें';

  @override
  String get aboutIssuesTitle => 'इश्यू ट्रैकर';

  @override
  String get aboutIssuesSubtitle =>
      'बग की शिकायत करें और नई सुविधाओं का अनुरोध करें';

  @override
  String get aboutContributingTitle => 'योगदान के दिशा-निर्देश';

  @override
  String get aboutContributingSubtitle =>
      'KeyNest में योगदान करने का तरीका जानें';

  @override
  String get aboutReleaseHeader => 'सबसे नई रिलीज़';

  @override
  String get aboutReleaseNoDescription =>
      'क्या बदला है, इसकी जानकारी GitHub पर मौजूद रिलीज़ नोट में दी गई है।';

  @override
  String get aboutReleaseNotes => 'रिलीज़ नोट';

  @override
  String get aboutReleaseApk => 'APK फ़ाइल';

  @override
  String get aboutLicensesHeader => 'ओपन सोर्स लाइसेंस';

  @override
  String get aboutProjectLicenseTitle => 'प्रोजेक्ट का लाइसेंस';

  @override
  String get aboutPrivacyTitle => 'निजता नीति';

  @override
  String get aboutPrivacySubtitle =>
      'KeyNest क्या सेव करता है और आपके डिवाइस से बाहर क्या जाता है';

  @override
  String get aboutDependencyLicensesTitle => 'तीसरे पक्ष के पैकेज के लाइसेंस';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'ऐप में शामिल ओपन सोर्स पैकेज के लाइसेंस देखें';

  @override
  String get aboutSupportHeader => 'सहायता और संपर्क';

  @override
  String get aboutEmailSupportTitle => 'KeyNest की सहायता टीम को ईमेल करें';

  @override
  String get aboutSendLogsTitle => 'डायग्नोस्टिक लॉग भेजें';

  @override
  String get aboutSendLogsSubtitle =>
      'डायग्नोस्टिक जानकारी सुरक्षित तरीके से तैयार और शेयर करें';

  @override
  String get aboutLoading =>
      'GitHub से KeyNest प्रोजेक्ट का डेटा लोड हो रहा है...';

  @override
  String get appBarMenuThemeSelection => 'थीम चुनें';

  @override
  String get appBarMenuLightTheme => 'लाइट थीम';

  @override
  String get appBarMenuDarkTheme => 'डार्क थीम';

  @override
  String get appBarMenuSendLogs => 'लॉग भेजें';

  @override
  String get importExportTitle => 'इंपोर्ट और एक्सपोर्ट';

  @override
  String get appBarMenuVaultHealth => 'वॉल्ट हेल्थ';

  @override
  String get appBarMenuFindDuplicates => 'डुप्लीकेट ढूंढें';

  @override
  String get appBarMenuSyncOpenVaults => 'खुले हुए वॉल्ट सिंक करें';

  @override
  String get appBarMenuSendLogsSubtitle => 'डायग्नोस्टिक लॉग शेयर करें';

  @override
  String get importExportNoVaultForImport =>
      'इंपोर्ट करने से पहले, कृपया कोई वॉल्ट अनलॉक करें या खोलें।';

  @override
  String get importExportVaultUnavailable =>
      'चुना गया वॉल्ट अब उपलब्ध नहीं है।';

  @override
  String get importExportTrashSelected =>
      'ट्रैश में इंपोर्ट नहीं किया जा सकता। कृपया कोई चालू फ़ोल्डर चुनें।';

  @override
  String get importExportNoVaultForExport =>
      'एक्सपोर्ट करने के लिए कोई वॉल्ट खुला नहीं है।';

  @override
  String get importExportExportingKdbx =>
      'KDBX वॉल्ट एन्क्रिप्ट और एक्सपोर्ट हो रहा है...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return 'एन्क्रिप्ट किया गया KDBX बैकअप एक्सपोर्ट किया गया ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'एक्सपोर्ट नहीं हो सका';

  @override
  String get importExportExportingCsv =>
      'पासवर्ड CSV में एक्सपोर्ट हो रहे हैं...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्रेडेंशियल एक्सपोर्ट किए गए',
      one: '$count क्रेडेंशियल एक्सपोर्ट किया गया',
    );
    return 'CSV में $_temp0।';
  }

  @override
  String get importExportExportingJson =>
      'पासवर्ड JSON में एक्सपोर्ट हो रहे हैं...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्रेडेंशियल एक्सपोर्ट किए गए',
      one: '$count क्रेडेंशियल एक्सपोर्ट किया गया',
    );
    return 'JSON में $_temp0।';
  }

  @override
  String get importExportFileTypeKdbx => 'KeePass डेटाबेस';

  @override
  String importExportCredentialsTitle(String fileName) {
    return '$fileName के क्रेडेंशियल डालें';
  }

  @override
  String get importExportImportingKdbx =>
      'KDBX डिक्रिप्ट और इंपोर्ट हो रहा है...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री मर्ज की गईं',
      one: '$count एंट्री मर्ज की गई',
    );
    return 'KDBX से $_temp0!';
  }

  @override
  String get importExportImportFailed => 'इंपोर्ट नहीं हो सका';

  @override
  String importExportImportError(String error) {
    return 'इंपोर्ट में गड़बड़ी: $error';
  }

  @override
  String get importExportFileTypeCsv => 'CSV या टेक्स्ट फ़ाइल';

  @override
  String get importExportReadingCsv => 'CSV फ़ाइल पढ़ी जा रही है...';

  @override
  String get importExportCsvEmpty =>
      'CSV फ़ाइल खाली है या उसमें हेडर नहीं हैं।';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्रेडेंशियल इंपोर्ट किए गए',
      one: '$count क्रेडेंशियल इंपोर्ट किया गया',
    );
    return '$_temp0!';
  }

  @override
  String get importExportJsonDocument => 'JSON दस्तावेज़';

  @override
  String get importExportImportingJson =>
      'JSON से क्रेडेंशियल इंपोर्ट हो रहे हैं...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्रेडेंशियल इंपोर्ट किए गए',
      one: '$count क्रेडेंशियल इंपोर्ट किया गया',
    );
    return 'JSON से $_temp0!';
  }

  @override
  String get importExportCredentialsMessage =>
      'मास्टर पासवर्ड डालें और/या कुंजी फ़ाइल चुनें:';

  @override
  String get importExportNoKeyFile => 'कोई कुंजी फ़ाइल नहीं चुनी गई';

  @override
  String get importExportKeyFileSelected => 'कुंजी फ़ाइल चुनी गई';

  @override
  String get importExportRemoveKeyFile => 'कुंजी फ़ाइल हटाएं';

  @override
  String get importExportInvalidKeyFile => 'अमान्य कुंजी फ़ाइल';

  @override
  String get importExportFileTypeKeyFiles =>
      'कुंजी फ़ाइलें (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'ब्राउज़ करें';

  @override
  String get importExportUnlockAndMerge => 'अनलॉक करके मर्ज करें';

  @override
  String get importExportExportKdbxTitle => 'KeePass (.kdbx) एक्सपोर्ट करें';

  @override
  String get importExportBadgeEncrypted => 'एन्क्रिप्ट की गई';

  @override
  String get importExportExportKdbxSubtitle =>
      'मास्टर पासवर्ड से सुरक्षित KDBX 4.0 कॉपी। बैकअप के लिए सुरक्षित विकल्प।';

  @override
  String get importExportExportKdbx => 'KDBX एक्सपोर्ट करें';

  @override
  String get importExportExportCsvTitle => 'CSV स्प्रेडशीट एक्सपोर्ट करें';

  @override
  String get importExportBadgeUnencrypted => 'एन्क्रिप्ट नहीं की गई';

  @override
  String get importExportExportCsvSubtitle =>
      'टाइटल, लॉगिन, पासवर्ड, URL और TOTP सीक्रेट, सादे टेक्स्ट में।';

  @override
  String get importExportExportCsv => 'CSV एक्सपोर्ट करें';

  @override
  String get importExportExportJsonTitle => 'JSON दस्तावेज़ एक्सपोर्ट करें';

  @override
  String get importExportExportJsonSubtitle =>
      'एंट्री के सभी फ़ील्ड और कस्टम एट्रिब्यूट, सादे टेक्स्ट में।';

  @override
  String get importExportExportJson => 'JSON एक्सपोर्ट करें';

  @override
  String get importExportImportKdbxTitle => 'KeePass डेटाबेस (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'किसी दूसरे KeePass 3.x / 4.x वॉल्ट की एंट्री अपने मौजूदा डेटाबेस में मर्ज करें।';

  @override
  String get importExportSelectKdbx => '.kdbx चुनें';

  @override
  String get importExportImportCsvTitle => 'CSV स्प्रेडशीट (.csv)';

  @override
  String get importExportBadgeUnified => 'यूनिफ़ाइड इंपोर्ट';

  @override
  String get importExportImportCsvSubtitle =>
      'क्विक इंपोर्ट या कस्टम फ़ील्ड मैपिंग से, Bitwarden, LastPass या किसी भी CSV से क्रेडेंशियल इंपोर्ट करें।';

  @override
  String get importExportImportCsv => 'CSV इंपोर्ट करें';

  @override
  String get importExportImportJsonSubtitle =>
      'KeyNest या Bitwarden की JSON एक्सपोर्ट फ़ाइलों से क्रेडेंशियल इंपोर्ट करें।';

  @override
  String get importExportImportJson => 'JSON इंपोर्ट करें';

  @override
  String get importExportProcessing => 'प्रोसेस हो रहा है...';

  @override
  String get csvImportVaultUnavailable => 'चुना गया वॉल्ट अब उपलब्ध नहीं है।';

  @override
  String get csvImportFailed => 'इंपोर्ट नहीं हो सका।';

  @override
  String get importExportRootFolder => 'रूट';

  @override
  String get csvImportTitle => 'CSV स्प्रेडशीट इंपोर्ट करें';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री',
      one: '$count एंट्री',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'एंट्री इंपोर्ट और एन्क्रिप्ट हो रही हैं...';

  @override
  String get csvImportDestination => 'डेस्टिनेशन वॉल्ट';

  @override
  String get csvImportChangeDestination => 'बदलें';

  @override
  String get csvImportModeQuick => 'क्विक इंपोर्ट';

  @override
  String get csvImportModeCustom => 'कस्टम मैपिंग';

  @override
  String get csvImportModeQuickHint =>
      'क्विक इंपोर्ट, Bitwarden, LastPass, KeePass और सामान्य CSV टेबल के हेडर अपने-आप पहचान लेता है।';

  @override
  String get csvImportSwitchToCustom =>
      'कॉलम खुद चुनने के लिए, कस्टम मैपिंग पर स्विच करें।';

  @override
  String csvImportDetectedColumns(int count) {
    return 'पहचाने गए कॉलम ($count)';
  }

  @override
  String get csvImportCustomize => 'कॉलम असाइनमेंट में बदलाव करें →';

  @override
  String get csvImportModeCustomHint =>
      'हर कॉलम को मैन्युअल तरीके से KeyNest के किसी फ़ील्ड से मैप करें या कस्टम फ़ील्ड बनाएं। आपके चुने गए विकल्प, कॉलम के मूल नामों की जगह लागू होते हैं।';

  @override
  String csvImportColumnAssignments(int count) {
    return 'कॉलम असाइनमेंट ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'कॉलम $number';
  }

  @override
  String csvImportSample(String value) {
    return 'सैंपल: \"$value\"';
  }

  @override
  String get csvImportMapTo => 'इससे मैप करें:';

  @override
  String get csvImportCustomFieldName => 'कस्टम फ़ील्ड का नाम';

  @override
  String get csvImportMapToCustom => 'कस्टम फ़ील्ड (आपका तय किया हुआ)';

  @override
  String get csvImportMapToSkip => 'छोड़ें (इंपोर्ट न करें)';

  @override
  String get csvImportDuplicatesHeader => 'डुप्लीकेट';

  @override
  String get csvImportDuplicatesSkip => 'डुप्लीकेट एंट्री छोड़ें (सुझाया गया)';

  @override
  String get csvImportDuplicatesUpdate =>
      'मौजूदा एंट्री को नई वैल्यू से अपडेट करें';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'दोनों रखें (डुप्लीकेट रिकॉर्ड बनाएं)';

  @override
  String get csvImportPreviewHeader => 'रिकॉर्ड की झलक';

  @override
  String get csvImportHideSecrets => 'सीक्रेट छिपाएं';

  @override
  String get csvImportRevealSecrets => 'सीक्रेट दिखाएं';

  @override
  String get csvImportHide => 'छिपाएं';

  @override
  String get csvImportReveal => 'दिखाएं';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मान्य रिकॉर्ड',
      one: '$count मान्य रिकॉर्ड',
    );
    return '$_temp0 (सैंपल)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समस्याएं मिलीं',
      one: '$count समस्या मिली',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords => 'CSV फ़ाइल में कोई रिकॉर्ड नहीं मिला।';

  @override
  String csvImportRowNumber(int number) {
    return 'पंक्ति #$number';
  }

  @override
  String get csvImportRowValid => 'मान्य';

  @override
  String get csvImportRowInvalid => 'अमान्य';

  @override
  String get csvImportEmptyValue => '(खाली)';

  @override
  String get csvImportMappingErrorTitle => 'मैपिंग में टकराव / अधूरी मैपिंग';

  @override
  String get csvImportButtonBusy => 'इंपोर्ट हो रहा है...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री',
      one: '$count एंट्री',
    );
    return '$_temp0 इंपोर्ट करें';
  }

  @override
  String get mergeVaultsTitle => 'KDBX वॉल्ट मर्ज करें';

  @override
  String get mergeVaultsMerging => 'वॉल्ट मर्ज हो रहे हैं...';

  @override
  String get mergeVaultsMergingDetails =>
      'फ़ोल्डर, अटैचमेंट और एंट्री के फ़ील्ड बनाए रखे जा रहे हैं';

  @override
  String get mergeVaultsDestinationHeader => 'इसमें मर्ज करें';

  @override
  String get mergeVaultsDestinationHint =>
      'वह वॉल्ट जिसमें मर्ज किए गए सभी फ़ोल्डर और एंट्री जोड़ी जाएंगी।';

  @override
  String get mergeVaultsSourcesHeader => 'इनसे मर्ज करें';

  @override
  String get mergeVaultsSourcesHint =>
      'वे वॉल्ट चुनें जिनके फ़ोल्डर और आइटम, डेस्टिनेशन वॉल्ट में मर्ज किए जाएंगे।';

  @override
  String get mergeVaultsStrategyHeader => 'जब कोई एंट्री दोनों में मौजूद हो';

  @override
  String get mergeVaultsStrategyHint =>
      'एक जैसे टाइटल, क्रेडेंशियल या फ़ोल्डर वाली एंट्री के साथ क्या करना है।';

  @override
  String get mergeVaultsPreservationHeader => 'सोर्स वॉल्ट';

  @override
  String get mergeVaultsPreservationHint =>
      'सोर्स वॉल्ट में कभी बदलाव नहीं किया जाता और उन्हें कभी मिटाया नहीं जाता।';

  @override
  String get mergeVaultsStart => 'वॉल्ट मर्ज करना शुरू करें';

  @override
  String get mergeVaultsInsufficientTitle => 'पहले दूसरा वॉल्ट खोलें';

  @override
  String get mergeVaultsOneOpen =>
      'मर्ज करने के लिए दो खुले हुए वॉल्ट चाहिए। अभी एक वॉल्ट खुला है।';

  @override
  String get mergeVaultsNoneOpen =>
      'मर्ज करने के लिए दो खुले हुए वॉल्ट चाहिए। अभी कोई वॉल्ट खुला नहीं है।';

  @override
  String get mergeVaultsOpenManager => 'वॉल्ट मैनेजर खोलें';

  @override
  String get mergeVaultsOverview =>
      'एक या ज़्यादा वॉल्ट के फ़ोल्डर, एंट्री, अटैचमेंट और सुरक्षित फ़ील्ड, किसी दूसरे वॉल्ट में कॉपी करता है। सोर्स वॉल्ट में कोई बदलाव नहीं होता।';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount आइटम',
      one: '$entryCount आइटम',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount फ़ोल्डर',
      one: '$folderCount फ़ोल्डर',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return '$count में से $selectedCount चुने गए';
  }

  @override
  String get mergeVaultsStrategySmartTitle => 'स्मार्ट मर्ज (सुझाया गया)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'पूरी तरह एक जैसे डुप्लीकेट छोड़ देता है। जिन एंट्री में बदलाव हुआ है उनका नया वर्शन रखता है और पुराना वर्शन इतिहास में सेव करता है।';

  @override
  String get mergeVaultsStrategyKeepTitle => 'सब कुछ रखें (डुप्लीकेट भी)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'कभी ओवरराइट नहीं करता। टकराव वाली एंट्री की, \"(Merged)\" सफ़िक्स वाली कॉपी बनाई जाती है, ताकि सभी वर्शन मौजूद रहें।';

  @override
  String get mergeVaultsStrategySkipTitle => 'टकराव वाली एंट्री छोड़ें';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'सिर्फ़ वे एंट्री इंपोर्ट करता है जो डेस्टिनेशन वॉल्ट में पहले से मौजूद नहीं हैं।';

  @override
  String get mergeVaultsPreservedTitle => 'सोर्स वॉल्ट जैसे थे वैसे ही रहेंगे';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'डिस्क पर मौजूद सोर्स KDBX फ़ाइलों में कोई भी बदलाव नहीं होता।';

  @override
  String get mergeVaultsCloseSourcesTitle =>
      'मर्ज करने के बाद सोर्स वॉल्ट बंद करें';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'डेस्टिनेशन वॉल्ट में मर्ज करने के बाद, सोर्स वॉल्ट को चालू सेशन से हटाता है।';

  @override
  String get mergeVaultsNoDestination => 'कोई नहीं';

  @override
  String get mergeVaultsSummaryTitle => 'मर्ज की झलक';

  @override
  String get mergeVaultsSummaryDestination => 'डेस्टिनेशन:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'सोर्स वॉल्ट ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'कोई नहीं चुना गया';

  @override
  String get mergeVaultsSummaryItems => 'मर्ज किए जाने वाले कुल आइटम:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount वॉल्ट',
      one: '$vaultCount वॉल्ट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount आइटम',
      one: '$itemCount आइटम',
    );
    return '$_temp0 में $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'वॉल्ट मर्ज करने की पुष्टि करें';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट',
      one: '$count वॉल्ट',
    );
    return '$_temp0 को \"$vault\" में मर्ज करना है?\n\nचुने गए तरीके के हिसाब से, सभी फ़ोल्डर और एंट्री सुरक्षित तरीके से एक साथ मिलाई जाएंगी।';
  }

  @override
  String get mergeVaultsConfirm => 'अभी मर्ज करें';

  @override
  String get mergeVaultsSuccessTitle => 'मर्ज हो गया';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return '\"$vault\" में मर्ज किया गया:';
  }

  @override
  String get mergeVaultsStatAdded => 'जोड़ी गई नई एंट्री';

  @override
  String get mergeVaultsStatUpdated => 'अपडेट की गई मौजूदा एंट्री';

  @override
  String get mergeVaultsStatDuplicates => 'संभाले / छोड़े गए डुप्लीकेट';

  @override
  String get mergeVaultsStatFolders => 'बनाए गए फ़ोल्डर';

  @override
  String get mergeVaultsFailedTitle => 'मर्ज नहीं हो सका';

  @override
  String get mergeVaultsFailedMessage => 'मर्ज करते समय गड़बड़ी हुई।';

  @override
  String get destinationPickerTitle => 'सेव करने की जगह चुनें';

  @override
  String get destinationPickerFolderName => 'फ़ोल्डर का नाम';

  @override
  String get destinationPickerNewFolder => 'नया फ़ोल्डर';

  @override
  String get destinationPickerSubtitle => 'डेस्टिनेशन वॉल्ट और फ़ोल्डर चुनें';

  @override
  String get destinationPickerConfirm => 'जगह की पुष्टि करें';

  @override
  String get destinationPickerRootFolder => 'रूट फ़ोल्डर';

  @override
  String get destinationPickerSavedIn => 'सेव करने की जगह';

  @override
  String get destinationPickerChange => 'बदलें';

  @override
  String get exportOptionsVaultEmpty =>
      'वॉल्ट में एक्सपोर्ट करने लायक कोई एंट्री नहीं है।';

  @override
  String get exportOptionsNoFolder =>
      'कृपया एक्सपोर्ट करने के लिए कोई फ़ोल्डर चुनें।';

  @override
  String get exportOptionsFolderEmpty =>
      'चुने गए फ़ोल्डर में एक्सपोर्ट करने लायक कोई एंट्री नहीं है।';

  @override
  String get exportOptionsNoEntries =>
      'कृपया एक्सपोर्ट करने के लिए कम से कम एक एंट्री चुनें।';

  @override
  String get exportOptionsNoCredentials =>
      'कृपया एक्सपोर्ट किए जाने वाले KDBX वॉल्ट के लिए मास्टर पासवर्ड सेट करें या कुंजी फ़ाइल चुनें।';

  @override
  String get exportOptionsPasswordMismatch =>
      'एक्सपोर्ट का मास्टर पासवर्ड और उसकी पुष्टि के लिए डाला गया पासवर्ड मेल नहीं खाते।';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'बिना एन्क्रिप्शन के एक्सपोर्ट करने की मंज़ूरी देने के लिए, कृपया \"$vault\" का मास्टर पासवर्ड डालें।';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return '\"$vault\" का मास्टर पासवर्ड गलत है।';
  }

  @override
  String get exportOptionsSubtitle =>
      'एक्सपोर्ट का दायरा, आइटम और सुरक्षा तय करें';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट',
      one: '$count वॉल्ट',
    );
    return 'खुले हुए सभी वॉल्ट ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वॉल्ट',
      one: '$count वॉल्ट',
    );
    return 'खुले हुए सभी वॉल्ट ($_temp0 • $selectedCount चुनी गईं)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault ($count चुनी गईं)';
  }

  @override
  String get exportOptionsScopeHeader => 'क्या एक्सपोर्ट करना है';

  @override
  String get exportOptionsScopeAllVaults => 'सभी वॉल्ट';

  @override
  String get exportOptionsScopeEntireVault => 'पूरा वॉल्ट';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'फ़ोल्डर और सब-फ़ोल्डर';

  @override
  String get exportOptionsScopeSelected => 'चुनी गई एंट्री';

  @override
  String exportOptionsChosenCount(int count) {
    return '$count चुनी गईं';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'एंट्री';

  @override
  String get exportOptionsSearchHint => 'एंट्री खोजें...';

  @override
  String get exportOptionsNoResults => 'कोई एंट्री नहीं मिली';

  @override
  String get exportOptionsUntitled => 'बिना टाइटल वाली';

  @override
  String get exportOptionsUnencryptedTitle =>
      'यह फ़ाइल एन्क्रिप्ट नहीं की जाएगी';

  @override
  String get exportOptionsUnencryptedCsv =>
      'CSV फ़ाइलें बिलकुल भी एन्क्रिप्ट नहीं होतीं। सभी यूज़रनेम, पासवर्ड और 2FA सीक्रेट सादे टेक्स्ट में सेव होंगे, जिन्हें कोई भी ऐप्लिकेशन पढ़ सकता है।';

  @override
  String get exportOptionsUnencryptedJson =>
      'JSON एक्सपोर्ट बिना एन्क्रिप्शन के, सादे टेक्स्ट में सेव होते हैं। इस फ़ाइल को सिर्फ़ सुरक्षित ऑफ़लाइन स्टोरेज में रखें।';

  @override
  String get exportOptionsConfirmHeader => 'अपने मास्टर पासवर्ड की पुष्टि करें';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return '\"$vault\" का मास्टर पासवर्ड';
  }

  @override
  String get exportOptionsNewPasswordHeader =>
      'एक्सपोर्ट की गई फ़ाइल का पासवर्ड';

  @override
  String get exportOptionsNewPasswordHint =>
      'एक्सपोर्ट किए जाने वाले KDBX डेटाबेस को एन्क्रिप्ट करने के लिए, नया मास्टर पासवर्ड बनाएं। क्रेडेंशियल को बिना सोचे-समझे कभी दोबारा इस्तेमाल न करें।';

  @override
  String get exportOptionsNewPasswordLabel =>
      'एक्सपोर्ट के लिए नया मास्टर पासवर्ड';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'एक्सपोर्ट के मास्टर पासवर्ड की पुष्टि करें';

  @override
  String get exportOptionsShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get exportOptionsHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get onboardingFactOffline => '100% ऑफ़लाइन और निजी';

  @override
  String get onboardingFactStandard => 'ओपन KDBX 4.0 स्टैंडर्ड';

  @override
  String get onboardingWelcome => 'KeyNest में आपका स्वागत है';

  @override
  String get onboardingIntro =>
      'KeePass वॉल्ट के लिए लोकल-फ़र्स्ट पासवर्ड मैनेजर। आपका डेटा ऐसी फ़ाइल में रहता है जिस पर आपका कंट्रोल होता है।';

  @override
  String get onboardingSetupHeader => 'अपना वॉल्ट सेट अप करें';

  @override
  String get onboardingCreateVault => 'नया वॉल्ट बनाएं';

  @override
  String get onboardingCreateSubtitleComputer =>
      'इस कंप्यूटर पर एन्क्रिप्ट किया गया नया डेटाबेस';

  @override
  String get onboardingCreateSubtitleDevice =>
      'इस डिवाइस पर एन्क्रिप्ट किया गया नया डेटाबेस';

  @override
  String get onboardingOpenVault => 'मौजूदा वॉल्ट खोलें';

  @override
  String get onboardingOpenVaultSubtitle =>
      'इस डिवाइस या क्लाउड स्टोरेज में मौजूद .kdbx फ़ाइल';

  @override
  String get onboardingCompatibility =>
      'KeePass, KeePassXC और KDBX 4.0 वाले दूसरे ऐप के साथ काम करता है।';

  @override
  String get supportBrowserError => 'ब्राउज़र नहीं खोला जा सका।';

  @override
  String get supportContactTitle => 'सहायता टीम से संपर्क करें';

  @override
  String get supportContactMessage =>
      'ईमेल का कोई डिफ़ॉल्ट ऐप्लिकेशन नहीं मिला। आप सीधे इस पते पर संपर्क कर सकते हैं:';

  @override
  String get supportCopyEmailTooltip => 'ईमेल कॉपी करें';

  @override
  String get supportEmailCopied =>
      'सहायता का ईमेल पता क्लिपबोर्ड पर कॉपी किया गया।';

  @override
  String get supportCopyAddress => 'पता कॉपी करें';

  @override
  String get supportLogsEmailPrompt =>
      'डायग्नोस्टिक लॉग अटैच किए गए हैं, जिनमें से गोपनीय जानकारी हटा दी गई है।\nकृपया नीचे अपनी समस्या या ऐप के व्यवहार के बारे में बताएं:';

  @override
  String get supportLogsEmailOpened =>
      'डायग्नोस्टिक लॉग के साथ ईमेल लिखने की विंडो खोली गई।';

  @override
  String get supportLogsTitle => 'डायग्नोस्टिक लॉग तैयार हैं';

  @override
  String get supportLogsMessage =>
      'डायग्नोस्टिक लॉग से गोपनीय जानकारी हटा दी गई है (सभी सीक्रेट और पासवर्ड छिपा दिए गए हैं)। लॉग कॉपी करें या सहायता टीम को ईमेल करें:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'सेव की गई फ़ाइल: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated =>
      '[...झलक में पूरा नहीं दिखाया गया...]';

  @override
  String get supportCopyLogs => 'लॉग कॉपी करें';

  @override
  String get supportLogsCopied =>
      'गोपनीय जानकारी हटाकर तैयार किए गए डायग्नोस्टिक लॉग, क्लिपबोर्ड पर कॉपी किए गए।';

  @override
  String get supportSendEmail => 'ईमेल से भेजें';

  @override
  String get supportEmailClientError =>
      'ईमेल ऐप नहीं खोला जा सका। लॉग क्लिपबोर्ड पर कॉपी किए गए।';

  @override
  String get manageCategoriesTitle => 'कैटगरी मैनेज करें';

  @override
  String manageCategoriesCreated(String name) {
    return 'कैटगरी \"$name\" बनाई गई।';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'कैटगरी \"$name\" अपडेट की गई।';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return '\"$name\" को मिटाना है?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम हैं',
      one: '$count आइटम है',
    );
    return 'इस कैटगरी में फ़िलहाल $_temp0।\n\nआइटम अपने-आप \"$targetCategory\" में डाल दिए जाएंगे, ताकि कोई भी क्रेडेंशियल न खोए।';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'क्या आपको वाकई यह कस्टम कैटगरी मिटानी है?';

  @override
  String get manageCategoriesMoveAndDelete => 'ले जाएं और मिटाएं';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम ले जाए गए',
      one: '$count आइटम ले जाया गया',
    );
    return 'कैटगरी \"$name\" मिटाई गई। $targetCategory में $_temp0।';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'कैटगरी \"$name\" मिटाई गई।';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'कोई वॉल्ट खुला नहीं है';

  @override
  String get manageCategoriesNoVaultMessage =>
      'किसी वॉल्ट की कैटगरी मैनेज करने के लिए, उसे खोलें या अनलॉक करें।';

  @override
  String get manageCategoriesSortByName => 'नाम के क्रम में लगाएं';

  @override
  String get manageCategoriesSortByItemCount =>
      'आइटम की संख्या के क्रम में लगाएं';

  @override
  String get manageCategoriesNewCategory => 'नई कैटगरी';

  @override
  String get manageCategoriesSearchHint => 'कैटगरी खोजें...';

  @override
  String get manageCategoriesFilterAll => 'सभी';

  @override
  String get manageCategoriesFilterCustom => 'कस्टम';

  @override
  String get manageCategoriesFilterDefault => 'डिफ़ॉल्ट';

  @override
  String get manageCategoriesFilterWithItems => 'आइटम वाली';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return '$categoryCount कैटगरी, $customCount कस्टम, $itemCount आइटम';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return '\"$query\" से मेल खाने वाली कोई कैटगरी नहीं है';
  }

  @override
  String get manageCategoriesNoneInFilter =>
      'इस फ़िल्टर में कोई कैटगरी नहीं है';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम, कस्टम',
      one: '$count आइटम, कस्टम',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'कैटगरी में बदलाव करें';

  @override
  String get manageCategoriesDeleteCategory => 'कैटगरी मिटाएं';

  @override
  String categoryDetailMovedItem(String category) {
    return 'आइटम को \"$category\" में ले जाया गया।';
  }

  @override
  String get categoryDetailAddItem => 'आइटम जोड़ें';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count क्रेडेंशियल असाइन किए गए',
      one: '$count क्रेडेंशियल असाइन किया गया',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'इस कैटगरी में कोई आइटम नहीं है';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'अपने वॉल्ट को व्यवस्थित करने के लिए, \"$category\" में आइटम जोड़ें।';
  }

  @override
  String get categoryDetailAddFirstItem => 'पहला आइटम जोड़ें';

  @override
  String get categoryDetailUntitled => 'बिना टाइटल वाला';

  @override
  String get categoryDetailOpenDetails => 'जानकारी खोलें';

  @override
  String get categoryDetailMoveToCategory => 'कैटगरी में ले जाएं';

  @override
  String get categoryDetailRemoveFromCategory => 'कैटगरी से हटाएं';

  @override
  String get recentlyDeletedTitle => 'हाल ही में मिटाए गए';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'ट्रैश खाली करना है?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count आइटम हमेशा के लिए मिटाने हैं',
      one: '$count आइटम हमेशा के लिए मिटाना है',
    );
    return 'क्या $_temp0? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'ट्रैश खाली करें';

  @override
  String get recentlyDeletedTrashEmptied => 'ट्रैश हमेशा के लिए खाली किया गया।';

  @override
  String get recentlyDeletedEmptyButton => 'खाली करें';

  @override
  String get recentlyDeletedPlaceholderTitle => 'ट्रैश खाली है';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'मिटाए गए आइटम तब तक यहां रहते हैं, जब तक आप उन्हें हमेशा के लिए नहीं हटाते।';

  @override
  String get recentlyDeletedRestored => 'क्रेडेंशियल वापस लाया गया!';

  @override
  String get recentlyDeletedDeleteTitle => 'हमेशा के लिए मिटाना है?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return '\"$title\" को हमेशा के लिए मिटाना है? इसे पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String get recentlyDeletedItemDeleted => 'आइटम हमेशा के लिए मिटाया गया।';

  @override
  String get archivedTitle => 'आर्काइव किए गए';

  @override
  String get archivedEmptyTitle => 'आर्काइव किया गया कोई आइटम नहीं है';

  @override
  String get archivedEmptyMessage =>
      'अपने वॉल्ट को व्यवस्थित रखने के लिए, उन आइटम को आर्काइव करें जिनका अब इस्तेमाल नहीं होता।';

  @override
  String get archivedUnarchived => 'क्रेडेंशियल आर्काइव से निकाला गया!';

  @override
  String get archivedUnarchiveAction => 'आर्काइव से निकालें';

  @override
  String get receiveItemTitle => 'आइटम पाएं';

  @override
  String get receiveItemDescription =>
      'KeyNest वाले किसी दूसरे डिवाइस से QR कोड स्कैन करें या शेयर किए गए क्रेडेंशियल का डेटा चिपकाएं।';

  @override
  String get receiveItemPasteLabel => 'या शेयर कोड चिपकाएं';

  @override
  String get receiveItemImportButton => 'कोड इंपोर्ट करें';

  @override
  String get receiveItemErrorEmpty =>
      'कृपया पहले QR कोड स्कैन करें या शेयर कोड चिपकाएं।';

  @override
  String get receiveItemErrorNoVault =>
      'अनलॉक किया गया कोई वॉल्ट खुला नहीं है। कृपया पहले कोई वॉल्ट अनलॉक करें।';

  @override
  String get receiveItemErrorInvalidOtp =>
      'otpauth:// URI अमान्य है या काम नहीं करता (सिर्फ़ समय पर आधारित TOTP काम करता है)।';

  @override
  String get receiveItemErrorMalformedLink =>
      'keynest://share लिंक का फ़ॉर्मैट गलत है।';

  @override
  String get receiveItemErrorNoData =>
      'keynest://share लिंक में कोई क्रेडेंशियल डेटा नहीं है।';

  @override
  String get receiveItemErrorUnrecognized =>
      'शेयर किया गया डेटा पहचाना नहीं जा सका। ये फ़ॉर्मैट काम करते हैं: keynest://share/..., otpauth://totp/... या JSON।';

  @override
  String get receiveItemErrorCredentialImport =>
      'शेयर किया गया क्रेडेंशियल इंपोर्ट नहीं किया जा सका।';

  @override
  String receiveItemErrorImport(String error) {
    return 'शेयर किया गया आइटम इंपोर्ट नहीं किया जा सका: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return '2FA आइटम \"$title\" इंपोर्ट किया गया।';
  }

  @override
  String get receiveItemImported =>
      'शेयर किया गया क्रेडेंशियल इंपोर्ट किया गया।';

  @override
  String get homeTabSecrets => 'सीक्रेट';

  @override
  String get homeTabRecords => 'रिकॉर्ड';

  @override
  String get homeTabCards => 'कार्ड';

  @override
  String get homeTabNotes => 'नोट';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'आइटम जोड़ें';

  @override
  String get homeSwitchVault => 'वॉल्ट स्विच करें';

  @override
  String get homeManageVaults => 'वॉल्ट मैनेज करें';

  @override
  String get homeLockVault => 'वॉल्ट लॉक करें';

  @override
  String get mainAllVaults => 'सभी वॉल्ट';

  @override
  String mainSearchVaultHint(String vault) {
    return '$vault में खोजें';
  }

  @override
  String get mainSearchAllVaultsHint => 'सभी वॉल्ट में खोजें';

  @override
  String get mainForward => 'आगे जाएं';

  @override
  String get mainNewItem => 'नया आइटम';

  @override
  String get mainNewItemShortcut => 'नया आइटम (Ctrl+N)';

  @override
  String get mainNewItemButton => 'नया आइटम';

  @override
  String get mainMoreActions => 'ज़्यादा कार्रवाइयां';

  @override
  String get mainFilterByCategory => 'कैटगरी के हिसाब से फ़िल्टर करें';

  @override
  String get mainShowAllItems => 'सभी आइटम दिखाएं';

  @override
  String get mainShowFavoritesOnly => 'सिर्फ़ पसंदीदा दिखाएं';

  @override
  String get mainClearFilter => 'फ़िल्टर हटाएं';

  @override
  String get mainSortEntriesBy => 'एंट्री को इस क्रम में लगाएं';

  @override
  String get mainEmptyAddRecord => 'रिकॉर्ड जोड़ें';

  @override
  String get mainEmptyAddCard => 'कार्ड जोड़ें';

  @override
  String get mainEmptyAddNote => 'नोट जोड़ें';

  @override
  String get mainEmptyAdd2fa => '2FA कोड जोड़ें';

  @override
  String get mainEmptySelectRecord =>
      'जानकारी देखने या उसमें बदलाव करने के लिए, सूची से कोई रिकॉर्ड चुनें';

  @override
  String get mainEmptySelectCard =>
      'जानकारी देखने या उसमें बदलाव करने के लिए, सूची से कोई कार्ड चुनें';

  @override
  String get mainEmptySelectNote =>
      'जानकारी देखने या उसमें बदलाव करने के लिए, सूची से कोई नोट चुनें';

  @override
  String get mainEmptySelect2fa =>
      'जानकारी देखने या उसमें बदलाव करने के लिए, सूची से कोई 2FA खाता चुनें';

  @override
  String get mainEmptySelectItem =>
      'जानकारी देखने या उसमें बदलाव करने के लिए, सूची से कोई आइटम चुनें';

  @override
  String get mainClearSearch => 'खोज हटाएं';

  @override
  String get navRailTooltipSecrets => 'सीक्रेट / पासवर्ड (Ctrl+1)';

  @override
  String get navRailTooltipRecords => 'निजी रिकॉर्ड और आईडी (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'पेमेंट कार्ड (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'एन्क्रिप्ट किए गए नोट (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'ऑथेंटिकेटर कोड (Ctrl+5)';

  @override
  String get navRailFolders => 'फ़ोल्डर';

  @override
  String get navRailVaults => 'वॉल्ट';

  @override
  String get navRailLock => 'लॉक करें';

  @override
  String get topChipsSortNameAscending => 'क्रम: A-Z';

  @override
  String get topChipsSortNameDescending => 'क्रम: Z-A';

  @override
  String get topChipsSortModified => 'क्रम: बदलाव की तारीख';

  @override
  String get topChipsSortCreated => 'क्रम: बनाने की तारीख';

  @override
  String get topChipsSelectVault => 'वॉल्ट चुनें';

  @override
  String get topChipsSelectVaultSubtitle => 'चालू डेटाबेस बदलें या सभी देखें';

  @override
  String get topChipsAllVaultItems => 'सभी वॉल्ट के आइटम';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'खुले हुए सभी वॉल्ट के आइटम दिखाता है ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'वॉल्ट के आइटम क्रम में लगाएं';

  @override
  String get topChipsSortByTitleAscending => 'टाइटल (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'वर्णमाला के क्रम में';

  @override
  String get topChipsSortByTitleDescending => 'टाइटल (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'वर्णमाला के उलटे क्रम में';

  @override
  String get topChipsSortByDateModified => 'बदलाव की तारीख';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'हाल ही में अपडेट किए गए आइटम पहले';

  @override
  String get topChipsSortByDateCreated => 'बनाने की तारीख';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'सबसे नए आइटम पहले';

  @override
  String get topChipsFavorites => 'पसंदीदा';

  @override
  String get topChipsClearCategory => 'कैटगरी फ़िल्टर हटाएं';

  @override
  String get headerFoldersAndGroups => 'फ़ोल्डर और ग्रुप';

  @override
  String get searchBarHint => 'वॉल्ट में खोजें...';

  @override
  String get searchBarSortItems => 'आइटम क्रम में लगाएं';

  @override
  String get searchBarListView => 'सूची व्यू';

  @override
  String get searchBarGridView => 'ग्रिड व्यू';

  @override
  String get categoryPickerFilterTitle => 'कैटगरी के हिसाब से फ़िल्टर करें';

  @override
  String get categoryPickerChooseTitle => 'कैटगरी चुनें';

  @override
  String get categoryPickerAll => 'सभी';

  @override
  String get categoryEditorNewTitle => 'नई कस्टम कैटगरी';

  @override
  String get categoryEditorName => 'कैटगरी का नाम';

  @override
  String get categoryEditorEditing => 'कैटगरी में बदलाव';

  @override
  String get categoryEditorPreview => 'लाइव झलक';

  @override
  String get categoryEditorBuiltInHelp => 'बिल्ट-इन कैटगरी के नाम नहीं बदलते';

  @override
  String get categoryEditorNameHint => 'जैसे, गेमिंग, क्रिप्टो, टैक्स';

  @override
  String get categoryEditorColor => 'कैटगरी का रंग';

  @override
  String get categoryEditorIcon => 'कैटगरी का आइकॉन';

  @override
  String get categoryEditorNameMissing => 'नाम डालें';

  @override
  String get categoryEditorNameTaken => 'यह कैटगरी पहले से मौजूद है';

  @override
  String get categoryEditorSaveChanges => 'बदलाव सेव करें';

  @override
  String get categoryEditorCreate => 'कैटगरी बनाएं';

  @override
  String get duplicateWarningUntitled => 'बिना टाइटल वाला आइटम';

  @override
  String get duplicateWarningTitle => 'संभावित डुप्लीकेट';

  @override
  String get duplicateWarningSubtitle =>
      'इससे मिलती-जुलती जानकारी वाली एंट्री पहले से मौजूद है';

  @override
  String duplicateWarningUsername(String username) {
    return 'यूज़रनेम: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'मौजूदा एंट्री खोलें';

  @override
  String get duplicateWarningSaveAnyway => 'फिर भी नए आइटम के तौर पर सेव करें';

  @override
  String get duplicateWarningKeepEditing => 'बदलाव जारी रखें';

  @override
  String get emptyStateAddPassword => 'पासवर्ड जोड़ें';

  @override
  String get emptyStateAddRecord => 'रिकॉर्ड जोड़ें';

  @override
  String get emptyStateAddCard => 'कार्ड जोड़ें';

  @override
  String get emptyStateAddNote => 'नोट जोड़ें';

  @override
  String get emptyStateAdd2fa => '2FA खाता जोड़ें';

  @override
  String get emptyStateDesktopSubtitle => 'आइटम जोड़ने के बाद, वे यहां दिखेंगे';

  @override
  String get emptyStateNoItems => 'कोई आइटम नहीं है';

  @override
  String get emptyStateItemsTitle => 'आपका वॉल्ट खाली है';

  @override
  String get emptyStateItemsSubtitle =>
      'कोई पासवर्ड सेव करें और वह यहां दिखेगा।';

  @override
  String get emptyStateNoRecords => 'कोई रिकॉर्ड नहीं है';

  @override
  String get emptyStateRecordsTitle => 'अभी तक कोई रिकॉर्ड नहीं है';

  @override
  String get emptyStateRecordsSubtitle =>
      'पासपोर्ट, लाइसेंस, बैंक खाते और सदस्यताएं।';

  @override
  String get emptyStateNoCards => 'कोई कार्ड नहीं है';

  @override
  String get emptyStateCardsTitle => 'आपका वॉलेट, पूरी तरह सुरक्षित';

  @override
  String get emptyStateCardsSubtitle =>
      'चेकआउट के समय इस्तेमाल करने के लिए, क्रेडिट या डेबिट कार्ड सेव करें।';

  @override
  String get emptyStateNoNotes => 'कोई नोट नहीं है';

  @override
  String get emptyStateNotesTitle => 'आपके नोट के लिए सुरक्षित जगह';

  @override
  String get emptyStateNotesSubtitle =>
      'रिकवरी कोड, दरवाज़े के कोड या कोई भी निजी जानकारी।';

  @override
  String get emptyStateNo2fa => 'कोई 2FA खाता नहीं है';

  @override
  String get emptyState2faTitle => 'अभी तक कोई 2FA खाता नहीं है';

  @override
  String get emptyState2faSubtitle =>
      'साइन-इन कोड यहां पाने के लिए, QR कोड स्कैन करें या कुंजी डालें।';

  @override
  String get popupMenuDismiss => 'खारिज करें';

  @override
  String get totpTileLabel => 'वन-टाइम पासवर्ड';

  @override
  String get totpTileReveal => 'TOTP दिखाएं';

  @override
  String get totpTileHide => 'TOTP छिपाएं';

  @override
  String get totpTileDeleteField => 'फ़ील्ड मिटाएं';

  @override
  String duplicatesScanFailed(String error) {
    return 'स्कैन नहीं हो सका: $error';
  }

  @override
  String get duplicatesDeleteTitle => 'डुप्लीकेट मिटाना है?';

  @override
  String duplicatesDeleteBody(String title) {
    return '\"$title\" को रीसायकल बिन में ले जाना है?';
  }

  @override
  String get duplicatesItemFallback => 'आइटम';

  @override
  String get duplicatesMoveToTrash => 'ट्रैश में ले जाएं';

  @override
  String get duplicatesMovedToTrash => 'डुप्लीकेट को ट्रैश में ले जाया गया';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'डुप्लीकेट नहीं मिटाया जा सका: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लीकेट मिटाने हैं?',
      one: '$count डुप्लीकेट मिटाना है?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'चुने गए $count डुप्लीकेट आइटम को रीसायकल बिन में ले जाना है?',
      one: 'चुने गए $count डुप्लीकेट आइटम को रीसायकल बिन में ले जाना है?',
    );
    return '$_temp0\n\nमुख्य क्रेडेंशियल पूरी तरह सुरक्षित रहेंगे और उनमें कोई बदलाव नहीं होगा।';
  }

  @override
  String get duplicatesBatchAction => 'डुप्लीकेट मिटाएं';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लीकेट ट्रैश में ले जाए गए',
      one: '$count डुप्लीकेट ट्रैश में ले जाया गया',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'डुप्लीकेट नहीं मिटाए जा सके: $error';
  }

  @override
  String get duplicatesMergeTitle => 'आइटम मर्ज करने हैं?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return '\"$duplicate\" को \"$primary\" में मर्ज करें। अलग नोट और कस्टम फ़ील्ड, मुख्य आइटम में कॉपी कर दिए जाएंगे और डुप्लीकेट को ट्रैश में ले जाया जाएगा।';
  }

  @override
  String get duplicatesDuplicateFallback => 'डुप्लीकेट';

  @override
  String get duplicatesPrimaryFallback => 'मुख्य';

  @override
  String get duplicatesMergeAction => 'आइटम मर्ज करें';

  @override
  String get duplicatesMerged => 'मर्ज हो गया!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'मर्ज नहीं किया जा सका: $error';
  }

  @override
  String get duplicatesTitle => 'डुप्लीकेट ढूंढें';

  @override
  String get duplicatesNoVault => 'कोई वॉल्ट खुला नहीं है।';

  @override
  String duplicatesVaultFallback(int number) {
    return 'वॉल्ट $number';
  }

  @override
  String get duplicatesDeleteAll => 'सभी डुप्लीकेट मिटाएं';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count डुप्लीकेट मिटाने हैं?',
      one: '$count डुप्लीकेट मिटाना है?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return '$count चुने गए';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'चुने गए मिटाएं ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'चुने गए $count डुप्लीकेट मिटाने हैं?',
      one: 'चुना गया $count डुप्लीकेट मिटाना है?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'डुप्लीकेट ढूंढने के लिए वॉल्ट स्कैन हो रहा है ($percent%)...';
  }

  @override
  String get duplicatesScanning =>
      'डुप्लीकेट ढूंढने के लिए वॉल्ट स्कैन हो रहा है...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other: '$groupCount डुप्लीकेट ग्रुप (कुल $duplicateCount डुप्लीकेट)',
      one: '$groupCount डुप्लीकेट ग्रुप (कुल $duplicateCount डुप्लीकेट)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'कई डुप्लीकेट एक साथ हटाने के लिए उन्हें चुनें या सभी डुप्लीकेट एक बार में मिटाएं। मुख्य एंट्री बनी रहेंगी।';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'सभी डुप्लीकेट मिटाएं ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'कोई डुप्लीकेट नहीं मिला';

  @override
  String get duplicatesEmptyMessage =>
      'इस वॉल्ट की हर एंट्री का लॉगिन और वेबसाइट अलग है।';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'डुप्लीकेट मिटाएं';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लीकेट',
      one: '$count डुप्लीकेट',
    );
    return 'ग्रुप के $_temp0 को मिटाना है?';
  }

  @override
  String get duplicatesPrimaryKept => 'मुख्य (रखा गया)';

  @override
  String get duplicatesViewPrimary => 'मुख्य आइटम देखें';

  @override
  String get duplicatesMergeIntoPrimary => 'मुख्य आइटम में मर्ज करें';

  @override
  String get duplicatesDeleteTooltip => 'डुप्लीकेट मिटाएं';

  @override
  String get vaultHealthNoPassword => 'कोई पासवर्ड नहीं';

  @override
  String get vaultHealthVeryWeak => 'बहुत कमज़ोर';

  @override
  String get vaultHealthWeak => 'कमज़ोर';

  @override
  String get vaultHealthFair => 'ठीक-ठाक';

  @override
  String get vaultHealthRatingStrong => 'हेल्थ अच्छी है';

  @override
  String get vaultHealthRatingModerate => 'हेल्थ ठीक-ठाक है';

  @override
  String get vaultHealthRatingAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get vaultHealthRatingAction => 'कार्रवाई करने का सुझाव है';

  @override
  String get vaultHealthTitle => 'वॉल्ट हेल्थ की खास जानकारी';

  @override
  String get vaultHealthRescan => 'वॉल्ट फिर से स्कैन करें';

  @override
  String get vaultHealthNoVaultTitle => 'कोई वॉल्ट खुला नहीं है।';

  @override
  String get vaultHealthNoVaultMessage =>
      'किसी वॉल्ट के पासवर्ड, कोड और कार्ड जांचने के लिए उसे खोलें।';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'वॉल्ट की सुरक्षा जांची जा रही है ($percent%)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'कोई डेटा उपलब्ध नहीं है';

  @override
  String get vaultHealthNoDataMessage =>
      'वॉल्ट को फिर से जांचने के लिए, सबसे ऊपर मौजूद बटन का इस्तेमाल करें।';

  @override
  String get vaultHealthWeakTitle => 'कमज़ोर पासवर्ड';

  @override
  String get vaultHealthWeakNone => 'सभी पासवर्ड ज़रूरत के मुताबिक मज़बूत हैं';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पासवर्ड का अंदाज़ा लगाना आसान है',
      one: '$count पासवर्ड का अंदाज़ा लगाना आसान है',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'कोई यूज़रनेम नहीं';

  @override
  String get vaultHealthReusedTitle => 'दोबारा इस्तेमाल किए गए पासवर्ड';

  @override
  String get vaultHealthReusedNone =>
      'एक से ज़्यादा खातों में इस्तेमाल होने वाला कोई पासवर्ड नहीं मिला';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पासवर्ड सेट',
      one: '$count पासवर्ड सेट',
    );
    return '$_temp0 का इस्तेमाल कई खातों में हो रहा है';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'डुप्लीकेट क्लीनर खोलें';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'दोबारा इस्तेमाल ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle => 'टू-फ़ैक्टर (2FA) के बिना';

  @override
  String get vaultHealthMissing2faNone =>
      'सभी लॉगिन पर TOTP / 2FA सुरक्षा चालू है';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खातों',
      one: '$count खाते',
    );
    return '$_temp0 में वन-टाइम कोड नहीं है';
  }

  @override
  String get vaultHealthNo2faBadge => '2FA नहीं है';

  @override
  String get vaultHealthExpiredTitle => 'समयसीमा खत्म हो चुके पेमेंट कार्ड';

  @override
  String get vaultHealthExpiredNone =>
      'किसी भी क्रेडिट या डेबिट कार्ड की समयसीमा खत्म नहीं हुई है';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कार्ड की समयसीमा खत्म हो चुकी है',
      one: '$count कार्ड की समयसीमा खत्म हो चुकी है',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'पेमेंट कार्ड';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • समयसीमा: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'समयसीमा: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'समयसीमा खत्म';

  @override
  String vaultHealthNoIssues(int total) {
    return '$total आइटम में सुरक्षा से जुड़ी कोई समस्या नहीं मिली।';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$total में से $count आइटम पर ध्यान देने की ज़रूरत है।',
      one: '$total में से $count आइटम पर ध्यान देने की ज़रूरत है।',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'छोटा करें';

  @override
  String get vaultHealthExpand => 'बड़ा करें';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री',
      one: '$count एंट्री',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'कार्ड खोजें...';

  @override
  String get cardsTabCredit => 'क्रेडिट';

  @override
  String get cardsTabDebit => 'डेबिट';

  @override
  String cardsTabNoMatch(String query) {
    return '\"$query\" से मेल खाने वाला कोई कार्ड नहीं मिला';
  }

  @override
  String get cardsTabNoFavorites => 'कोई पसंदीदा कार्ड नहीं मिला';

  @override
  String get cardsTabNoCards => 'कोई कार्ड नहीं मिला';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कार्ड',
      one: '$count कार्ड',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'नोट खोजें...';

  @override
  String notesTabNoMatch(String query) {
    return '\"$query\" से मेल खाने वाला कोई नोट नहीं मिला';
  }

  @override
  String get notesTabNoFavorites => 'कोई पसंदीदा नोट नहीं मिला';

  @override
  String get notesTabNoNotes => 'कोई नोट नहीं मिला';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोट',
      one: '$count नोट',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'बिना टाइटल वाला नोट';

  @override
  String get notesTabNoContent => 'कोई कॉन्टेंट नहीं है';

  @override
  String get recordsTabSearchHint => 'रिकॉर्ड खोजें...';

  @override
  String recordsTabNoMatch(String query) {
    return '\"$query\" के लिए कोई रिकॉर्ड नहीं मिला';
  }

  @override
  String get recordsTabNoFavorites => 'कोई पसंदीदा रिकॉर्ड नहीं मिला';

  @override
  String get recordsTabNoRecords => 'कोई रिकॉर्ड नहीं मिला';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिकॉर्ड',
      one: '$count रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'टू-फ़ैक्टर खाता जोड़ें';

  @override
  String get authenticatorScanSubtitle => 'स्टैंडर्ड TOTP QR कोड स्कैन करें';

  @override
  String get authenticatorEnterManually => 'कुंजी खुद डालें';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'सीक्रेट कुंजी और खाते की जानकारी डालें';

  @override
  String get authenticatorScanTitle => 'TOTP QR कोड स्कैन करें';

  @override
  String get authenticatorInvalidQrCode =>
      'यह मान्य TOTP QR कोड नहीं है। TOTP QR कोड को फ़्रेम के अंदर रखें।';

  @override
  String get authenticatorScanNotParsed =>
      'स्कैन किए गए कोड को पूरी तरह पढ़ा नहीं जा सका। आप फ़ील्ड में खुद बदलाव कर सकते हैं।';

  @override
  String get authenticatorSearchHint => '2FA खाते खोजें...';

  @override
  String get authenticatorAddAccount => 'खाता जोड़ें';

  @override
  String authenticatorNoMatch(String query) {
    return '\"$query\" के लिए कोई 2FA खाता नहीं मिला';
  }

  @override
  String get authenticatorNoFavorites => 'कोई पसंदीदा 2FA खाता नहीं मिला';

  @override
  String get authenticatorNoAccounts => 'कोई 2FA खाता नहीं मिला';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाते',
      one: '$count खाता',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => '2FA खाता';

  @override
  String get authenticatorOtpCodeLabel => 'OTP कोड';

  @override
  String get authenticatorViewDetails => 'जानकारी देखें';

  @override
  String get authenticatorEditEntry => 'एंट्री में बदलाव करें';

  @override
  String get groupListNewGroup => 'नया ग्रुप';

  @override
  String get groupListMoreOptions => 'ज़्यादा विकल्प';

  @override
  String get groupEditFolderIcon => 'फ़ोल्डर का आइकॉन';

  @override
  String get groupEditNameRequired => 'फ़ोल्डर का नाम ज़रूरी है';

  @override
  String get passwordListCopyTo => 'यहां कॉपी करें';

  @override
  String get passwordListMoveTo => 'यहां ले जाएं';

  @override
  String get passwordListFolderFallback => 'फ़ोल्डर';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$vault के \"$folder\" में $count आइटम कॉपी किए गए।',
      one: '$vault के \"$folder\" में $count आइटम कॉपी किया गया।',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'आइटम कॉपी नहीं किए जा सके: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$vault के \"$folder\" में $count आइटम ले जाए गए।',
      one: '$vault के \"$folder\" में $count आइटम ले जाया गया।',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'आइटम नहीं ले जाए जा सके: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री हमेशा के लिए मिटानी हैं?',
      one: '$count एंट्री हमेशा के लिए मिटानी है?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री मिटानी हैं?',
      one: '$count एंट्री मिटानी है?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'क्या आपको वाकई चुने गए $count आइटम हमेशा के लिए मिटाने हैं? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।',
      one:
          'क्या आपको वाकई चुना गया $count आइटम हमेशा के लिए मिटाना है? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'क्या आपको वाकई चुने गए $count आइटम मिटाने हैं? इन्हें रीसायकल बिन में ले जाया जाएगा (रीसायकल बिन बंद होने पर, इन्हें हमेशा के लिए मिटा दिया जाएगा)।',
      one:
          'क्या आपको वाकई चुना गया $count आइटम मिटाना है? इसे रीसायकल बिन में ले जाया जाएगा (रीसायकल बिन बंद होने पर, इसे हमेशा के लिए मिटा दिया जाएगा)।',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम हमेशा के लिए मिटाए गए।',
      one: '$count आइटम हमेशा के लिए मिटाया गया।',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम मिटाए गए।',
      one: '$count आइटम मिटाया गया।',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'आइटम नहीं मिटाए जा सके: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return '$count चुने गए';
  }

  @override
  String get passwordListUpOneFolder => 'एक फ़ोल्डर ऊपर जाएं';

  @override
  String get passwordListFolderOptions => 'फ़ोल्डर के विकल्प';

  @override
  String get passwordListRenameFolder => 'फ़ोल्डर का नाम बदलें';

  @override
  String get passwordListAddSubfolder => 'सब-फ़ोल्डर जोड़ें';

  @override
  String get passwordListDeleteFolder => 'फ़ोल्डर मिटाएं';

  @override
  String get passwordListFolderName => 'फ़ोल्डर का नाम';

  @override
  String passwordListFolderRenamed(String name) {
    return 'फ़ोल्डर का नाम बदलकर \"$name\" किया गया।';
  }

  @override
  String get passwordListErrorTitle => 'गड़बड़ी';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'फ़ोल्डर का नाम नहीं बदला जा सका: $error';
  }

  @override
  String get passwordListNewSubfolder => 'नया सब-फ़ोल्डर';

  @override
  String get passwordListFolderNameHint => 'जैसे, काम, बैंकिंग, सोशल';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'सब-फ़ोल्डर \"$name\" बनाया गया।';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'सब-फ़ोल्डर नहीं बनाया जा सका: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'फ़ोल्डर हमेशा के लिए मिटाना है?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return 'फ़ोल्डर \"$folder\" और उसके सभी आइटम को हमेशा के लिए मिटाना है?\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'फ़ोल्डर \"$folder\" हमेशा के लिए मिटाया गया।';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'फ़ोल्डर नहीं मिटाया जा सका: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'फ़ोल्डर मिटाना है?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return 'क्या फ़ोल्डर \"$folder\" को मिटाकर, उसमें मौजूद सब कुछ ट्रैश में डालना है?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'फ़ोल्डर \"$folder\" को ट्रैश में ले जाया गया।';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount एंट्री',
      one: '$entryCount एंट्री',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount सब-फ़ोल्डर',
      one: '$subfolderCount सब-फ़ोल्डर',
    );
    return 'क्या आपको वाकई ट्रैश में मौजूद सभी आइटम ($_temp0, $_temp1) हमेशा के लिए मिटाने हैं?\n\nइस कार्रवाई को पहले जैसा नहीं किया जा सकता।';
  }

  @override
  String get passwordListTrashEmptied => 'ट्रैश खाली किया गया।';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'ट्रैश खाली नहीं किया जा सका: $error';
  }

  @override
  String get passwordListFolderEmpty => 'खाली';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount आइटम',
      one: '$itemCount आइटम',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount सब-फ़ोल्डर',
      one: '$subfolderCount सब-फ़ोल्डर',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'ट्रैश खाली है।';

  @override
  String get passwordListNoMatch => 'मेल खाने वाला कोई सीक्रेट नहीं मिला';

  @override
  String get passwordListFolderIsEmpty => 'यह फ़ोल्डर खाली है';

  @override
  String get passwordListAddEntry => 'एंट्री जोड़ें';

  @override
  String get passwordListSecureNote => 'सुरक्षित नोट';

  @override
  String get passwordListAuthenticator => '2FA ऑथेंटिकेटर';

  @override
  String get passwordListAuthenticatorCode => 'ऑथेंटिकेटर कोड';

  @override
  String get passwordListRemoveFromFavorites => 'पसंदीदा से हटाएं';

  @override
  String get passwordListAddToFavorites => 'पसंदीदा में जोड़ें';

  @override
  String get passwordListCopyPassword => 'पासवर्ड कॉपी करें';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'पसंदीदा सेव नहीं किया जा सका: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'फ़ोल्डर में ले जाएं';

  @override
  String get itemDetailDuplicate => 'डुप्लीकेट बनाएं';

  @override
  String get itemDetailHistory => 'इतिहास';

  @override
  String itemDetailHistoryCount(int count) {
    return 'इतिहास ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return '\"$folder\" में रखा गया';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return '$vault » $folder में \"$title\" का डुप्लीकेट बनाया गया';
  }

  @override
  String get itemDetailDiscardTitle => 'बदलाव खारिज करने हैं?';

  @override
  String get itemDetailDiscardAction => 'खारिज करें';

  @override
  String get itemDetailKeepEditing => 'बदलाव जारी रखें';

  @override
  String get itemDetailAttachments => 'अटैचमेंट';

  @override
  String get itemDetailMoreDetails => 'ज़्यादा जानकारी';

  @override
  String get itemDetailScanTotpTitle => 'TOTP QR कोड स्कैन करें';

  @override
  String get itemDetailTotpSecretMissing => 'कृपया सीक्रेट कुंजी डालें';

  @override
  String get itemDetailTotpDigits => 'अंक';

  @override
  String get itemDetailTotpAlgorithm => 'एल्गोरिदम';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (डिफ़ॉल्ट)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'दूसरे फ़ोल्डर में ले जाएं';

  @override
  String get itemDetailRemoveFavorite => 'पसंदीदा से हटाएं';

  @override
  String get itemDetailAddFavorite => 'पसंदीदा में जोड़ें';

  @override
  String get itemDetailShowValue => 'वैल्यू दिखाएं';

  @override
  String get itemDetailHideValue => 'वैल्यू छिपाएं';

  @override
  String get itemDetailYes => 'हां';

  @override
  String get itemDetailNo => 'नहीं';

  @override
  String get itemDetailTags => 'टैग';

  @override
  String itemDetailLastModified(String date) {
    return 'पिछला बदलाव: $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'बनाने की तारीख: $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'इतिहास देखें ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'बदलाव सेव किए गए';

  @override
  String get entryDetailsFallbackName => 'एंट्री';

  @override
  String get entryDetailsDeleteTitle => 'एंट्री मिटाएं';

  @override
  String get entryDetailsDeleteConfirm => 'क्या आपको वाकई यह एंट्री मिटानी है?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'क्या आपको वाकई यह एंट्री हमेशा के लिए मिटानी है? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।';

  @override
  String get entryDetailsDeletedPermanently => 'एंट्री हमेशा के लिए मिटाई गई।';

  @override
  String get entryDetailsTitleRequiredMessage => 'टाइटल ज़रूरी है।';

  @override
  String get entryDetailsTitleRequired => 'टाइटल ज़रूरी है';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'यूज़रनेम या ईमेल में से कम से कम एक ज़रूरी है।';

  @override
  String get entryDetailsSelection => 'चुना गया टेक्स्ट';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'फ़ील्ड \"$fieldName\" पहले से मौजूद है।';
  }

  @override
  String get entryDetailsProtected => 'सुरक्षित';

  @override
  String get entryDetailsDeleteFieldTitle => 'फ़ील्ड मिटाएं';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'क्या आपको वाकई \"$fieldName\" को मिटाना है?';
  }

  @override
  String get entryDetailsPasswordHistory => 'पासवर्ड का इतिहास';

  @override
  String get entryDetailsPickDate => 'तारीख चुनने के लिए टैप करें (YYYY-MM-DD)';

  @override
  String get entryDetailsSwitchEnabled => 'चालू है';

  @override
  String get entryDetailsSwitchDisabled => 'बंद है';

  @override
  String get entryDetailsSwitchOn => 'चालू';

  @override
  String get entryDetailsSwitchOff => 'बंद';

  @override
  String get entryDetailsOtpNoData => 'OTP फ़ील्ड में कोई डेटा नहीं है।';

  @override
  String get entryDetailsOtpUnknownFormat =>
      'OTP का फ़ॉर्मैट पहचाना नहीं जा सका';

  @override
  String get entryDetailsOtpCode => 'OTP कोड';

  @override
  String get entryDetailsRawOtpSecret => 'रॉ OTP सीक्रेट';

  @override
  String get entryDetailsEditTotp => 'TOTP सेटिंग में बदलाव करें';

  @override
  String get entryDetailsTotpSecretLabel => 'सीक्रेट कुंजी या otpauth:// URI';

  @override
  String get entryDetailsTotpInvalidUri => 'अमान्य otpauth:// URI';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'सिर्फ़ समय पर आधारित TOTP URI (otpauth://totp/...) काम करते हैं';

  @override
  String get entryDetailsTotpMissingSecret =>
      'otpauth:// URI में secret पैरामीटर मौजूद नहीं है';

  @override
  String get entryDetailsTotpPeriodSeconds => 'अवधि (सेकंड)';

  @override
  String get entryDetailsTotpInvalidNumber => 'अमान्य';

  @override
  String get entryDetailsTotpProtectHint =>
      'देखने के मोड में, TOTP को तब तक बिंदुओं से छिपाकर रखें, जब तक उसे दिखाने के लिए न कहा जाए';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return '$fieldName जोड़ें';
  }

  @override
  String get entryDetailsHideField => 'फ़ील्ड छिपाएं';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'पासवर्ड जनरेट करें ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'URL खोलें ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'बिना टाइटल वाला आइटम';

  @override
  String get entryDetailsEmail => 'ईमेल';

  @override
  String get entryDetailsOpenWebsite => 'वेबसाइट खोलें';

  @override
  String get entryDetailsCopyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get entryDetailsCopyUsername => 'यूज़रनेम कॉपी करें';

  @override
  String get entryDetailsKindLogin => 'लॉगिन';

  @override
  String entryDetailsKindLoginCategory(String category) {
    return 'लॉगिन · $category';
  }

  @override
  String passwordHistoryTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'नोट का इतिहास',
        'card': 'कार्ड नंबर का इतिहास',
        'other': 'पासवर्ड का इतिहास',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'कोई पिछला नोट नहीं है',
        'card': 'कोई पिछला कार्ड नंबर नहीं है',
        'other': 'कोई पिछला पासवर्ड नहीं है',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'इस आइटम में जब भी बदलाव होता है, उसके पिछले वर्शन रखे जाते हैं।';

  @override
  String get passwordHistoryUnknownDate => 'तारीख की जानकारी नहीं है';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(खाली)';

  @override
  String get passwordHistoryHide => 'छिपाएं';

  @override
  String get passwordHistoryReveal => 'दिखाएं';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'पुराना नोट',
        'card': 'पुराना कार्ड नंबर',
        'other': 'पुराना पासवर्ड',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'यह नोट वापस लाएं',
        'card': 'यह कार्ड नंबर वापस लाएं',
        'other': 'यह पासवर्ड वापस लाएं',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'नोट वापस लाना है?',
        'card': 'कार्ड नंबर वापस लाना है?',
        'other': 'पासवर्ड वापस लाना है?',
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
            'आपका मौजूदा नोट इतिहास में सेव कर दिया जाएगा और उसकी जगह यह वर्शन वापस लाया जाएगा।',
        'card':
            'आपका मौजूदा कार्ड नंबर इतिहास में सेव कर दिया जाएगा और उसकी जगह यह वर्शन वापस लाया जाएगा।',
        'other':
            'आपका मौजूदा पासवर्ड इतिहास में सेव कर दिया जाएगा और उसकी जगह यह वर्शन वापस लाया जाएगा।',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'नोट वापस लाया गया!',
        'card': 'कार्ड नंबर वापस लाया गया!',
        'other': 'पासवर्ड वापस लाया गया!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'नोट वापस नहीं लाया जा सका: $error',
        'card': 'कार्ड नंबर वापस नहीं लाया जा सका: $error',
        'other': 'पासवर्ड वापस नहीं लाया जा सका: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'नोट';

  @override
  String get noteDetailsDiscardConfirm =>
      'आपके कुछ बदलाव सेव नहीं हुए हैं और वे मिट जाएंगे। क्या उन्हें खारिज करना है?';

  @override
  String get noteDetailsTitleRequired => 'नोट का टाइटल ज़रूरी है।';

  @override
  String get noteDetailsContentRequired => 'नोट का कॉन्टेंट ज़रूरी है।';

  @override
  String get noteDetailsSaved => 'नोट एन्क्रिप्ट किए गए वॉल्ट में सेव किया गया';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'नोट सेव करते समय गड़बड़ी हुई: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'अटैचमेंट जोड़ने से पहले, कृपया नोट सेव करें।';

  @override
  String noteDetailsAttached(String fileName) {
    return '\"$fileName\" को अटैच किया गया';
  }

  @override
  String get noteDetailsNewTitle => 'नया नोट';

  @override
  String get noteDetailsEditTitle => 'नोट में बदलाव करें';

  @override
  String get noteDetailsDeleteTitle => 'नोट मिटाएं';

  @override
  String get noteDetailsDeleteConfirm => 'क्या आपको वाकई यह नोट मिटाना है?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'क्या आपको वाकई यह नोट हमेशा के लिए मिटाना है? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।';

  @override
  String get noteDetailsDeletedPermanently => 'नोट हमेशा के लिए मिटाया गया';

  @override
  String get noteDetailsDeleted => 'नोट मिटाया गया';

  @override
  String get noteDetailsUntitled => 'बिना टाइटल वाला नोट';

  @override
  String get noteDetailsKind => 'सुरक्षित नोट';

  @override
  String get noteDetailsContentLabel => 'नोट का कॉन्टेंट';

  @override
  String get noteDetailsReveal => 'नोट दिखाएं';

  @override
  String get noteDetailsHide => 'नोट छिपाएं';

  @override
  String get noteDetailsEmpty => 'यह नोट खाली है।';

  @override
  String get noteDetailsAttachFile => 'फ़ाइल अटैच करें';

  @override
  String get noteDetailsTitleHint => 'रिकवरी कोड, दरवाज़े का कोड';

  @override
  String get noteDetailsBodyHint => 'अपना नोट लिखें';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'अटैचमेंट हटाएं';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'अटैचमेंट हटाएं';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return 'नोट से \"$fileName\" को हटाना है?';
  }

  @override
  String get noteDetailsAddFile => 'फ़ाइल जोड़ें';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'फ़ाइलें अटैच करने के लिए, पहले नोट सेव करें।';

  @override
  String get cardDetailsFallbackName => 'कार्ड';

  @override
  String get cardDetailsUntitled => 'कार्ड की जानकारी';

  @override
  String get cardDetailsDeleteTitle => 'कार्ड मिटाएं';

  @override
  String get cardDetailsDeleteConfirm =>
      'क्या आपको वाकई यह पेमेंट कार्ड मिटाना है?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'क्या आपको वाकई यह कार्ड हमेशा के लिए मिटाना है? इस कार्रवाई को पहले जैसा नहीं किया जा सकता।';

  @override
  String get cardDetailsDeletedPermanently => 'कार्ड हमेशा के लिए मिटाया गया';

  @override
  String get cardDetailsDeleted => 'कार्ड मिटाया गया';

  @override
  String get cardDetailsKind => 'पेमेंट कार्ड';

  @override
  String get cardDetailsCardholder => 'कार्डधारक';

  @override
  String get cardDetailsNotSpecified => 'जानकारी नहीं दी गई';

  @override
  String get cardDetailsNumber => 'कार्ड नंबर';

  @override
  String get cardDetailsExpires => 'समयसीमा';

  @override
  String get cardDetailsSecurityCode => 'सुरक्षा कोड';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'कार्ड नंबर';

  @override
  String get paymentCardType => 'कार्ड का टाइप';

  @override
  String get paymentCardNetwork => 'नेटवर्क';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/YY';

  @override
  String get paymentCardHolderPlaceholder => 'कार्डधारक का नाम';

  @override
  String get addPaymentCardDiscardConfirm =>
      'कार्ड में किए गए कुछ बदलाव सेव नहीं हुए हैं और वे मिट जाएंगे। क्या उन्हें खारिज करना है?';

  @override
  String get addPaymentCardNoVault =>
      'कार्ड सेव करने के लिए कोई वॉल्ट नहीं चुना गया है।';

  @override
  String get addPaymentCardHolderRequired => 'कार्डधारक का नाम ज़रूरी है।';

  @override
  String get addPaymentCardNumberRequired => 'कार्ड नंबर ज़रूरी है।';

  @override
  String get addPaymentCardNumberInvalid =>
      'कार्ड नंबर में 13 से 19 अंक होने चाहिए।';

  @override
  String get addPaymentCardExpiryRequired =>
      'समयसीमा खत्म होने की तारीख ज़रूरी है।';

  @override
  String get addPaymentCardExpiryInvalid =>
      'समयसीमा खत्म होने की तारीख का फ़ॉर्मैट गलत है (MM/YY होना चाहिए)।';

  @override
  String get addPaymentCardExpired => 'कार्ड की समयसीमा खत्म हो चुकी है।';

  @override
  String get addPaymentCardCvcRequired => 'CVC ज़रूरी है।';

  @override
  String get addPaymentCardCvcInvalid =>
      'CVC, 3 या 4 अंकों का मान्य कोड होना चाहिए।';

  @override
  String get addPaymentCardSaved =>
      'कार्ड वॉल्ट में सुरक्षित तरीके से सेव किया गया';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'कार्ड सेव नहीं किया जा सका: $error';
  }

  @override
  String get addPaymentCardExpiry => 'समयसीमा';

  @override
  String get addPaymentCardPreviousYear => 'पिछला साल';

  @override
  String get addPaymentCardNextYear => 'अगला साल';

  @override
  String get addPaymentCardTitle => 'कार्ड जोड़ें';

  @override
  String get addPaymentCardEditTitle => 'कार्ड में बदलाव करें';

  @override
  String get addPaymentCardSelectExpiry => 'समयसीमा की तारीख चुनें';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 अंक';

  @override
  String get addPaymentCardTitleLabel => 'कार्ड का टाइटल (ज़रूरी नहीं)';

  @override
  String get addPaymentCardTitleHint => 'जैसे, निजी Amex, ट्रैवल Visa';

  @override
  String get addPaymentCardHolder => 'कार्डधारक का नाम';

  @override
  String get addPaymentCardHolderHint => 'कार्ड पर मौजूद नाम';

  @override
  String get addPaymentCardNumberHint => '13 से 19 अंक';

  @override
  String get addPaymentCardPin => 'कार्ड का PIN (ज़रूरी नहीं)';

  @override
  String get addPaymentCardGeneratePin => 'रैंडम PIN जनरेट करें';

  @override
  String get addPaymentCardPinHint => '4 से 6 अंक';

  @override
  String get addPaymentCardNotes => 'नोट (ज़रूरी नहीं)';

  @override
  String get addPaymentCardNotesHint => 'बिलिंग पता, कस्टमर केयर नंबर वगैरह';

  @override
  String get addPaymentCardAppearance => 'दिखने का तरीका';

  @override
  String get addPaymentCardColor => 'कार्ड का रंग';

  @override
  String get addPaymentCardSecondaryColor => 'दूसरा रंग';

  @override
  String get addPaymentCardGradient => 'ग्रेडिएंट';

  @override
  String get addPaymentCardGradientDiagonal => 'तिरछा';

  @override
  String get addPaymentCardGradientHorizontal => 'हॉरिज़ॉन्टल';

  @override
  String get addPaymentCardGradientVertical => 'वर्टिकल';

  @override
  String get addPaymentCardFinish => 'फ़िनिश';

  @override
  String get addPaymentCardFinishMatte => 'मैट';

  @override
  String get addPaymentCardFinishMetal => 'मेटल';

  @override
  String get addPaymentCardFinishPlastic => 'प्लास्टिक';

  @override
  String get addPaymentCardOrientation => 'ओरिएंटेशन';

  @override
  String get addPaymentCardLandscape => 'लैंडस्केप';

  @override
  String get addPaymentCardPortrait => 'पोर्ट्रेट';

  @override
  String get addPaymentCardNamePosition => 'नाम की जगह';

  @override
  String get addPaymentCardNameLeft => 'बाएं';

  @override
  String get addPaymentCardNameCenter => 'बीच में';

  @override
  String get addPaymentCardNameRight => 'दाएं';

  @override
  String get addPaymentCardSave => 'कार्ड सेव करें';

  @override
  String get addPaymentCardMonthJan => 'जन॰';

  @override
  String get addPaymentCardMonthFeb => 'फ़र॰';

  @override
  String get addPaymentCardMonthMar => 'मार्च';

  @override
  String get addPaymentCardMonthApr => 'अप्रैल';

  @override
  String get addPaymentCardMonthMay => 'मई';

  @override
  String get addPaymentCardMonthJun => 'जून';

  @override
  String get addPaymentCardMonthJul => 'जुल॰';

  @override
  String get addPaymentCardMonthAug => 'अग॰';

  @override
  String get addPaymentCardMonthSep => 'सित॰';

  @override
  String get addPaymentCardMonthOct => 'अक्तू॰';

  @override
  String get addPaymentCardMonthNov => 'नव॰';

  @override
  String get addPaymentCardMonthDec => 'दिस॰';

  @override
  String get addTwoFactorTitle => '2FA खाता जोड़ें';

  @override
  String get addTwoFactorPaste => 'कुंजी / URI चिपकाएं';

  @override
  String get addTwoFactorScanInvalid =>
      'यह मान्य TOTP QR कोड नहीं है। TOTP QR कोड को फ़्रेम के अंदर रखें।';

  @override
  String get addTwoFactorScanned => 'QR कोड स्कैन करके जानकारी भर दी गई';

  @override
  String get addTwoFactorScanUnsupported =>
      'स्कैन किए गए कोड का TOTP फ़ॉर्मैट काम नहीं करता';

  @override
  String get addTwoFactorClipboardEmpty => 'क्लिपबोर्ड खाली है';

  @override
  String get addTwoFactorPasted => 'TOTP डेटा चिपकाया गया';

  @override
  String get addTwoFactorClipboardInvalid =>
      'क्लिपबोर्ड में मान्य TOTP डेटा नहीं है';

  @override
  String get addTwoFactorNoVault =>
      'कृपया कोई खुला हुआ मान्य डेस्टिनेशन वॉल्ट चुनें';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'सीक्रेट कुंजी, मान्य Base32 स्ट्रिंग (A-Z, 2-7) होनी चाहिए';

  @override
  String get addTwoFactorTitleLabel => 'एंट्री का टाइटल *';

  @override
  String get addTwoFactorTitleHint => 'जैसे, GitHub (काम), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'कृपया टाइटल डालें';

  @override
  String get addTwoFactorSecretLabel => 'सीक्रेट कुंजी (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'जैसे, JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'अमान्य Base32 सीक्रेट कुंजी';

  @override
  String get addTwoFactorAccountLabel => 'खाता / यूज़रनेम (ज़रूरी नहीं)';

  @override
  String get addTwoFactorAccountHint => 'जैसे, alice@example.com या user123';

  @override
  String get addTwoFactorIssuerLabel => 'जारी करने वाला / सेवा (ज़रूरी नहीं)';

  @override
  String get addTwoFactorIssuerHint => 'जैसे, GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'TOTP की बेहतर सेटिंग';

  @override
  String get addTwoFactorPeriod => 'अवधि';

  @override
  String addTwoFactorCreated(String title) {
    return '2FA खाता \"$title\" बनाया गया';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return '2FA एंट्री सेव नहीं की जा सकी: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अंक',
      one: '$count अंक',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '$count सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'रिकॉर्ड जोड़ें';

  @override
  String get addRecordSearchHint => 'रिकॉर्ड के टाइप खोजें...';

  @override
  String get addRecordNothingFound => 'रिकॉर्ड का कोई टाइप नहीं मिला';

  @override
  String get addRecordCategorySecurity => 'सुरक्षा';

  @override
  String get addRecordCategoryPersonal => 'निजी';

  @override
  String get addRecordCategoryTechnology => 'टेक्नोलॉजी';

  @override
  String get addRecordCategoryMemberships => 'सदस्यताएं और सेवाएं';

  @override
  String get addRecordCategoryAssets => 'संपत्ति';

  @override
  String get barcodeScanTitle => 'बारकोड स्कैन करें';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'सेटिंग अपने-आप नहीं खोली जा सकी। कृपया डिवाइस की सेटिंग में जाकर कैमरे की अनुमति चालू करें।';

  @override
  String get barcodeScanOpenSettings => 'सेटिंग खोलें';

  @override
  String get barcodeScanPermissionTitle => 'कैमरे की अनुमति ज़रूरी है';

  @override
  String get barcodeScanUnavailableTitle => 'कैमरा उपलब्ध नहीं है';

  @override
  String get barcodeScanUnknownError => 'गड़बड़ी';

  @override
  String get barcodeScanPermissionBody =>
      'QR कोड स्कैन करने के लिए, KeyNest को कैमरे का ऐक्सेस चाहिए। कृपया डिवाइस की सेटिंग में कैमरे की अनुमति दें या \"फिर से कोशिश करें\" पर टैप करें।';

  @override
  String get barcodeScanUnavailableBody =>
      'डिवाइस का कैमरा ऐक्सेस नहीं किया जा सका। आप सीक्रेट कुंजी खुद डाल सकते हैं या QR कोड का URI चिपका सकते हैं।';

  @override
  String get barcodeScanEnterManually => 'खुद डालें';

  @override
  String get barcodeScanToggleFlashlight => 'फ़्लैशलाइट चालू/बंद करें';

  @override
  String get barcodeScanSwitchCamera => 'कैमरा स्विच करें';

  @override
  String get barcodeScanAlign => 'QR कोड को फ़्रेम के अंदर रखें';

  @override
  String get paymentCardShowNumber => 'कार्ड नंबर दिखाएं';

  @override
  String get paymentCardHideNumber => 'कार्ड नंबर छिपाएं';

  @override
  String get addFieldSwitchLabelPrompt => 'स्विच फ़ील्ड का लेबल';

  @override
  String get addFieldDateLabelPrompt => 'तारीख फ़ील्ड का लेबल';

  @override
  String get addFieldNamePrompt => 'फ़ील्ड का नाम';

  @override
  String get addFieldAuthenticatorTitle => 'ऑथेंटिकेटर (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'पुष्टि के लिए लगातार बदलने वाला 6 अंकों का कोड';

  @override
  String get addFieldSecretTitle => 'सीक्रेट / छिपा हुआ फ़ील्ड';

  @override
  String get addFieldSecretSubtitle =>
      'API कुंजी और रिकवरी वाक्यांश के लिए छिपाई गई वैल्यू';

  @override
  String get addFieldSecretLabelPrompt =>
      'फ़ील्ड का लेबल (जैसे, API सीक्रेट, सुरक्षा कुंजी)';

  @override
  String get addFieldPinTitle => 'PIN कोड';

  @override
  String get addFieldPinSubtitle => 'अंकों वाला सुरक्षा PIN या पासकोड';

  @override
  String get addFieldTextTitle => 'टेक्स्ट फ़ील्ड';

  @override
  String get addFieldTextSubtitle =>
      'एक लाइन का कस्टम टेक्स्ट (जैसे, खाता नंबर)';

  @override
  String get addFieldTextLabelPrompt =>
      'फ़ील्ड का लेबल (जैसे, खाता नंबर, सदस्यता आईडी)';

  @override
  String get addFieldNotesSubtitle => 'अतिरिक्त नोट या टिप्पणियां';

  @override
  String get addFieldUrlTitle => 'दूसरा URL / वेबसाइट';

  @override
  String get addFieldUrlSubtitle => 'लॉगिन या पोर्टल का दूसरा पता';

  @override
  String get addFieldDateTitle => 'तारीख / समयसीमा';

  @override
  String get addFieldDateSubtitle => 'रिन्यू करने की या किसी खास मौके की तारीख';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'तारीख फ़ील्ड का लेबल (जैसे, समयसीमा, रिन्यू करने की तारीख)';

  @override
  String get addFieldSwitchTitle => 'स्विच / बूलियन';

  @override
  String get addFieldSwitchSubtitle =>
      'हां/नहीं वाली सेटिंग के लिए चालू / बंद स्विच';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'फ़ील्ड का लेबल (जैसे, 2FA चालू है, ऑटो-पे)';

  @override
  String get addFieldTagsTitle => 'टैग / लेबल';

  @override
  String get addFieldTagsSubtitle =>
      'सेमीकोलन से अलग किए गए टैग (जैसे, निजी; फ़ाइनेंस)';

  @override
  String get addFieldSheetTitle => 'कस्टम फ़ील्ड जोड़ें';

  @override
  String get addFieldSheetSubtitle =>
      'खास टाइप का फ़ील्ड या कस्टम एट्रिब्यूट चुनें';

  @override
  String get addFieldNameHint => 'नाम डालें';

  @override
  String get addFieldSwitchDialogTitle => 'स्विच फ़ील्ड जोड़ें';

  @override
  String get addFieldSwitchHint => 'जैसे, 2FA चालू है, ऑटो-पे';

  @override
  String get addFieldDateDialogTitle => 'तारीख / समयसीमा जोड़ें';

  @override
  String get addFieldDateHint => 'जैसे, समयसीमा, रिन्यू करने की तारीख';

  @override
  String get addFieldDateValueLabel => 'तारीख चुनें';

  @override
  String get addFieldDateValueHint => 'तारीख चुनने के लिए टैप करें';

  @override
  String get customFieldSwitchStateOn => 'स्थिति: चालू';

  @override
  String get customFieldSwitchStateOff => 'स्थिति: बंद';

  @override
  String get customFieldSwitchEnabled => 'चालू है';

  @override
  String get customFieldSwitchDisabled => 'बंद है';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'टेक्स्ट';

  @override
  String get customFieldTextSubtitle => 'जैसे, खाता नंबर, IFSC, नोट';

  @override
  String get customFieldHiddenTitle => 'छिपा हुआ';

  @override
  String get customFieldHiddenSubtitle => 'पासवर्ड की तरह छिपाया जाता है';

  @override
  String get customFieldPinSubtitle => 'सिर्फ़ अंक, छिपाए जाते हैं';

  @override
  String get customFieldDateTitle => 'तारीख';

  @override
  String get customFieldDateSubtitle => 'कैलेंडर से तारीख चुनें';

  @override
  String get customFieldSwitchSubtitle => 'चालू-बंद करने वाला स्विच';

  @override
  String get customFieldAuthenticatorTitle => 'ऑथेंटिकेटर (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'TOTP सीक्रेट कुंजी या टोकन';

  @override
  String get customFieldNameEmpty => 'फ़ील्ड का नाम खाली नहीं हो सकता';

  @override
  String customFieldNameReserved(String name) {
    return '\"$name\" का इस्तेमाल आइटम खुद करता है। कोई दूसरा नाम चुनें।';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'फ़ील्ड \"$name\" पहले से मौजूद है';
  }

  @override
  String get customFieldTextNameHint => 'जैसे, खाता नंबर, बिलिंग साइकल, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'जैसे, सुरक्षा सवाल का जवाब, Client Secret';

  @override
  String get customFieldPinNameHint => 'जैसे, ATM PIN, दरवाज़े का कोड';

  @override
  String get customFieldDateNameHint =>
      'जैसे, जारी करने की तारीख, रिन्यू करने की तारीख';

  @override
  String get customFieldSwitchNameHint => 'जैसे, कॉन्टैक्टलेस चालू है, ऑटो-पे';

  @override
  String get customFieldDateValueLabel => 'तारीख की वैल्यू';

  @override
  String get customFieldDateValueHint =>
      'तारीख चुनने के लिए टैप करें (YYYY-MM-DD)';

  @override
  String get customFieldTotpValueLabel => 'सीक्रेट कुंजी (TOTP)';

  @override
  String get customFieldValueLabel => 'फ़ील्ड की वैल्यू';

  @override
  String get customFieldPinValueHint => 'सिर्फ़ अंक';

  @override
  String get customFieldTotpValueHint =>
      'Base32 सीक्रेट (जैसे, JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'वैल्यू';

  @override
  String get customFieldShowValue => 'वैल्यू दिखाएं';

  @override
  String get customFieldHideValue => 'वैल्यू छिपाएं';

  @override
  String get customFieldScanTotpTitle => 'TOTP QR कोड स्कैन करें';

  @override
  String get customFieldScanTotpInvalid =>
      'यह मान्य TOTP QR कोड नहीं है। TOTP QR कोड को फ़्रेम के अंदर रखें।';

  @override
  String get customFieldTypeSheetTitle => 'फ़ील्ड का टाइप चुनें';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'ऑथेंटिकेटर (2FA) जोड़ें',
        'hidden': 'छिपा हुआ फ़ील्ड जोड़ें',
        'pin': 'PIN फ़ील्ड जोड़ें',
        'day': 'तारीख फ़ील्ड जोड़ें',
        'yesNo': 'स्विच / बूलियन फ़ील्ड जोड़ें',
        'other': 'टेक्स्ट फ़ील्ड जोड़ें',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'ऑथेंटिकेटर (2FA) में बदलाव करें',
        'hidden': 'छिपे हुए फ़ील्ड में बदलाव करें',
        'pin': 'PIN फ़ील्ड में बदलाव करें',
        'day': 'तारीख फ़ील्ड में बदलाव करें',
        'yesNo': 'स्विच / बूलियन फ़ील्ड में बदलाव करें',
        'other': 'टेक्स्ट फ़ील्ड में बदलाव करें',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'अपडेट करें';

  @override
  String get customFieldsDeleteTitle => 'फ़ील्ड मिटाएं';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'क्या आपको वाकई \"$name\" को मिटाना है?';
  }

  @override
  String get customFieldsValueYes => 'हां';

  @override
  String get customFieldsValueNo => 'नहीं';

  @override
  String get customFieldsRemoveTooltip => 'फ़ील्ड हटाएं';

  @override
  String get customFieldsTitle => 'कस्टम फ़ील्ड';

  @override
  String get keyFileTypeGroup => 'कुंजी फ़ाइलें (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'कुंजी फ़ाइल नहीं पढ़ी जा सकी: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'कुंजी फ़ाइल हटाएं';

  @override
  String get keyFileAttached => 'कुंजी फ़ाइल अटैच की गई';

  @override
  String get keyFileDialogChange => 'कुंजी फ़ाइल बदलें...';

  @override
  String get keyFileDialogBrowse => 'कुंजी फ़ाइल ब्राउज़ करें...';

  @override
  String get keyFileDialogApply => 'लागू करें';

  @override
  String get keyFileSaveAndGenerate => 'कुंजी फ़ाइल जनरेट और सेव करें (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting =>
      'मौजूदा कुंजी फ़ाइल ब्राउज़ करें...';

  @override
  String get keyFileDialogTitle => 'वॉल्ट की कुंजी फ़ाइल';

  @override
  String get keyFileDialogSubtitle =>
      'इस वॉल्ट को डिक्रिप्ट करने के लिए ज़रूरी कुंजी फ़ाइल चुनें।';

  @override
  String get keyFileDialogNoneSelected => 'कोई कुंजी फ़ाइल नहीं चुनी गई';

  @override
  String get keyFileDialogProtectionTitle => 'कुंजी फ़ाइल से सुरक्षा';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'अपने नए वॉल्ट को मास्टर पासवर्ड के साथ-साथ, कुंजी फ़ाइल से भी सुरक्षित करें।';

  @override
  String get keyFileDialogGenerateNew => 'नई जनरेट करें (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'मौजूदा कुंजी फ़ाइल इस्तेमाल करें';

  @override
  String get keyFileDialogXmlFormat => 'XML v2.0 कुंजी फ़ाइल';

  @override
  String get keyFileDialogRegenerate => 'फिर से जनरेट करें';

  @override
  String get keyFileDialogWarningTitle => 'सुरक्षा के लिए ज़रूरी शर्त';

  @override
  String get keyFileDialogWarningMessage =>
      'अपना वॉल्ट अनलॉक करने के लिए, मास्टर पासवर्ड और यह कुंजी फ़ाइल, दोनों ज़रूरी हैं। इनके खो जाने पर, आपका वॉल्ट वापस नहीं पाया जा सकता।';

  @override
  String get keyFileKeePassTypeGroup => 'KeePass कुंजी फ़ाइल (*.keyx)';

  @override
  String get keyFileErrorTitle => 'कुंजी फ़ाइल में गड़बड़ी';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'कुंजी फ़ाइल जनरेट या सेव नहीं की जा सकी: $error';
  }

  @override
  String get keyFileInvalidTitle => 'अमान्य कुंजी फ़ाइल';

  @override
  String get keyFileSaveFirst =>
      'सुरक्षित वॉल्ट बनाने के लिए, कृपया जनरेट की गई अपनी कुंजी फ़ाइल सेव करें।';

  @override
  String get keyFileSelectFirst =>
      'कृपया कोई मौजूदा कुंजी फ़ाइल चुनें या नई कुंजी फ़ाइल जनरेट करने के विकल्प पर स्विच करें।';

  @override
  String get keyFileUnnamed => 'keyfile';

  @override
  String get keyFileChange => 'बदलें';

  @override
  String get keyFileConfigure => 'सेट अप करें...';

  @override
  String get keyFileSaveAgain => 'फिर से सेव करें';

  @override
  String get keyFileSelectExisting => 'मौजूदा कुंजी फ़ाइल चुनें';

  @override
  String get keyFileUse => 'कुंजी फ़ाइल इस्तेमाल करें';

  @override
  String get keyFileUseSubtitle =>
      'इस वॉल्ट को मास्टर पासवर्ड के साथ-साथ कुंजी फ़ाइल से भी सुरक्षित करें।';

  @override
  String get keyFileNoticeTitle => 'सुरक्षा से जुड़ी ज़रूरी सूचना';

  @override
  String get keyFileNoticeMessage =>
      'अपना वॉल्ट अनलॉक करने के लिए, मास्टर पासवर्ड और यह कुंजी फ़ाइल, दोनों ज़रूरी हैं। कुंजी फ़ाइल को अपने वॉल्ट से अलग रखें। अगर यह कुंजी फ़ाइल खो जाती है, तो आपका वॉल्ट वापस नहीं पाया जा सकता।';

  @override
  String get keyFileNotConfiguredTitle =>
      'कुंजी फ़ाइल अभी सेट अप नहीं की गई है';

  @override
  String get keyFileNotConfiguredMessage =>
      'नई .keyx फ़ाइल जनरेट करें या कोई मौजूदा फ़ाइल चुनें।';

  @override
  String get keyFileGenerateNew => 'नई कुंजी फ़ाइल जनरेट करें';

  @override
  String get keyFileUseExisting => 'मौजूदा कुंजी फ़ाइल इस्तेमाल करें';

  @override
  String get iconSelectorChangeIcon => 'आइकॉन बदलें';

  @override
  String get saveFileMoreOptions => 'ज़्यादा विकल्प';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड बाकी हैं',
      one: '$count सेकंड बाकी है',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get textFieldHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get textFieldClear => 'टेक्स्ट मिटाएं';

  @override
  String get textFieldSearchHint => 'खोजें...';

  @override
  String get moveOrCopyTitle => 'वॉल्ट में ले जाना है या कॉपी करना है?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'चुना गया फ़ोल्डर \"$vaultName\" में है।\n\nक्या आपको इस आइटम को दूसरे वॉल्ट में ले जाना है या कॉपी करना है?';
  }

  @override
  String get moveOrCopyCopyItem => 'आइटम कॉपी करें';

  @override
  String get moveOrCopyMoveItem => 'आइटम ले जाएं';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'आइटम को \"$vaultName\" के फ़ोल्डर \"$folderName\" में कॉपी किया गया।';
  }

  @override
  String get masterPasswordChangeFailedTitle => 'पासवर्ड नहीं बदला जा सका';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'मास्टर पासवर्ड अपडेट नहीं किया जा सका। वॉल्ट में कोई बदलाव नहीं हुआ है और वह आपके मौजूदा क्रेडेंशियल से ही खुलेगा।\n\nगड़बड़ी: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'कौनसा वॉल्ट';

  @override
  String get masterPasswordChangeCurrentGroup => 'मौजूदा पासवर्ड';

  @override
  String get masterPasswordChangeNewGroup => 'नया पासवर्ड';

  @override
  String get masterPasswordChangeConfirmGroup => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get masterPasswordChangeKeyFileGroup => 'कुंजी फ़ाइल';

  @override
  String get masterPasswordChangeSubmit => 'मास्टर पासवर्ड अपडेट करें';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'नई कुंजी फ़ाइल: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed => 'नई कुंजी फ़ाइल: चुनी गई';

  @override
  String get masterPasswordChangeKeyFileAdd => 'कुंजी फ़ाइल जोड़ें';

  @override
  String get masterPasswordChangeVaultActive => 'चालू';

  @override
  String get masterPasswordChangeOpenVault => 'वॉल्ट खोलें';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'कृपया अपना मौजूदा मास्टर पासवर्ड डालें';

  @override
  String get masterPasswordChangeNewMissing => 'कृपया नया मास्टर पासवर्ड डालें';

  @override
  String get masterPasswordChangeNewTooShort =>
      'पासवर्ड में कम से कम 8 वर्ण होने चाहिए';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'कृपया नए मास्टर पासवर्ड की पुष्टि करें';

  @override
  String get masterPasswordChangeMismatch => 'नए पासवर्ड मेल नहीं खाते';

  @override
  String get masterPasswordChangeUnchanged =>
      'नया पासवर्ड, मौजूदा पासवर्ड से अलग होना चाहिए';

  @override
  String get masterPasswordChangeCurrentWrong => 'मौजूदा मास्टर पासवर्ड गलत है';

  @override
  String get masterPasswordChangeSuccess => 'मास्टर पासवर्ड बदला गया';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'मास्टर पासवर्ड बदला गया। अगली बार अनलॉक करते समय, कुंजी फ़ाइल फिर से चुनें।';

  @override
  String get masterPasswordChangeHeadline =>
      'वॉल्ट का मास्टर पासवर्ड अपडेट करें';

  @override
  String get masterPasswordChangeSubtitle =>
      'अपने मौजूदा पासवर्ड की पुष्टि करें, फिर नया पासवर्ड चुनें।';

  @override
  String get masterPasswordChangeCurrentHint => 'मौजूदा मास्टर पासवर्ड डालें';

  @override
  String get masterPasswordChangeNewHint => 'नया मास्टर पासवर्ड डालें';

  @override
  String get masterPasswordChangeConfirmHint =>
      'नए मास्टर पासवर्ड की पुष्टि करें';

  @override
  String get masterPasswordChangeWarning =>
      'अपना नया पासवर्ड ज़रूर लिख लें या याद कर लें। अगर आपका मास्टर पासवर्ड खो जाता है, तो आपका वॉल्ट वापस नहीं पाया जा सकता।';

  @override
  String get masterPasswordChangeKeyFileKept => 'मौजूदा कुंजी फ़ाइल बनी रहेगी';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'कुंजी फ़ाइल हटा दी जाएगी (वॉल्ट सिर्फ़ पासवर्ड से सुरक्षित रहेगा)।';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'कोई कुंजी फ़ाइल नहीं (सिर्फ़ पासवर्ड)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'कोई वॉल्ट खुला नहीं है';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'मास्टर पासवर्ड बदलने के लिए, कृपया पहले कोई वॉल्ट खोलें या अनलॉक करें।';

  @override
  String get passwordInputHidePassword => 'पासवर्ड छिपाएं';

  @override
  String get iconSelectorAddImage => 'अपनी इमेज इस्तेमाल करें';

  @override
  String get importExportNoCredential =>
      'एक्सपोर्ट किए जाने वाले KDBX डेटाबेस के लिए मास्टर पासवर्ड या कुंजी फ़ाइल ज़रूरी है।';

  @override
  String get importExportNothingSelected =>
      'एक्सपोर्ट के लिए कोई सही एंट्री नहीं चुनी गई है।';

  @override
  String get importExportCancelled => 'एक्सपोर्ट रद्द किया गया।';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'एन्क्रिप्ट की गई KDBX में $count क्रेडेंशियल एक्सपोर्ट किए गए।',
      one: 'एन्क्रिप्ट की गई KDBX में $count क्रेडेंशियल एक्सपोर्ट किया गया।',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$format में $count क्रेडेंशियल एक्सपोर्ट किए गए।',
      one: '$format में $count क्रेडेंशियल एक्सपोर्ट किया गया।',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return '$format एक्सपोर्ट नहीं किया जा सका: $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return '$format इंपोर्ट नहीं किया जा सका: $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'इंपोर्ट नहीं हो सका: पासवर्ड गलत है या KDBX फ़ाइल अमान्य है ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'इंपोर्ट नहीं हो सका। आपके वॉल्ट में कोई बदलाव नहीं हुआ: $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'इसी वॉल्ट की दूसरी कॉपी मर्ज की गई: $added जोड़े गए, $updated अपडेट किए गए, $deleted मिटाए गए।';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'KDBX मर्ज किया गया: $added नई एंट्री जोड़ी गईं, $updated एंट्री अपडेट की गईं।';
  }

  @override
  String get importExportJsonEncrypted =>
      'एन्क्रिप्ट किए गए JSON एक्सपोर्ट, उनकी एन्क्रिप्शन कुंजी के बिना सीधे इंपोर्ट नहीं किए जा सकते।';

  @override
  String get importExportJsonEmpty =>
      'JSON में कोई मान्य क्रेडेंशियल आइटम नहीं मिला।';

  @override
  String importExportComplete(String format, String details) {
    return '$format इंपोर्ट पूरा हुआ: $details।';
  }

  @override
  String importExportCountAdded(int count) {
    return '$count जोड़े गए';
  }

  @override
  String importExportCountUpdated(int count) {
    return '$count अपडेट किए गए';
  }

  @override
  String importExportCountSkipped(int count) {
    return '$count डुप्लीकेट छोड़े गए';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return '$provider के साथ सिंक किया गया।';
  }

  @override
  String get syncNothingToUpload =>
      'अपलोड करने के लिए कुछ नहीं है: इस वॉल्ट की कोई लोकल वर्किंग कॉपी नहीं मिली। वॉल्ट सेव करें और फिर से सिंक करें।';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return 'वॉल्ट को $provider के साथ सिंक किया गया।';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'यह प्रोवाइडर काम नहीं करता: $provider';
  }

  @override
  String syncError(Object error) {
    return 'सिंक में गड़बड़ी: $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return 'वॉल्ट $provider पर अपलोड किया गया।';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return '$provider से सबसे नया वॉल्ट डाउनलोड किया गया।';
  }

  @override
  String syncUpToDateOn(String provider) {
    return '$provider पर वॉल्ट अप-टू-डेट है।';
  }

  @override
  String syncOtherCredentials(String provider) {
    return '$provider पर मौजूद रिमोट वॉल्ट के मास्टर क्रेडेंशियल अलग हैं।';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return '$count बार कोशिश करने के बाद भी, $provider पर उसी समय दूसरी जगह से बदलाव होते रहे।';
  }

  @override
  String syncFailedWith(String provider) {
    return '$provider के साथ सिंक नहीं किया जा सका।';
  }

  @override
  String get syncUpToDate => 'वॉल्ट अप-टू-डेट है।';

  @override
  String get syncUploaded => 'वॉल्ट अपलोड किया गया।';

  @override
  String get syncDownloaded => 'वॉल्ट डाउनलोड करके डिवाइस पर अपडेट किया गया।';

  @override
  String get syncDriveUpToDate => 'Google Drive वॉल्ट अप-टू-डेट है।';

  @override
  String get syncDriveMigrated =>
      'वॉल्ट को Google Drive पर दिखने वाले KeyNest फ़ोल्डर में ले जाया गया।';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'मर्ज किया गया: $added जोड़े गए, $updated अपडेट किए गए, $deleted मिटाए गए।';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return '$label को क्लिपबोर्ड पर कॉपी किया गया।';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return '$label को कॉपी किया गया। $seconds सेकंड में अपने-आप मिट जाएगा।';
  }

  @override
  String get biometricEnableTitle => 'बायोमेट्रिक चालू करें';

  @override
  String get biometricEnableSubtitle =>
      'अपने वॉल्ट के लिए बायोमेट्रिक अनलॉक चालू करने के लिए, अपनी पहचान की पुष्टि करें';

  @override
  String get biometricEnableReason =>
      'अपने वॉल्ट के लिए बायोमेट्रिक अनलॉक चालू करें';

  @override
  String get biometricUpdateTitle => 'बायोमेट्रिक क्रेडेंशियल अपडेट करें';

  @override
  String get biometricUpdateSubtitle =>
      'बायोमेट्रिक क्रेडेंशियल अपडेट करने के लिए, अपनी पहचान की पुष्टि करें';

  @override
  String get biometricUpdateReason =>
      'अपने वॉल्ट के बायोमेट्रिक क्रेडेंशियल अपडेट करें';

  @override
  String get biometricUnlockTitle => 'KeyNest अनलॉक करें';

  @override
  String get biometricUnlockSubtitle =>
      'अपना वॉल्ट अनलॉक करने के लिए, बायोमेट्रिक से पुष्टि करें';

  @override
  String get biometricUnlockReason => 'बायोमेट्रिक से KeyNest अनलॉक करें';

  @override
  String get vaultChangedOutside =>
      'पिछली बार पढ़े जाने के बाद, वॉल्ट फ़ाइल में KeyNest के बाहर से बदलाव किया गया है।';

  @override
  String get backupWrongPassword =>
      'मौजूदा मास्टर पासवर्ड से बैकअप नहीं खोला जा सका।';

  @override
  String get backupOtherVault => 'यह बैकअप किसी दूसरे वॉल्ट का है।';

  @override
  String get vaultWriteNotVerified =>
      'वॉल्ट फ़ाइल में लिखा गया, लेकिन जांचने के लिए उसे दोबारा पढ़ा नहीं जा सका। कृपया फिर से सेव करें।';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'वॉल्ट पूरी तरह सेव नहीं हुआ ($expected में से $actual बाइट की जांच हुई)। आपके बदलाव अब भी ऐप में खुले हैं - कृपया फिर से सेव करें। पिछला वर्शन, इंटरनल बैकअप के तौर पर रखा गया है।';
  }

  @override
  String get duplicateReasonIdentical =>
      'एक जैसी एंट्री (सभी फ़ील्ड मेल खाते हैं)';

  @override
  String get locationInternalStorage => 'इंटरनल स्टोरेज';

  @override
  String get locationSdCard => 'SD कार्ड';

  @override
  String get locationSelected => 'स्टोरेज की चुनी गई जगह';

  @override
  String get locationCustom => 'स्टोरेज की कस्टम जगह';

  @override
  String get locationLocal => 'लोकल स्टोरेज';

  @override
  String get cloudConfigEmailNotClientId =>
      'यह ईमेल पता है, OAuth Client ID नहीं। .apps.googleusercontent.com पर खत्म होने वाला Client ID डालें';

  @override
  String get cloudConfigSecretNotClientId =>
      'यह Client Secret है, Client ID नहीं। .apps.googleusercontent.com पर खत्म होने वाला Client ID डालें';

  @override
  String get cloudConfigClientIdEnding =>
      'Client ID के आखिर में \".apps.googleusercontent.com\" होना चाहिए।';

  @override
  String get cloudConfigClientIdFormat =>
      'Client ID का फ़ॉर्मैट गलत है (शुरुआत में प्रोजेक्ट नंबर होना चाहिए, जैसे 123456789-abcdef.apps.googleusercontent.com)।';

  @override
  String get categoryGeneral => 'सामान्य';

  @override
  String get categorySocialMedia => 'सोशल मीडिया';

  @override
  String get categoryEmail => 'ईमेल';

  @override
  String get categoryBanking => 'बैंकिंग';

  @override
  String get categoryMobileBanking => 'मोबाइल बैंकिंग';

  @override
  String get categoryShopping => 'शॉपिंग';

  @override
  String get categoryEntertainment => 'मनोरंजन';

  @override
  String get categoryWork => 'काम';

  @override
  String get categoryGaming => 'गेमिंग';

  @override
  String get categoryCrypto => 'क्रिप्टो';

  @override
  String get categoryPersonal => 'निजी';

  @override
  String get categoryOther => 'अन्य';

  @override
  String get typePaymentCard => 'पेमेंट कार्ड';

  @override
  String get typeSecureNote => 'सुरक्षित नोट';

  @override
  String get typeTwoFactor => '2FA ऑथेंटिकेटर';

  @override
  String get typeRecord => 'रिकॉर्ड';

  @override
  String get recordWifiPassword => 'वाई-फ़ाई पासवर्ड';

  @override
  String get recordSshKey => 'SSH कुंजी';

  @override
  String get recordSoftwareLicense => 'सॉफ़्टवेयर लाइसेंस';

  @override
  String get recordApiCredential => 'API क्रेडेंशियल';

  @override
  String get recordCombinationLock => 'नंबर वाला ताला';

  @override
  String get recordIdCard => 'पहचान पत्र';

  @override
  String get recordPassport => 'पासपोर्ट';

  @override
  String get recordSocialSecurityNumber => 'सोशल सिक्योरिटी नंबर';

  @override
  String get recordNationalInsuranceNumber => 'नेशनल इंश्योरेंस नंबर';

  @override
  String get recordTaxNumber => 'टैक्स नंबर';

  @override
  String get recordBirthCertificate => 'जन्म प्रमाणपत्र';

  @override
  String get recordMarriageCertificate => 'विवाह प्रमाणपत्र';

  @override
  String get recordDatabase => 'डेटाबेस';

  @override
  String get recordServer => 'सर्वर';

  @override
  String get recordFtpInfo => 'FTP की जानकारी';

  @override
  String get recordInternetProvider => 'इंटरनेट प्रोवाइडर';

  @override
  String get recordWebHosting => 'वेब होस्टिंग';

  @override
  String get recordWirelessRouter => 'वायरलेस राउटर';

  @override
  String get recordRewardProgram => 'रिवॉर्ड प्रोग्राम';

  @override
  String get recordMembership => 'सदस्यता';

  @override
  String get recordVehicle => 'वाहन';

  @override
  String get preferencesLanguageMessage =>
      'तकनीकी शब्द अंग्रेज़ी में ही रहते हैं।';

  @override
  String get recordDriversLicence => 'ड्राइविंग लाइसेंस';

  @override
  String get cardTypeCredit => 'क्रेडिट';

  @override
  String get cardTypeDebit => 'डेबिट';

  @override
  String get cardNetworkAuto => 'ऑटो';

  @override
  String get commonEmail => 'ईमेल';

  @override
  String get vaultManagerTrash => 'ट्रैश';

  @override
  String get csvFieldTotp => 'TOTP / 2FA सीक्रेट';

  @override
  String get csvFieldCategory => 'फ़ोल्डर / कैटगरी';

  @override
  String get csvFieldExpiry => 'समयसीमा की तारीख';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'एक से ज़्यादा कॉलम ($columns) \"$field\" से मैप किए गए हैं। कृपया हर स्टैंडर्ड फ़ील्ड को सिर्फ़ एक कॉलम असाइन करें।';
  }

  @override
  String csvErrorEmptyName(String column) {
    return 'कॉलम \"$column\" के लिए कस्टम फ़ील्ड का नाम खाली नहीं हो सकता।';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'कस्टम फ़ील्ड का नाम \"$name\" एक से ज़्यादा बार इस्तेमाल हुआ है। डेटा को ओवरराइट होने से बचाने के लिए, कृपया हर कस्टम फ़ील्ड को अलग नाम दें।';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'कृपया कम से कम एक कॉलम को \"$field\" से मैप करें।';
  }

  @override
  String csvColumnNumber(int number) {
    return 'कॉलम $number';
  }

  @override
  String get csvWarningNoUsername =>
      'कोई भी कॉलम यूज़रनेम या ईमेल से मैप नहीं किया गया है। लॉगिन एंट्री के लिए, यूज़रनेम या ईमेल में से कम से कम एक होने का सुझाव दिया जाता है।';

  @override
  String get csvIssueEmptyRow => 'मैप किए गए सभी कॉलम में यह पंक्ति खाली है।';

  @override
  String get csvIssueNoTitle => 'टाइटल मौजूद नहीं है या खाली है।';

  @override
  String get csvIssueNoLogin => 'यूज़रनेम, ईमेल और पासवर्ड मौजूद नहीं हैं।';

  @override
  String csvUntitledRow(int number) {
    return 'बिना टाइटल वाली (पंक्ति $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'कुंजी फ़ाइल खाली है (0 बाइट)। मान्य कुंजी फ़ाइल में कुंजी का डेटा होना ज़रूरी है।';

  @override
  String get keyFileErrorTooLarge =>
      'कुंजी फ़ाइल, ज़्यादा से ज़्यादा 32 MB के तय साइज़ से बड़ी है।';

  @override
  String get keyFileErrorHash =>
      'खराब XML कुंजी फ़ाइल: पुष्टि करने वाला हैश, कुंजी के डेटा से मेल नहीं खाता। हो सकता है कि कुंजी फ़ाइल खराब हो गई हो।';

  @override
  String csvImportCustomDestination(String name) {
    return 'कस्टम: $name';
  }
}
