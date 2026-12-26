// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get fieldUserName => 'Utilisateur';

  @override
  String get fieldPassword => 'Mot de passe';

  @override
  String get fieldWebsite => 'Site web';

  @override
  String get fieldTitle => 'Titre';

  @override
  String get fieldTotp => 'Mot de passe à usage unique (basé sur l’heure)';

  @override
  String get selectItem => 'Sélectionner';

  @override
  String get selectKeepassFile => 'Ouvrir un coffre';

  @override
  String get createNewFile => 'Créer un fichier';

  @override
  String get openLocalFile => 'Ouvrir un fichier local';

  @override
  String get openFile => 'Ouvrir un fichier';

  @override
  String get quickUnlockingFiles => 'Déverrouillage rapide des fichiers…';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return 'Ouverture de $fileName… ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet => 'Aucun fichier n’a encore été ouvert.';

  @override
  String get preferenceLanguage => 'Langue';

  @override
  String get preferenceTheme => 'Thème';

  @override
  String get preferenceThemeLight => 'Clair';

  @override
  String get preferenceThemeDark => 'Sombre';

  @override
  String get preferenceSystemDefault => 'Par défaut du système';

  @override
  String get lockAllFiles => 'Verrouiller tous les fichiers ouverts';

  @override
  String get preferenceAllowScreenshots =>
      'Autoriser les captures d’écran de l’application';

  @override
  String get preferenceEnableAutoFill => 'Activer le remplissage automatique';

  @override
  String get enableAutofillSuggestionBanner =>
      'Activez le remplissage automatique pour remplir les champs dans d’autres applications !';

  @override
  String get dismissAutofillSuggestionBannerButton => 'Ignorer';

  @override
  String get enableAutofillSuggestionBannerButton => 'Activer';

  @override
  String get preferenceAutoFillDescription =>
      'Pris en charge uniquement sur Android Oreo (8.0) ou version ultérieure.';

  @override
  String get preferenceTitle => 'Paramètres';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'Activer les raccourcis à l’échelle du système';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'Enregistre ctrl+alt+f comme raccourci système pour ouvrir la recherche.';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'Impossible d’ouvrir l’URL';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return 'Impossible d’ouvrir $url : $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler =>
      'Aucune application disponible pour cette URL.';

  @override
  String launchedUrl(Object url) {
    return 'URL ouverte : $url';
  }

  @override
  String get menuItemGeneratePassword => 'Générer un mot de passe';

  @override
  String get menuItemPreferences => 'Paramètres';

  @override
  String get menuItemOpenAnotherFile => 'Ouvrir un autre fichier';

  @override
  String get menuItemSupport => 'Envoyer les journaux';

  @override
  String get menuItemForum => 'Forum d’assistance';

  @override
  String get menuItemForumSubtitle =>
      'Signaler un problème et obtenir de l’aide';

  @override
  String get menuItemHelp => 'Aide';

  @override
  String get menuItemHelpSubtitle => 'Afficher la documentation';

  @override
  String get menuItemAbout => 'À propos';

  @override
  String get passwordPlainText => 'Afficher le mot de passe';

  @override
  String get generatorPassword => 'Mot de passe';

  @override
  String get generatePassword => 'Générer un mot de passe';

  @override
  String get doneButtonLabel => 'Terminé';

  @override
  String get useAsDefault => 'Utiliser par défaut';

  @override
  String get characterSetLowerCase => 'Minuscules (a-z)';

  @override
  String get characterSetUpperCase => 'Majuscules (A-Z)';

  @override
  String get characterSetNumeric => 'Chiffres (0-9)';

  @override
  String get characterSetUmlauts => 'Trémas (ä)';

  @override
  String get characterSetSpecial => 'Spéciaux (@%+)';

  @override
  String get length => 'Longueur';

  @override
  String get customLength => 'Longueur personnalisée';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'Utilisée uniquement pour une longueur > $customMinLength';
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
      other: '$numFilesString fichiers enregistrés : $files',
      one: '$numFilesString fichier enregistré : $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'Verrouiller les fichiers';

  @override
  String get searchHint => 'Rechercher';

  @override
  String get searchButtonLabel => 'Rechercher';

  @override
  String get clear => 'Effacer';

  @override
  String get autofillFilterPrefix => 'Filtre :';

  @override
  String get autofillMatchPrefix => 'Entrées correspondant à :';

  @override
  String get autofillPrompt =>
      'Sélectionnez une entrée pour le remplissage automatique.';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers.';

  @override
  String get noTitle => '(sans titre)';

  @override
  String get noUsername => '(sans nom d’utilisateur)';

  @override
  String get swipeCopyPassword => 'Copier le mot de passe';

  @override
  String get swipeCopyUsername => 'Copier le nom d’utilisateur';

  @override
  String get copyUsernameNotExists => 'L’entrée n’a pas de nom d’utilisateur.';

  @override
  String get copyPasswordNotExists => 'L’entrée n’a pas de mot de passe.';

  @override
  String get doneCopiedField => 'Copié.';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return '$fieldName : champ vide.';
  }

  @override
  String get loading => 'Chargement';

  @override
  String get loadingFile => 'Chargement du fichier…';

  @override
  String get internalFile => 'Fichier interne';

  @override
  String get internalFileSubtitle =>
      'Base de données créée précédemment avec KeyNest';

  @override
  String get filePicker => 'Sélecteur de fichiers';

  @override
  String get filePickerSubtitle => 'Ouvrir un fichier de l’appareil.';

  @override
  String get credentialsAppBarTitle => 'Identifiants';

  @override
  String get masterPasswordInputLabel => 'Mot de passe';

  @override
  String get masterPasswordIncorrectValidator => 'Mot de passe incorrect';

  @override
  String get useKeyFile => 'Utiliser un fichier clé';

  @override
  String get saveMasterPasswordBiometric =>
      'Enregistrer le mot de passe dans le stockage biométrique ?';

  @override
  String get close => 'Fermer';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'Type de fichier non valide';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'Le fichier ($fileName) ne semble pas être un fichier KDBX valide. Choisissez un fichier KDBX valide ou créez une nouvelle base de mots de passe.';
  }

  @override
  String get loadFromUrl => 'Télécharger depuis une URL';

  @override
  String get loadFromUrlEnterUrl => 'Saisissez l’URL';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'Saisissez une URL complète commençant par http:// ou https://';

  @override
  String get loadFromUrlErrorInvalidUrl => 'Saisissez une URL valide.';

  @override
  String get linuxAppArmorWarning =>
      'KeyNest a besoin de l’autorisation de communiquer avec Secret Service pour stocker les identifiants du stockage cloud.\nExécutez la commande suivante :';

  @override
  String get cancel => 'Annuler';

  @override
  String get errorLoadFileFromSourceTitle =>
      'Erreur lors de l’ouverture du fichier.';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return 'Impossible d’ouvrir $source.\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'Impossible d’ouvrir le fichier';

  @override
  String errorUnlockFileBody(Object error) {
    return 'Erreur inconnue lors de l’ouverture du fichier. $error';
  }

  @override
  String get dialogContinue => 'Continuer';

  @override
  String get dialogSendErrorReport => 'Envoyer un rapport d’erreur';

  @override
  String get dialogReportErrorForum => 'Signaler l’erreur (forum/aide)';

  @override
  String get groupFilterDescription =>
      'Sélectionnez les groupes à afficher (sous-groupes inclus)';

  @override
  String get groupFilterSelectAll => 'Tout sélectionner';

  @override
  String get groupFilterDeselectAll => 'Tout désélectionner';

  @override
  String get createSubgroup => 'Créer un sous-groupe';

  @override
  String get editAction => 'Modifier';

  @override
  String get masterPasswordDescription =>
      'Le mot de passe maître sert à chiffrer votre base de mots de passe de façon sécurisée. Veillez à le mémoriser : il ne peut pas être récupéré.';

  @override
  String get unsavedChangesWarningTitle => 'Modifications non enregistrées';

  @override
  String get unsavedChangesWarningBody =>
      'Certaines modifications ne sont pas encore enregistrées. Voulez-vous les abandonner ?';

  @override
  String get unsavedChangesDiscardActionLabel => 'Abandonner les modifications';

  @override
  String get deletePermanentlyAction => 'Supprimer définitivement';

  @override
  String get deleteAction => 'Supprimer';

  @override
  String get deletedEntry => 'Entrée supprimée.';

  @override
  String get successfullyDeletedGroup => 'Groupe supprimé.';

  @override
  String get undoButtonLabel => 'Annuler';

  @override
  String get saveButtonLabel => 'Enregistrer';

  @override
  String get webDavSettings => 'Paramètres WebDAV';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'URL de base de votre service WebDAV.';

  @override
  String get webDavUrlValidatorError => 'Saisissez une URL';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'Saisissez une URL valide avec http:// ou https://';

  @override
  String get webDavAuthUser => 'Nom d’utilisateur';

  @override
  String get webDavPassword => 'Mot de passe';

  @override
  String get mergeSuccessDialogTitle => 'Base de mots de passe fusionnée';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return 'Un conflit a été détecté lors de l’enregistrement de $fileName. Le fichier a été fusionné avec le fichier distant : \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'L’entrée $title sera supprimée définitivement. Cette action est irréversible. Voulez-vous continuer ?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar =>
      'Entrée supprimée définitivement.';

  @override
  String get initialNewGroupName => 'Nouveau groupe';

  @override
  String get deleteGroupErrorTitle => 'Impossible de supprimer le groupe';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'Ce groupe contient encore d’autres groupes. Pour le moment, seuls les groupes vides peuvent être supprimés.';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'Ce groupe contient encore des entrées. Pour le moment, seuls les groupes vides peuvent être supprimés.';

  @override
  String get groupListAppBarTitle => 'Groupes';

  @override
  String get groupListFilterAppbarTitle => 'Filtrer par groupes';

  @override
  String get clearQuickUnlock => 'Effacer le stockage biométrique';

  @override
  String get clearQuickUnlockSubtitle =>
      'Supprimer les mots de passe maîtres enregistrés';

  @override
  String get unlock => 'Déverrouiller les fichiers';

  @override
  String get clearQuickUnlockSuccess =>
      'Les mots de passe maîtres enregistrés ont été supprimés du stockage biométrique.';

  @override
  String get diacOptIn =>
      'Recevoir des actualités et des sondages dans l’application.';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return 'Activer le remplissage automatique dans $browserName';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName utilise actuellement son propre gestionnaire de mots de passe. Appuyez pour ouvrir ses paramètres et sélectionnez « Saisie automatique à l’aide d’un autre service », puis redémarrez $browserName.';
  }

  @override
  String get enableAutofillDebug =>
      'Remplissage automatique : activer le débogage';

  @override
  String get enableAutofillDebugSubtitle =>
      'Affiche des informations en superposition sur chaque champ de saisie';

  @override
  String get createPasswordDatabase => 'Créer une base de mots de passe';

  @override
  String get nameNewPasswordDatabase => 'Nom de votre nouvelle base de données';

  @override
  String get validatorNameMissing =>
      'Saisissez un nom pour votre nouvelle base de données.';

  @override
  String get inputMasterPasswordText => 'Mot de passe maître';

  @override
  String get masterPasswordMissingCreate =>
      'Saisissez un mot de passe sûr et facile à retenir.';

  @override
  String get createDatabaseAction => 'Créer la base de données';

  @override
  String get databaseExistsError => 'Le fichier existe déjà';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'Erreur lors de la création de la base de données $filePath. Le fichier existe déjà. Choisissez un autre nom.';
  }

  @override
  String get databaseCreateDefaultName => 'MotsDePassePersonnels';

  @override
  String passwordScore(Object score) {
    return 'Robustesse : $score sur 4';
  }

  @override
  String get entryInfoGroup => 'Groupe :';

  @override
  String sizeBytes(Object count) {
    return '$count octets';
  }

  @override
  String get entryAddAttachment => 'Ajouter une pièce jointe';

  @override
  String get entryAttachmentSizeWarning =>
      'Les fichiers joints sont intégrés au fichier de mots de passe. L’ouverture et l’enregistrement peuvent prendre nettement plus de temps.';

  @override
  String get iconPngSizeWarning =>
      'Les icônes personnalisées sont intégrées au fichier de mots de passe. L’ouverture et l’enregistrement peuvent prendre nettement plus de temps.';

  @override
  String get notPngError => 'Le fichier choisi n’est pas au format PNG.';

  @override
  String get entryAddField => 'Ajouter un champ';

  @override
  String get swipeCopyField => 'Copier le champ';

  @override
  String get fieldRename => 'Renommer';

  @override
  String get fieldProtect => 'Protéger la valeur';

  @override
  String get fieldUnprotect => 'Ne plus protéger la valeur';

  @override
  String get fieldPresent => 'Afficher en grand';

  @override
  String get backupButton => 'Enregistrer dans le cloud';

  @override
  String get dismissBackupButton => 'Ignorer';

  @override
  String backupWarningMessage(Object databasename) {
    return 'Vos mots de passe de $databasename ne sont enregistrés que localement !';
  }

  @override
  String get saveAs => 'Enregistrer dans...';

  @override
  String get saving => 'Enregistrement';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'Stockage cloud - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'Une page va s’ouvrir pour autoriser KeyNest à accéder à vos données.';

  @override
  String get cloudStorageLogInCode => 'Saisissez le code';

  @override
  String launchUrlError(Object url) {
    return 'Impossible d’ouvrir l’URL. Rendez-vous sur $url';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return 'Se connecter à $cloudStorageName';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return 'Authentification $cloudStorageName';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'Code d’authentification';

  @override
  String get cloudStorageAuthErrorTitle => 'Erreur d’authentification';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return 'Erreur lors de l’authentification auprès de $cloudStorageName : $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'Terme à rechercher';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return 'Éléments dans ce dossier : $itemCount.';
  }

  @override
  String get errorWhileSavingTitle => 'Erreur lors de l’enregistrement';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'Impossible d’enregistrer le fichier : $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'Désolé, cette base de données ne permet pas l’enregistrement. Ouvrez un fichier de base de données local ou utilisez « Enregistrer dans... ».';

  @override
  String get otpInvalidKeyTitle => 'Clé non valide';

  @override
  String get otpInvalidKeyBody =>
      'La saisie n’est pas un code TOTP base32 valide. Vérifiez votre saisie.';

  @override
  String get otpUnsupportedMigrationTitle =>
      'Migration OTP non prise en charge';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'Seules les migrations d’un seul élément sont prises en charge pour le moment. Éléments reçus : $uriCount';
  }

  @override
  String get otpPromptTitle => 'Authentification basée sur l’heure';

  @override
  String get otpPromptHelperText => 'Saisissez la clé basée sur l’heure.';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'Impossible d’afficher le code : $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'Copier le secret';

  @override
  String get otpEntryLabel => 'Code à usage unique';

  @override
  String get entryFieldActionRevealField => 'Afficher le champ protégé';

  @override
  String get entryAttachmentOpenActionLabel => 'Ouvrir';

  @override
  String get entryAttachmentShareActionLabel => 'Partager';

  @override
  String get entryAttachmentShareSubject => 'Pièce jointe';

  @override
  String get entryAttachmentSaveActionLabel => 'Enregistrer sur l’appareil';

  @override
  String get entryAttachmentRemoveActionLabel => 'Supprimer';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'Voulez-vous vraiment supprimer $attachmentLabel ?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'Renommer le champ';

  @override
  String get removerecentfile => 'Masquer';

  @override
  String get entryRenameFieldPromptLabel => 'Saisissez le nouveau nom du champ';

  @override
  String get promptDialogPasteActionTooltip =>
      'Coller depuis le presse-papiers';

  @override
  String get promptDialogPasteHint =>
      'Astuce : pour coller du texte, essayez le bouton à gauche ;-)';

  @override
  String get genericErrorDialogTitle =>
      'Erreur lors de l’exécution de l’action';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'Une erreur inattendue s’est produite. $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'Fichier local';

  @override
  String get fileTypePngs => 'Images (png)';

  @override
  String get selectIconDialogAction => 'Sélectionner une icône';

  @override
  String get passwordFilterHideDeleted => 'Masquer les entrées supprimées';

  @override
  String get passwordFilterOnlyDeleted => 'Entrées supprimées';

  @override
  String changesWithoutSaving(Object fileName) {
    return 'Vous avez des modifications dans « $fileName », qui ne permet pas l’écriture des modifications.';
  }

  @override
  String get changesSaveLocally => 'Enregistrer localement';

  @override
  String get databaseRenameInputLabel =>
      'Saisissez le nom de la base de données';

  @override
  String get databasePath => 'Chemin';

  @override
  String get databaseColor => 'Couleur';

  @override
  String get databaseColorChoose =>
      'Sélectionnez une couleur pour distinguer les fichiers.';

  @override
  String get databaseAutofill => 'Remplissage automatique';

  @override
  String get databaseAutofillSubtitle =>
      'Proposer les entrées de cette base de données lorsque des applications ou des sites web demandent un mot de passe.';

  @override
  String get databaseAutofillCopyWarning =>
      'Une copie chiffrée de cette base de données est conservée pour le remplissage automatique jusqu’à ce que vous le désactiviez ou que vous fermiez la base de données.';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'Le remplissage automatique nécessite KDBX 4. Mettez cette base de données à niveau ci-dessous pour l’utiliser.';

  @override
  String get databaseAutofillSystemHint =>
      'Activez aussi KeyNest dans Réglages › Général › Remplissage automatique et mots de passe.';

  @override
  String get databaseKdbxVersion => 'Version du fichier KDBX';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return 'Mettre à niveau vers $versionName';
  }

  @override
  String get databaseKdbxUpgradeSuccessful =>
      'Fichier mis à niveau et enregistré.';

  @override
  String get databaseReload => 'Recharger et fusionner';

  @override
  String progressStatus(Object statusProgress) {
    return 'État : $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'Fusion terminée $status';
  }

  @override
  String get closeAndLockFile => 'Fermer/verrouiller';

  @override
  String get addNewPasswordButtonLabel => 'Ajouter un mot de passe';

  @override
  String get unnamedGroupPlaceholder => '(Sans nom)';

  @override
  String get editGroupScreenTitle => 'Modifier le groupe';

  @override
  String get editGroupGroupNameLabel => 'Nom du groupe';

  @override
  String get files => 'Fichiers';

  @override
  String get newGroupDialogTitle => 'Nouveau groupe';

  @override
  String get newGroupDialogInputLabel => 'Nom du nouveau groupe';

  @override
  String get groupActionShowPasswords => 'Afficher les mots de passe';

  @override
  String get groupActionDelete => 'Supprimer';

  @override
  String get logoutTooltip => 'Se déconnecter';

  @override
  String get shareCodeInputDialogScan => 'Scanner un code QR';

  @override
  String get changeMasterPasswordActionLabel =>
      'Changer le mot de passe maître';

  @override
  String get changeMasterPasswordScreenTitle =>
      'Changer le mot de passe maître';

  @override
  String get shortcutCopyUsername => 'Copier le nom d’utilisateur';

  @override
  String get shortcutCopyPassword => 'Copier le mot de passe';

  @override
  String get shortcutCopyTotp => 'Copier le code TOTP';

  @override
  String get shortcutMoveUp => 'Sélectionner le mot de passe précédent';

  @override
  String get shortcutMoveDown => 'Sélectionner le mot de passe suivant';

  @override
  String get shortcutGeneratePassword => 'Générer un mot de passe';

  @override
  String get shortcutCopyUrl => 'Copier l’URL';

  @override
  String get shortcutOpenUrl => 'Ouvrir l’URL';

  @override
  String get shortcutCancelSearch => 'Annuler la recherche';

  @override
  String get shortcutShortcutHelp => 'Aide sur les raccourcis clavier';

  @override
  String get shortcutHelpTitle => 'Raccourcis clavier';

  @override
  String unexpectedError(String error) {
    return 'Erreur inattendue : $error';
  }

  @override
  String get scanQrCodeTitle => 'Scannez le code QR.';

  @override
  String get unsavedChangesKeptTitle => 'Modifications pas encore écrites';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest n’a pas pu écrire vos dernières modifications dans $fileName. Elles sont conservées, chiffrées, sur cet appareil et seront ajoutées à la prochaine ouverture du fichier.';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'Des modifications qui n’avaient pas pu être enregistrées ont été ajoutées à $fileName.';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonCopy => 'Copier';

  @override
  String get commonRemove => 'Supprimer';

  @override
  String get commonTryAgain => 'Réessayer';

  @override
  String get commonRefresh => 'Actualiser';

  @override
  String get commonSelectAll => 'Tout sélectionner';

  @override
  String get commonDeselectAll => 'Tout désélectionner';

  @override
  String get commonCreate => 'Créer';

  @override
  String get commonImport => 'Importer';

  @override
  String get commonExport => 'Exporter';

  @override
  String get commonRename => 'Renommer';

  @override
  String get commonMove => 'Déplacer';

  @override
  String get commonRestore => 'Restaurer';

  @override
  String get commonUsername => 'Nom d’utilisateur';

  @override
  String get commonPassword => 'Mot de passe';

  @override
  String get commonNotes => 'Notes';

  @override
  String get commonVault => 'Coffre';

  @override
  String get commonCategory => 'Catégorie';

  @override
  String get commonFolder => 'Dossier';

  @override
  String get vaultManagerBadgeLocal => 'LOCAL';

  @override
  String get vaultManagerBadgeVault => 'COFFRE';

  @override
  String get vaultManagerTitle => 'Coffres et dossiers';

  @override
  String get vaultManagerSyncAll => 'Synchroniser tous les coffres';

  @override
  String get vaultManagerAddOrOpen => 'Ajouter / ouvrir un coffre';

  @override
  String get vaultManagerOpenVaultGroup => 'Coffre ouvert';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'Coffres ouverts ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'Afficher toutes les entrées';

  @override
  String get vaultManagerNewVault => 'Nouveau coffre';

  @override
  String get vaultManagerOpenVault => 'Ouvrir un coffre';

  @override
  String get vaultManagerEmptyTitle => 'Aucun coffre ouvert';

  @override
  String get vaultManagerEmptyMessage =>
      'Ouvrez une base de données .kdbx existante ou créez un nouveau coffre chiffré.';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items éléments',
      one: '$items élément',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders dossiers',
      one: '$folders dossier',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'Développer';

  @override
  String get vaultManagerCollapse => 'Réduire';

  @override
  String get vaultManagerVaultOptions => 'Options du coffre';

  @override
  String get vaultManagerAddRootFolder => 'Ajouter un dossier racine';

  @override
  String get vaultManagerSyncVault => 'Synchroniser le coffre';

  @override
  String get vaultManagerFilterToVault => 'N’afficher que ce coffre';

  @override
  String get vaultManagerMoveVault => 'Déplacer le coffre';

  @override
  String get vaultManagerCloseOrLock => 'Fermer / verrouiller le coffre';

  @override
  String get vaultManagerDisconnectOrRemove => 'Dissocier / retirer le coffre';

  @override
  String get vaultManagerFolders => 'Dossiers';

  @override
  String get vaultManagerNewFolderButton => 'Nouveau dossier';

  @override
  String get vaultManagerNoSubfolders =>
      'Aucun sous-dossier. Toutes les entrées sont à la racine.';

  @override
  String get vaultManagerViewEntries => 'Voir les entrées';

  @override
  String get vaultManagerRestoreFolder => 'Restaurer le dossier';

  @override
  String get vaultManagerPermanentlyDelete => 'Supprimer définitivement';

  @override
  String get vaultManagerAddSubfolder => 'Ajouter un sous-dossier';

  @override
  String get vaultManagerMoveFolder => 'Déplacer le dossier';

  @override
  String get vaultManagerDeleteFolder => 'Supprimer le dossier';

  @override
  String get vaultManagerEmptyTrash => 'Vider la corbeille';

  @override
  String get vaultManagerMoveConfirm =>
      'Voulez-vous vraiment déplacer ce coffre ? Le fichier du coffre sera transféré vers la destination sélectionnée.';

  @override
  String get vaultManagerMoveChooseNext =>
      'Choisissez ensuite où stocker le coffre. KeyNest utilisera dès lors le nouveau fichier.';

  @override
  String get vaultManagerCurrentLocation => 'Emplacement actuel :';

  @override
  String get vaultManagerNewDestination => 'Nouvelle destination :';

  @override
  String get vaultManagerChooseLocation => 'Choisir l’emplacement';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'Seuls les coffres locaux peuvent être déplacés vers un autre emplacement.';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'Impossible de déplacer le coffre pendant une synchronisation. Attendez qu’elle soit terminée.';

  @override
  String get vaultManagerMoveSameDestination =>
      'La destination sélectionnée est identique à l’emplacement actuel.';

  @override
  String get vaultManagerSelectDestinationFolder =>
      'Sélectionner le dossier de destination';

  @override
  String get vaultManagerFileType => 'Base de données KeePass (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'Le fichier existe déjà';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'Un fichier nommé « $fileName » existe déjà à cet emplacement. Voulez-vous le remplacer ?';
  }

  @override
  String get vaultManagerOverwrite => 'Remplacer';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'Impossible de sélectionner la destination : $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'Échec de la vérification d’intégrité du fichier de destination.';

  @override
  String get vaultManagerMoveNotCreated =>
      'Le fichier de destination n’a pas pu être créé ou est vide.';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'Le fichier de destination n’est pas un fichier KDBX valide.';

  @override
  String get vaultManagerMoveNoPath =>
      'Aucun chemin de destination disponible.';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'Coffre déplacé vers $destination. L’ancien fichier est toujours présent dans $source et n’est plus utilisé : supprimez-le lorsque vous n’en aurez plus besoin.';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'Coffre déplacé vers $destination';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'Échec du déplacement du coffre : $error';
  }

  @override
  String get vaultManagerErrorTitle => 'Erreur';

  @override
  String get vaultManagerCloseTitle => 'Fermer le coffre ?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'Voulez-vous vraiment verrouiller et fermer « $vault » ? Les modifications non enregistrées seront enregistrées avant la fermeture.';
  }

  @override
  String get vaultManagerClose => 'Fermer le coffre';

  @override
  String vaultManagerClosed(String vault) {
    return 'Coffre $vault fermé.';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'Impossible de fermer le coffre : $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'Dissocier le coffre ?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'Voulez-vous vraiment dissocier « $vault » de KeyNest ?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'Votre fichier de base de données KDBX d’origine sur le disque ne sera NI supprimé NI modifié. Le coffre est seulement dissocié et retiré de KeyNest : il ne sera plus ouvert ni mémorisé dans vos coffres récents. Vous pouvez le rouvrir à tout moment avec « Ouvrir un coffre existant ».';

  @override
  String get vaultManagerDisconnect => 'Dissocier le coffre';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'Coffre « $vault » dissocié. Le fichier d’origine est intact sur le disque.';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'Impossible de dissocier le coffre : $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'Nouveau dossier';

  @override
  String get vaultManagerFolderName => 'Nom du dossier';

  @override
  String get vaultManagerFolderNameHint =>
      'p. ex. Travail, Banque, Réseaux sociaux';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'Échec de la création du dossier : $error';
  }

  @override
  String get vaultManagerRenameFolder => 'Renommer le dossier';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'Échec du changement de nom du dossier : $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'Dossier racine ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'Échec du déplacement du dossier : $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'Supprimer le dossier ?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return 'Supprimer le dossier « $folder » et déplacer son contenu vers la corbeille ?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'Échec de la suppression du dossier : $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle =>
      'Supprimer définitivement le dossier ?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return 'Supprimer définitivement le dossier « $folder » ?\n\nCe dossier sera définitivement supprimé.\n\nCette action est irréversible.';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries entrées',
      one: '$entries entrée',
    );
    return 'Supprimer définitivement le dossier « $folder » ?\n\nCe dossier et $_temp0 seront définitivement supprimés.\n\nCette action est irréversible.';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders sous-dossiers',
      one: '$subfolders sous-dossier',
    );
    return 'Supprimer définitivement le dossier « $folder » ?\n\nCe dossier et $_temp0 seront définitivement supprimés.\n\nCette action est irréversible.';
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
      other: '$entries entrées',
      one: '$entries entrée',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders sous-dossiers',
      one: '$subfolders sous-dossier',
    );
    return 'Supprimer définitivement le dossier « $folder » ?\n\nCe dossier, $_temp0 et $_temp1 seront définitivement supprimés.\n\nCette action est irréversible.';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '« $folder » supprimé définitivement.';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'Échec de la suppression définitive du dossier : $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '« $folder » restauré à la racine.';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'Échec de la restauration du dossier : $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'Vider la corbeille ?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'Supprimer définitivement tous les dossiers et toutes les entrées de la corbeille ? Cette action est irréversible.';

  @override
  String get vaultManagerTrashEmptied => 'Corbeille vidée définitivement.';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'Impossible de vider la corbeille : $error';
  }

  @override
  String get vaultManagerAddTitle => 'Ajouter un coffre KDBX';

  @override
  String get vaultManagerCreateNew => 'Créer un coffre';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'Configurer une nouvelle base de données KDBX chiffrée avec un mot de passe maître';

  @override
  String get vaultManagerOpenExisting => 'Ouvrir un coffre existant';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'Choisir un fichier .kdbx sur votre appareil et le déverrouiller avec le mot de passe maître';

  @override
  String get vaultManagerUnnamedFile => 'base de données';

  @override
  String get vaultManagerEmptyFileTitle => 'Fichier vide';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'Le fichier sélectionné « $fileName » est vide (0 octet).';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'Fichier non valide';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'Le fichier « $fileName » n’est pas une base de données KeePass (.kdbx) valide.';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'Le fichier sélectionné n’est pas une base de données KeePass (.kdbx) valide.';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'Le coffre « $vault » est déjà ouvert.';
  }

  @override
  String get vaultManagerCreateTitle => 'Créer un coffre KDBX';

  @override
  String get vaultManagerVaultName => 'Nom du coffre';

  @override
  String get vaultManagerVaultNameMissing => 'Saisissez un nom de coffre';

  @override
  String get vaultManagerPasswordMissing => 'Saisissez un mot de passe maître';

  @override
  String get vaultManagerPasswordTooShort =>
      'Le mot de passe doit comporter au moins 6 caractères';

  @override
  String get vaultManagerConfirmPassword => 'Confirmer le mot de passe maître';

  @override
  String get vaultManagerPasswordMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get vaultManagerBiometricDetail =>
      'Déverrouiller rapidement ce coffre par biométrie';

  @override
  String get vaultManagerSaveLocation => 'Emplacement d’enregistrement';

  @override
  String get vaultManagerAppStorageDefault =>
      'Stockage de l’application (par défaut)';

  @override
  String get vaultManagerResetLocation => 'Réinitialiser';

  @override
  String get vaultManagerChangeLocation => 'Changer d’emplacement';

  @override
  String get vaultManagerCustomLocation =>
      'Choisir un emplacement personnalisé';

  @override
  String get vaultManagerCreateFootnote =>
      'Crée un fichier KDBX 100 % standard, chiffré avec Argon2/AES et compatible avec toutes les applications KeePass.';

  @override
  String get vaultManagerCreate => 'Créer le coffre';

  @override
  String vaultManagerCreated(String fileName) {
    return 'Coffre « $fileName » créé et ouvert !';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'Échec de la création';

  @override
  String get vaultManagerNameTaken =>
      'Un coffre portant ce nom existe déjà. Choisissez un autre nom ou un autre emplacement.';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'Échec de la création du coffre : $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'Documents KeyNest';

  @override
  String get cloudBrowserKeyNestStorage => 'Stockage KeyNest';

  @override
  String get cloudBrowserDocuments => 'Documents';

  @override
  String get cloudBrowserAppStorage => 'Stockage de l’application';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'Impossible de sélectionner le dossier : $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'Supprimer le coffre du cloud ?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'Voulez-vous vraiment supprimer définitivement « $vault » de $provider ?';
  }

  @override
  String get cloudBrowserVaultLabel => 'Coffre :';

  @override
  String get cloudBrowserSizeLabel => 'Taille :';

  @override
  String get cloudBrowserLocationLabel => 'Emplacement :';

  @override
  String get cloudBrowserDeleteWarning =>
      'ATTENTION : cette action supprime le fichier du coffre directement de votre stockage cloud. Selon votre fournisseur cloud, elle peut être irréversible et le fichier peut être impossible à récupérer depuis KeyNest.';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'Remarque : ce coffre est actuellement ouvert dans KeyNest. Sa suppression fermera et détachera la session active en toute sécurité.';

  @override
  String get cloudBrowserDeleteFromCloud => 'Supprimer du cloud';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '« $vault » supprimé de $provider.';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '« $vault » supprimé de $provider. La synchronisation a été désactivée pour le coffre local associé.';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'Échec de la suppression du coffre : $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle =>
      'Supprimer les coffres sélectionnés ?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres',
      one: '$count coffre',
    );
    return 'Voulez-vous vraiment supprimer définitivement $_temp0 de $provider ?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'ATTENTION : cette action supprime les fichiers directement de votre stockage cloud. Elle ne peut pas être annulée depuis KeyNest.';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres supprimés',
      one: '$count coffre supprimé',
    );
    return '$_temp0 de $provider.';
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
      other: '$count coffres supprimés',
      one: '$count coffre supprimé',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: '$detached coffres locaux associés',
      one: '$detached coffre local associé',
    );
    return '$_temp0 de $provider. La synchronisation a été désactivée pour $_temp1.';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'Échec de la suppression des coffres : $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'Importer en local';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres',
      one: '$count coffre',
    );
    return 'Importer $_temp0 dans le stockage local ? Les coffres d’origine dans le cloud ne seront ni modifiés ni supprimés.';
  }

  @override
  String get cloudBrowserDestinationLabel => 'Dossier de destination :';

  @override
  String get cloudBrowserChangeDestination => 'Changer';

  @override
  String get cloudBrowserStartImport => 'Lancer l’importation';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'Autorisez l’accès au dossier de destination.';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'Le dossier de destination est inaccessible : $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'Le fichier téléchargé « $fileName » n’est pas un coffre KDBX chiffré valide.';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'Le fichier existe déjà';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return 'Un coffre local nommé « $fileName » existe déjà dans « $destination ». Voulez-vous le remplacer ou enregistrer sous un nouveau nom ?';
  }

  @override
  String get cloudBrowserKeepBoth => 'Garder les deux (renommer)';

  @override
  String get cloudBrowserOverwrite => 'Remplacer';

  @override
  String get cloudBrowserNothingImported => 'Rien n’a été importé.';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres importés',
      one: '$count coffre importé',
    );
    return '$_temp0 dans $destination.';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'Échec de l’importation du coffre : $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return 'Parcourir $provider';
  }

  @override
  String get cloudBrowserDeleteSelected => 'Supprimer la sélection du cloud';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return 'Impossible de charger les coffres depuis $provider : $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'Coffres disponibles ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle => 'Aucun fichier de coffre .kdbx trouvé';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return 'Créez ou importez des coffres dans le dossier « KeyNest » de $provider.';
  }

  @override
  String get cloudBrowserInfoTitle => 'Stockage et portabilité des coffres';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• Ouvrir dans KeyNest : ouvre le coffre directement depuis $provider. Les modifications se synchronisent automatiquement.\n• Importer en local : télécharge une copie .kdbx chiffrée et indépendante dans le stockage de votre appareil.';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'Ouvrir dans KeyNest';

  @override
  String cloudBrowserSize(String size) {
    return 'Taille : $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'Modifié : $date';
  }

  @override
  String get cloudBrowserLinked => 'Associé / ouvert';

  @override
  String get cloudManagementDisconnectTitle => 'Déconnecter le compte ?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'Voulez-vous vraiment déconnecter $provider ? Vos coffres locaux resteront intacts.';
  }

  @override
  String get cloudManagementDisconnect => 'Déconnecter';

  @override
  String get cloudManagementNothingToSync =>
      'Aucun coffre ouvert à synchroniser.';

  @override
  String get cloudManagementNoneChecked =>
      'Aucun coffre n’est coché pour la synchronisation. Cochez au moins un coffre ci-dessous.';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres synchronisés',
      one: '$count coffre synchronisé',
    );
    return '$_temp0.';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'Synchronisation terminée (réussies : $succeeded, en erreur : $failed).';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'Échec de la synchronisation : $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return 'Synchronisation $provider';
  }

  @override
  String get cloudManagementBrowse => 'Parcourir les coffres du cloud';

  @override
  String get cloudManagementConnected => 'Connecté';

  @override
  String cloudManagementFolder(String folder) {
    return 'Dossier : $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'Synchronisation par coffre';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'Sélectionnez les coffres à synchroniser avec votre compte $provider. Les coffres non cochés ne seront jamais envoyés.';
  }

  @override
  String get cloudManagementEmptyTitle => 'Aucun coffre n’est ouvert.';

  @override
  String get cloudManagementEmptyMessage =>
      'Ouvrez ou importez un coffre dans KeyNest pour configurer sa synchronisation cloud.';

  @override
  String get cloudManagementSyncing => 'Synchronisation...';

  @override
  String get cloudManagementSyncSelected =>
      'Synchroniser les coffres sélectionnés';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'Synchronisé le $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'Synchronisé';

  @override
  String get cloudManagementConflict => 'Conflit';

  @override
  String get cloudManagementSyncFailed => 'Échec de la synchronisation';

  @override
  String get cloudManagementConfigured => 'Synchronisation configurée';

  @override
  String get cloudManagementSyncDisabled => 'Synchronisation désactivée';

  @override
  String get cloudManagementCloudVault => 'Coffre cloud';

  @override
  String get cloudManagementSyncNow => 'Synchroniser ce coffre maintenant';

  @override
  String get cloudManagementSynchronized => 'Synchronisé.';

  @override
  String get cloudConnectFieldsMissing =>
      'Remplissez tous les champs du serveur et de connexion.';

  @override
  String cloudConnectFailed(Object error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'La connexion au cloud n’est pas configurée correctement. Contactez l’administrateur de l’application.';

  @override
  String get cloudConnectDropboxOpened =>
      'Dropbox s’est ouvert dans votre navigateur. Connectez-vous et appuyez sur « Autoriser ». Dropbox affichera un code d’autorisation à l’écran.';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Impossible d’ouvrir le navigateur pour l’autorisation Dropbox : $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'L’autorisation Dropbox a été annulée : $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return 'Connecté à $provider !';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Échec de l’autorisation Dropbox : $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'Code d’autorisation expiré ou non valide. Cliquez sur « Se connecter avec Dropbox » pour obtenir un nouveau code.';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'Saisissez votre jeton d’accès Dropbox.';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Échec de l’authentification Dropbox : $error';
  }

  @override
  String get cloudConnectGoogleCancelled =>
      'La connexion à Google a été annulée.';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Erreur de configuration Google Cloud (Developer Error 10). Le nom du package Android ($packageName) et l’empreinte de signature SHA-1 doivent être ajoutés à votre client OAuth dans Google Cloud Console.';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Erreur de connexion à Google (12500). Vérifiez que l’écran de consentement OAuth est configuré et que des utilisateurs de test sont ajoutés dans Google Cloud Console.';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Compte Google Drive déconnecté. Les coffres locaux sont conservés.';

  @override
  String get cloudConnectDropboxDisconnected => 'Compte Dropbox déconnecté.';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return 'Échec de la déconnexion de $provider : $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return 'Connecter $provider';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Synchronisez votre coffre avec Nextcloud, ownCloud ou un serveur WebDAV personnalisé';

  @override
  String get cloudConnectDropboxSubtitle =>
      'Synchronisez votre coffre de mots de passe avec votre compte Dropbox';

  @override
  String get cloudConnectGoogleSubtitle =>
      'Stockez et synchronisez vos bases de mots de passe directement dans Google Drive';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return 'Configurer la synchronisation cloud pour $provider';
  }

  @override
  String get cloudConnectWebDavUrl => 'URL WebDAV du serveur';

  @override
  String get cloudConnectWebDavUser => 'Nom d’utilisateur / e-mail';

  @override
  String get cloudConnectWebDavPassword =>
      'Mot de passe / mot de passe d’application';

  @override
  String get cloudConnectShowPassword => 'Afficher le mot de passe';

  @override
  String get cloudConnectHidePassword => 'Masquer le mot de passe';

  @override
  String get cloudConnectWebDavButton => 'Connecter et vérifier WebDAV';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (navigateur)';

  @override
  String get cloudConnectDropboxModeToken => 'Jeton d’accès';

  @override
  String get cloudConnectDropboxInfoTitle => 'Autorisation OAuth 2.0 PKCE';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'Connectez votre compte Dropbox en toute sécurité pour synchroniser vos coffres KDBX chiffrés. KeyNest ouvre Dropbox dans votre navigateur, où vous vous connectez et autorisez l’accès.';

  @override
  String get cloudConnectDropboxButton => 'Se connecter avec Dropbox';

  @override
  String get cloudConnectDropboxStepsTitle =>
      'Dropbox ouvert dans le navigateur';

  @override
  String get cloudConnectDropboxSteps =>
      '1. Dans votre navigateur, connectez-vous et appuyez sur « Autoriser ».\n2. Dropbox affichera un code d’autorisation à l’écran.\n3. Copiez le code et collez-le ci-dessous pour terminer la connexion :';

  @override
  String get cloudConnectDropboxCode => 'Code d’autorisation Dropbox';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Collez le code d’autorisation de Dropbox...';

  @override
  String get cloudConnectPaste => 'Coller depuis le presse-papiers';

  @override
  String get cloudConnectReopenBrowser => 'Rouvrir le navigateur';

  @override
  String get cloudConnectStartOver => 'Annuler / recommencer';

  @override
  String get cloudConnectComplete => 'Terminer la connexion';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'Générez un jeton d’accès dans votre console développeur Dropbox (App Console -> Permissions -> Generate Token).';

  @override
  String get cloudConnectDropboxToken => 'Jeton d’accès Dropbox';

  @override
  String get cloudConnectShowToken => 'Afficher le jeton';

  @override
  String get cloudConnectHideToken => 'Masquer le jeton';

  @override
  String get cloudConnectDropboxConsole =>
      'Ouvrir la console Dropbox (App Console)';

  @override
  String get cloudConnectDropboxTokenButton =>
      'Se connecter avec le jeton d’accès';

  @override
  String get cloudConnectGoogleInfoTitle => 'Synchronisation Google Drive';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'Connectez votre compte Google Drive pour stocker et synchroniser en toute sécurité vos coffres de mots de passe chiffrés entre vos appareils. Le bouton de connexion ouvre l’écran de connexion officiel de Google pour autoriser l’accès.';

  @override
  String cloudConnectConnectedTo(String provider) {
    return 'Connecté à $provider';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'Emplacement de stockage : $folder dans $provider';
  }

  @override
  String get cloudConnectReady => 'Prêt à synchroniser les coffres';

  @override
  String get cloudConnectDisconnect => 'Déconnecter';

  @override
  String get cloudConnectManagementTitle => 'Gestion des coffres';

  @override
  String get cloudConnectManageSync => 'Gérer la synchronisation des coffres';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'Choisir les coffres à synchroniser et lancer une synchronisation manuelle';

  @override
  String get cloudConnectBrowse => 'Parcourir et importer les coffres du cloud';

  @override
  String get cloudConnectBrowseSubtitle =>
      'Afficher et importer les fichiers KDBX stockés dans votre cloud';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'À jour : $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'Non synchronisés : $vaults';
  }

  @override
  String get selectFileIntro =>
      'Ouvrez un coffre KeePass (.kdbx) ou créez-en un nouveau.';

  @override
  String get selectFileOnComputer => 'Sur cet ordinateur';

  @override
  String get selectFileOnDevice => 'Sur cet appareil';

  @override
  String get selectFileOpenComputerSubtitle =>
      'Un fichier .kdbx sur cet ordinateur';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'Un fichier .kdbx du stockage ou des documents du téléphone';

  @override
  String get selectFileCreateComputerSubtitle =>
      'Une nouvelle base de données chiffrée sur votre ordinateur';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'Une nouvelle base de données chiffrée sur votre appareil';

  @override
  String get selectFileCloudStorage => 'Stockage cloud';

  @override
  String get selectFileRecentVaults => 'Coffres récents';

  @override
  String get selectFileVaultOptions => 'Options du coffre';

  @override
  String get selectFileFileType => 'Bases de données KeePass (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'base de données';

  @override
  String get selectFileEmptyTitle => 'Fichier vide';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'Le fichier sélectionné « $fileName » est vide (0 octet). Sélectionnez un fichier KeePass (.kdbx) valide.';
  }

  @override
  String get selectFileIncompleteTitle => 'Fichier incomplet / corrompu';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'Le fichier sélectionné « $fileName » contient des données provisoires issues d’une création ou d’un enregistrement incomplet. Sélectionnez un fichier .kdbx valide ou créez une nouvelle base de données.';
  }

  @override
  String get selectFileInvalidTitle => 'Fichier KeePass non valide';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'Le fichier « $fileName » ne possède pas un en-tête KeePass valide. Vérifiez qu’il s’agit bien d’un fichier de base de données .kdbx.';
  }

  @override
  String get selectFilePickerErrorTitle => 'Erreur d’ouverture du fichier';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'Impossible d’accéder au fichier sélectionné : $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'Le fichier clé « $fileName » est endommagé ou non valide. Recherchez et sélectionnez le bon fichier.';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'Le coffre est configuré avec le fichier clé « $fileName ». Recherchez-le et sélectionnez-le.';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'Ce coffre est protégé par le fichier clé « $fileName ». Recherchez et sélectionnez le fichier clé pour le déverrouiller.';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'Fichier clé non valide';

  @override
  String get credentialsDeselectKeyFile => 'Désélectionner le fichier clé';

  @override
  String get credentialsInvalidPassword =>
      'Mot de passe maître incorrect ou fichier clé manquant. Si ce coffre nécessite un fichier clé, sélectionnez-le ci-dessous.';

  @override
  String get credentialsDecryptionFailed =>
      'Échec du déchiffrement. Le mot de passe maître ou le fichier clé est incorrect.';

  @override
  String get credentialsAlreadyOpenTitle => 'Coffre déjà ouvert';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'La base de données « $vault » est déjà ouverte dans KeyNest.';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'La mise à niveau vers KDBX 4 (Argon2) est irréversible et les anciens clients KDBX 3 ne pourront pas ouvrir cette base de données. Continuer ?';

  @override
  String get createFilePasswordFirst =>
      'Saisissez d’abord un mot de passe maître avant de choisir l’emplacement du fichier.';

  @override
  String get createFileConfirmFirst =>
      'Confirmez votre mot de passe maître : les deux champs doivent être identiques.';

  @override
  String get createFileConfirmPassword => 'Confirmer le mot de passe maître';

  @override
  String get createFileConfirmPasswordMissing =>
      'Confirmez votre mot de passe maître.';

  @override
  String get createFilePasswordMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get createFileLocationTitle => 'Où l’enregistrer';

  @override
  String get createFileThisComputer => 'Cet ordinateur';

  @override
  String get createFilePhoneFolder => 'Dossier du téléphone';

  @override
  String createFileSelectedPath(String path) {
    return 'Sélection : $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'Documents, Bureau ou tout autre dossier de votre choix';

  @override
  String get createFilePhoneSubtitle =>
      'Stockage du téléphone, Documents ou carte SD';

  @override
  String get createFilePathLabel => 'Chemin du dossier ou nom du fichier';

  @override
  String get createFilePathHint => 'Saisissez le chemin du dossier...';

  @override
  String get createFileBrowsePicker =>
      'Parcourir avec le sélecteur de fichiers du système';

  @override
  String get createFileDocuments => 'Documents';

  @override
  String get createFilePhoneStorage => 'Stockage du téléphone';

  @override
  String get createFileBrowseFilesystem => 'Parcourir les fichiers';

  @override
  String get createFileAppStorage => 'Stockage de l’application';

  @override
  String get createFileAppStorageSubtitle =>
      'Conservé dans KeyNest, invisible dans les gestionnaires de fichiers';

  @override
  String get createFileCloudStorage => 'Stockage cloud';

  @override
  String createFileCloudTarget(String destination) {
    return 'Destination : $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud ou WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (connecter)';
  }

  @override
  String get createFilePathMissing =>
      'Sélectionnez ou saisissez un chemin de fichier valide.';

  @override
  String get createFileCloudTargetMissing =>
      'Sélectionnez une destination de stockage cloud.';

  @override
  String get lockedScreenUnlockFailed =>
      'KeyNest n’a pas été déverrouillé. Réessayez ou saisissez votre mot de passe maître.';

  @override
  String get lockedScreenBiometricFailed =>
      'L’authentification biométrique a été annulée ou a échoué.';

  @override
  String get lockedScreenTitle => 'KeyNest est verrouillé';

  @override
  String get lockedScreenMessage =>
      'Déverrouillez pour voir vos mots de passe et éléments.';

  @override
  String get lockedScreenUnlockBiometrics => 'Déverrouiller par biométrie';

  @override
  String get lockedScreenEnterPassword => 'Saisir le mot de passe maître';

  @override
  String get lockedScreenOpenOther => 'Ouvrir un autre coffre';

  @override
  String get cloudStorageBrowseFolders => 'Parcourir les dossiers';

  @override
  String get cloudStorageSearchFiles => 'Rechercher des fichiers';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return 'Impossible de charger les fichiers depuis $provider. Vérifiez votre connexion et réessayez.\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'Sécurité';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'Mettre à jour le mot de passe maître des coffres ouverts';

  @override
  String get preferencesLockAllSubtitle =>
      'Verrouiller et sécuriser instantanément tous les coffres ouverts';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'Voulez-vous vraiment effacer les identifiants de déverrouillage rapide et fermer tous les coffres ouverts ?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'Désactivé par défaut pour des raisons de sécurité';

  @override
  String get preferencesVaultStorageHeader => 'Coffre et stockage';

  @override
  String get preferencesManageVaultsTitle => 'Gérer les coffres et dossiers';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres actifs',
      one: '$count coffre actif',
    );
    return '$_temp0 • Organiser l’arborescence';
  }

  @override
  String get preferencesVaultMergeHeader => 'Fusion de coffres';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'Combiner les entrées et arborescences de dossiers de plusieurs coffres ouverts';

  @override
  String get preferencesCloudHeader => 'Votre propre cloud';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Synchroniser facilement vos coffres avec Google Drive';

  @override
  String get preferencesDropboxSubtitle =>
      'Se connecter et synchroniser avec votre compte Dropbox';

  @override
  String get preferencesWebDavSubtitle =>
      'Connecter Nextcloud, ownCloud ou un serveur WebDAV personnalisé';

  @override
  String get preferencesSyncOpenVaultsTitle =>
      'Synchroniser les coffres ouverts';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'Synchronisation des coffres ouverts avec le stockage, veuillez patienter…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'Forcer la synchronisation du stockage cloud distant avec le cache local';

  @override
  String get preferencesAutoLockHeader =>
      'Sécurité et verrouillage automatique';

  @override
  String get preferencesAutoLockTitle => 'Verrouillage automatique du coffre';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'Délai : $duration';
  }

  @override
  String get preferencesClipboardClearTitle =>
      'Effacement automatique du presse-papiers';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'Délai avant effacement des secrets copiés : $duration';
  }

  @override
  String get preferencesDataHeader => 'Données';

  @override
  String get preferencesImportExportSubtitle =>
      'Exporter en KDBX, CSV, JSON • Importer depuis Bitwarden, LastPass, CSV';

  @override
  String get preferencesVaultHealthTitle => 'Aperçu de la santé du coffre';

  @override
  String get preferencesVaultHealthSubtitle =>
      'Vérifier les mots de passe faibles, les doublons, la 2FA et l’expiration des cartes';

  @override
  String get preferencesDuplicatesTitle =>
      'Rechercher et nettoyer les doublons';

  @override
  String get preferencesDuplicatesSubtitle =>
      'Rechercher les identifiants, sites web et noms d’utilisateur en double';

  @override
  String get preferencesCategoriesTitle => 'Gérer les catégories';

  @override
  String get preferencesCategoriesSubtitle =>
      'Libellés, couleurs et organisation personnalisés';

  @override
  String get preferencesRecentlyDeletedTitle => 'Supprimés récemment';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'Corbeille • Restaurer ou supprimer définitivement des éléments';

  @override
  String get preferencesToolsHeader => 'Outils';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'Générer des mots de passe et phrases secrètes robustes';

  @override
  String get preferencesAppearanceHeader => 'Apparence';

  @override
  String get preferencesWebsiteIconsTitle =>
      'Récupérer les icônes des sites web';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'Si cette option est activée, les icônes des sites web sont demandées à des services externes (Google, DuckDuckGo) à partir des noms de domaine du champ $fieldName.';
  }

  @override
  String get preferencesAboutTitle => 'Gestionnaire de mots de passe KeyNest';

  @override
  String get preferencesAboutSubtitle => 'Aide, à propos et contact';

  @override
  String get preferencesAutoLockImmediate => 'Immédiat en arrière-plan';

  @override
  String get preferencesNever => 'Jamais';

  @override
  String get preferencesNeverNotRecommended => 'Jamais (non recommandé)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes (recommandé)',
      one: '$count minute (recommandé)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes (recommandé)',
      one: '$count seconde (recommandé)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'Verrouiller la base de données lorsque KeyNest passe en arrière-plan.';

  @override
  String get preferencesClipboardClearMessage =>
      'Effacer automatiquement les identifiants sensibles du presse-papiers après la copie.';

  @override
  String get preferencesCloudConnected => 'Connecté';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'Connecté et prêt à synchroniser';

  @override
  String preferencesCloudConfigure(String provider) {
    return 'Configurer $provider';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return 'Déconnecter $provider';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return 'Voulez-vous vraiment déconnecter $provider ? Vos fichiers de coffre locaux ne seront pas supprimés.';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return 'Déconnecté de $provider. Votre coffre local n’a pas été supprimé.';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return 'Connecté à $provider !';
  }

  @override
  String get preferencesCloudConnect => 'Connecter';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'Synchroniser le coffre avec $provider';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return 'Restaurer depuis une sauvegarde $provider';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return 'Sauvegardes $provider (5 dernières)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return 'Déverrouillez ou ouvrez d’abord votre coffre avant de synchroniser avec $provider.';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return 'Synchronisation avec $provider...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'Aucune sauvegarde locale n’a encore été créée. Des sauvegardes sont créées automatiquement avant chaque synchronisation $provider (les 5 dernières sont conservées).';
  }

  @override
  String get preferencesNoBackupsTitle => 'Aucune sauvegarde disponible';

  @override
  String get preferencesCloudSyncHint =>
      'Appuyez pour synchroniser le coffre ouvert maintenant';

  @override
  String get preferencesCloudSyncNow => 'Synchroniser';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'Afficher et restaurer l’une des 5 dernières sauvegardes automatiques effectuées avant synchronisation';

  @override
  String get preferencesNoOpenVaultsTitle => 'Aucun coffre ouvert';

  @override
  String get preferencesSyncCompleted => 'Synchronisation terminée.';

  @override
  String get preferencesSyncFailed => 'Échec de la synchronisation.';

  @override
  String preferencesSyncError(String error) {
    return 'Erreur de synchronisation : $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'Échec de la synchronisation : $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'Un instantané est enregistré automatiquement avant chaque synchronisation.';

  @override
  String get preferencesBackupVaultNotOpen =>
      'Ouvrez son coffre pour la restaurer';

  @override
  String get preferencesRestoreBackupTitle => 'Restaurer la sauvegarde';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return 'Tout le contenu de « $vault » sera remplacé par celui de $backup. L’état actuel est conservé dans une nouvelle sauvegarde.';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '« $vault » a été restauré depuis la sauvegarde';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'Rien n’a été modifié. $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'Rien n’a été modifié. La sauvegarde n’a pas pu être restaurée : $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'Aucun coffre n’est actuellement déverrouillé ou ouvert pour la synchronisation. Ouvrez ou déverrouillez d’abord votre base de données, puis utilisez cette option pour synchroniser.';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault : mises à jour du stockage fusionnées';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault : à jour';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault : erreur ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'Tous les coffres ouverts ($count) ont été synchronisés !\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'Synchronisation terminée avec des problèmes :\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'Effacer le stockage biométrique ?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'Tous les coffres seront verrouillés et vous aurez besoin du mot de passe maître pour les rouvrir.';

  @override
  String aboutBrowserError(String url) {
    return 'Impossible d’ouvrir le navigateur. Lien copié : $url';
  }

  @override
  String get aboutTitle => 'À propos de KeyNest';

  @override
  String get aboutRefreshTooltip => 'Actualiser les informations du dépôt';

  @override
  String get aboutRateLimitTitle => 'Limite de requêtes de l’API GitHub';

  @override
  String get aboutRateLimitMessage =>
      'Affichage des informations du dépôt en cache. La limite sera bientôt réinitialisée.';

  @override
  String get aboutOfflineTitle => 'Hors ligne / données en cache';

  @override
  String get aboutFooter =>
      'KeyNest • Gestionnaire de mots de passe KeePass sécurisé\nArchitecture zero-knowledge';

  @override
  String get aboutDescription =>
      'Gestionnaire de mots de passe gratuit, open source et multiplateforme, basé sur le format KeePass KDBX.';

  @override
  String get aboutProjectHeader => 'Informations sur le projet';

  @override
  String get aboutRepositoryTitle => 'Dépôt GitHub';

  @override
  String get aboutUserGuideTitle => 'Guide d’utilisation et documentation';

  @override
  String get aboutUserGuideSubtitle => 'Lire le manuel officiel';

  @override
  String get aboutIssuesTitle => 'Suivi des problèmes';

  @override
  String get aboutIssuesSubtitle =>
      'Signaler des bugs et proposer des fonctionnalités';

  @override
  String get aboutContributingTitle => 'Guide de contribution';

  @override
  String get aboutContributingSubtitle =>
      'Découvrir comment contribuer à KeyNest';

  @override
  String get aboutReleaseHeader => 'Dernière version';

  @override
  String get aboutReleaseNoDescription =>
      'Les notes de version sur GitHub décrivent les changements.';

  @override
  String get aboutReleaseNotes => 'Notes de version';

  @override
  String get aboutReleaseApk => 'Fichier APK';

  @override
  String get aboutLicensesHeader => 'Licences open source';

  @override
  String get aboutProjectLicenseTitle => 'Licence du projet';

  @override
  String get aboutPrivacyTitle => 'Politique de confidentialité';

  @override
  String get aboutPrivacySubtitle =>
      'Ce que KeyNest stocke et ce qui quitte votre appareil';

  @override
  String get aboutDependencyLicensesTitle => 'Licences des dépendances tierces';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'Afficher les licences des paquets open source inclus';

  @override
  String get aboutSupportHeader => 'Aide et contact';

  @override
  String get aboutEmailSupportTitle => 'Écrire à l’assistance KeyNest';

  @override
  String get aboutSendLogsTitle => 'Envoyer les journaux de diagnostic';

  @override
  String get aboutSendLogsSubtitle =>
      'Préparer et partager en toute sécurité les informations de diagnostic';

  @override
  String get aboutLoading =>
      'Chargement des données du projet KeyNest depuis GitHub...';

  @override
  String get appBarMenuThemeSelection => 'Choix du thème';

  @override
  String get appBarMenuLightTheme => 'Thème clair';

  @override
  String get appBarMenuDarkTheme => 'Thème sombre';

  @override
  String get appBarMenuSendLogs => 'Envoyer les journaux';

  @override
  String get importExportTitle => 'Importer et exporter';

  @override
  String get appBarMenuVaultHealth => 'Santé du coffre';

  @override
  String get appBarMenuFindDuplicates => 'Rechercher les doublons';

  @override
  String get appBarMenuSyncOpenVaults => 'Synchroniser les coffres ouverts';

  @override
  String get appBarMenuSendLogsSubtitle =>
      'Partager les journaux de diagnostic';

  @override
  String get importExportNoVaultForImport =>
      'Déverrouillez ou ouvrez un coffre avant l’importation.';

  @override
  String get importExportVaultUnavailable =>
      'Le coffre sélectionné n’est plus disponible.';

  @override
  String get importExportTrashSelected =>
      'Impossible d’importer dans la corbeille. Sélectionnez un dossier actif.';

  @override
  String get importExportNoVaultForExport =>
      'Aucun coffre actif ouvert à exporter.';

  @override
  String get importExportExportingKdbx =>
      'Chiffrement et exportation du coffre KDBX...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return 'Sauvegarde KDBX chiffrée exportée ($_temp0) !';
  }

  @override
  String get importExportExportFailed => 'Échec de l’exportation';

  @override
  String get importExportExportingCsv =>
      'Exportation des mots de passe au format CSV...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants exportés',
      one: '$count identifiant exporté',
    );
    return '$_temp0 au format CSV.';
  }

  @override
  String get importExportExportingJson =>
      'Exportation des mots de passe au format JSON...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants exportés',
      one: '$count identifiant exporté',
    );
    return '$_temp0 au format JSON.';
  }

  @override
  String get importExportFileTypeKdbx => 'Base de données KeePass';

  @override
  String importExportCredentialsTitle(String fileName) {
    return 'Saisir les identifiants de $fileName';
  }

  @override
  String get importExportImportingKdbx =>
      'Déchiffrement et importation du fichier KDBX...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées fusionnées',
      one: '$count entrée fusionnée',
    );
    return '$_temp0 depuis le fichier KDBX !';
  }

  @override
  String get importExportImportFailed => 'Échec de l’importation';

  @override
  String importExportImportError(String error) {
    return 'Erreur d’importation : $error';
  }

  @override
  String get importExportFileTypeCsv => 'Fichier CSV ou texte';

  @override
  String get importExportReadingCsv => 'Lecture du fichier CSV...';

  @override
  String get importExportCsvEmpty =>
      'Le fichier CSV est vide ou ne contient pas d’en-têtes.';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants importés',
      one: '$count identifiant importé',
    );
    return '$_temp0 !';
  }

  @override
  String get importExportJsonDocument => 'Document JSON';

  @override
  String get importExportImportingJson =>
      'Importation des identifiants depuis le fichier JSON...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants importés',
      one: '$count identifiant importé',
    );
    return '$_temp0 depuis le fichier JSON !';
  }

  @override
  String get importExportCredentialsMessage =>
      'Saisissez le mot de passe maître et/ou sélectionnez le fichier clé :';

  @override
  String get importExportNoKeyFile => 'Aucun fichier clé sélectionné';

  @override
  String get importExportKeyFileSelected => 'Fichier clé sélectionné';

  @override
  String get importExportRemoveKeyFile => 'Retirer le fichier clé';

  @override
  String get importExportInvalidKeyFile => 'Fichier clé non valide';

  @override
  String get importExportFileTypeKeyFiles =>
      'Fichiers clés (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'Parcourir';

  @override
  String get importExportUnlockAndMerge => 'Déverrouiller et fusionner';

  @override
  String get importExportExportKdbxTitle => 'Exporter en KeePass (.kdbx)';

  @override
  String get importExportBadgeEncrypted => 'CHIFFRÉ';

  @override
  String get importExportExportKdbxSubtitle =>
      'Une copie KDBX 4.0 protégée par un mot de passe maître. Le choix sûr pour les sauvegardes.';

  @override
  String get importExportExportKdbx => 'Exporter en KDBX';

  @override
  String get importExportExportCsvTitle => 'Exporter une feuille de calcul CSV';

  @override
  String get importExportBadgeUnencrypted => 'NON CHIFFRÉ';

  @override
  String get importExportExportCsvSubtitle =>
      'Titres, identifiants, mots de passe, URL et secrets TOTP en texte brut.';

  @override
  String get importExportExportCsv => 'Exporter en CSV';

  @override
  String get importExportExportJsonTitle => 'Exporter un document JSON';

  @override
  String get importExportExportJsonSubtitle =>
      'Tous les champs des entrées et attributs personnalisés en texte brut.';

  @override
  String get importExportExportJson => 'Exporter en JSON';

  @override
  String get importExportImportKdbxTitle => 'Base de données KeePass (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'Fusionner les entrées d’un autre coffre KeePass 3.x / 4.x dans votre base de données actuelle.';

  @override
  String get importExportSelectKdbx => 'Sélectionner un .kdbx';

  @override
  String get importExportImportCsvTitle => 'Feuille de calcul CSV (.csv)';

  @override
  String get importExportBadgeUnified => 'IMPORTATION UNIFIÉE';

  @override
  String get importExportImportCsvSubtitle =>
      'Importer des identifiants depuis Bitwarden, LastPass ou tout fichier CSV, avec l’importation rapide ou l’association personnalisée des champs.';

  @override
  String get importExportImportCsv => 'Importer un CSV';

  @override
  String get importExportImportJsonSubtitle =>
      'Importer des identifiants depuis des fichiers d’exportation JSON de KeyNest ou Bitwarden.';

  @override
  String get importExportImportJson => 'Importer un JSON';

  @override
  String get importExportProcessing => 'Traitement...';

  @override
  String get csvImportVaultUnavailable =>
      'Le coffre sélectionné n’est plus disponible.';

  @override
  String get csvImportFailed => 'Échec de l’importation.';

  @override
  String get importExportRootFolder => 'Racine';

  @override
  String get csvImportTitle => 'Importer une feuille de calcul CSV';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'Importation et chiffrement des entrées...';

  @override
  String get csvImportDestination => 'Coffre de destination';

  @override
  String get csvImportChangeDestination => 'Changer';

  @override
  String get csvImportModeQuick => 'Importation rapide';

  @override
  String get csvImportModeCustom => 'Association personnalisée';

  @override
  String get csvImportModeQuickHint =>
      'L’importation rapide détecte automatiquement les en-têtes de Bitwarden, LastPass, KeePass et des tableaux CSV génériques.';

  @override
  String get csvImportSwitchToCustom =>
      'Passez à l’association personnalisée pour choisir vous-même les colonnes.';

  @override
  String csvImportDetectedColumns(int count) {
    return 'Colonnes détectées ($count)';
  }

  @override
  String get csvImportCustomize => 'Personnaliser l’association des colonnes →';

  @override
  String get csvImportModeCustomHint =>
      'Associez manuellement chaque colonne à un champ KeyNest ou créez un champ personnalisé. Vos choix manuels remplacent les noms de colonnes d’origine.';

  @override
  String csvImportColumnAssignments(int count) {
    return 'Association des colonnes ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'Col. $number';
  }

  @override
  String csvImportSample(String value) {
    return 'Exemple : « $value »';
  }

  @override
  String get csvImportMapTo => 'Associer à :';

  @override
  String get csvImportCustomFieldName => 'Nom du champ personnalisé';

  @override
  String get csvImportMapToCustom =>
      'Champ personnalisé (défini par l’utilisateur)';

  @override
  String get csvImportMapToSkip => 'Ignorer (ne pas importer)';

  @override
  String get csvImportDuplicatesHeader => 'Doublons';

  @override
  String get csvImportDuplicatesSkip =>
      'Ignorer les entrées en double (recommandé)';

  @override
  String get csvImportDuplicatesUpdate =>
      'Mettre à jour les entrées existantes avec les nouvelles valeurs';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'Garder les deux (créer des entrées en double)';

  @override
  String get csvImportPreviewHeader => 'Aperçu des entrées';

  @override
  String get csvImportHideSecrets => 'Masquer les secrets';

  @override
  String get csvImportRevealSecrets => 'Afficher les secrets';

  @override
  String get csvImportHide => 'Masquer';

  @override
  String get csvImportReveal => 'Afficher';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées valides',
      one: '$count entrée valide',
    );
    return '$_temp0 (échantillon)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes trouvés',
      one: '$count problème trouvé',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords => 'Aucune entrée trouvée dans le fichier CSV.';

  @override
  String csvImportRowNumber(int number) {
    return 'Ligne n° $number';
  }

  @override
  String get csvImportRowValid => 'Valide';

  @override
  String get csvImportRowInvalid => 'Non valide';

  @override
  String get csvImportEmptyValue => '(vide)';

  @override
  String get csvImportMappingErrorTitle =>
      'Association en conflit / incomplète';

  @override
  String get csvImportButtonBusy => 'Importation...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return 'Importer $_temp0';
  }

  @override
  String get mergeVaultsTitle => 'Fusionner des coffres KDBX';

  @override
  String get mergeVaultsMerging => 'Fusion des coffres...';

  @override
  String get mergeVaultsMergingDetails =>
      'Conservation des dossiers, des pièces jointes et des champs des entrées';

  @override
  String get mergeVaultsDestinationHeader => 'Fusionner dans';

  @override
  String get mergeVaultsDestinationHint =>
      'Le coffre qui recevra tous les dossiers et entrées fusionnés.';

  @override
  String get mergeVaultsSourcesHeader => 'Fusionner depuis';

  @override
  String get mergeVaultsSourcesHint =>
      'Sélectionnez les coffres dont les dossiers et éléments seront fusionnés dans la destination.';

  @override
  String get mergeVaultsStrategyHeader =>
      'Quand une entrée existe des deux côtés';

  @override
  String get mergeVaultsStrategyHint =>
      'Comment traiter les entrées dont les titres, identifiants ou dossiers sont identiques.';

  @override
  String get mergeVaultsPreservationHeader => 'Coffres sources';

  @override
  String get mergeVaultsPreservationHint =>
      'Les coffres sources ne sont jamais modifiés ni supprimés.';

  @override
  String get mergeVaultsStart => 'Lancer la fusion des coffres';

  @override
  String get mergeVaultsInsufficientTitle => 'Ouvrez d’abord un second coffre';

  @override
  String get mergeVaultsOneOpen =>
      'La fusion nécessite deux coffres ouverts. Vous en avez un seul d’ouvert.';

  @override
  String get mergeVaultsNoneOpen =>
      'La fusion nécessite deux coffres ouverts. Vous n’en avez aucun d’ouvert.';

  @override
  String get mergeVaultsOpenManager => 'Ouvrir le gestionnaire de coffres';

  @override
  String get mergeVaultsOverview =>
      'Copie les dossiers, entrées, pièces jointes et champs protégés d’un ou plusieurs coffres vers un autre. Les coffres sources ne sont pas modifiés.';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount éléments',
      one: '$entryCount élément',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount dossiers',
      one: '$folderCount dossier',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return 'Sélection : $selectedCount sur $count';
  }

  @override
  String get mergeVaultsStrategySmartTitle =>
      'Fusion intelligente (recommandé)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'Ignore les doublons exacts. Pour les entrées modifiées, garde la version la plus récente et archive l’ancienne dans l’historique.';

  @override
  String get mergeVaultsStrategyKeepTitle => 'Tout garder (sans perte)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'Ne remplace jamais rien. Les entrées en conflit sont dupliquées avec le suffixe « (Merged) » afin que toutes les versions existent.';

  @override
  String get mergeVaultsStrategySkipTitle => 'Ignorer les entrées en conflit';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'Importe uniquement les entrées qui n’existent pas encore dans le coffre de destination.';

  @override
  String get mergeVaultsPreservedTitle => 'Coffres sources conservés intacts';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'Les fichiers KDBX sources sur le disque ne sont absolument pas modifiés.';

  @override
  String get mergeVaultsCloseSourcesTitle =>
      'Fermer les coffres sources après la fusion';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'Retire les coffres sources de la session active après la fusion dans la destination.';

  @override
  String get mergeVaultsNoDestination => 'Aucun';

  @override
  String get mergeVaultsSummaryTitle => 'Récapitulatif de la fusion';

  @override
  String get mergeVaultsSummaryDestination => 'Destination :';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'Coffres sources ($count) :';
  }

  @override
  String get mergeVaultsNoSources => 'Aucun sélectionné';

  @override
  String get mergeVaultsSummaryItems => 'Total des éléments à fusionner :';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount éléments',
      one: '$itemCount élément',
    );
    String _temp1 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount coffres',
      one: '$vaultCount coffre',
    );
    return '$_temp0 dans $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'Confirmer la fusion des coffres';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres',
      one: '$count coffre',
    );
    return 'Fusionner $_temp0 dans « $vault » ?\n\nToutes les arborescences de dossiers et les entrées seront combinées en toute sécurité selon la stratégie sélectionnée.';
  }

  @override
  String get mergeVaultsConfirm => 'Fusionner';

  @override
  String get mergeVaultsSuccessTitle => 'Fusion réussie';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return 'Fusion effectuée dans « $vault » :';
  }

  @override
  String get mergeVaultsStatAdded => 'Nouvelles entrées ajoutées';

  @override
  String get mergeVaultsStatUpdated => 'Entrées existantes mises à jour';

  @override
  String get mergeVaultsStatDuplicates => 'Doublons traités / ignorés';

  @override
  String get mergeVaultsStatFolders => 'Dossiers créés';

  @override
  String get mergeVaultsFailedTitle => 'Échec de la fusion';

  @override
  String get mergeVaultsFailedMessage =>
      'Une erreur s’est produite pendant la fusion.';

  @override
  String get destinationPickerTitle => 'Sélectionner la destination';

  @override
  String get destinationPickerFolderName => 'Nom du dossier';

  @override
  String get destinationPickerNewFolder => 'Nouveau dossier';

  @override
  String get destinationPickerSubtitle =>
      'Choisissez le coffre et le dossier de destination';

  @override
  String get destinationPickerConfirm => 'Confirmer la destination';

  @override
  String get destinationPickerRootFolder => 'Dossier racine';

  @override
  String get destinationPickerSavedIn => 'Enregistré dans';

  @override
  String get destinationPickerChange => 'Changer';

  @override
  String get exportOptionsVaultEmpty =>
      'Le coffre ne contient aucune entrée exportable.';

  @override
  String get exportOptionsNoFolder => 'Sélectionnez un dossier à exporter.';

  @override
  String get exportOptionsFolderEmpty =>
      'Le dossier sélectionné ne contient aucune entrée exportable.';

  @override
  String get exportOptionsNoEntries =>
      'Sélectionnez au moins une entrée à exporter.';

  @override
  String get exportOptionsNoCredentials =>
      'Définissez un mot de passe maître ou configurez un fichier clé pour le coffre KDBX exporté.';

  @override
  String get exportOptionsPasswordMismatch =>
      'Le mot de passe maître d’exportation et sa confirmation ne correspondent pas.';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'Saisissez le mot de passe maître de « $vault » pour autoriser l’exportation non chiffrée.';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return 'Mot de passe maître incorrect pour « $vault ».';
  }

  @override
  String get exportOptionsSubtitle =>
      'Configurer la portée, les éléments et la sécurité de l’exportation';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres',
      one: '$count coffre',
    );
    return 'Tous les coffres ouverts ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coffres',
      one: '$count coffre',
    );
    return 'Tous les coffres ouverts ($_temp0 • sélection : $selectedCount)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault (sélection : $count)';
  }

  @override
  String get exportOptionsScopeHeader => 'Que faut-il exporter';

  @override
  String get exportOptionsScopeAllVaults => 'Tous les coffres';

  @override
  String get exportOptionsScopeEntireVault => 'Coffre entier';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'Dossier et sous-dossiers';

  @override
  String get exportOptionsScopeSelected => 'Sélection';

  @override
  String exportOptionsChosenCount(int count) {
    return 'Choix : $count';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'Entrées';

  @override
  String get exportOptionsSearchHint => 'Rechercher des entrées...';

  @override
  String get exportOptionsNoResults => 'Aucune entrée trouvée';

  @override
  String get exportOptionsUntitled => 'Sans titre';

  @override
  String get exportOptionsUnencryptedTitle => 'Ce fichier ne sera pas chiffré';

  @override
  String get exportOptionsUnencryptedCsv =>
      'Les fichiers CSV ne sont absolument pas chiffrés. Tous les noms d’utilisateur, mots de passe et secrets 2FA seront stockés en texte brut, lisible par n’importe quelle application.';

  @override
  String get exportOptionsUnencryptedJson =>
      'Les exportations JSON sont stockées en texte brut non chiffré. Conservez ce fichier exclusivement dans un stockage hors ligne sécurisé.';

  @override
  String get exportOptionsConfirmHeader =>
      'Confirmez votre mot de passe maître';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return 'Mot de passe maître de « $vault »';
  }

  @override
  String get exportOptionsNewPasswordHeader =>
      'Mot de passe du fichier exporté';

  @override
  String get exportOptionsNewPasswordHint =>
      'Créez un nouveau mot de passe maître pour chiffrer la base de données KDBX exportée. Ne réutilisez jamais des identifiants à la légère.';

  @override
  String get exportOptionsNewPasswordLabel =>
      'Nouveau mot de passe maître d’exportation';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'Confirmer le mot de passe maître d’exportation';

  @override
  String get exportOptionsShowPassword => 'Afficher le mot de passe';

  @override
  String get exportOptionsHidePassword => 'Masquer le mot de passe';

  @override
  String get onboardingFactOffline => '100 % hors ligne et privé';

  @override
  String get onboardingFactStandard => 'Standard ouvert KDBX 4.0';

  @override
  String get onboardingWelcome => 'Bienvenue dans KeyNest';

  @override
  String get onboardingIntro =>
      'Un gestionnaire de mots de passe local pour les coffres KeePass. Vos données restent dans un fichier que vous contrôlez.';

  @override
  String get onboardingSetupHeader => 'Configurez votre coffre';

  @override
  String get onboardingCreateVault => 'Créer un coffre';

  @override
  String get onboardingCreateSubtitleComputer =>
      'Une nouvelle base de données chiffrée sur cet ordinateur';

  @override
  String get onboardingCreateSubtitleDevice =>
      'Une nouvelle base de données chiffrée sur cet appareil';

  @override
  String get onboardingOpenVault => 'Ouvrir un coffre existant';

  @override
  String get onboardingOpenVaultSubtitle =>
      'Un fichier .kdbx de cet appareil ou du stockage cloud';

  @override
  String get onboardingCompatibility =>
      'Compatible avec KeePass, KeePassXC et les autres applications KDBX 4.0.';

  @override
  String get supportBrowserError => 'Impossible d’ouvrir le navigateur.';

  @override
  String get supportContactTitle => 'Contacter l’assistance';

  @override
  String get supportContactMessage =>
      'Aucune application de messagerie par défaut n’a été détectée. Vous pouvez nous écrire directement à :';

  @override
  String get supportCopyEmailTooltip => 'Copier l’e-mail';

  @override
  String get supportEmailCopied =>
      'Adresse e-mail de l’assistance copiée dans le presse-papiers.';

  @override
  String get supportCopyAddress => 'Copier l’adresse';

  @override
  String get supportLogsEmailPrompt =>
      'Les journaux de diagnostic nettoyés sont en pièce jointe.\nDécrivez ci-dessous le problème ou le comportement observé :';

  @override
  String get supportLogsEmailOpened =>
      'Messagerie ouverte avec les journaux de diagnostic en pièce jointe.';

  @override
  String get supportLogsTitle => 'Journaux de diagnostic prêts';

  @override
  String get supportLogsMessage =>
      'Les journaux de diagnostic ont été nettoyés (tous les secrets et mots de passe ont été masqués). Vous pouvez copier les journaux ou les envoyer par e-mail à l’assistance :';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'Fichier enregistré : $fileName';
  }

  @override
  String get supportLogsPreviewTruncated => '[...tronqué dans l’aperçu...]';

  @override
  String get supportCopyLogs => 'Copier les journaux';

  @override
  String get supportLogsCopied =>
      'Journaux de diagnostic nettoyés copiés dans le presse-papiers.';

  @override
  String get supportSendEmail => 'Envoyer par e-mail';

  @override
  String get supportEmailClientError =>
      'Impossible d’ouvrir la messagerie. Journaux copiés dans le presse-papiers.';

  @override
  String get manageCategoriesTitle => 'Gérer les catégories';

  @override
  String manageCategoriesCreated(String name) {
    return 'Catégorie « $name » créée.';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'Catégorie « $name » mise à jour.';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return 'Cette catégorie contient actuellement $_temp0.\n\nLes éléments seront automatiquement réaffectés à « $targetCategory » afin qu’aucun identifiant ne soit perdu.';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'Voulez-vous vraiment supprimer cette catégorie personnalisée ?';

  @override
  String get manageCategoriesMoveAndDelete => 'Déplacer et supprimer';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments déplacés',
      one: '$count élément déplacé',
    );
    return 'Catégorie « $name » supprimée. $_temp0 vers $targetCategory.';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'Catégorie « $name » supprimée.';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'Aucun coffre ouvert';

  @override
  String get manageCategoriesNoVaultMessage =>
      'Ouvrez ou déverrouillez un coffre pour gérer ses catégories.';

  @override
  String get manageCategoriesSortByName => 'Trier par nom';

  @override
  String get manageCategoriesSortByItemCount => 'Trier par nombre d’éléments';

  @override
  String get manageCategoriesNewCategory => 'Nouvelle catégorie';

  @override
  String get manageCategoriesSearchHint => 'Rechercher des catégories...';

  @override
  String get manageCategoriesFilterAll => 'Toutes';

  @override
  String get manageCategoriesFilterCustom => 'Personnalisées';

  @override
  String get manageCategoriesFilterDefault => 'Par défaut';

  @override
  String get manageCategoriesFilterWithItems => 'Non vides';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return 'Catégories : $categoryCount, personnalisées : $customCount, éléments : $itemCount';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return 'Aucune catégorie ne correspond à « $query »';
  }

  @override
  String get manageCategoriesNoneInFilter => 'Aucune catégorie dans ce filtre';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments, personnalisée',
      one: '$count élément, personnalisée',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'Modifier la catégorie';

  @override
  String get manageCategoriesDeleteCategory => 'Supprimer la catégorie';

  @override
  String categoryDetailMovedItem(String category) {
    return 'Élément déplacé vers « $category ».';
  }

  @override
  String get categoryDetailAddItem => 'Ajouter un élément';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants attribués',
      one: '$count identifiant attribué',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'Aucun élément dans cette catégorie';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'Ajoutez des éléments à « $category » pour organiser votre coffre.';
  }

  @override
  String get categoryDetailAddFirstItem => 'Ajouter un premier élément';

  @override
  String get categoryDetailUntitled => 'Sans titre';

  @override
  String get categoryDetailOpenDetails => 'Ouvrir les détails';

  @override
  String get categoryDetailMoveToCategory => 'Déplacer vers une catégorie';

  @override
  String get categoryDetailRemoveFromCategory => 'Retirer de la catégorie';

  @override
  String get recentlyDeletedTitle => 'Supprimés récemment';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'Vider la corbeille ?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'les $count éléments',
      one: '$count élément',
    );
    return 'Supprimer définitivement $_temp0 ? Cette action est irréversible.';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'Vider la corbeille';

  @override
  String get recentlyDeletedTrashEmptied => 'Corbeille vidée définitivement.';

  @override
  String get recentlyDeletedEmptyButton => 'Vider';

  @override
  String get recentlyDeletedPlaceholderTitle => 'La corbeille est vide';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'Les éléments supprimés restent ici jusqu’à ce que vous les supprimiez pour de bon.';

  @override
  String get recentlyDeletedRestored => 'Identifiant restauré !';

  @override
  String get recentlyDeletedDeleteTitle => 'Supprimer définitivement ?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return 'Supprimer définitivement « $title » ? Cette action est irréversible.';
  }

  @override
  String get recentlyDeletedItemDeleted => 'Élément supprimé définitivement.';

  @override
  String get archivedTitle => 'Archivés';

  @override
  String get archivedEmptyTitle => 'Aucun élément archivé';

  @override
  String get archivedEmptyMessage =>
      'Archivez les éléments que vous n’utilisez plus pour garder votre coffre en ordre.';

  @override
  String get archivedUnarchived => 'Identifiant désarchivé !';

  @override
  String get archivedUnarchiveAction => 'Désarchiver';

  @override
  String get receiveItemTitle => 'Recevoir un élément';

  @override
  String get receiveItemDescription =>
      'Scannez un code QR depuis un autre appareil KeyNest ou collez les données d’un identifiant partagé.';

  @override
  String get receiveItemPasteLabel => 'Ou collez le code de partage';

  @override
  String get receiveItemImportButton => 'Importer le code';

  @override
  String get receiveItemErrorEmpty =>
      'Scannez d’abord un code QR ou collez un code de partage.';

  @override
  String get receiveItemErrorNoVault =>
      'Aucun coffre déverrouillé n’est ouvert. Déverrouillez d’abord un coffre.';

  @override
  String get receiveItemErrorInvalidOtp =>
      'URI otpauth:// non valide ou non prise en charge (seul le TOTP basé sur l’heure est pris en charge).';

  @override
  String get receiveItemErrorMalformedLink => 'Lien keynest://share mal formé.';

  @override
  String get receiveItemErrorNoData =>
      'Le lien keynest://share ne contient aucune donnée d’identifiant.';

  @override
  String get receiveItemErrorUnrecognized =>
      'Données de partage non reconnues. Formats pris en charge : keynest://share/..., otpauth://totp/... ou JSON.';

  @override
  String get receiveItemErrorCredentialImport =>
      'Échec de l’importation de l’identifiant partagé.';

  @override
  String receiveItemErrorImport(String error) {
    return 'Échec de l’importation de l’élément partagé : $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return 'Élément 2FA « $title » importé.';
  }

  @override
  String get receiveItemImported => 'Identifiant partagé importé.';

  @override
  String get homeTabSecrets => 'Secrets';

  @override
  String get homeTabRecords => 'Fiches';

  @override
  String get homeTabCards => 'Cartes';

  @override
  String get homeTabNotes => 'Notes';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'Ajouter un élément';

  @override
  String get homeSwitchVault => 'Changer de coffre';

  @override
  String get homeManageVaults => 'Gérer les coffres';

  @override
  String get homeLockVault => 'Verrouiller le coffre';

  @override
  String get mainAllVaults => 'Tous les coffres';

  @override
  String mainSearchVaultHint(String vault) {
    return 'Rechercher dans $vault';
  }

  @override
  String get mainSearchAllVaultsHint => 'Rechercher dans tous les coffres';

  @override
  String get mainForward => 'Suivant';

  @override
  String get mainNewItem => 'Nouvel élément';

  @override
  String get mainNewItemShortcut => 'Nouvel élément (Ctrl+N)';

  @override
  String get mainNewItemButton => 'Nouvel élément';

  @override
  String get mainMoreActions => 'Plus d’actions';

  @override
  String get mainFilterByCategory => 'Filtrer par catégorie';

  @override
  String get mainShowAllItems => 'Afficher tous les éléments';

  @override
  String get mainShowFavoritesOnly => 'Afficher uniquement les favoris';

  @override
  String get mainClearFilter => 'Effacer le filtre';

  @override
  String get mainSortEntriesBy => 'Trier les entrées par';

  @override
  String get mainEmptyAddRecord => 'Ajouter une fiche';

  @override
  String get mainEmptyAddCard => 'Ajouter une carte';

  @override
  String get mainEmptyAddNote => 'Ajouter une note';

  @override
  String get mainEmptyAdd2fa => 'Ajouter un code 2FA';

  @override
  String get mainEmptySelectRecord =>
      'Sélectionnez une fiche dans la liste pour afficher ou modifier ses détails';

  @override
  String get mainEmptySelectCard =>
      'Sélectionnez une carte dans la liste pour afficher ou modifier ses détails';

  @override
  String get mainEmptySelectNote =>
      'Sélectionnez une note dans la liste pour afficher ou modifier ses détails';

  @override
  String get mainEmptySelect2fa =>
      'Sélectionnez un compte 2FA dans la liste pour afficher ou modifier ses détails';

  @override
  String get mainEmptySelectItem =>
      'Sélectionnez un élément dans la liste pour afficher ou modifier ses détails';

  @override
  String get mainClearSearch => 'Effacer la recherche';

  @override
  String get navRailTooltipSecrets => 'Secrets / mots de passe (Ctrl+1)';

  @override
  String get navRailTooltipRecords =>
      'Fiches personnelles et pièces d’identité (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'Cartes de paiement (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'Notes chiffrées (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'Codes d’authentification (Ctrl+5)';

  @override
  String get navRailFolders => 'Dossiers';

  @override
  String get navRailVaults => 'Coffres';

  @override
  String get navRailLock => 'Verrouiller';

  @override
  String get topChipsSortNameAscending => 'Tri : A-Z';

  @override
  String get topChipsSortNameDescending => 'Tri : Z-A';

  @override
  String get topChipsSortModified => 'Tri : modification';

  @override
  String get topChipsSortCreated => 'Tri : création';

  @override
  String get topChipsSelectVault => 'Sélectionner un coffre';

  @override
  String get topChipsSelectVaultSubtitle =>
      'Changer de base de données active ou tout afficher';

  @override
  String get topChipsAllVaultItems => 'Éléments de tous les coffres';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'Affiche les éléments de tous les coffres ouverts ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'Trier les éléments du coffre';

  @override
  String get topChipsSortByTitleAscending => 'Titre (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'Ordre alphabétique';

  @override
  String get topChipsSortByTitleDescending => 'Titre (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'Ordre alphabétique inverse';

  @override
  String get topChipsSortByDateModified => 'Date de modification';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'Éléments modifiés récemment en premier';

  @override
  String get topChipsSortByDateCreated => 'Date de création';

  @override
  String get topChipsSortByDateCreatedSubtitle =>
      'Éléments les plus récents en premier';

  @override
  String get topChipsFavorites => 'Favoris';

  @override
  String get topChipsClearCategory => 'Effacer la catégorie';

  @override
  String get headerFoldersAndGroups => 'Dossiers et groupes';

  @override
  String get searchBarHint => 'Rechercher dans le coffre...';

  @override
  String get searchBarSortItems => 'Trier les éléments';

  @override
  String get searchBarListView => 'Vue en liste';

  @override
  String get searchBarGridView => 'Vue en grille';

  @override
  String get categoryPickerFilterTitle => 'Filtrer par catégorie';

  @override
  String get categoryPickerChooseTitle => 'Choisir une catégorie';

  @override
  String get categoryPickerAll => 'Toutes';

  @override
  String get categoryEditorNewTitle => 'Nouvelle catégorie personnalisée';

  @override
  String get categoryEditorName => 'Nom de la catégorie';

  @override
  String get categoryEditorEditing => 'Modification de la catégorie';

  @override
  String get categoryEditorPreview => 'Aperçu en direct';

  @override
  String get categoryEditorBuiltInHelp =>
      'Les catégories intégrées conservent leur nom';

  @override
  String get categoryEditorNameHint => 'p. ex. Jeux, Crypto, Impôts';

  @override
  String get categoryEditorColor => 'Couleur de la catégorie';

  @override
  String get categoryEditorIcon => 'Icône de la catégorie';

  @override
  String get categoryEditorNameMissing => 'Saisissez un nom';

  @override
  String get categoryEditorNameTaken => 'Cette catégorie existe déjà';

  @override
  String get categoryEditorSaveChanges => 'Enregistrer les modifications';

  @override
  String get categoryEditorCreate => 'Créer la catégorie';

  @override
  String get duplicateWarningUntitled => 'Élément sans titre';

  @override
  String get duplicateWarningTitle => 'Doublon potentiel';

  @override
  String get duplicateWarningSubtitle =>
      'Une entrée avec les mêmes informations existe déjà';

  @override
  String duplicateWarningUsername(String username) {
    return 'Nom d’utilisateur : $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'Ouvrir l’entrée existante';

  @override
  String get duplicateWarningSaveAnyway =>
      'Enregistrer quand même comme nouvel élément';

  @override
  String get duplicateWarningKeepEditing => 'Continuer la modification';

  @override
  String get emptyStateAddPassword => 'Ajouter un mot de passe';

  @override
  String get emptyStateAddRecord => 'Ajouter une fiche';

  @override
  String get emptyStateAddCard => 'Ajouter une carte';

  @override
  String get emptyStateAddNote => 'Ajouter une note';

  @override
  String get emptyStateAdd2fa => 'Ajouter un compte 2FA';

  @override
  String get emptyStateDesktopSubtitle =>
      'Les éléments apparaîtront ici une fois ajoutés';

  @override
  String get emptyStateNoItems => 'Aucun élément';

  @override
  String get emptyStateItemsTitle => 'Votre coffre est vide';

  @override
  String get emptyStateItemsSubtitle =>
      'Enregistrez un mot de passe et il apparaîtra ici.';

  @override
  String get emptyStateNoRecords => 'Aucune fiche';

  @override
  String get emptyStateRecordsTitle => 'Aucune fiche pour le moment';

  @override
  String get emptyStateRecordsSubtitle =>
      'Passeports, permis, comptes bancaires et adhésions.';

  @override
  String get emptyStateNoCards => 'Aucune carte';

  @override
  String get emptyStateCardsTitle => 'Votre portefeuille, en sécurité';

  @override
  String get emptyStateCardsSubtitle =>
      'Enregistrez une carte de crédit ou de débit pour l’utiliser lors de vos paiements.';

  @override
  String get emptyStateNoNotes => 'Aucune note';

  @override
  String get emptyStateNotesTitle => 'Un lieu sûr pour vos notes';

  @override
  String get emptyStateNotesSubtitle =>
      'Codes de récupération, codes de porte, tout ce qui est privé.';

  @override
  String get emptyStateNo2fa => 'Aucun compte 2FA';

  @override
  String get emptyState2faTitle => 'Aucun compte 2FA pour le moment';

  @override
  String get emptyState2faSubtitle =>
      'Scannez un code QR ou saisissez une clé pour obtenir ici vos codes de connexion.';

  @override
  String get popupMenuDismiss => 'Fermer';

  @override
  String get totpTileLabel => 'Mot de passe à usage unique';

  @override
  String get totpTileReveal => 'Afficher le code TOTP';

  @override
  String get totpTileHide => 'Masquer le code TOTP';

  @override
  String get totpTileDeleteField => 'Supprimer le champ';

  @override
  String duplicatesScanFailed(String error) {
    return 'Échec de l’analyse : $error';
  }

  @override
  String get duplicatesDeleteTitle => 'Supprimer le doublon ?';

  @override
  String duplicatesDeleteBody(String title) {
    return 'Déplacer « $title » vers la corbeille ?';
  }

  @override
  String get duplicatesItemFallback => 'Élément';

  @override
  String get duplicatesMoveToTrash => 'Mettre à la corbeille';

  @override
  String get duplicatesMovedToTrash => 'Doublon déplacé vers la corbeille';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'Échec de la suppression du doublon : $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count doublons ?',
      one: 'Supprimer $count doublon ?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déplacer $count doublons sélectionnés vers la corbeille ?',
      one: 'Déplacer $count doublon sélectionné vers la corbeille ?',
    );
    return '$_temp0\n\nLes identifiants principaux resteront en sécurité et ne seront pas modifiés.';
  }

  @override
  String get duplicatesBatchAction => 'Supprimer les doublons';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doublons déplacés vers la corbeille',
      one: '$count doublon déplacé vers la corbeille',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'Échec de la suppression des doublons : $error';
  }

  @override
  String get duplicatesMergeTitle => 'Fusionner les éléments ?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return 'Fusionner « $duplicate » dans « $primary ». Les notes et champs personnalisés uniques seront copiés dans l’élément principal, et le doublon sera déplacé vers la corbeille.';
  }

  @override
  String get duplicatesDuplicateFallback => 'Doublon';

  @override
  String get duplicatesPrimaryFallback => 'Principal';

  @override
  String get duplicatesMergeAction => 'Fusionner les éléments';

  @override
  String get duplicatesMerged => 'Fusion réussie !';

  @override
  String duplicatesMergeFailed(String error) {
    return 'Échec de la fusion : $error';
  }

  @override
  String get duplicatesTitle => 'Rechercher les doublons';

  @override
  String get duplicatesNoVault => 'Aucun coffre actif ouvert.';

  @override
  String duplicatesVaultFallback(int number) {
    return 'Coffre $number';
  }

  @override
  String get duplicatesDeleteAll => 'Supprimer tous les doublons';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer les $count doublons ?',
      one: 'Supprimer $count doublon ?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return 'Sélection : $count';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'Supprimer la sélection ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count doublons sélectionnés ?',
      one: 'Supprimer $count doublon sélectionné ?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'Recherche de doublons dans le coffre ($percent %)...';
  }

  @override
  String get duplicatesScanning => 'Recherche de doublons dans le coffre...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other:
          '$groupCount groupes de doublons (total des doublons : $duplicateCount)',
      one:
          '$groupCount groupe de doublons (total des doublons : $duplicateCount)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'Sélectionnez des doublons pour les supprimer par lot, ou supprimez tous les doublons en une fois en conservant les entrées principales.';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'Supprimer tous les doublons ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'Aucun doublon trouvé';

  @override
  String get duplicatesEmptyMessage =>
      'Chaque entrée de ce coffre a son propre identifiant et son propre site web.';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'Supprimer les doublons';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doublons',
      one: '$count doublon',
    );
    return 'Supprimer $_temp0 du groupe ?';
  }

  @override
  String get duplicatesPrimaryKept => 'Principal (conservé)';

  @override
  String get duplicatesViewPrimary => 'Voir l’élément principal';

  @override
  String get duplicatesMergeIntoPrimary => 'Fusionner dans l’élément principal';

  @override
  String get duplicatesDeleteTooltip => 'Supprimer le doublon';

  @override
  String get vaultHealthNoPassword => 'Aucun mot de passe';

  @override
  String get vaultHealthVeryWeak => 'Très faible';

  @override
  String get vaultHealthWeak => 'Faible';

  @override
  String get vaultHealthFair => 'Moyen';

  @override
  String get vaultHealthRatingStrong => 'Bonne santé';

  @override
  String get vaultHealthRatingModerate => 'Santé moyenne';

  @override
  String get vaultHealthRatingAttention => 'Attention requise';

  @override
  String get vaultHealthRatingAction => 'Action recommandée';

  @override
  String get vaultHealthTitle => 'Aperçu de la santé du coffre';

  @override
  String get vaultHealthRescan => 'Analyser à nouveau le coffre';

  @override
  String get vaultHealthNoVaultTitle => 'Aucun coffre ouvert.';

  @override
  String get vaultHealthNoVaultMessage =>
      'Ouvrez un coffre pour vérifier ses mots de passe, codes et cartes.';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'Analyse de la sécurité du coffre ($percent %)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'Aucune donnée disponible';

  @override
  String get vaultHealthNoDataMessage =>
      'Utilisez le bouton en haut pour vérifier à nouveau le coffre.';

  @override
  String get vaultHealthWeakTitle => 'Mots de passe faibles';

  @override
  String get vaultHealthWeakNone =>
      'Tous les mots de passe respectent les critères de robustesse';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots de passe sont faciles à deviner',
      one: '$count mot de passe est facile à deviner',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'Aucun nom d’utilisateur';

  @override
  String get vaultHealthReusedTitle => 'Mots de passe réutilisés';

  @override
  String get vaultHealthReusedNone => 'Aucun mot de passe partagé détecté';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots de passe utilisés',
      one: '$count mot de passe utilisé',
    );
    return '$_temp0 pour plusieurs comptes';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner =>
      'Ouvrir le nettoyage des doublons';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'Réutilisé ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle =>
      'Double authentification (2FA) manquante';

  @override
  String get vaultHealthMissing2faNone =>
      'Tous les identifiants ont une protection TOTP / 2FA active';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes',
      one: '$count compte',
    );
    return '$_temp0 sans code à usage unique';
  }

  @override
  String get vaultHealthNo2faBadge => 'Sans 2FA';

  @override
  String get vaultHealthExpiredTitle => 'Cartes de paiement expirées';

  @override
  String get vaultHealthExpiredNone =>
      'Aucune carte de crédit ou de débit expirée';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes ont dépassé leur date d’expiration',
      one: '$count carte a dépassé sa date d’expiration',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'Carte de paiement';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • Exp. : $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'Exp. : $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'Expirée';

  @override
  String vaultHealthNoIssues(int total) {
    return 'Aucun problème de sécurité trouvé sur $total éléments.';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sur $total requièrent votre attention.',
      one: '$count élément sur $total requiert votre attention.',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'Réduire';

  @override
  String get vaultHealthExpand => 'Développer';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'Rechercher des cartes...';

  @override
  String get cardsTabCredit => 'Crédit';

  @override
  String get cardsTabDebit => 'Débit';

  @override
  String cardsTabNoMatch(String query) {
    return 'Aucune carte ne correspond à « $query »';
  }

  @override
  String get cardsTabNoFavorites => 'Aucune carte favorite trouvée';

  @override
  String get cardsTabNoCards => 'Aucune carte trouvée';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartes',
      one: '$count carte',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'Rechercher des notes...';

  @override
  String notesTabNoMatch(String query) {
    return 'Aucune note ne correspond à « $query »';
  }

  @override
  String get notesTabNoFavorites => 'Aucune note favorite trouvée';

  @override
  String get notesTabNoNotes => 'Aucune note trouvée';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '$count note',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'Note sans titre';

  @override
  String get notesTabNoContent => 'Aucun contenu';

  @override
  String get recordsTabSearchHint => 'Rechercher des fiches...';

  @override
  String recordsTabNoMatch(String query) {
    return 'Aucune fiche trouvée pour « $query »';
  }

  @override
  String get recordsTabNoFavorites => 'Aucune fiche favorite trouvée';

  @override
  String get recordsTabNoRecords => 'Aucune fiche trouvée';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fiches',
      one: '$count fiche',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle =>
      'Ajouter un compte à double authentification';

  @override
  String get authenticatorScanSubtitle => 'Scanner un code QR TOTP standard';

  @override
  String get authenticatorEnterManually => 'Saisir la clé manuellement';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'Saisir la clé secrète et les informations du compte';

  @override
  String get authenticatorScanTitle => 'Scanner un code QR TOTP';

  @override
  String get authenticatorInvalidQrCode =>
      'Ce n’est pas un code QR TOTP valide. Alignez un code QR TOTP dans le cadre.';

  @override
  String get authenticatorScanNotParsed =>
      'Le code scanné n’a pas pu être entièrement interprété. Vous pouvez modifier les champs manuellement.';

  @override
  String get authenticatorSearchHint => 'Rechercher des comptes 2FA...';

  @override
  String get authenticatorAddAccount => 'Ajouter un compte';

  @override
  String authenticatorNoMatch(String query) {
    return 'Aucun compte 2FA trouvé pour « $query »';
  }

  @override
  String get authenticatorNoFavorites => 'Aucun compte 2FA favori trouvé';

  @override
  String get authenticatorNoAccounts => 'Aucun compte 2FA trouvé';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes',
      one: '$count compte',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => 'Compte 2FA';

  @override
  String get authenticatorOtpCodeLabel => 'Code OTP';

  @override
  String get authenticatorViewDetails => 'Voir les détails';

  @override
  String get authenticatorEditEntry => 'Modifier l’entrée';

  @override
  String get groupListNewGroup => 'Nouveau groupe';

  @override
  String get groupListMoreOptions => 'Plus d’options';

  @override
  String get groupEditFolderIcon => 'Symbole / icône du dossier';

  @override
  String get groupEditNameRequired => 'Le nom du dossier est obligatoire';

  @override
  String get passwordListCopyTo => 'Copier vers';

  @override
  String get passwordListMoveTo => 'Déplacer vers';

  @override
  String get passwordListFolderFallback => 'dossier';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments copiés vers « $folder » dans $vault.',
      one: '$count élément copié vers « $folder » dans $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'Échec de la copie des éléments : $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments déplacés vers « $folder » dans $vault.',
      one: '$count élément déplacé vers « $folder » dans $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'Échec du déplacement des éléments : $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer définitivement $count entrées ?',
      one: 'Supprimer définitivement $count entrée ?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count entrées ?',
      one: 'Supprimer $count entrée ?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Voulez-vous vraiment supprimer définitivement $count éléments sélectionnés ? Cette action est irréversible.',
      one:
          'Voulez-vous vraiment supprimer définitivement $count élément sélectionné ? Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Voulez-vous vraiment supprimer $count éléments sélectionnés ? Ils seront déplacés vers la corbeille (ou supprimés définitivement si la corbeille est désactivée).',
      one:
          'Voulez-vous vraiment supprimer $count élément sélectionné ? Il sera déplacé vers la corbeille (ou supprimé définitivement si la corbeille est désactivée).',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés définitivement.',
      one: '$count élément supprimé définitivement.',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés.',
      one: '$count élément supprimé.',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'Échec de la suppression des éléments : $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return 'Sélection : $count';
  }

  @override
  String get passwordListUpOneFolder => 'Remonter d’un dossier';

  @override
  String get passwordListFolderOptions => 'Options du dossier';

  @override
  String get passwordListRenameFolder => 'Renommer le dossier';

  @override
  String get passwordListAddSubfolder => 'Ajouter un sous-dossier';

  @override
  String get passwordListDeleteFolder => 'Supprimer le dossier';

  @override
  String get passwordListFolderName => 'Nom du dossier';

  @override
  String passwordListFolderRenamed(String name) {
    return 'Dossier renommé en « $name ».';
  }

  @override
  String get passwordListErrorTitle => 'Erreur';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'Échec du changement de nom du dossier : $error';
  }

  @override
  String get passwordListNewSubfolder => 'Nouveau sous-dossier';

  @override
  String get passwordListFolderNameHint =>
      'p. ex. Travail, Banque, Réseaux sociaux';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'Sous-dossier « $name » créé.';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'Échec de la création du sous-dossier : $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'Supprimer définitivement le dossier ?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return 'Supprimer définitivement le dossier « $folder » et tous ses éléments ?\n\nCette action est irréversible.';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'Dossier « $folder » supprimé définitivement.';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'Échec de la suppression du dossier : $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'Supprimer le dossier ?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return 'Supprimer le dossier « $folder » et déplacer son contenu vers la corbeille ?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'Dossier « $folder » déplacé vers la corbeille.';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount entrées',
      one: '$entryCount entrée',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount sous-dossiers',
      one: '$subfolderCount sous-dossier',
    );
    return 'Voulez-vous vraiment supprimer définitivement tous les éléments de la corbeille ($_temp0, $_temp1) ?\n\nCette action est irréversible.';
  }

  @override
  String get passwordListTrashEmptied => 'Corbeille vidée.';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'Impossible de vider la corbeille : $error';
  }

  @override
  String get passwordListFolderEmpty => 'Vide';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount éléments',
      one: '$itemCount élément',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount sous-dossiers',
      one: '$subfolderCount sous-dossier',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'La corbeille est vide.';

  @override
  String get passwordListNoMatch => 'Aucun secret correspondant trouvé';

  @override
  String get passwordListFolderIsEmpty => 'Ce dossier est vide';

  @override
  String get passwordListAddEntry => 'Ajouter une entrée';

  @override
  String get passwordListSecureNote => 'Note sécurisée';

  @override
  String get passwordListAuthenticator => 'Authentificateur 2FA';

  @override
  String get passwordListAuthenticatorCode => 'Code d’authentification';

  @override
  String get passwordListRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get passwordListAddToFavorites => 'Ajouter aux favoris';

  @override
  String get passwordListCopyPassword => 'Copier le mot de passe';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'Échec de l’enregistrement du favori : $error';
  }

  @override
  String get itemDetailMoveToFolder => 'Déplacer vers un dossier';

  @override
  String get itemDetailDuplicate => 'Dupliquer';

  @override
  String get itemDetailHistory => 'Historique';

  @override
  String itemDetailHistoryCount(int count) {
    return 'Historique ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return 'Placé dans « $folder »';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return '« $title » dupliqué dans $vault › $folder';
  }

  @override
  String get itemDetailDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get itemDetailDiscardAction => 'Abandonner';

  @override
  String get itemDetailKeepEditing => 'Continuer la modification';

  @override
  String get itemDetailAttachments => 'Pièces jointes';

  @override
  String get itemDetailMoreDetails => 'Plus de détails';

  @override
  String get itemDetailScanTotpTitle => 'Scanner un code QR TOTP';

  @override
  String get itemDetailTotpSecretMissing => 'Saisissez une clé secrète';

  @override
  String get itemDetailTotpDigits => 'Chiffres';

  @override
  String get itemDetailTotpAlgorithm => 'Algorithme';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (par défaut)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'Déplacer vers un autre dossier';

  @override
  String get itemDetailRemoveFavorite => 'Retirer des favoris';

  @override
  String get itemDetailAddFavorite => 'Ajouter aux favoris';

  @override
  String get itemDetailShowValue => 'Afficher la valeur';

  @override
  String get itemDetailHideValue => 'Masquer la valeur';

  @override
  String get itemDetailYes => 'Oui';

  @override
  String get itemDetailNo => 'Non';

  @override
  String get itemDetailTags => 'Étiquettes';

  @override
  String itemDetailLastModified(String date) {
    return 'Dernière modification : $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'Création : $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'Voir l’historique ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'Modifications enregistrées';

  @override
  String get entryDetailsFallbackName => 'Entrée';

  @override
  String get entryDetailsDeleteTitle => 'Supprimer l’entrée';

  @override
  String get entryDetailsDeleteConfirm =>
      'Voulez-vous vraiment supprimer cette entrée ?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'Voulez-vous vraiment supprimer définitivement cette entrée ? Cette action est irréversible.';

  @override
  String get entryDetailsDeletedPermanently =>
      'Entrée supprimée définitivement.';

  @override
  String get entryDetailsTitleRequiredMessage => 'Le titre est obligatoire.';

  @override
  String get entryDetailsTitleRequired => 'Le titre est obligatoire';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'Le nom d’utilisateur ou l’e-mail est obligatoire (au moins l’un des deux).';

  @override
  String get entryDetailsSelection => 'Sélection';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'Le champ « $fieldName » existe déjà.';
  }

  @override
  String get entryDetailsProtected => 'Protégé';

  @override
  String get entryDetailsDeleteFieldTitle => 'Supprimer le champ';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'Voulez-vous vraiment supprimer « $fieldName » ?';
  }

  @override
  String get entryDetailsPasswordHistory => 'Historique des mots de passe';

  @override
  String get entryDetailsPickDate =>
      'Appuyez pour choisir une date (AAAA-MM-JJ)';

  @override
  String get entryDetailsSwitchEnabled => 'Activé';

  @override
  String get entryDetailsSwitchDisabled => 'Désactivé';

  @override
  String get entryDetailsSwitchOn => 'OUI';

  @override
  String get entryDetailsSwitchOff => 'NON';

  @override
  String get entryDetailsOtpNoData => 'Le champ OTP ne contient aucune donnée.';

  @override
  String get entryDetailsOtpUnknownFormat => 'Format OTP inconnu';

  @override
  String get entryDetailsOtpCode => 'Code OTP';

  @override
  String get entryDetailsRawOtpSecret => 'Secret OTP brut';

  @override
  String get entryDetailsEditTotp => 'Modifier les paramètres TOTP';

  @override
  String get entryDetailsTotpSecretLabel => 'Clé secrète ou URI otpauth://';

  @override
  String get entryDetailsTotpInvalidUri => 'URI otpauth:// non valide';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'Seules les URI TOTP basées sur l’heure (otpauth://totp/...) sont prises en charge';

  @override
  String get entryDetailsTotpMissingSecret =>
      'Paramètre secret manquant dans l’URI otpauth://';

  @override
  String get entryDetailsTotpPeriodSeconds => 'Période (s)';

  @override
  String get entryDetailsTotpInvalidNumber => 'Non valide';

  @override
  String get entryDetailsTotpProtectHint =>
      'Masquer le code TOTP par des points en mode consultation jusqu’à ce que vous l’affichiez';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return 'Ajouter : $fieldName';
  }

  @override
  String get entryDetailsHideField => 'Masquer le champ';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'Générer un mot de passe ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'Ouvrir l’URL ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'Élément sans titre';

  @override
  String get entryDetailsEmail => 'E-mail';

  @override
  String get entryDetailsOpenWebsite => 'Ouvrir le site web';

  @override
  String get entryDetailsCopyPassword => 'Copier le mot de passe';

  @override
  String get entryDetailsCopyUsername => 'Copier le nom d’utilisateur';

  @override
  String get entryDetailsKindLogin => 'Identifiant';

  @override
  String entryDetailsKindLoginCategory(String category) {
    return 'Identifiant · $category';
  }

  @override
  String passwordHistoryTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Historique des notes',
        'card': 'Historique des numéros de carte',
        'other': 'Historique des mots de passe',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Aucune note précédente',
        'card': 'Aucun numéro de carte précédent',
        'other': 'Aucun mot de passe précédent',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'Les versions précédentes sont conservées à chaque modification de cet élément.';

  @override
  String get passwordHistoryUnknownDate => 'Date inconnue';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(vide)';

  @override
  String get passwordHistoryHide => 'Masquer';

  @override
  String get passwordHistoryReveal => 'Afficher';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Ancienne note',
        'card': 'Ancien numéro de carte',
        'other': 'Ancien mot de passe',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restaurer cette note',
        'card': 'Restaurer ce numéro de carte',
        'other': 'Restaurer ce mot de passe',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restaurer la note ?',
        'card': 'Restaurer le numéro de carte ?',
        'other': 'Restaurer le mot de passe ?',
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
            'Votre note actuelle sera archivée dans l’historique et cette version sera restaurée à sa place.',
        'card':
            'Votre numéro de carte actuel sera archivé dans l’historique et cette version sera restaurée à sa place.',
        'other':
            'Votre mot de passe actuel sera archivé dans l’historique et cette version sera restaurée à sa place.',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Note restaurée !',
        'card': 'Numéro de carte restauré !',
        'other': 'Mot de passe restauré !',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Échec de la restauration de la note : $error',
        'card': 'Échec de la restauration du numéro de carte : $error',
        'other': 'Échec de la restauration du mot de passe : $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'Note';

  @override
  String get noteDetailsDiscardConfirm =>
      'Vous avez des modifications non enregistrées qui seront perdues. Les abandonner ?';

  @override
  String get noteDetailsTitleRequired => 'Le titre de la note est obligatoire.';

  @override
  String get noteDetailsContentRequired =>
      'Le contenu de la note est obligatoire.';

  @override
  String get noteDetailsSaved => 'Note enregistrée dans le coffre chiffré';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'Erreur lors de l’enregistrement de la note : $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'Enregistrez la note avant d’ajouter des pièces jointes.';

  @override
  String noteDetailsAttached(String fileName) {
    return '« $fileName » joint';
  }

  @override
  String get noteDetailsNewTitle => 'Nouvelle note';

  @override
  String get noteDetailsEditTitle => 'Modifier la note';

  @override
  String get noteDetailsDeleteTitle => 'Supprimer la note';

  @override
  String get noteDetailsDeleteConfirm =>
      'Voulez-vous vraiment supprimer cette note ?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'Voulez-vous vraiment supprimer définitivement cette note ? Cette action est irréversible.';

  @override
  String get noteDetailsDeletedPermanently => 'Note supprimée définitivement';

  @override
  String get noteDetailsDeleted => 'Note supprimée';

  @override
  String get noteDetailsUntitled => 'Note sans titre';

  @override
  String get noteDetailsKind => 'Note sécurisée';

  @override
  String get noteDetailsContentLabel => 'Contenu de la note';

  @override
  String get noteDetailsReveal => 'Afficher la note';

  @override
  String get noteDetailsHide => 'Masquer la note';

  @override
  String get noteDetailsEmpty => 'Cette note est vide.';

  @override
  String get noteDetailsAttachFile => 'Joindre un fichier';

  @override
  String get noteDetailsTitleHint => 'Codes de récupération, code de porte';

  @override
  String get noteDetailsBodyHint => 'Rédigez votre note';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'Supprimer la pièce jointe';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'Supprimer la pièce jointe';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return 'Supprimer « $fileName » de la note ?';
  }

  @override
  String get noteDetailsAddFile => 'Ajouter un fichier';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'Enregistrez d’abord la note pour joindre des fichiers.';

  @override
  String get cardDetailsFallbackName => 'Carte';

  @override
  String get cardDetailsUntitled => 'Détails de la carte';

  @override
  String get cardDetailsDeleteTitle => 'Supprimer la carte';

  @override
  String get cardDetailsDeleteConfirm =>
      'Voulez-vous vraiment supprimer cette carte de paiement ?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'Voulez-vous vraiment supprimer définitivement cette carte ? Cette action est irréversible.';

  @override
  String get cardDetailsDeletedPermanently => 'Carte supprimée définitivement';

  @override
  String get cardDetailsDeleted => 'Carte supprimée';

  @override
  String get cardDetailsKind => 'Carte de paiement';

  @override
  String get cardDetailsCardholder => 'Titulaire';

  @override
  String get cardDetailsNotSpecified => 'Non renseigné';

  @override
  String get cardDetailsNumber => 'Numéro de carte';

  @override
  String get cardDetailsExpires => 'Expire';

  @override
  String get cardDetailsSecurityCode => 'Code de sécurité';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'Numéro de carte';

  @override
  String get paymentCardType => 'Type de carte';

  @override
  String get paymentCardNetwork => 'Réseau';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/AA';

  @override
  String get paymentCardHolderPlaceholder => 'NOM DU TITULAIRE';

  @override
  String get addPaymentCardDiscardConfirm =>
      'Vous avez des modifications de carte non enregistrées qui seront perdues. Les abandonner ?';

  @override
  String get addPaymentCardNoVault =>
      'Aucun coffre sélectionné pour enregistrer la carte.';

  @override
  String get addPaymentCardHolderRequired =>
      'Le nom du titulaire est obligatoire.';

  @override
  String get addPaymentCardNumberRequired =>
      'Le numéro de carte est obligatoire.';

  @override
  String get addPaymentCardNumberInvalid =>
      'Le numéro de carte doit comporter de 13 à 19 chiffres.';

  @override
  String get addPaymentCardExpiryRequired =>
      'La date d’expiration est obligatoire.';

  @override
  String get addPaymentCardExpiryInvalid =>
      'Format de date d’expiration non valide (MM/AA attendu).';

  @override
  String get addPaymentCardExpired => 'La carte a expiré.';

  @override
  String get addPaymentCardCvcRequired => 'Le CVC est obligatoire.';

  @override
  String get addPaymentCardCvcInvalid =>
      'Le CVC doit être un code valide de 3 ou 4 chiffres.';

  @override
  String get addPaymentCardSaved =>
      'Carte enregistrée en toute sécurité dans le coffre';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'Échec de l’enregistrement de la carte : $error';
  }

  @override
  String get addPaymentCardExpiry => 'Date d’expiration';

  @override
  String get addPaymentCardPreviousYear => 'Année précédente';

  @override
  String get addPaymentCardNextYear => 'Année suivante';

  @override
  String get addPaymentCardTitle => 'Ajouter une carte';

  @override
  String get addPaymentCardEditTitle => 'Modifier la carte';

  @override
  String get addPaymentCardSelectExpiry => 'Sélectionner la date d’expiration';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 chiffres';

  @override
  String get addPaymentCardTitleLabel => 'Titre de la carte (facultatif)';

  @override
  String get addPaymentCardTitleHint => 'p. ex. Amex perso, Visa voyage';

  @override
  String get addPaymentCardHolder => 'Nom du titulaire';

  @override
  String get addPaymentCardHolderHint => 'Nom figurant sur la carte';

  @override
  String get addPaymentCardNumberHint => '13 à 19 chiffres';

  @override
  String get addPaymentCardPin => 'PIN de la carte (facultatif)';

  @override
  String get addPaymentCardGeneratePin => 'Générer un PIN aléatoire';

  @override
  String get addPaymentCardPinHint => '4 à 6 chiffres';

  @override
  String get addPaymentCardNotes => 'Notes (facultatif)';

  @override
  String get addPaymentCardNotesHint =>
      'Adresse de facturation, numéro du service client, etc.';

  @override
  String get addPaymentCardAppearance => 'Apparence';

  @override
  String get addPaymentCardColor => 'Couleur de la carte';

  @override
  String get addPaymentCardSecondaryColor => 'Couleur secondaire';

  @override
  String get addPaymentCardGradient => 'Dégradé';

  @override
  String get addPaymentCardGradientDiagonal => 'Diagonal';

  @override
  String get addPaymentCardGradientHorizontal => 'Horizontal';

  @override
  String get addPaymentCardGradientVertical => 'Vertical';

  @override
  String get addPaymentCardFinish => 'Finition';

  @override
  String get addPaymentCardFinishMatte => 'Mat';

  @override
  String get addPaymentCardFinishMetal => 'Métal';

  @override
  String get addPaymentCardFinishPlastic => 'Plastique';

  @override
  String get addPaymentCardOrientation => 'Orientation';

  @override
  String get addPaymentCardLandscape => 'Paysage';

  @override
  String get addPaymentCardPortrait => 'Portrait';

  @override
  String get addPaymentCardNamePosition => 'Position du nom';

  @override
  String get addPaymentCardNameLeft => 'Gauche';

  @override
  String get addPaymentCardNameCenter => 'Centre';

  @override
  String get addPaymentCardNameRight => 'Droite';

  @override
  String get addPaymentCardSave => 'Enregistrer la carte';

  @override
  String get addPaymentCardMonthJan => 'Janv.';

  @override
  String get addPaymentCardMonthFeb => 'Févr.';

  @override
  String get addPaymentCardMonthMar => 'Mars';

  @override
  String get addPaymentCardMonthApr => 'Avr.';

  @override
  String get addPaymentCardMonthMay => 'Mai';

  @override
  String get addPaymentCardMonthJun => 'Juin';

  @override
  String get addPaymentCardMonthJul => 'Juil.';

  @override
  String get addPaymentCardMonthAug => 'Août';

  @override
  String get addPaymentCardMonthSep => 'Sept.';

  @override
  String get addPaymentCardMonthOct => 'Oct.';

  @override
  String get addPaymentCardMonthNov => 'Nov.';

  @override
  String get addPaymentCardMonthDec => 'Déc.';

  @override
  String get addTwoFactorTitle => 'Ajouter un compte 2FA';

  @override
  String get addTwoFactorPaste => 'Coller la clé / l’URI';

  @override
  String get addTwoFactorScanInvalid =>
      'Ce n’est pas un code QR TOTP valide. Alignez un code QR TOTP dans le cadre.';

  @override
  String get addTwoFactorScanned => 'Code QR scanné, champs remplis';

  @override
  String get addTwoFactorScanUnsupported =>
      'Le code scanné n’est pas dans un format TOTP pris en charge';

  @override
  String get addTwoFactorClipboardEmpty => 'Le presse-papiers est vide';

  @override
  String get addTwoFactorPasted => 'Données TOTP collées';

  @override
  String get addTwoFactorClipboardInvalid =>
      'Le presse-papiers ne contient pas de données TOTP valides';

  @override
  String get addTwoFactorNoVault =>
      'Sélectionnez un coffre de destination valide et ouvert';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'La clé secrète doit être une chaîne Base32 valide (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'Titre de l’entrée *';

  @override
  String get addTwoFactorTitleHint => 'p. ex. GitHub (travail), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'Saisissez un titre';

  @override
  String get addTwoFactorSecretLabel => 'Clé secrète (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'p. ex. JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'Clé secrète Base32 non valide';

  @override
  String get addTwoFactorAccountLabel =>
      'Compte / nom d’utilisateur (facultatif)';

  @override
  String get addTwoFactorAccountHint => 'p. ex. alice@example.com ou user123';

  @override
  String get addTwoFactorIssuerLabel => 'Émetteur / service (facultatif)';

  @override
  String get addTwoFactorIssuerHint => 'p. ex. GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'Paramètres TOTP avancés';

  @override
  String get addTwoFactorPeriod => 'Période';

  @override
  String addTwoFactorCreated(String title) {
    return 'Compte 2FA « $title » créé';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return 'Échec de l’enregistrement de l’entrée 2FA : $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chiffres',
      one: '$count chiffre',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'Ajouter une fiche';

  @override
  String get addRecordSearchHint => 'Rechercher des types de fiche...';

  @override
  String get addRecordNothingFound => 'Aucun type de fiche trouvé';

  @override
  String get addRecordCategorySecurity => 'Sécurité';

  @override
  String get addRecordCategoryPersonal => 'Personnel';

  @override
  String get addRecordCategoryTechnology => 'Technologie';

  @override
  String get addRecordCategoryMemberships => 'Adhésions et services';

  @override
  String get addRecordCategoryAssets => 'Biens';

  @override
  String get barcodeScanTitle => 'Scanner un code-barres';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'Impossible d’ouvrir les paramètres automatiquement. Activez l’autorisation de l’appareil photo dans les paramètres de l’appareil.';

  @override
  String get barcodeScanOpenSettings => 'Ouvrir les paramètres';

  @override
  String get barcodeScanPermissionTitle =>
      'Autorisation de l’appareil photo requise';

  @override
  String get barcodeScanUnavailableTitle => 'Appareil photo indisponible';

  @override
  String get barcodeScanUnknownError => 'Erreur';

  @override
  String get barcodeScanPermissionBody =>
      'KeyNest a besoin d’accéder à l’appareil photo pour scanner les codes QR. Autorisez l’appareil photo dans les paramètres de votre appareil ou appuyez sur « Réessayer ».';

  @override
  String get barcodeScanUnavailableBody =>
      'Impossible d’accéder à l’appareil photo. Vous pouvez saisir la clé secrète ou coller manuellement l’URI du code QR.';

  @override
  String get barcodeScanEnterManually => 'Saisir manuellement';

  @override
  String get barcodeScanToggleFlashlight => 'Activer/désactiver la lampe';

  @override
  String get barcodeScanSwitchCamera => 'Changer d’appareil photo';

  @override
  String get barcodeScanAlign => 'Alignez le code QR dans le cadre';

  @override
  String get paymentCardShowNumber => 'Afficher le numéro de carte';

  @override
  String get paymentCardHideNumber => 'Masquer le numéro de carte';

  @override
  String get addFieldSwitchLabelPrompt => 'Libellé du champ interrupteur';

  @override
  String get addFieldDateLabelPrompt => 'Libellé du champ date';

  @override
  String get addFieldNamePrompt => 'Nom du champ';

  @override
  String get addFieldAuthenticatorTitle => 'Authentificateur (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'Code de vérification à 6 chiffres en direct';

  @override
  String get addFieldSecretTitle => 'Champ secret / masqué';

  @override
  String get addFieldSecretSubtitle =>
      'Valeur masquée pour clés API, phrases de récupération';

  @override
  String get addFieldSecretLabelPrompt =>
      'Libellé du champ (p. ex. secret API, clé de sécurité)';

  @override
  String get addFieldPinTitle => 'Code PIN';

  @override
  String get addFieldPinSubtitle => 'Code PIN ou code d’accès numérique';

  @override
  String get addFieldTextTitle => 'Champ texte';

  @override
  String get addFieldTextSubtitle =>
      'Texte personnalisé sur une ligne (p. ex. numéro de compte)';

  @override
  String get addFieldTextLabelPrompt =>
      'Libellé du champ (p. ex. n° de compte, n° de membre)';

  @override
  String get addFieldNotesSubtitle => 'Notes ou remarques supplémentaires';

  @override
  String get addFieldUrlTitle => 'URL / site web secondaire';

  @override
  String get addFieldUrlSubtitle => 'Autre adresse de connexion ou de portail';

  @override
  String get addFieldDateTitle => 'Date / expiration';

  @override
  String get addFieldDateSubtitle =>
      'Date de renouvellement ou échéance importante';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'Libellé du champ date (p. ex. expiration, renouvellement)';

  @override
  String get addFieldSwitchTitle => 'Interrupteur / booléen';

  @override
  String get addFieldSwitchSubtitle =>
      'Interrupteur activé / désactivé pour les réglages booléens';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'Libellé du champ (p. ex. 2FA activée, paiement automatique)';

  @override
  String get addFieldTagsTitle => 'Étiquettes / libellés';

  @override
  String get addFieldTagsSubtitle =>
      'Étiquettes séparées par des points-virgules (p. ex. Personnel; Finances)';

  @override
  String get addFieldSheetTitle => 'Ajouter un champ personnalisé';

  @override
  String get addFieldSheetSubtitle =>
      'Choisissez un type de champ spécialisé ou un attribut personnalisé';

  @override
  String get addFieldNameHint => 'Saisissez un nom';

  @override
  String get addFieldSwitchDialogTitle => 'Ajouter un champ interrupteur';

  @override
  String get addFieldSwitchHint => 'p. ex. 2FA activée, paiement automatique';

  @override
  String get addFieldDateDialogTitle => 'Ajouter une date / expiration';

  @override
  String get addFieldDateHint => 'p. ex. expiration, renouvellement';

  @override
  String get addFieldDateValueLabel => 'Sélectionner une date';

  @override
  String get addFieldDateValueHint => 'Appuyez pour sélectionner une date';

  @override
  String get customFieldSwitchStateOn => 'État : activé';

  @override
  String get customFieldSwitchStateOff => 'État : désactivé';

  @override
  String get customFieldSwitchEnabled => 'Activé';

  @override
  String get customFieldSwitchDisabled => 'Désactivé';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'Texte';

  @override
  String get customFieldTextSubtitle => 'p. ex. numéro de compte, IFSC, notes';

  @override
  String get customFieldHiddenTitle => 'Masqué';

  @override
  String get customFieldHiddenSubtitle => 'masqué comme un mot de passe';

  @override
  String get customFieldPinSubtitle => 'chiffres uniquement, masqué';

  @override
  String get customFieldDateTitle => 'Date';

  @override
  String get customFieldDateSubtitle => 'choisir une date dans le calendrier';

  @override
  String get customFieldSwitchSubtitle => 'un interrupteur activé/désactivé';

  @override
  String get customFieldAuthenticatorTitle => 'Authentificateur (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'Clé secrète ou jeton TOTP';

  @override
  String get customFieldNameEmpty => 'Le nom du champ ne peut pas être vide';

  @override
  String customFieldNameReserved(String name) {
    return '« $name » est utilisé par l’élément lui-même. Choisissez un autre nom.';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'Le champ « $name » existe déjà';
  }

  @override
  String get customFieldTextNameHint =>
      'p. ex. numéro de compte, cycle de facturation, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'p. ex. réponse de sécurité, Client Secret';

  @override
  String get customFieldPinNameHint =>
      'p. ex. PIN de carte bancaire, code de porte';

  @override
  String get customFieldDateNameHint =>
      'p. ex. date d’émission, date de renouvellement';

  @override
  String get customFieldSwitchNameHint =>
      'p. ex. sans contact activé, paiement automatique';

  @override
  String get customFieldDateValueLabel => 'Date';

  @override
  String get customFieldDateValueHint =>
      'Appuyez pour choisir une date (AAAA-MM-JJ)';

  @override
  String get customFieldTotpValueLabel => 'Clé secrète (TOTP)';

  @override
  String get customFieldValueLabel => 'Valeur du champ';

  @override
  String get customFieldPinValueHint => 'Chiffres uniquement';

  @override
  String get customFieldTotpValueHint =>
      'Secret Base32 (p. ex. JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'Valeur';

  @override
  String get customFieldShowValue => 'Afficher la valeur';

  @override
  String get customFieldHideValue => 'Masquer la valeur';

  @override
  String get customFieldScanTotpTitle => 'Scanner un code QR TOTP';

  @override
  String get customFieldScanTotpInvalid =>
      'Ce n’est pas un code QR TOTP valide. Alignez un code QR TOTP dans le cadre.';

  @override
  String get customFieldTypeSheetTitle => 'Sélectionner le type de champ';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Ajouter un authentificateur (2FA)',
        'hidden': 'Ajouter un champ masqué',
        'pin': 'Ajouter un champ PIN',
        'day': 'Ajouter un champ date',
        'yesNo': 'Ajouter un champ interrupteur / booléen',
        'other': 'Ajouter un champ texte',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Modifier l’authentificateur (2FA)',
        'hidden': 'Modifier le champ masqué',
        'pin': 'Modifier le champ PIN',
        'day': 'Modifier le champ date',
        'yesNo': 'Modifier le champ interrupteur / booléen',
        'other': 'Modifier le champ texte',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'Mettre à jour';

  @override
  String get customFieldsDeleteTitle => 'Supprimer le champ';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'Voulez-vous vraiment supprimer « $name » ?';
  }

  @override
  String get customFieldsValueYes => 'Oui';

  @override
  String get customFieldsValueNo => 'Non';

  @override
  String get customFieldsRemoveTooltip => 'Supprimer le champ';

  @override
  String get customFieldsTitle => 'Champs personnalisés';

  @override
  String get keyFileTypeGroup => 'Fichiers clés (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'Échec de la lecture du fichier clé : $error';
  }

  @override
  String get keyFileRemoveTooltip => 'Retirer le fichier clé';

  @override
  String get keyFileAttached => 'Fichier clé joint';

  @override
  String get keyFileDialogChange => 'Changer de fichier clé...';

  @override
  String get keyFileDialogBrowse => 'Rechercher un fichier clé...';

  @override
  String get keyFileDialogApply => 'Appliquer';

  @override
  String get keyFileSaveAndGenerate =>
      'Enregistrer et générer le fichier clé (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting =>
      'Rechercher un fichier clé existant...';

  @override
  String get keyFileDialogTitle => 'Fichier clé du coffre';

  @override
  String get keyFileDialogSubtitle =>
      'Sélectionnez le fichier clé nécessaire pour déchiffrer ce coffre.';

  @override
  String get keyFileDialogNoneSelected => 'Aucun fichier clé sélectionné';

  @override
  String get keyFileDialogProtectionTitle => 'Protection par fichier clé';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'Protégez votre nouveau coffre avec un fichier clé en plus de votre mot de passe maître.';

  @override
  String get keyFileDialogGenerateNew => 'Générer un nouveau (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'Utiliser un fichier clé existant';

  @override
  String get keyFileDialogXmlFormat => 'Fichier clé XML v2.0';

  @override
  String get keyFileDialogRegenerate => 'Régénérer';

  @override
  String get keyFileDialogWarningTitle => 'Exigence de sécurité importante';

  @override
  String get keyFileDialogWarningMessage =>
      'Votre mot de passe maître et ce fichier clé sont tous deux nécessaires pour déverrouiller votre coffre. En cas de perte, votre coffre ne pourra pas être récupéré.';

  @override
  String get keyFileKeePassTypeGroup => 'Fichier clé KeePass (*.keyx)';

  @override
  String get keyFileErrorTitle => 'Erreur de fichier clé';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'Échec de la génération ou de l’enregistrement du fichier clé : $error';
  }

  @override
  String get keyFileInvalidTitle => 'Fichier clé non valide';

  @override
  String get keyFileSaveFirst =>
      'Enregistrez le fichier clé généré pour créer le coffre protégé.';

  @override
  String get keyFileSelectFirst =>
      'Sélectionnez un fichier clé existant ou choisissez d’en générer un nouveau.';

  @override
  String get keyFileUnnamed => 'fichier clé';

  @override
  String get keyFileChange => 'Changer';

  @override
  String get keyFileConfigure => 'Configurer...';

  @override
  String get keyFileSaveAgain => 'Réenregistrer';

  @override
  String get keyFileSelectExisting => 'Sélectionner un fichier clé existant';

  @override
  String get keyFileUse => 'Utiliser un fichier clé';

  @override
  String get keyFileUseSubtitle =>
      'Protégez ce coffre avec un fichier clé en plus du mot de passe maître.';

  @override
  String get keyFileNoticeTitle => 'Avis de sécurité important';

  @override
  String get keyFileNoticeMessage =>
      'Votre mot de passe maître et ce fichier clé sont tous deux nécessaires pour déverrouiller votre coffre. Conservez le fichier clé séparément de votre coffre. Si vous perdez ce fichier clé, votre coffre ne pourra pas être récupéré.';

  @override
  String get keyFileNotConfiguredTitle => 'Fichier clé pas encore configuré';

  @override
  String get keyFileNotConfiguredMessage =>
      'Générez un nouveau fichier .keyx ou sélectionnez-en un existant.';

  @override
  String get keyFileGenerateNew => 'Générer un nouveau fichier clé';

  @override
  String get keyFileUseExisting => 'Utiliser un fichier clé existant';

  @override
  String get iconSelectorChangeIcon => 'Changer l’icône';

  @override
  String get saveFileMoreOptions => 'Plus d’options';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes restantes',
      one: '$count seconde restante',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'Afficher le mot de passe';

  @override
  String get textFieldHidePassword => 'Masquer le mot de passe';

  @override
  String get textFieldClear => 'Effacer le texte';

  @override
  String get textFieldSearchHint => 'Rechercher...';

  @override
  String get moveOrCopyTitle => 'Déplacer ou copier vers le coffre ?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'Le dossier sélectionné se trouve dans « $vaultName ».\n\nVoulez-vous déplacer ou copier cet élément vers l’autre coffre ?';
  }

  @override
  String get moveOrCopyCopyItem => 'Copier l’élément';

  @override
  String get moveOrCopyMoveItem => 'Déplacer l’élément';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'Élément copié dans « $vaultName », dossier « $folderName ».';
  }

  @override
  String get masterPasswordChangeFailedTitle =>
      'Échec du changement de mot de passe';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'Impossible de mettre à jour le mot de passe maître. Le coffre reste inchangé, avec vos identifiants existants.\n\nErreur : $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'Coffre concerné';

  @override
  String get masterPasswordChangeCurrentGroup => 'Mot de passe actuel';

  @override
  String get masterPasswordChangeNewGroup => 'Nouveau mot de passe';

  @override
  String get masterPasswordChangeConfirmGroup =>
      'Confirmer le nouveau mot de passe';

  @override
  String get masterPasswordChangeKeyFileGroup => 'Fichier clé';

  @override
  String get masterPasswordChangeSubmit =>
      'Mettre à jour le mot de passe maître';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'Nouveau fichier clé : $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed =>
      'Nouveau fichier clé : sélectionné';

  @override
  String get masterPasswordChangeKeyFileAdd => 'Ajouter un fichier clé';

  @override
  String get masterPasswordChangeVaultActive => 'Actif';

  @override
  String get masterPasswordChangeOpenVault => 'Ouvrir un coffre';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'Saisissez votre mot de passe maître actuel';

  @override
  String get masterPasswordChangeNewMissing =>
      'Saisissez un nouveau mot de passe maître';

  @override
  String get masterPasswordChangeNewTooShort =>
      'Le mot de passe doit comporter au moins 8 caractères';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'Confirmez le nouveau mot de passe maître';

  @override
  String get masterPasswordChangeMismatch =>
      'Les nouveaux mots de passe ne correspondent pas';

  @override
  String get masterPasswordChangeUnchanged =>
      'Le nouveau mot de passe doit être différent du mot de passe actuel';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'Le mot de passe maître actuel est incorrect';

  @override
  String get masterPasswordChangeSuccess => 'Mot de passe maître changé';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'Mot de passe maître changé. Sélectionnez à nouveau le fichier clé lors du prochain déverrouillage.';

  @override
  String get masterPasswordChangeHeadline =>
      'Mettre à jour le mot de passe maître du coffre';

  @override
  String get masterPasswordChangeSubtitle =>
      'Confirmez votre mot de passe actuel, puis choisissez-en un nouveau.';

  @override
  String get masterPasswordChangeCurrentHint =>
      'Saisissez le mot de passe maître actuel';

  @override
  String get masterPasswordChangeNewHint =>
      'Saisissez le nouveau mot de passe maître';

  @override
  String get masterPasswordChangeConfirmHint =>
      'Confirmez le nouveau mot de passe maître';

  @override
  String get masterPasswordChangeWarning =>
      'Veillez à noter ou à mémoriser votre nouveau mot de passe. Si vous perdez votre mot de passe maître, votre coffre ne pourra pas être récupéré.';

  @override
  String get masterPasswordChangeKeyFileKept => 'Fichier clé actuel conservé';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'Le fichier clé sera retiré (le coffre sera protégé uniquement par mot de passe).';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'Aucun fichier clé (mot de passe uniquement)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'Aucun coffre ouvert';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'Ouvrez ou déverrouillez d’abord un coffre pour changer son mot de passe maître.';

  @override
  String get passwordInputHidePassword => 'Masquer le mot de passe';

  @override
  String get iconSelectorAddImage => 'Utiliser votre propre image';

  @override
  String get importExportNoCredential =>
      'Un mot de passe maître ou un fichier clé est requis pour la base de données KDBX exportée.';

  @override
  String get importExportNothingSelected =>
      'Aucune entrée exportable sélectionnée.';

  @override
  String get importExportCancelled => 'Exportation annulée.';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants exportés dans un fichier KDBX chiffré.',
      one: '$count identifiant exporté dans un fichier KDBX chiffré.',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count identifiants exportés au format $format.',
      one: '$count identifiant exporté au format $format.',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return 'Échec de l’exportation $format : $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return 'Échec de l’importation $format : $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'Échec de l’importation : mot de passe incorrect ou fichier KDBX non valide ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'Échec de l’importation. Votre coffre n’a pas été modifié : $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'Coffre répliqué fusionné (ajouts : $added, mises à jour : $updated, suppressions : $deleted).';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'Fichier KDBX fusionné (nouvelles entrées ajoutées : $added, entrées mises à jour : $updated).';
  }

  @override
  String get importExportJsonEncrypted =>
      'Les exportations JSON chiffrées ne peuvent pas être importées directement sans leur clé de chiffrement.';

  @override
  String get importExportJsonEmpty =>
      'Aucun identifiant valide trouvé dans le fichier JSON.';

  @override
  String importExportComplete(String format, String details) {
    return 'Importation $format terminée ($details).';
  }

  @override
  String importExportCountAdded(int count) {
    return 'ajouts : $count';
  }

  @override
  String importExportCountUpdated(int count) {
    return 'mises à jour : $count';
  }

  @override
  String importExportCountSkipped(int count) {
    return 'doublons ignorés : $count';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return 'Synchronisé avec $provider.';
  }

  @override
  String get syncNothingToUpload =>
      'Rien à envoyer : aucune copie de travail locale de ce coffre n’a été trouvée. Enregistrez le coffre et synchronisez à nouveau.';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return 'Coffre synchronisé avec $provider.';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'Fournisseur non pris en charge : $provider';
  }

  @override
  String syncError(Object error) {
    return 'Erreur de synchronisation : $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return 'Coffre envoyé vers $provider.';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return 'Dernière version du coffre téléchargée depuis $provider.';
  }

  @override
  String syncUpToDateOn(String provider) {
    return 'Le coffre est à jour sur $provider.';
  }

  @override
  String syncOtherCredentials(String provider) {
    return 'Le coffre distant sur $provider utilise d’autres identifiants maîtres.';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return 'Des modifications simultanées persistent sur $provider après $count tentatives.';
  }

  @override
  String syncFailedWith(String provider) {
    return 'Échec de la synchronisation avec $provider.';
  }

  @override
  String get syncUpToDate => 'Le coffre est à jour.';

  @override
  String get syncUploaded => 'Coffre envoyé.';

  @override
  String get syncDownloaded => 'Coffre téléchargé et mis à jour localement.';

  @override
  String get syncDriveUpToDate => 'Le coffre Google Drive est à jour.';

  @override
  String get syncDriveMigrated =>
      'Coffre migré vers le dossier visible KeyNest sur Google Drive.';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'Fusion effectuée (ajouts : $added, mises à jour : $updated, suppressions : $deleted).';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return 'Copié dans le presse-papiers : $label.';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return 'Copié : $label. Effacement automatique dans $seconds s.';
  }

  @override
  String get biometricEnableTitle => 'Activer la biométrie';

  @override
  String get biometricEnableSubtitle =>
      'Authentifiez-vous pour activer le déverrouillage biométrique de votre coffre';

  @override
  String get biometricEnableReason =>
      'Activer le déverrouillage biométrique de votre coffre';

  @override
  String get biometricUpdateTitle =>
      'Mettre à jour les identifiants biométriques';

  @override
  String get biometricUpdateSubtitle =>
      'Authentifiez-vous pour mettre à jour les identifiants biométriques';

  @override
  String get biometricUpdateReason =>
      'Mettre à jour les identifiants biométriques de votre coffre';

  @override
  String get biometricUnlockTitle => 'Déverrouiller KeyNest';

  @override
  String get biometricUnlockSubtitle =>
      'Vérifiez votre identité par biométrie pour déverrouiller votre coffre';

  @override
  String get biometricUnlockReason => 'Déverrouiller KeyNest par biométrie';

  @override
  String get vaultChangedOutside =>
      'Le fichier du coffre a été modifié en dehors de KeyNest depuis sa dernière lecture.';

  @override
  String get backupWrongPassword =>
      'La sauvegarde n’a pas pu être ouverte avec le mot de passe maître actuel.';

  @override
  String get backupOtherVault => 'La sauvegarde appartient à un autre coffre.';

  @override
  String get vaultWriteNotVerified =>
      'Le coffre a été écrit, mais n’a pas pu être relu pour vérification. Enregistrez à nouveau.';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'Le coffre n’a pas été enregistré entièrement ($actual octets vérifiés sur $expected). Vos modifications sont toujours ouvertes dans l’application - enregistrez à nouveau. La version précédente a été conservée comme sauvegarde interne.';
  }

  @override
  String get duplicateReasonIdentical =>
      'Entrée identique (tous les champs correspondent)';

  @override
  String get locationInternalStorage => 'Stockage interne';

  @override
  String get locationSdCard => 'Carte SD';

  @override
  String get locationSelected => 'Emplacement de stockage sélectionné';

  @override
  String get locationCustom => 'Emplacement de stockage personnalisé';

  @override
  String get locationLocal => 'Stockage local';

  @override
  String get cloudConfigEmailNotClientId =>
      'Ceci est une adresse e-mail, pas un OAuth Client ID. Saisissez le Client ID se terminant par .apps.googleusercontent.com';

  @override
  String get cloudConfigSecretNotClientId =>
      'Ceci est un Client Secret, pas un Client ID. Saisissez le Client ID se terminant par .apps.googleusercontent.com';

  @override
  String get cloudConfigClientIdEnding =>
      'Le Client ID doit se terminer par « .apps.googleusercontent.com ».';

  @override
  String get cloudConfigClientIdFormat =>
      'Format de Client ID non valide (il doit commencer par le numéro de projet, p. ex. 123456789-abcdef.apps.googleusercontent.com).';

  @override
  String get categoryGeneral => 'Général';

  @override
  String get categorySocialMedia => 'Réseaux sociaux';

  @override
  String get categoryEmail => 'E-mail';

  @override
  String get categoryBanking => 'Banque';

  @override
  String get categoryMobileBanking => 'Banque mobile';

  @override
  String get categoryShopping => 'Achats';

  @override
  String get categoryEntertainment => 'Divertissement';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryGaming => 'Jeux';

  @override
  String get categoryCrypto => 'Crypto';

  @override
  String get categoryPersonal => 'Personnel';

  @override
  String get categoryOther => 'Autre';

  @override
  String get typePaymentCard => 'Carte de paiement';

  @override
  String get typeSecureNote => 'Note sécurisée';

  @override
  String get typeTwoFactor => 'Authentificateur 2FA';

  @override
  String get typeRecord => 'Fiche';

  @override
  String get recordWifiPassword => 'Mot de passe Wi-Fi';

  @override
  String get recordSshKey => 'Clé SSH';

  @override
  String get recordSoftwareLicense => 'Licence logicielle';

  @override
  String get recordApiCredential => 'Identifiant API';

  @override
  String get recordCombinationLock => 'Cadenas à combinaison';

  @override
  String get recordIdCard => 'Carte d’identité';

  @override
  String get recordPassport => 'Passeport';

  @override
  String get recordSocialSecurityNumber => 'Numéro de sécurité sociale';

  @override
  String get recordNationalInsuranceNumber => 'N° de National Insurance';

  @override
  String get recordTaxNumber => 'Numéro fiscal';

  @override
  String get recordBirthCertificate => 'Acte de naissance';

  @override
  String get recordMarriageCertificate => 'Acte de mariage';

  @override
  String get recordDatabase => 'Base de données';

  @override
  String get recordServer => 'Serveur';

  @override
  String get recordFtpInfo => 'Infos FTP';

  @override
  String get recordInternetProvider => 'Fournisseur d’accès Internet';

  @override
  String get recordWebHosting => 'Hébergement web';

  @override
  String get recordWirelessRouter => 'Routeur sans fil';

  @override
  String get recordRewardProgram => 'Programme de fidélité';

  @override
  String get recordMembership => 'Adhésion';

  @override
  String get recordVehicle => 'Véhicule';

  @override
  String get preferencesLanguageMessage =>
      'Les termes techniques restent en anglais.';

  @override
  String get recordDriversLicence => 'Permis de conduire';

  @override
  String get cardTypeCredit => 'Crédit';

  @override
  String get cardTypeDebit => 'Débit';

  @override
  String get cardNetworkAuto => 'Auto';

  @override
  String get commonEmail => 'E-mail';

  @override
  String get vaultManagerTrash => 'Corbeille';

  @override
  String get csvFieldTotp => 'Secret TOTP / 2FA';

  @override
  String get csvFieldCategory => 'Dossier / catégorie';

  @override
  String get csvFieldExpiry => 'Date d’expiration';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'Plusieurs colonnes ($columns) sont associées à « $field ». Attribuez chaque champ standard à une seule colonne.';
  }

  @override
  String csvErrorEmptyName(String column) {
    return 'Le nom du champ personnalisé ne peut pas être vide pour la colonne « $column ».';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'Nom de champ personnalisé en double : « $name ». Donnez à chaque champ personnalisé un nom distinct pour éviter d’écraser des données.';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'Associez au moins une colonne à « $field ».';
  }

  @override
  String csvColumnNumber(int number) {
    return 'Colonne $number';
  }

  @override
  String get csvWarningNoUsername =>
      'Aucune colonne n’est associée au nom d’utilisateur ou à l’e-mail. Au moins l’un des deux est recommandé pour les identifiants.';

  @override
  String get csvIssueEmptyRow =>
      'La ligne est vide dans toutes les colonnes associées.';

  @override
  String get csvIssueNoTitle => 'Le titre est manquant ou vide.';

  @override
  String get csvIssueNoLogin =>
      'Nom d’utilisateur, e-mail et mot de passe manquants.';

  @override
  String csvUntitledRow(int number) {
    return 'Sans titre (ligne $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'Le fichier clé est vide (0 octet). Un fichier clé valide doit contenir des données de clé.';

  @override
  String get keyFileErrorTooLarge =>
      'Le fichier clé dépasse la taille maximale autorisée de 32 MB.';

  @override
  String get keyFileErrorHash =>
      'Fichier clé XML corrompu : le hachage de vérification ne correspond pas aux données de la clé. Le fichier clé est peut-être endommagé.';

  @override
  String csvImportCustomDestination(String name) {
    return 'Personnalisé : $name';
  }
}
