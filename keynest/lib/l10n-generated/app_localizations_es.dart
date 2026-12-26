// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get fieldUserName => 'Usuario';

  @override
  String get fieldPassword => 'Contraseña';

  @override
  String get fieldWebsite => 'Sitio web';

  @override
  String get fieldTitle => 'Título';

  @override
  String get fieldTotp => 'Contraseña de un solo uso (basada en tiempo)';

  @override
  String get selectItem => 'Seleccionar';

  @override
  String get selectKeepassFile => 'Abrir una bóveda';

  @override
  String get createNewFile => 'Crear archivo nuevo';

  @override
  String get openLocalFile => 'Abrir archivo local';

  @override
  String get openFile => 'Abrir archivo';

  @override
  String get quickUnlockingFiles => 'Desbloqueo rápido de archivos…';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return 'Abriendo $fileName… ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet =>
      'Todavía no se ha abierto ningún archivo.';

  @override
  String get preferenceLanguage => 'Idioma';

  @override
  String get preferenceTheme => 'Tema';

  @override
  String get preferenceThemeLight => 'Claro';

  @override
  String get preferenceThemeDark => 'Oscuro';

  @override
  String get preferenceSystemDefault => 'Predeterminado del sistema';

  @override
  String get lockAllFiles => 'Bloquear todos los archivos abiertos';

  @override
  String get preferenceAllowScreenshots =>
      'Permitir capturas de pantalla de la app';

  @override
  String get preferenceEnableAutoFill => 'Activar autocompletado';

  @override
  String get enableAutofillSuggestionBanner =>
      '¡Puedes rellenar campos en otras apps si activas el autocompletado!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'Descartar';

  @override
  String get enableAutofillSuggestionBannerButton => 'Activar';

  @override
  String get preferenceAutoFillDescription =>
      'Solo disponible en Android Oreo (8.0) o posterior.';

  @override
  String get preferenceTitle => 'Ajustes';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'Activar atajos en todo el sistema';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'Registra ctrl+alt+f como atajo en todo el sistema para abrir la búsqueda.';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'No se puede abrir la URL';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return 'No se puede abrir $url: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler =>
      'No hay ninguna aplicación disponible para la URL.';

  @override
  String launchedUrl(Object url) {
    return 'URL abierta: $url';
  }

  @override
  String get menuItemGeneratePassword => 'Generar contraseña';

  @override
  String get menuItemPreferences => 'Ajustes';

  @override
  String get menuItemOpenAnotherFile => 'Abrir otro archivo';

  @override
  String get menuItemSupport => 'Enviar registros';

  @override
  String get menuItemForum => 'Foro de soporte';

  @override
  String get menuItemForumSubtitle => 'Informa de problemas y obtén ayuda';

  @override
  String get menuItemHelp => 'Ayuda';

  @override
  String get menuItemHelpSubtitle => 'Mostrar la documentación';

  @override
  String get menuItemAbout => 'Acerca de';

  @override
  String get passwordPlainText => 'Mostrar contraseña';

  @override
  String get generatorPassword => 'Contraseña';

  @override
  String get generatePassword => 'Generar contraseña';

  @override
  String get doneButtonLabel => 'Listo';

  @override
  String get useAsDefault => 'Usar como predeterminado';

  @override
  String get characterSetLowerCase => 'Minúsculas (a-z)';

  @override
  String get characterSetUpperCase => 'Mayúsculas (A-Z)';

  @override
  String get characterSetNumeric => 'Números (0-9)';

  @override
  String get characterSetUmlauts => 'Diéresis (ä)';

  @override
  String get characterSetSpecial => 'Especiales (@%+)';

  @override
  String get length => 'Longitud';

  @override
  String get customLength => 'Longitud personalizada';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'Solo se usa para una longitud > $customMinLength';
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
      other: '$numFilesString archivos guardados: $files',
      one: 'Un archivo guardado: $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'Bloquear archivos';

  @override
  String get searchHint => 'Buscar';

  @override
  String get searchButtonLabel => 'Buscar';

  @override
  String get clear => 'Limpiar';

  @override
  String get autofillFilterPrefix => 'Filtro:';

  @override
  String get autofillMatchPrefix => 'Entradas que coinciden con:';

  @override
  String get autofillPrompt =>
      'Selecciona la entrada de contraseña para autocompletar.';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles.';

  @override
  String get noTitle => '(sin título)';

  @override
  String get noUsername => '(sin nombre de usuario)';

  @override
  String get swipeCopyPassword => 'Copiar contraseña';

  @override
  String get swipeCopyUsername => 'Copiar usuario';

  @override
  String get copyUsernameNotExists => 'La entrada no tiene nombre de usuario.';

  @override
  String get copyPasswordNotExists => 'La entrada no tiene contraseña.';

  @override
  String get doneCopiedField => 'Copiado.';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return 'El campo $fieldName está vacío.';
  }

  @override
  String get loading => 'Cargando';

  @override
  String get loadingFile => 'Cargando archivo…';

  @override
  String get internalFile => 'Archivo interno';

  @override
  String get internalFileSubtitle =>
      'Base de datos creada anteriormente con KeyNest';

  @override
  String get filePicker => 'Selector de archivos';

  @override
  String get filePickerSubtitle => 'Abrir un archivo del dispositivo.';

  @override
  String get credentialsAppBarTitle => 'Credenciales';

  @override
  String get masterPasswordInputLabel => 'Contraseña';

  @override
  String get masterPasswordIncorrectValidator => 'Contraseña no válida';

  @override
  String get useKeyFile => 'Usar archivo de clave';

  @override
  String get saveMasterPasswordBiometric =>
      '¿Guardar la contraseña en el almacén de claves biométrico?';

  @override
  String get close => 'Cerrar';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'Se intentó abrir un tipo de archivo no válido';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'El archivo ($fileName) no parece ser un archivo KDBX válido. Elige un archivo KDBX válido o crea una nueva base de datos de contraseñas.';
  }

  @override
  String get loadFromUrl => 'Descargar desde URL';

  @override
  String get loadFromUrlEnterUrl => 'Introduce la URL';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'Introduce la URL completa, que empiece por http:// o https://';

  @override
  String get loadFromUrlErrorInvalidUrl => 'Introduce una URL válida.';

  @override
  String get linuxAppArmorWarning =>
      'KeyNest necesita permiso para comunicarse con Secret Service y guardar las credenciales del almacenamiento en la nube.\nEjecuta el siguiente comando:';

  @override
  String get cancel => 'Cancelar';

  @override
  String get errorLoadFileFromSourceTitle => 'Error al abrir el archivo.';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return 'No se puede abrir $source.\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'No se puede abrir el archivo';

  @override
  String errorUnlockFileBody(Object error) {
    return 'Error desconocido al intentar abrir el archivo. $error';
  }

  @override
  String get dialogContinue => 'Continuar';

  @override
  String get dialogSendErrorReport => 'Enviar informe de error';

  @override
  String get dialogReportErrorForum => 'Informar del error en el foro/ayuda';

  @override
  String get groupFilterDescription =>
      'Selecciona qué grupos mostrar (de forma recursiva)';

  @override
  String get groupFilterSelectAll => 'Seleccionar todo';

  @override
  String get groupFilterDeselectAll => 'Deseleccionar todo';

  @override
  String get createSubgroup => 'Crear subgrupo';

  @override
  String get editAction => 'Editar';

  @override
  String get masterPasswordDescription =>
      'La contraseña maestra se usa para cifrar de forma segura tu base de datos de contraseñas. Asegúrate de recordarla: no se puede recuperar.';

  @override
  String get unsavedChangesWarningTitle => 'Cambios sin guardar';

  @override
  String get unsavedChangesWarningBody =>
      'Todavía hay cambios sin guardar. ¿Quieres descartar los cambios?';

  @override
  String get unsavedChangesDiscardActionLabel => 'Descartar cambios';

  @override
  String get deletePermanentlyAction => 'Eliminar permanentemente';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String get deletedEntry => 'Entrada eliminada.';

  @override
  String get successfullyDeletedGroup => 'Grupo eliminado.';

  @override
  String get undoButtonLabel => 'Deshacer';

  @override
  String get saveButtonLabel => 'Guardar';

  @override
  String get webDavSettings => 'Ajustes de WebDAV';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'URL base de tu servicio WebDAV.';

  @override
  String get webDavUrlValidatorError => 'Introduce una URL';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'Introduce una URL válida con http:// o https://';

  @override
  String get webDavAuthUser => 'Nombre de usuario';

  @override
  String get webDavPassword => 'Contraseña';

  @override
  String get mergeSuccessDialogTitle =>
      'Base de datos de contraseñas combinada correctamente';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return 'Se detectó un conflicto al guardar $fileName; se combinó correctamente con el archivo remoto: \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'Se eliminará permanentemente la entrada de contraseña $title. Esta acción no se puede deshacer. ¿Quieres continuar?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar =>
      'Entrada eliminada permanentemente.';

  @override
  String get initialNewGroupName => 'Grupo nuevo';

  @override
  String get deleteGroupErrorTitle => 'No se puede eliminar el grupo';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'Este grupo todavía contiene otros grupos. Por ahora solo puedes eliminar grupos vacíos.';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'Este grupo todavía contiene entradas de contraseña. Por ahora solo puedes eliminar grupos vacíos.';

  @override
  String get groupListAppBarTitle => 'Grupos';

  @override
  String get groupListFilterAppbarTitle => 'Filtrar por grupos';

  @override
  String get clearQuickUnlock => 'Borrar almacenamiento biométrico';

  @override
  String get clearQuickUnlockSubtitle =>
      'Quitar las contraseñas maestras guardadas';

  @override
  String get unlock => 'Desbloquear archivos';

  @override
  String get clearQuickUnlockSuccess =>
      'Se quitaron las contraseñas maestras guardadas del almacenamiento biométrico.';

  @override
  String get diacOptIn => 'Recibir noticias y encuestas en la app.';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return 'Activar autocompletado en $browserName';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return '$browserName usa actualmente su propio gestor de contraseñas. Toca para abrir sus ajustes y selecciona “Autocompletar con otro servicio”; después, reinicia $browserName.';
  }

  @override
  String get enableAutofillDebug => 'Autocompletado: activar depuración';

  @override
  String get enableAutofillDebugSubtitle =>
      'Muestra información superpuesta en cada campo de entrada';

  @override
  String get createPasswordDatabase => 'Crear base de datos de contraseñas';

  @override
  String get nameNewPasswordDatabase => 'Nombre de tu nueva base de datos';

  @override
  String get validatorNameMissing =>
      'Introduce un nombre para tu nueva base de datos.';

  @override
  String get inputMasterPasswordText => 'Contraseña maestra';

  @override
  String get masterPasswordMissingCreate =>
      'Introduce una contraseña segura y fácil de recordar.';

  @override
  String get createDatabaseAction => 'Crear base de datos';

  @override
  String get databaseExistsError => 'El archivo ya existe';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'Error al intentar crear la base de datos $filePath. El archivo ya existe. Elige otro nombre.';
  }

  @override
  String get databaseCreateDefaultName => 'PersonalPasswords';

  @override
  String passwordScore(Object score) {
    return 'Seguridad: $score de 4';
  }

  @override
  String get entryInfoGroup => 'Grupo:';

  @override
  String sizeBytes(Object count) {
    return '$count bytes';
  }

  @override
  String get entryAddAttachment => 'Añadir archivo adjunto';

  @override
  String get entryAttachmentSizeWarning =>
      'Los archivos adjuntos se incluirán en el archivo de contraseñas. Esto puede aumentar considerablemente el tiempo necesario para abrir o guardar las contraseñas.';

  @override
  String get iconPngSizeWarning =>
      'Los iconos personalizados se incluirán en el archivo de contraseñas. Esto puede aumentar considerablemente el tiempo necesario para abrir o guardar las contraseñas.';

  @override
  String get notPngError => 'El archivo elegido no es un PNG.';

  @override
  String get entryAddField => 'Añadir campo';

  @override
  String get swipeCopyField => 'Copiar campo';

  @override
  String get fieldRename => 'Renombrar';

  @override
  String get fieldProtect => 'Proteger valor';

  @override
  String get fieldUnprotect => 'Desproteger valor';

  @override
  String get fieldPresent => 'Ver en grande';

  @override
  String get backupButton => 'Guardar en la nube';

  @override
  String get dismissBackupButton => 'Descartar';

  @override
  String backupWarningMessage(Object databasename) {
    return '¡Tus contraseñas de $databasename solo están guardadas localmente!';
  }

  @override
  String get saveAs => 'Guardar en...';

  @override
  String get saving => 'Guardando';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'Almacenamiento en la nube - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'Se te redirigirá para autenticar KeyNest y permitirle acceder a tus datos.';

  @override
  String get cloudStorageLogInCode => 'Introduce el código';

  @override
  String launchUrlError(Object url) {
    return 'No se puede abrir la URL. Visita $url';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return 'Iniciar sesión en $cloudStorageName';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return 'Autenticación de $cloudStorageName';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'Código de autenticación';

  @override
  String get cloudStorageAuthErrorTitle => 'Error de autenticación';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return 'Error al intentar autenticarse en $cloudStorageName: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'Texto de búsqueda';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return '$itemCount elementos en esta carpeta.';
  }

  @override
  String get errorWhileSavingTitle => 'Error al guardar';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'No se puede guardar el archivo: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'Esta base de datos no permite guardar cambios. Abre un archivo de base de datos local o usa \"Guardar en...\".';

  @override
  String get otpInvalidKeyTitle => 'Clave no válida';

  @override
  String get otpInvalidKeyBody =>
      'El texto introducido no es un código TOTP base32 válido. Compruébalo.';

  @override
  String get otpUnsupportedMigrationTitle => 'Migración de OTP no compatible';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'Por ahora solo se admiten migraciones de un único elemento. Se recibieron $uriCount';
  }

  @override
  String get otpPromptTitle => 'Autenticación basada en tiempo';

  @override
  String get otpPromptHelperText => 'Introduce la clave basada en tiempo.';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'No se puede mostrar el código: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'Copiar secreto';

  @override
  String get otpEntryLabel => 'Código de un solo uso';

  @override
  String get entryFieldActionRevealField => 'Mostrar campo protegido';

  @override
  String get entryAttachmentOpenActionLabel => 'Abrir';

  @override
  String get entryAttachmentShareActionLabel => 'Compartir';

  @override
  String get entryAttachmentShareSubject => 'Archivo adjunto';

  @override
  String get entryAttachmentSaveActionLabel => 'Guardar en el dispositivo';

  @override
  String get entryAttachmentRemoveActionLabel => 'Quitar';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return '¿Seguro que quieres eliminar $attachmentLabel?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'Renombrar campo';

  @override
  String get removerecentfile => 'Ocultar';

  @override
  String get entryRenameFieldPromptLabel =>
      'Introduce el nuevo nombre del campo';

  @override
  String get promptDialogPasteActionTooltip => 'Pegar desde el portapapeles';

  @override
  String get promptDialogPasteHint =>
      'Sugerencia: si necesitas pegar, prueba el botón de la izquierda ;-)';

  @override
  String get genericErrorDialogTitle => 'Error al realizar la acción';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'Se produjo un error inesperado. $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'Archivo local';

  @override
  String get fileTypePngs => 'Imágenes (png)';

  @override
  String get selectIconDialogAction => 'Seleccionar icono';

  @override
  String get passwordFilterHideDeleted => 'Ocultar entradas eliminadas';

  @override
  String get passwordFilterOnlyDeleted => 'Entradas eliminadas';

  @override
  String changesWithoutSaving(Object fileName) {
    return 'Tienes cambios en \"$fileName\", que no admite la escritura de cambios.';
  }

  @override
  String get changesSaveLocally => 'Guardar localmente';

  @override
  String get databaseRenameInputLabel =>
      'Introduce el nombre de la base de datos';

  @override
  String get databasePath => 'Ruta';

  @override
  String get databaseColor => 'Color';

  @override
  String get databaseColorChoose =>
      'Selecciona un color para distinguir los archivos.';

  @override
  String get databaseAutofill => 'Autocompletado';

  @override
  String get databaseAutofillSubtitle =>
      'Ofrece las entradas de esta base de datos cuando las apps y los sitios web pidan una contraseña.';

  @override
  String get databaseAutofillCopyWarning =>
      'Se conserva una copia cifrada de esta base de datos para el autocompletado hasta que lo desactives o cierres la base de datos.';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'El autocompletado necesita KDBX 4. Actualiza esta base de datos más abajo para usarlo.';

  @override
  String get databaseAutofillSystemHint =>
      'Activa también KeyNest en Ajustes › General › Autorrelleno y contraseñas.';

  @override
  String get databaseKdbxVersion => 'Versión del archivo KDBX';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return 'Actualizar a $versionName';
  }

  @override
  String get databaseKdbxUpgradeSuccessful =>
      'Archivo actualizado y guardado correctamente.';

  @override
  String get databaseReload => 'Recargar y combinar';

  @override
  String progressStatus(Object statusProgress) {
    return 'Estado: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'Combinación finalizada $status';
  }

  @override
  String get closeAndLockFile => 'Cerrar/Bloquear';

  @override
  String get addNewPasswordButtonLabel => 'Añadir contraseña nueva';

  @override
  String get unnamedGroupPlaceholder => '(Sin nombre)';

  @override
  String get editGroupScreenTitle => 'Editar grupo';

  @override
  String get editGroupGroupNameLabel => 'Nombre del grupo';

  @override
  String get files => 'Archivos';

  @override
  String get newGroupDialogTitle => 'Grupo nuevo';

  @override
  String get newGroupDialogInputLabel => 'Nombre del grupo nuevo';

  @override
  String get groupActionShowPasswords => 'Mostrar contraseñas';

  @override
  String get groupActionDelete => 'Eliminar';

  @override
  String get logoutTooltip => 'Cerrar sesión';

  @override
  String get shareCodeInputDialogScan => 'Escanear código QR';

  @override
  String get changeMasterPasswordActionLabel => 'Cambiar contraseña maestra';

  @override
  String get changeMasterPasswordScreenTitle => 'Cambiar contraseña maestra';

  @override
  String get shortcutCopyUsername => 'Copiar usuario';

  @override
  String get shortcutCopyPassword => 'Copiar contraseña';

  @override
  String get shortcutCopyTotp => 'Copiar TOTP';

  @override
  String get shortcutMoveUp => 'Seleccionar la contraseña anterior';

  @override
  String get shortcutMoveDown => 'Seleccionar la contraseña siguiente';

  @override
  String get shortcutGeneratePassword => 'Generar contraseña';

  @override
  String get shortcutCopyUrl => 'Copiar URL';

  @override
  String get shortcutOpenUrl => 'Abrir URL';

  @override
  String get shortcutCancelSearch => 'Cancelar búsqueda';

  @override
  String get shortcutShortcutHelp => 'Ayuda de atajos de teclado';

  @override
  String get shortcutHelpTitle => 'Atajos de teclado';

  @override
  String unexpectedError(String error) {
    return 'Error inesperado: $error';
  }

  @override
  String get scanQrCodeTitle => 'Escanear código QR.';

  @override
  String get unsavedChangesKeptTitle => 'Cambios aún sin escribir';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'KeyNest no pudo escribir tus últimos cambios en $fileName. Se conservan cifrados en este dispositivo y se añadirán la próxima vez que lo abras.';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'Los cambios que no se pudieron guardar antes se añadieron a $fileName.';
  }

  @override
  String get commonOk => 'Aceptar';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonRemove => 'Quitar';

  @override
  String get commonTryAgain => 'Reintentar';

  @override
  String get commonRefresh => 'Actualizar';

  @override
  String get commonSelectAll => 'Seleccionar todo';

  @override
  String get commonDeselectAll => 'Deseleccionar todo';

  @override
  String get commonCreate => 'Crear';

  @override
  String get commonImport => 'Importar';

  @override
  String get commonExport => 'Exportar';

  @override
  String get commonRename => 'Renombrar';

  @override
  String get commonMove => 'Mover';

  @override
  String get commonRestore => 'Restaurar';

  @override
  String get commonUsername => 'Nombre de usuario';

  @override
  String get commonPassword => 'Contraseña';

  @override
  String get commonNotes => 'Notas';

  @override
  String get commonVault => 'Bóveda';

  @override
  String get commonCategory => 'Categoría';

  @override
  String get commonFolder => 'Carpeta';

  @override
  String get vaultManagerBadgeLocal => 'LOCAL';

  @override
  String get vaultManagerBadgeVault => 'BÓVEDA';

  @override
  String get vaultManagerTitle => 'Bóvedas y carpetas';

  @override
  String get vaultManagerSyncAll => 'Sincronizar todas las bóvedas';

  @override
  String get vaultManagerAddOrOpen => 'Añadir / abrir bóveda';

  @override
  String get vaultManagerOpenVaultGroup => 'Bóveda abierta';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'Bóvedas abiertas ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'Mostrar todas las entradas';

  @override
  String get vaultManagerNewVault => 'Bóveda nueva';

  @override
  String get vaultManagerOpenVault => 'Abrir bóveda';

  @override
  String get vaultManagerEmptyTitle => 'No hay ninguna bóveda abierta';

  @override
  String get vaultManagerEmptyMessage =>
      'Abre una base de datos .kdbx existente o crea una nueva bóveda cifrada.';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items elementos',
      one: '1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders carpetas',
      one: '1 carpeta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'Expandir';

  @override
  String get vaultManagerCollapse => 'Contraer';

  @override
  String get vaultManagerVaultOptions => 'Opciones de la bóveda';

  @override
  String get vaultManagerAddRootFolder => 'Añadir carpeta raíz';

  @override
  String get vaultManagerSyncVault => 'Sincronizar bóveda';

  @override
  String get vaultManagerFilterToVault => 'Mostrar solo esta bóveda';

  @override
  String get vaultManagerMoveVault => 'Mover bóveda';

  @override
  String get vaultManagerCloseOrLock => 'Cerrar / bloquear bóveda';

  @override
  String get vaultManagerDisconnectOrRemove => 'Desconectar / quitar bóveda';

  @override
  String get vaultManagerFolders => 'Carpetas';

  @override
  String get vaultManagerNewFolderButton => 'Carpeta nueva';

  @override
  String get vaultManagerNoSubfolders =>
      'No hay subcarpetas. Todas las entradas están en la raíz.';

  @override
  String get vaultManagerViewEntries => 'Ver entradas';

  @override
  String get vaultManagerRestoreFolder => 'Restaurar carpeta';

  @override
  String get vaultManagerPermanentlyDelete => 'Eliminar permanentemente';

  @override
  String get vaultManagerAddSubfolder => 'Añadir subcarpeta';

  @override
  String get vaultManagerMoveFolder => 'Mover carpeta';

  @override
  String get vaultManagerDeleteFolder => 'Eliminar carpeta';

  @override
  String get vaultManagerEmptyTrash => 'Vaciar papelera';

  @override
  String get vaultManagerMoveConfirm =>
      '¿Seguro que quieres mover esta bóveda? El archivo de la bóveda se trasladará al destino seleccionado.';

  @override
  String get vaultManagerMoveChooseNext =>
      'A continuación, elige dónde se debe guardar la bóveda. A partir de entonces, KeyNest usará el archivo nuevo.';

  @override
  String get vaultManagerCurrentLocation => 'Ubicación actual:';

  @override
  String get vaultManagerNewDestination => 'Nuevo destino:';

  @override
  String get vaultManagerChooseLocation => 'Elegir ubicación';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'Solo las bóvedas locales se pueden mover a otra ubicación.';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'No se puede mover la bóveda mientras hay una sincronización en curso. Espera a que termine.';

  @override
  String get vaultManagerMoveSameDestination =>
      'El destino seleccionado es el mismo que la ubicación actual.';

  @override
  String get vaultManagerSelectDestinationFolder =>
      'Seleccionar carpeta de destino';

  @override
  String get vaultManagerFileType => 'Base de datos KeePass (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'El archivo ya existe';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'Ya existe un archivo llamado \"$fileName\" en este destino. ¿Quieres sobrescribirlo?';
  }

  @override
  String get vaultManagerOverwrite => 'Sobrescribir';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'No se pudo seleccionar el destino: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'El archivo de destino no superó la verificación de integridad.';

  @override
  String get vaultManagerMoveNotCreated =>
      'El archivo de destino no se pudo crear o está vacío.';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'El archivo de destino no es un archivo KDBX válido.';

  @override
  String get vaultManagerMoveNoPath =>
      'No hay ninguna ruta de destino disponible.';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'La bóveda se movió a $destination. El archivo antiguo en $source sigue ahí y ya no se usa: elimínalo cuando no lo necesites.';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'La bóveda se movió correctamente a $destination';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'No se pudo mover la bóveda: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'Error';

  @override
  String get vaultManagerCloseTitle => '¿Cerrar bóveda?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return '¿Seguro que quieres bloquear y cerrar \"$vault\"? Los cambios sin guardar se guardarán antes de cerrar.';
  }

  @override
  String get vaultManagerClose => 'Cerrar bóveda';

  @override
  String vaultManagerClosed(String vault) {
    return 'Bóveda $vault cerrada.';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'No se pudo cerrar la bóveda: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => '¿Desconectar bóveda?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return '¿Seguro que quieres desconectar \"$vault\" de KeyNest?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'El archivo original de tu base de datos KDBX en el disco NO se eliminará ni se modificará. Esto solo desconecta y quita la bóveda de KeyNest, de modo que ya no se abrirá ni se recordará en tus bóvedas recientes. Puedes volver a abrirla en cualquier momento con \"Abrir bóveda existente\".';

  @override
  String get vaultManagerDisconnect => 'Desconectar bóveda';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'Bóveda \"$vault\" desconectada. El archivo original sigue a salvo en el disco.';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'No se pudo desconectar la bóveda: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'Carpeta nueva';

  @override
  String get vaultManagerFolderName => 'Nombre de la carpeta';

  @override
  String get vaultManagerFolderNameHint =>
      'p. ej., Trabajo, Banco, Redes sociales';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'No se pudo crear la carpeta: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'Renombrar carpeta';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'No se pudo renombrar la carpeta: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'Carpeta raíz ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'No se pudo mover la carpeta: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => '¿Eliminar carpeta?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return '¿Eliminar la carpeta \"$folder\" y mover su contenido a la papelera?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'No se pudo eliminar la carpeta: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle =>
      '¿Eliminar carpeta permanentemente?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return '¿Eliminar permanentemente la carpeta \"$folder\"?\n\nEsta carpeta se eliminará de forma permanente.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries entradas',
      one: '1 entrada',
    );
    return '¿Eliminar permanentemente la carpeta \"$folder\"?\n\nSe eliminarán de forma permanente esta carpeta y $_temp0.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subcarpetas',
      one: '1 subcarpeta',
    );
    return '¿Eliminar permanentemente la carpeta \"$folder\"?\n\nSe eliminarán de forma permanente esta carpeta y $_temp0.\n\nEsta acción no se puede deshacer.';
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
      other: '$entries entradas',
      one: '1 entrada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subcarpetas',
      one: '1 subcarpeta',
    );
    return '¿Eliminar permanentemente la carpeta \"$folder\"?\n\nSe eliminarán de forma permanente esta carpeta, $_temp0 y $_temp1.\n\nEsta acción no se puede deshacer.';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '\"$folder\" se eliminó permanentemente.';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'No se pudo eliminar permanentemente la carpeta: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '\"$folder\" se restauró en la raíz.';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'No se pudo restaurar la carpeta: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => '¿Vaciar papelera?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      '¿Eliminar permanentemente todas las carpetas y entradas de la papelera? Esta acción no se puede deshacer.';

  @override
  String get vaultManagerTrashEmptied =>
      'La papelera se vació permanentemente.';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'No se pudo vaciar la papelera: $error';
  }

  @override
  String get vaultManagerAddTitle => 'Añadir bóveda KDBX';

  @override
  String get vaultManagerCreateNew => 'Crear bóveda nueva';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'Configura una nueva base de datos KDBX cifrada con una contraseña maestra';

  @override
  String get vaultManagerOpenExisting => 'Abrir bóveda existente';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'Elige un archivo .kdbx de tu dispositivo y desbloquéalo con la contraseña maestra';

  @override
  String get vaultManagerUnnamedFile => 'base de datos';

  @override
  String get vaultManagerEmptyFileTitle => 'Archivo vacío';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'El archivo seleccionado \"$fileName\" está vacío (0 bytes).';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'Archivo no válido';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'El archivo \"$fileName\" no es una base de datos KeePass (.kdbx) válida.';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'El archivo seleccionado no es una base de datos KeePass (.kdbx) válida.';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'La bóveda \"$vault\" ya está abierta.';
  }

  @override
  String get vaultManagerCreateTitle => 'Crear bóveda KDBX';

  @override
  String get vaultManagerVaultName => 'Nombre de la bóveda';

  @override
  String get vaultManagerVaultNameMissing =>
      'Introduce un nombre para la bóveda';

  @override
  String get vaultManagerPasswordMissing => 'Introduce una contraseña maestra';

  @override
  String get vaultManagerPasswordTooShort =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get vaultManagerConfirmPassword => 'Confirmar contraseña maestra';

  @override
  String get vaultManagerPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get vaultManagerBiometricDetail =>
      'Desbloquea esta bóveda rápidamente con biometría';

  @override
  String get vaultManagerSaveLocation => 'Ubicación de guardado';

  @override
  String get vaultManagerAppStorageDefault =>
      'Almacenamiento de la app (predeterminado)';

  @override
  String get vaultManagerResetLocation => 'Restablecer';

  @override
  String get vaultManagerChangeLocation => 'Cambiar ubicación';

  @override
  String get vaultManagerCustomLocation => 'Elegir otra ubicación';

  @override
  String get vaultManagerCreateFootnote =>
      'Se crea un archivo KDBX 100 % estándar con cifrado Argon2/AES, compatible con todas las aplicaciones KeePass.';

  @override
  String get vaultManagerCreate => 'Crear bóveda';

  @override
  String vaultManagerCreated(String fileName) {
    return '¡Bóveda \"$fileName\" creada y abierta!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'Error al crear';

  @override
  String get vaultManagerNameTaken =>
      'Ya existe una bóveda con este nombre. Elige otro nombre u otra ubicación.';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'No se pudo crear la bóveda: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'Documentos de KeyNest';

  @override
  String get cloudBrowserKeyNestStorage => 'Almacenamiento de KeyNest';

  @override
  String get cloudBrowserDocuments => 'Documentos';

  @override
  String get cloudBrowserAppStorage => 'Almacenamiento de la app';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'No se pudo seleccionar la carpeta: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => '¿Eliminar bóveda de la nube?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return '¿Seguro que quieres eliminar permanentemente \"$vault\" de $provider?';
  }

  @override
  String get cloudBrowserVaultLabel => 'Bóveda:';

  @override
  String get cloudBrowserSizeLabel => 'Tamaño:';

  @override
  String get cloudBrowserLocationLabel => 'Ubicación:';

  @override
  String get cloudBrowserDeleteWarning =>
      'ADVERTENCIA: esta acción elimina el archivo de la bóveda directamente de tu almacenamiento en la nube. Según tu proveedor, puede ser irreversible o imposible de recuperar desde KeyNest.';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'Nota: esta bóveda está abierta actualmente en KeyNest. Si la eliminas, la sesión activa se cerrará y se desvinculará de forma segura.';

  @override
  String get cloudBrowserDeleteFromCloud => 'Eliminar de la nube';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '\"$vault\" se eliminó correctamente de $provider.';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '\"$vault\" se eliminó correctamente de $provider. Se desactivó la sincronización de la bóveda local vinculada.';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'No se pudo eliminar la bóveda: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle =>
      '¿Eliminar bóvedas seleccionadas?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas',
      one: '1 bóveda',
    );
    return '¿Seguro que quieres eliminar permanentemente $_temp0 de $provider?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'ADVERTENCIA: esta acción elimina los archivos directamente de tu almacenamiento en la nube. Esta operación no se puede deshacer desde KeyNest.';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se eliminaron correctamente $count bóvedas',
      one: 'Se eliminó correctamente 1 bóveda',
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
      other: 'Se eliminaron correctamente $count bóvedas',
      one: 'Se eliminó correctamente 1 bóveda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: '$detached bóvedas locales vinculadas',
      one: '1 bóveda local vinculada',
    );
    return '$_temp0 de $provider. Se desactivó la sincronización de $_temp1.';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'No se pudieron eliminar las bóvedas: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'Importar a local';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas',
      one: '1 bóveda',
    );
    return '¿Importar $_temp0 al almacenamiento local? Las bóvedas originales de la nube no se modificarán ni se eliminarán.';
  }

  @override
  String get cloudBrowserDestinationLabel => 'Carpeta de destino:';

  @override
  String get cloudBrowserChangeDestination => 'Cambiar';

  @override
  String get cloudBrowserStartImport => 'Iniciar importación';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'Autoriza el acceso a la carpeta de destino.';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'No se puede acceder a la carpeta de destino: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'El archivo descargado \"$fileName\" no es una bóveda KDBX cifrada válida.';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'El archivo ya existe';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return 'Ya existe una bóveda local llamada \"$fileName\" en \"$destination\". ¿Quieres sobrescribirla o guardar con otro nombre?';
  }

  @override
  String get cloudBrowserKeepBoth => 'Conservar ambas (renombrar)';

  @override
  String get cloudBrowserOverwrite => 'Sobrescribir';

  @override
  String get cloudBrowserNothingImported => 'No se importó nada.';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count bóvedas',
      one: 'Se importó 1 bóveda',
    );
    return '$_temp0 a $destination.';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'No se pudo importar la bóveda: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return 'Explorar $provider';
  }

  @override
  String get cloudBrowserDeleteSelected => 'Eliminar selección de la nube';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return 'No se pudieron cargar las bóvedas de $provider: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'Bóvedas disponibles ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle =>
      'No se encontraron archivos de bóveda .kdbx';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return 'Crea o sube bóvedas a la carpeta \"KeyNest\" en $provider.';
  }

  @override
  String get cloudBrowserInfoTitle =>
      'Almacenamiento y portabilidad de bóvedas';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• Abrir en KeyNest: abre la bóveda directamente desde $provider. Los cambios se sincronizan automáticamente.\n• Importar a local: descarga una copia .kdbx independiente y cifrada en el almacenamiento de tu dispositivo.';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'Abrir en KeyNest';

  @override
  String cloudBrowserSize(String size) {
    return 'Tamaño: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'Modificado: $date';
  }

  @override
  String get cloudBrowserLinked => 'Vinculada / abierta';

  @override
  String get cloudManagementDisconnectTitle => '¿Desconectar cuenta?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return '¿Seguro que quieres desconectar $provider? Tus bóvedas locales permanecerán completamente intactas.';
  }

  @override
  String get cloudManagementDisconnect => 'Desconectar';

  @override
  String get cloudManagementNothingToSync =>
      'No hay bóvedas abiertas para sincronizar.';

  @override
  String get cloudManagementNoneChecked =>
      'No hay ninguna bóveda marcada para sincronizar. Marca al menos una bóveda más abajo.';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se sincronizaron correctamente $count bóvedas',
      one: 'Se sincronizó correctamente 1 bóveda',
    );
    return '$_temp0.';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'Sincronización completada: $succeeded correctas, $failed con errores.';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'Error de sincronización: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return 'Sincronización con $provider';
  }

  @override
  String get cloudManagementBrowse => 'Explorar bóvedas en la nube';

  @override
  String get cloudManagementConnected => 'Conectado';

  @override
  String cloudManagementFolder(String folder) {
    return 'Carpeta: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'Sincronización por bóveda';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'Selecciona las bóvedas que quieres sincronizar con tu cuenta de $provider. Las bóvedas sin marcar nunca se subirán.';
  }

  @override
  String get cloudManagementEmptyTitle => 'No hay ninguna bóveda abierta.';

  @override
  String get cloudManagementEmptyMessage =>
      'Abre o importa una bóveda en KeyNest para configurar su sincronización en la nube.';

  @override
  String get cloudManagementSyncing => 'Sincronizando...';

  @override
  String get cloudManagementSyncSelected => 'Sincronizar bóvedas seleccionadas';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'Sincronizada: $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'Sincronizada';

  @override
  String get cloudManagementConflict => 'Conflicto';

  @override
  String get cloudManagementSyncFailed => 'Error de sincronización';

  @override
  String get cloudManagementConfigured => 'Configurada para sincronizar';

  @override
  String get cloudManagementSyncDisabled => 'Sincronización desactivada';

  @override
  String get cloudManagementCloudVault => 'Bóveda en la nube';

  @override
  String get cloudManagementSyncNow => 'Sincronizar esta bóveda ahora';

  @override
  String get cloudManagementSynchronized => 'Sincronizada.';

  @override
  String get cloudConnectFieldsMissing =>
      'Rellena todos los campos del servidor y de inicio de sesión.';

  @override
  String cloudConnectFailed(Object error) {
    return 'Error de conexión: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'La conexión con la nube no está configurada correctamente. Contacta con el administrador de la app.';

  @override
  String get cloudConnectDropboxOpened =>
      'Dropbox se abrió en tu navegador. Inicia sesión y toca \"Permitir\". Dropbox mostrará un código de autorización en la pantalla.';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'No se pudo abrir el navegador para la autorización de Dropbox: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'Se canceló la autorización de Dropbox: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return '¡Conexión con $provider establecida correctamente!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Error de autorización de Dropbox: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'El código de autorización caducó o no es válido. Haz clic en \"Conectar con Dropbox\" para obtener un código nuevo.';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'Introduce tu token de acceso de Dropbox.';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Error de autenticación de Dropbox: $error';
  }

  @override
  String get cloudConnectGoogleCancelled =>
      'Se canceló el inicio de sesión con Google.';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Error de configuración de Google Cloud (Developer Error 10). El nombre del paquete de Android ($packageName) y la huella digital de firma SHA-1 deben añadirse a tu cliente OAuth en Google Cloud Console.';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Error de inicio de sesión con Google (12500). Comprueba que la pantalla de consentimiento de OAuth esté configurada y que se hayan añadido usuarios de prueba en Google Cloud Console.';

  @override
  String get cloudConnectGoogleDisconnected =>
      'La cuenta de Google Drive se desconectó correctamente. Las bóvedas locales se conservan.';

  @override
  String get cloudConnectDropboxDisconnected =>
      'La cuenta de Dropbox se desconectó correctamente.';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return 'No se pudo desconectar $provider: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return 'Conectar $provider';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Sincroniza tu bóveda con Nextcloud, ownCloud o un servidor WebDAV propio';

  @override
  String get cloudConnectDropboxSubtitle =>
      'Sincroniza tu bóveda de contraseñas con tu cuenta de Dropbox';

  @override
  String get cloudConnectGoogleSubtitle =>
      'Guarda y sincroniza bases de datos de contraseñas directamente en Google Drive';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return 'Configura la sincronización en la nube con $provider';
  }

  @override
  String get cloudConnectWebDavUrl => 'URL del servidor WebDAV';

  @override
  String get cloudConnectWebDavUser => 'Usuario / correo electrónico';

  @override
  String get cloudConnectWebDavPassword =>
      'Contraseña / contraseña de aplicación';

  @override
  String get cloudConnectShowPassword => 'Mostrar contraseña';

  @override
  String get cloudConnectHidePassword => 'Ocultar contraseña';

  @override
  String get cloudConnectWebDavButton => 'Conectar y verificar WebDAV';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (navegador)';

  @override
  String get cloudConnectDropboxModeToken => 'Token de acceso';

  @override
  String get cloudConnectDropboxInfoTitle => 'Autorización OAuth 2.0 PKCE';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'Conecta tu cuenta de Dropbox de forma segura para sincronizar tus bóvedas KDBX cifradas. KeyNest abre Dropbox en tu navegador, donde inicias sesión y concedes el acceso.';

  @override
  String get cloudConnectDropboxButton => 'Conectar con Dropbox';

  @override
  String get cloudConnectDropboxStepsTitle => 'Dropbox abierto en el navegador';

  @override
  String get cloudConnectDropboxSteps =>
      '1. En tu navegador, inicia sesión y toca \"Permitir\".\n2. Dropbox mostrará un código de autorización en la pantalla.\n3. Copia el código y pégalo abajo para completar la conexión:';

  @override
  String get cloudConnectDropboxCode => 'Código de autorización de Dropbox';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Pega el código de autorización de Dropbox...';

  @override
  String get cloudConnectPaste => 'Pegar desde el portapapeles';

  @override
  String get cloudConnectReopenBrowser => 'Volver a abrir el navegador';

  @override
  String get cloudConnectStartOver => 'Cancelar / empezar de nuevo';

  @override
  String get cloudConnectComplete => 'Completar conexión';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'Genera un token de acceso en la consola para desarrolladores de Dropbox (App Console -> Permissions -> Generate Token).';

  @override
  String get cloudConnectDropboxToken => 'Token de acceso de Dropbox';

  @override
  String get cloudConnectShowToken => 'Mostrar token';

  @override
  String get cloudConnectHideToken => 'Ocultar token';

  @override
  String get cloudConnectDropboxConsole => 'Abrir Dropbox App Console';

  @override
  String get cloudConnectDropboxTokenButton => 'Conectar con token de acceso';

  @override
  String get cloudConnectGoogleInfoTitle => 'Sincronización con Google Drive';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'Conecta tu cuenta de Google Drive para guardar y sincronizar de forma segura tus bóvedas de contraseñas cifradas entre dispositivos. Al tocar Conectar se abrirá la pantalla oficial de inicio de sesión de Google para conceder el acceso.';

  @override
  String cloudConnectConnectedTo(String provider) {
    return 'Conectado a $provider';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'Ubicación de almacenamiento: $folder en $provider';
  }

  @override
  String get cloudConnectReady => 'Listo para sincronizar bóvedas';

  @override
  String get cloudConnectDisconnect => 'Desconectar';

  @override
  String get cloudConnectManagementTitle => 'Gestión de bóvedas';

  @override
  String get cloudConnectManageSync => 'Gestionar sincronización de bóvedas';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'Elige qué bóvedas se sincronizan y sincroniza manualmente';

  @override
  String get cloudConnectBrowse => 'Explorar e importar bóvedas de la nube';

  @override
  String get cloudConnectBrowseSubtitle =>
      'Consulta e importa archivos KDBX guardados en tu nube';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'Al día: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'Sin sincronizar: $vaults';
  }

  @override
  String get selectFileIntro =>
      'Abre una bóveda KeePass (.kdbx) o crea una nueva.';

  @override
  String get selectFileOnComputer => 'En este equipo';

  @override
  String get selectFileOnDevice => 'En este dispositivo';

  @override
  String get selectFileOpenComputerSubtitle =>
      'Un archivo .kdbx de este equipo';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'Un archivo .kdbx del almacenamiento del teléfono o de documentos';

  @override
  String get selectFileCreateComputerSubtitle =>
      'Una nueva base de datos cifrada en tu equipo';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'Una nueva base de datos cifrada en tu dispositivo';

  @override
  String get selectFileCloudStorage => 'Almacenamiento en la nube';

  @override
  String get selectFileRecentVaults => 'Bóvedas recientes';

  @override
  String get selectFileVaultOptions => 'Opciones de la bóveda';

  @override
  String get selectFileFileType => 'Bases de datos KeePass (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'base de datos';

  @override
  String get selectFileEmptyTitle => 'Archivo vacío';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'El archivo seleccionado \"$fileName\" está vacío (0 bytes). Selecciona un archivo KeePass (.kdbx) válido.';
  }

  @override
  String get selectFileIncompleteTitle => 'Archivo incompleto / dañado';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'El archivo seleccionado \"$fileName\" contiene datos provisionales de una creación o un guardado incompletos. Selecciona un archivo .kdbx válido o crea una nueva base de datos.';
  }

  @override
  String get selectFileInvalidTitle => 'Archivo KeePass no válido';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'El archivo \"$fileName\" no tiene una estructura de cabecera KeePass válida. Comprueba que sea un archivo de base de datos .kdbx auténtico.';
  }

  @override
  String get selectFilePickerErrorTitle => 'Error al abrir el archivo';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'No se pudo acceder al archivo seleccionado: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'El archivo de clave \"$fileName\" está dañado o no es válido. Busca y selecciona el archivo correcto.';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'La bóveda está configurada con el archivo de clave \"$fileName\". Búscalo y selecciónalo.';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'Esta bóveda está protegida con el archivo de clave \"$fileName\". Busca y selecciona el archivo de clave para desbloquearla.';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'Archivo de clave no válido';

  @override
  String get credentialsDeselectKeyFile => 'Deseleccionar archivo de clave';

  @override
  String get credentialsInvalidPassword =>
      'La contraseña maestra no es válida o falta el archivo de clave. Si esta bóveda requiere un archivo de clave, selecciónalo abajo.';

  @override
  String get credentialsDecryptionFailed =>
      'Error de descifrado. La contraseña maestra o el archivo de clave no son correctos.';

  @override
  String get credentialsAlreadyOpenTitle => 'La bóveda ya está abierta';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'La base de datos \"$vault\" ya está abierta en KeyNest.';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'La actualización a KDBX 4 (Argon2) es irreversible y los clientes antiguos de KDBX 3 no podrán abrir esta base de datos. ¿Continuar?';

  @override
  String get createFilePasswordFirst =>
      'Introduce una contraseña maestra antes de elegir la ubicación del archivo.';

  @override
  String get createFileConfirmFirst =>
      'Confirma tu contraseña maestra para que ambos campos coincidan.';

  @override
  String get createFileConfirmPassword => 'Confirmar contraseña maestra';

  @override
  String get createFileConfirmPasswordMissing =>
      'Confirma tu contraseña maestra.';

  @override
  String get createFilePasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get createFileLocationTitle => 'Dónde guardarla';

  @override
  String get createFileThisComputer => 'Este equipo';

  @override
  String get createFilePhoneFolder => 'Carpeta del teléfono';

  @override
  String createFileSelectedPath(String path) {
    return 'Seleccionado: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'Documentos, Escritorio o cualquier carpeta que elijas';

  @override
  String get createFilePhoneSubtitle =>
      'Almacenamiento del teléfono, Documentos o tarjeta SD';

  @override
  String get createFilePathLabel => 'Ruta de carpeta o nombre de archivo';

  @override
  String get createFilePathHint => 'Introduce la ruta de la carpeta...';

  @override
  String get createFileBrowsePicker => 'Explorar con el selector del sistema';

  @override
  String get createFileDocuments => 'Documentos';

  @override
  String get createFilePhoneStorage => 'Almacenamiento del teléfono';

  @override
  String get createFileBrowseFilesystem => 'Explorar sistema de archivos';

  @override
  String get createFileAppStorage => 'Almacenamiento de la app';

  @override
  String get createFileAppStorageSubtitle =>
      'Se guarda dentro de KeyNest, oculto a los gestores de archivos';

  @override
  String get createFileCloudStorage => 'Almacenamiento en la nube';

  @override
  String createFileCloudTarget(String destination) {
    return 'Destino: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud o WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (conectar)';
  }

  @override
  String get createFilePathMissing =>
      'Selecciona o introduce una ruta de archivo válida.';

  @override
  String get createFileCloudTargetMissing =>
      'Selecciona un destino de almacenamiento en la nube.';

  @override
  String get lockedScreenUnlockFailed =>
      'No se pudo desbloquear KeyNest. Inténtalo de nuevo o introduce tu contraseña maestra.';

  @override
  String get lockedScreenBiometricFailed =>
      'La autenticación biométrica se canceló o falló.';

  @override
  String get lockedScreenTitle => 'KeyNest está bloqueado';

  @override
  String get lockedScreenMessage =>
      'Desbloquea para ver tus contraseñas y elementos.';

  @override
  String get lockedScreenUnlockBiometrics => 'Desbloquear con biometría';

  @override
  String get lockedScreenEnterPassword => 'Introducir contraseña maestra';

  @override
  String get lockedScreenOpenOther => 'Abrir otra bóveda';

  @override
  String get cloudStorageBrowseFolders => 'Explorar carpetas';

  @override
  String get cloudStorageSearchFiles => 'Buscar archivos';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return 'No se pudieron cargar los archivos de $provider. Comprueba tu conexión e inténtalo de nuevo.\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'Seguridad';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'Cambia la contraseña maestra de las bóvedas abiertas';

  @override
  String get preferencesLockAllSubtitle =>
      'Bloquea y protege al instante todas las bóvedas abiertas';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      '¿Seguro que quieres borrar las credenciales de desbloqueo rápido y cerrar todas las bóvedas abiertas?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'Desactivado de forma predeterminada por seguridad';

  @override
  String get preferencesVaultStorageHeader => 'Bóveda y almacenamiento';

  @override
  String get preferencesManageVaultsTitle => 'Gestionar bóvedas y carpetas';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas activas',
      one: '1 bóveda activa',
    );
    return '$_temp0 • Organiza la jerarquía';
  }

  @override
  String get preferencesVaultMergeHeader => 'Combinar bóvedas';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'Combina entradas y jerarquías de carpetas de varias bóvedas abiertas';

  @override
  String get preferencesCloudHeader => 'Tu propia nube';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Sincroniza fácilmente las bases de datos de tus bóvedas con Google Drive';

  @override
  String get preferencesDropboxSubtitle =>
      'Conecta y sincroniza con tu cuenta de Dropbox';

  @override
  String get preferencesWebDavSubtitle =>
      'Conecta Nextcloud, ownCloud o un servidor WebDAV propio';

  @override
  String get preferencesSyncOpenVaultsTitle =>
      'Sincronizar bóvedas abiertas ahora';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'Sincronizando las bóvedas abiertas con el almacenamiento, espera…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'Fuerza la sincronización del almacenamiento remoto en la nube con la caché local';

  @override
  String get preferencesAutoLockHeader => 'Seguridad y bloqueo automático';

  @override
  String get preferencesAutoLockTitle => 'Bloqueo automático';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'Tiempo de espera: $duration';
  }

  @override
  String get preferencesClipboardClearTitle =>
      'Borrado automático del portapapeles';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'Borrar los secretos copiados después de: $duration';
  }

  @override
  String get preferencesDataHeader => 'Datos';

  @override
  String get preferencesImportExportSubtitle =>
      'Exporta KDBX, CSV, JSON • Importa Bitwarden, LastPass, CSV';

  @override
  String get preferencesVaultHealthTitle => 'Resumen del estado de la bóveda';

  @override
  String get preferencesVaultHealthSubtitle =>
      'Revisa contraseñas débiles, duplicados, 2FA y caducidad de tarjetas';

  @override
  String get preferencesDuplicatesTitle => 'Buscar y limpiar duplicados';

  @override
  String get preferencesDuplicatesSubtitle =>
      'Busca inicios de sesión, sitios web y nombres de usuario coincidentes';

  @override
  String get preferencesCategoriesTitle => 'Gestionar categorías';

  @override
  String get preferencesCategoriesSubtitle =>
      'Etiquetas, colores y organización personalizados';

  @override
  String get preferencesRecentlyDeletedTitle => 'Eliminados recientemente';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'Papelera • Restaura o elimina definitivamente elementos';

  @override
  String get preferencesToolsHeader => 'Herramientas';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'Genera contraseñas y frases de contraseña seguras';

  @override
  String get preferencesAppearanceHeader => 'Apariencia';

  @override
  String get preferencesWebsiteIconsTitle => 'Obtener iconos de sitios web';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'Si está activado, solicita los iconos de los sitios web a servicios externos (Google, DuckDuckGo) usando los nombres de dominio del campo $fieldName.';
  }

  @override
  String get preferencesAboutTitle => 'Gestor de contraseñas KeyNest';

  @override
  String get preferencesAboutSubtitle => 'Ayuda, información y contacto';

  @override
  String get preferencesAutoLockImmediate =>
      'Inmediato al pasar a segundo plano';

  @override
  String get preferencesNever => 'Nunca';

  @override
  String get preferencesNeverNotRecommended => 'Nunca (no recomendado)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos (recomendado)',
      one: '1 minuto (recomendado)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos (recomendado)',
      one: '1 segundo (recomendado)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'Bloquea la base de datos cuando KeyNest pasa a segundo plano.';

  @override
  String get preferencesClipboardClearMessage =>
      'Borra automáticamente del portapapeles las credenciales confidenciales después de copiarlas.';

  @override
  String get preferencesCloudConnected => 'Conectado';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'Conectado y listo para sincronizar';

  @override
  String preferencesCloudConfigure(String provider) {
    return 'Configurar $provider';
  }

  @override
  String preferencesCloudDisconnect(String provider) {
    return 'Desconectar $provider';
  }

  @override
  String preferencesCloudDisconnectConfirm(String provider) {
    return '¿Seguro que quieres desconectar $provider? Los archivos de tus bóvedas locales no se eliminarán.';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return 'Desconectado de $provider. Tu bóveda local no se eliminó.';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return '¡Conexión con $provider establecida correctamente!';
  }

  @override
  String get preferencesCloudConnect => 'Conectar';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'Sincronizar bóveda con $provider';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return 'Restaurar desde copia de seguridad de $provider';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return 'Copias de seguridad de $provider (últimas 5)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return 'Desbloquea o abre tu bóveda antes de sincronizar con $provider.';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return 'Sincronizando con $provider...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'Todavía no se ha creado ninguna copia de seguridad local. Las copias se crean automáticamente antes de cada sincronización con $provider (se conservan las últimas 5).';
  }

  @override
  String get preferencesNoBackupsTitle =>
      'No hay copias de seguridad disponibles';

  @override
  String get preferencesCloudSyncHint =>
      'Toca para sincronizar ahora la bóveda abierta';

  @override
  String get preferencesCloudSyncNow => 'Sincronizar ahora';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'Consulta y restaura las últimas 5 copias de seguridad automáticas previas a la sincronización';

  @override
  String get preferencesNoOpenVaultsTitle => 'No hay bóvedas abiertas';

  @override
  String get preferencesSyncCompleted => 'Sincronización completada.';

  @override
  String get preferencesSyncFailed => 'Error de sincronización.';

  @override
  String preferencesSyncError(String error) {
    return 'Error de sincronización: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'Error de sincronización: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'Se guarda una instantánea automáticamente antes de cada sincronización.';

  @override
  String get preferencesBackupVaultNotOpen => 'Abre su bóveda para restaurarla';

  @override
  String get preferencesRestoreBackupTitle => 'Restaurar copia de seguridad';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return 'Todo el contenido de \"$vault\" se reemplazará por el de $backup. El estado actual se conserva como una nueva copia de seguridad.';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '\"$vault\" se restauró desde la copia de seguridad';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'No se cambió nada. $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'No se cambió nada. No se pudo restaurar la copia de seguridad: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'No hay bóvedas desbloqueadas ni abiertas para sincronizar. Primero abre o desbloquea tu base de datos y después usa esta opción para sincronizar.';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: cambios del almacenamiento combinados';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: al día';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: error ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return '¡Todas las bóvedas abiertas ($count) se sincronizaron correctamente!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'Sincronización completada con problemas:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      '¿Borrar almacenamiento biométrico?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'Se bloquearán todas las bóvedas y necesitarás la contraseña maestra para volver a abrirlas.';

  @override
  String aboutBrowserError(String url) {
    return 'No se pudo abrir el navegador. Enlace copiado: $url';
  }

  @override
  String get aboutTitle => 'Acerca de KeyNest';

  @override
  String get aboutRefreshTooltip => 'Actualizar información del repositorio';

  @override
  String get aboutRateLimitTitle => 'Límite de solicitudes de la API de GitHub';

  @override
  String get aboutRateLimitMessage =>
      'Se muestran los datos del repositorio guardados en caché. El límite se restablecerá en breve.';

  @override
  String get aboutOfflineTitle => 'Sin conexión / vista en caché';

  @override
  String get aboutFooter =>
      'KeyNest • Gestor de contraseñas KeePass seguro\nArquitectura de conocimiento cero';

  @override
  String get aboutDescription =>
      'Gestor de contraseñas gratuito, de código abierto y multiplataforma, basado en el formato KDBX de KeePass.';

  @override
  String get aboutProjectHeader => 'Información del proyecto';

  @override
  String get aboutRepositoryTitle => 'Repositorio de GitHub';

  @override
  String get aboutUserGuideTitle => 'Guía del usuario y documentación';

  @override
  String get aboutUserGuideSubtitle => 'Lee el manual oficial';

  @override
  String get aboutIssuesTitle => 'Seguimiento de incidencias';

  @override
  String get aboutIssuesSubtitle => 'Informa de errores y solicita funciones';

  @override
  String get aboutContributingTitle => 'Guía de contribución';

  @override
  String get aboutContributingSubtitle => 'Descubre cómo contribuir a KeyNest';

  @override
  String get aboutReleaseHeader => 'Última versión';

  @override
  String get aboutReleaseNoDescription =>
      'Las notas de la versión en GitHub describen los cambios.';

  @override
  String get aboutReleaseNotes => 'Notas de la versión';

  @override
  String get aboutReleaseApk => 'Archivo APK';

  @override
  String get aboutLicensesHeader => 'Licencias de código abierto';

  @override
  String get aboutProjectLicenseTitle => 'Licencia del proyecto';

  @override
  String get aboutPrivacyTitle => 'Política de privacidad';

  @override
  String get aboutPrivacySubtitle =>
      'Qué guarda KeyNest y qué sale de tu dispositivo';

  @override
  String get aboutDependencyLicensesTitle =>
      'Licencias de dependencias de terceros';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'Consulta las licencias de los paquetes de código abierto incluidos';

  @override
  String get aboutSupportHeader => 'Ayuda y contacto';

  @override
  String get aboutEmailSupportTitle => 'Escribir al soporte de KeyNest';

  @override
  String get aboutSendLogsTitle => 'Enviar registros de diagnóstico';

  @override
  String get aboutSendLogsSubtitle =>
      'Prepara y comparte información de diagnóstico de forma segura';

  @override
  String get aboutLoading =>
      'Cargando los datos del proyecto KeyNest desde GitHub...';

  @override
  String get appBarMenuThemeSelection => 'Selección de tema';

  @override
  String get appBarMenuLightTheme => 'Tema claro';

  @override
  String get appBarMenuDarkTheme => 'Tema oscuro';

  @override
  String get appBarMenuSendLogs => 'Enviar registros';

  @override
  String get importExportTitle => 'Importar y exportar';

  @override
  String get appBarMenuVaultHealth => 'Estado de la bóveda';

  @override
  String get appBarMenuFindDuplicates => 'Buscar duplicados';

  @override
  String get appBarMenuSyncOpenVaults => 'Sincronizar bóvedas abiertas';

  @override
  String get appBarMenuSendLogsSubtitle => 'Comparte registros de diagnóstico';

  @override
  String get importExportNoVaultForImport =>
      'Desbloquea o abre una bóveda antes de importar.';

  @override
  String get importExportVaultUnavailable =>
      'La bóveda seleccionada ya no está disponible.';

  @override
  String get importExportTrashSelected =>
      'No se puede importar a la papelera. Selecciona una carpeta activa.';

  @override
  String get importExportNoVaultForExport =>
      'No hay ninguna bóveda activa abierta para exportar.';

  @override
  String get importExportExportingKdbx =>
      'Cifrando y exportando la bóveda KDBX...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '¡Copia de seguridad KDBX cifrada exportada correctamente ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'Error al exportar';

  @override
  String get importExportExportingCsv => 'Exportando contraseñas a CSV...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se exportaron $count credenciales',
      one: 'Se exportó 1 credencial',
    );
    return '$_temp0 a CSV.';
  }

  @override
  String get importExportExportingJson => 'Exportando contraseñas a JSON...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se exportaron $count credenciales',
      one: 'Se exportó 1 credencial',
    );
    return '$_temp0 a JSON.';
  }

  @override
  String get importExportFileTypeKdbx => 'Base de datos KeePass';

  @override
  String importExportCredentialsTitle(String fileName) {
    return 'Introduce las credenciales de $fileName';
  }

  @override
  String get importExportImportingKdbx => 'Descifrando e importando KDBX...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se combinaron correctamente $count entradas',
      one: 'Se combinó correctamente 1 entrada',
    );
    return '¡$_temp0 desde KDBX!';
  }

  @override
  String get importExportImportFailed => 'Error al importar';

  @override
  String importExportImportError(String error) {
    return 'Error de importación: $error';
  }

  @override
  String get importExportFileTypeCsv => 'Archivo CSV o de texto';

  @override
  String get importExportReadingCsv => 'Leyendo el archivo CSV...';

  @override
  String get importExportCsvEmpty =>
      'El archivo CSV está vacío o no tiene encabezados.';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron correctamente $count credenciales',
      one: 'Se importó correctamente 1 credencial',
    );
    return '¡$_temp0!';
  }

  @override
  String get importExportJsonDocument => 'Documento JSON';

  @override
  String get importExportImportingJson =>
      'Importando credenciales desde JSON...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count credenciales',
      one: 'Se importó 1 credencial',
    );
    return '¡$_temp0 desde JSON!';
  }

  @override
  String get importExportCredentialsMessage =>
      'Introduce la contraseña maestra y/o selecciona el archivo de clave:';

  @override
  String get importExportNoKeyFile => 'Ningún archivo de clave seleccionado';

  @override
  String get importExportKeyFileSelected => 'Archivo de clave seleccionado';

  @override
  String get importExportRemoveKeyFile => 'Quitar archivo de clave';

  @override
  String get importExportInvalidKeyFile => 'Archivo de clave no válido';

  @override
  String get importExportFileTypeKeyFiles =>
      'Archivos de clave (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'Examinar';

  @override
  String get importExportUnlockAndMerge => 'Desbloquear y combinar';

  @override
  String get importExportExportKdbxTitle => 'Exportar KeePass (.kdbx)';

  @override
  String get importExportBadgeEncrypted => 'CIFRADO';

  @override
  String get importExportExportKdbxSubtitle =>
      'Una copia KDBX 4.0 protegida con una contraseña maestra. La opción segura para copias de seguridad.';

  @override
  String get importExportExportKdbx => 'Exportar KDBX';

  @override
  String get importExportExportCsvTitle => 'Exportar hoja de cálculo CSV';

  @override
  String get importExportBadgeUnencrypted => 'SIN CIFRAR';

  @override
  String get importExportExportCsvSubtitle =>
      'Títulos, usuarios, contraseñas, URLs y secretos TOTP como texto sin cifrar.';

  @override
  String get importExportExportCsv => 'Exportar CSV';

  @override
  String get importExportExportJsonTitle => 'Exportar documento JSON';

  @override
  String get importExportExportJsonSubtitle =>
      'Todos los campos de las entradas y atributos personalizados como texto sin cifrar.';

  @override
  String get importExportExportJson => 'Exportar JSON';

  @override
  String get importExportImportKdbxTitle => 'Base de datos KeePass (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'Combina las entradas de otra bóveda KeePass 3.x / 4.x con tu base de datos actual.';

  @override
  String get importExportSelectKdbx => 'Seleccionar .kdbx';

  @override
  String get importExportImportCsvTitle => 'Hoja de cálculo CSV (.csv)';

  @override
  String get importExportBadgeUnified => 'IMPORTACIÓN UNIFICADA';

  @override
  String get importExportImportCsvSubtitle =>
      'Importa credenciales de Bitwarden, LastPass o cualquier CSV con la importación rápida o la asignación personalizada de campos.';

  @override
  String get importExportImportCsv => 'Importar CSV';

  @override
  String get importExportImportJsonSubtitle =>
      'Importa credenciales de archivos JSON exportados por KeyNest o Bitwarden.';

  @override
  String get importExportImportJson => 'Importar JSON';

  @override
  String get importExportProcessing => 'Procesando...';

  @override
  String get csvImportVaultUnavailable =>
      'La bóveda seleccionada ya no está disponible.';

  @override
  String get csvImportFailed => 'Error al importar.';

  @override
  String get importExportRootFolder => 'Raíz';

  @override
  String get csvImportTitle => 'Importar hoja de cálculo CSV';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'Importando y cifrando entradas...';

  @override
  String get csvImportDestination => 'Bóveda de destino';

  @override
  String get csvImportChangeDestination => 'Cambiar';

  @override
  String get csvImportModeQuick => 'Importación rápida';

  @override
  String get csvImportModeCustom => 'Asignación personalizada';

  @override
  String get csvImportModeQuickHint =>
      'La importación rápida detecta automáticamente los encabezados de Bitwarden, LastPass, KeePass y tablas CSV genéricas.';

  @override
  String get csvImportSwitchToCustom =>
      'Cambia a la asignación personalizada para elegir las columnas tú mismo.';

  @override
  String csvImportDetectedColumns(int count) {
    return 'Columnas detectadas ($count)';
  }

  @override
  String get csvImportCustomize => 'Personalizar asignación de columnas →';

  @override
  String get csvImportModeCustomHint =>
      'Asigna manualmente cada columna a cualquier campo de KeyNest o crea un campo personalizado. Tus selecciones manuales tienen prioridad sobre los nombres originales de las columnas.';

  @override
  String csvImportColumnAssignments(int count) {
    return 'Asignación de columnas ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'Col. $number';
  }

  @override
  String csvImportSample(String value) {
    return 'Ejemplo: \"$value\"';
  }

  @override
  String get csvImportMapTo => 'Asignar a:';

  @override
  String get csvImportCustomFieldName => 'Nombre del campo personalizado';

  @override
  String get csvImportMapToCustom =>
      'Campo personalizado (definido por el usuario)';

  @override
  String get csvImportMapToSkip => 'Omitir (no importar)';

  @override
  String get csvImportDuplicatesHeader => 'Duplicados';

  @override
  String get csvImportDuplicatesSkip =>
      'Omitir entradas duplicadas (recomendado)';

  @override
  String get csvImportDuplicatesUpdate =>
      'Actualizar entradas existentes con los valores nuevos';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'Conservar ambas (crear registros duplicados)';

  @override
  String get csvImportPreviewHeader => 'Vista previa de registros';

  @override
  String get csvImportHideSecrets => 'Ocultar secretos';

  @override
  String get csvImportRevealSecrets => 'Mostrar secretos';

  @override
  String get csvImportHide => 'Ocultar';

  @override
  String get csvImportReveal => 'Mostrar';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros válidos',
      one: '1 registro válido',
    );
    return '$_temp0 (muestra)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas encontrados',
      one: '1 problema encontrado',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords =>
      'No se encontraron registros en el archivo CSV.';

  @override
  String csvImportRowNumber(int number) {
    return 'Fila n.º $number';
  }

  @override
  String get csvImportRowValid => 'Válida';

  @override
  String get csvImportRowInvalid => 'No válida';

  @override
  String get csvImportEmptyValue => '(vacío)';

  @override
  String get csvImportMappingErrorTitle =>
      'Conflicto de asignación / asignación incompleta';

  @override
  String get csvImportButtonBusy => 'Importando...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return 'Importar $_temp0';
  }

  @override
  String get mergeVaultsTitle => 'Combinar bóvedas KDBX';

  @override
  String get mergeVaultsMerging => 'Combinando bóvedas...';

  @override
  String get mergeVaultsMergingDetails =>
      'Conservando carpetas, archivos adjuntos y campos de las entradas';

  @override
  String get mergeVaultsDestinationHeader => 'Combinar en';

  @override
  String get mergeVaultsDestinationHint =>
      'La bóveda que recibirá todas las carpetas y entradas combinadas.';

  @override
  String get mergeVaultsSourcesHeader => 'Combinar desde';

  @override
  String get mergeVaultsSourcesHint =>
      'Selecciona las bóvedas cuyas carpetas y elementos se combinarán en el destino.';

  @override
  String get mergeVaultsStrategyHeader => 'Cuando una entrada existe en ambas';

  @override
  String get mergeVaultsStrategyHint =>
      'Cómo tratar las entradas con títulos, credenciales o carpetas idénticos.';

  @override
  String get mergeVaultsPreservationHeader => 'Bóvedas de origen';

  @override
  String get mergeVaultsPreservationHint =>
      'Las bóvedas de origen nunca se modifican ni se eliminan.';

  @override
  String get mergeVaultsStart => 'Iniciar combinación';

  @override
  String get mergeVaultsInsufficientTitle => 'Primero abre una segunda bóveda';

  @override
  String get mergeVaultsOneOpen =>
      'Para combinar se necesitan dos bóvedas abiertas. Tienes una abierta.';

  @override
  String get mergeVaultsNoneOpen =>
      'Para combinar se necesitan dos bóvedas abiertas. No tienes ninguna abierta.';

  @override
  String get mergeVaultsOpenManager => 'Abrir gestor de bóvedas';

  @override
  String get mergeVaultsOverview =>
      'Copia carpetas, entradas, archivos adjuntos y campos protegidos de una o más bóvedas en otra. Las bóvedas de origen no se modifican.';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount elementos',
      one: '1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount carpetas',
      one: '1 carpeta',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return '$selectedCount de $count seleccionadas';
  }

  @override
  String get mergeVaultsStrategySmartTitle =>
      'Combinación inteligente (recomendado)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'Omite los duplicados exactos. En las entradas modificadas, conserva la revisión más reciente y archiva la anterior en el historial.';

  @override
  String get mergeVaultsStrategyKeepTitle =>
      'Conservar todo (seguro ante duplicados)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'Nunca sobrescribe. Las entradas en conflicto se clonan con el sufijo \"(Merged)\" para que existan todas las versiones.';

  @override
  String get mergeVaultsStrategySkipTitle => 'Omitir entradas en conflicto';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'Solo importa las entradas que aún no existen en la bóveda de destino.';

  @override
  String get mergeVaultsPreservedTitle =>
      'Las bóvedas de origen se conservan intactas';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'Los archivos KDBX de origen en el disco no se modifican en absoluto.';

  @override
  String get mergeVaultsCloseSourcesTitle =>
      'Cerrar las bóvedas de origen tras combinar';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'Quita las bóvedas de origen de la sesión activa después de combinarlas en el destino.';

  @override
  String get mergeVaultsNoDestination => 'Ninguna';

  @override
  String get mergeVaultsSummaryTitle => 'Resumen previo de la combinación';

  @override
  String get mergeVaultsSummaryDestination => 'Destino:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'Bóvedas de origen ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'Ninguna seleccionada';

  @override
  String get mergeVaultsSummaryItems => 'Total de elementos a combinar:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount elementos',
      one: '1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount bóvedas',
      one: '1 bóveda',
    );
    return '$_temp0 en $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'Confirmar combinación de bóvedas';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas',
      one: '1 bóveda',
    );
    return '¿Combinar $_temp0 en \"$vault\"?\n\nTodas las jerarquías de carpetas y entradas se combinarán de forma segura según la estrategia seleccionada.';
  }

  @override
  String get mergeVaultsConfirm => 'Combinar ahora';

  @override
  String get mergeVaultsSuccessTitle => 'Combinación correcta';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return 'Combinado correctamente en \"$vault\":';
  }

  @override
  String get mergeVaultsStatAdded => 'Entradas nuevas añadidas';

  @override
  String get mergeVaultsStatUpdated => 'Entradas existentes actualizadas';

  @override
  String get mergeVaultsStatDuplicates => 'Duplicados tratados / omitidos';

  @override
  String get mergeVaultsStatFolders => 'Carpetas creadas';

  @override
  String get mergeVaultsFailedTitle => 'Error al combinar';

  @override
  String get mergeVaultsFailedMessage =>
      'Se produjo un error durante la combinación.';

  @override
  String get destinationPickerTitle => 'Seleccionar destino de guardado';

  @override
  String get destinationPickerFolderName => 'Nombre de la carpeta';

  @override
  String get destinationPickerNewFolder => 'Carpeta nueva';

  @override
  String get destinationPickerSubtitle =>
      'Elige la bóveda y la carpeta de destino';

  @override
  String get destinationPickerConfirm => 'Confirmar destino';

  @override
  String get destinationPickerRootFolder => 'Carpeta raíz';

  @override
  String get destinationPickerSavedIn => 'Guardado en';

  @override
  String get destinationPickerChange => 'Cambiar';

  @override
  String get exportOptionsVaultEmpty =>
      'La bóveda no tiene entradas que se puedan exportar.';

  @override
  String get exportOptionsNoFolder => 'Selecciona una carpeta para exportar.';

  @override
  String get exportOptionsFolderEmpty =>
      'La carpeta seleccionada no tiene entradas que se puedan exportar.';

  @override
  String get exportOptionsNoEntries =>
      'Selecciona al menos una entrada para exportar.';

  @override
  String get exportOptionsNoCredentials =>
      'Establece una contraseña maestra o configura un archivo de clave para la bóveda KDBX exportada.';

  @override
  String get exportOptionsPasswordMismatch =>
      'La contraseña maestra de exportación y su confirmación no coinciden.';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'Introduce la contraseña maestra de \"$vault\" para autorizar la exportación sin cifrar.';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return 'Contraseña maestra incorrecta para \"$vault\".';
  }

  @override
  String get exportOptionsSubtitle =>
      'Configura el alcance, los elementos y la seguridad de la exportación';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas',
      one: '1 bóveda',
    );
    return 'Todas las bóvedas abiertas ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bóvedas',
      one: '1 bóveda',
    );
    return 'Todas las bóvedas abiertas ($_temp0 • selección: $selectedCount)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault (selección: $count)';
  }

  @override
  String get exportOptionsScopeHeader => 'Qué exportar';

  @override
  String get exportOptionsScopeAllVaults => 'Todas las bóvedas';

  @override
  String get exportOptionsScopeEntireVault => 'Toda la bóveda';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'Carpeta y subcarpetas';

  @override
  String get exportOptionsScopeSelected => 'Selección';

  @override
  String exportOptionsChosenCount(int count) {
    return 'Elegidos: $count';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'Entradas';

  @override
  String get exportOptionsSearchHint => 'Buscar entradas...';

  @override
  String get exportOptionsNoResults => 'No se encontraron entradas';

  @override
  String get exportOptionsUntitled => 'Sin título';

  @override
  String get exportOptionsUnencryptedTitle => 'Este archivo no estará cifrado';

  @override
  String get exportOptionsUnencryptedCsv =>
      'Los archivos CSV no tienen ningún cifrado. Todos los nombres de usuario, contraseñas y secretos 2FA se guardarán como texto sin cifrar que cualquier aplicación puede leer.';

  @override
  String get exportOptionsUnencryptedJson =>
      'Las exportaciones JSON se guardan como texto sin cifrar. Guarda este archivo únicamente en un almacenamiento seguro y sin conexión.';

  @override
  String get exportOptionsConfirmHeader => 'Confirma tu contraseña maestra';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return 'Contraseña maestra de \"$vault\"';
  }

  @override
  String get exportOptionsNewPasswordHeader =>
      'Contraseña del archivo exportado';

  @override
  String get exportOptionsNewPasswordHint =>
      'Crea una nueva contraseña maestra para cifrar la base de datos KDBX exportada. Nunca reutilices credenciales a ciegas.';

  @override
  String get exportOptionsNewPasswordLabel =>
      'Nueva contraseña maestra para la exportación';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'Confirmar contraseña maestra de exportación';

  @override
  String get exportOptionsShowPassword => 'Mostrar contraseña';

  @override
  String get exportOptionsHidePassword => 'Ocultar contraseña';

  @override
  String get onboardingFactOffline => '100 % sin conexión y privado';

  @override
  String get onboardingFactStandard => 'Estándar abierto KDBX 4.0';

  @override
  String get onboardingWelcome => 'Te damos la bienvenida a KeyNest';

  @override
  String get onboardingIntro =>
      'Un gestor de contraseñas para bóvedas KeePass que da prioridad a lo local. Tus datos permanecen en un archivo que tú controlas.';

  @override
  String get onboardingSetupHeader => 'Configura tu bóveda';

  @override
  String get onboardingCreateVault => 'Crear bóveda nueva';

  @override
  String get onboardingCreateSubtitleComputer =>
      'Una nueva base de datos cifrada en este equipo';

  @override
  String get onboardingCreateSubtitleDevice =>
      'Una nueva base de datos cifrada en este dispositivo';

  @override
  String get onboardingOpenVault => 'Abrir bóveda existente';

  @override
  String get onboardingOpenVaultSubtitle =>
      'Un archivo .kdbx de este dispositivo o del almacenamiento en la nube';

  @override
  String get onboardingCompatibility =>
      'Funciona con KeePass, KeePassXC y otras apps KDBX 4.0.';

  @override
  String get supportBrowserError => 'No se pudo abrir el navegador.';

  @override
  String get supportContactTitle => 'Contactar con soporte';

  @override
  String get supportContactMessage =>
      'No se detectó ninguna aplicación de correo predeterminada. Puedes escribirnos directamente a:';

  @override
  String get supportCopyEmailTooltip => 'Copiar correo';

  @override
  String get supportEmailCopied => 'Correo de soporte copiado al portapapeles.';

  @override
  String get supportCopyAddress => 'Copiar dirección';

  @override
  String get supportLogsEmailPrompt =>
      'Se adjuntan los registros de diagnóstico depurados.\nDescribe a continuación el problema o el comportamiento que observaste:';

  @override
  String get supportLogsEmailOpened =>
      'Se abrió el editor de correo con los registros de diagnóstico adjuntos.';

  @override
  String get supportLogsTitle => 'Registros de diagnóstico preparados';

  @override
  String get supportLogsMessage =>
      'Los registros de diagnóstico se han depurado (se ocultaron todos los secretos y contraseñas). Puedes copiarlos o enviarlos por correo al soporte:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'Archivo guardado: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated =>
      '[...truncado en la vista previa...]';

  @override
  String get supportCopyLogs => 'Copiar registros';

  @override
  String get supportLogsCopied =>
      'Registros de diagnóstico depurados copiados al portapapeles.';

  @override
  String get supportSendEmail => 'Enviar por correo';

  @override
  String get supportEmailClientError =>
      'No se pudo abrir el cliente de correo. Registros copiados al portapapeles.';

  @override
  String get manageCategoriesTitle => 'Gestionar categorías';

  @override
  String manageCategoriesCreated(String name) {
    return 'Categoría \"$name\" creada.';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'Categoría \"$name\" actualizada.';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return 'Esta categoría contiene actualmente $_temp0.\n\nLos elementos se reasignarán automáticamente a \"$targetCategory\" para que no se pierda ninguna credencial.';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      '¿Seguro que quieres eliminar esta categoría personalizada?';

  @override
  String get manageCategoriesMoveAndDelete => 'Mover y eliminar';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se movieron $count elementos',
      one: 'Se movió 1 elemento',
    );
    return 'Categoría \"$name\" eliminada. $_temp0 a $targetCategory.';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'Categoría \"$name\" eliminada.';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'No hay ninguna bóveda abierta';

  @override
  String get manageCategoriesNoVaultMessage =>
      'Abre o desbloquea una bóveda para gestionar sus categorías.';

  @override
  String get manageCategoriesSortByName => 'Ordenar por nombre';

  @override
  String get manageCategoriesSortByItemCount =>
      'Ordenar por número de elementos';

  @override
  String get manageCategoriesNewCategory => 'Categoría nueva';

  @override
  String get manageCategoriesSearchHint => 'Buscar categorías...';

  @override
  String get manageCategoriesFilterAll => 'Todas';

  @override
  String get manageCategoriesFilterCustom => 'Personalizadas';

  @override
  String get manageCategoriesFilterDefault => 'Predeterminadas';

  @override
  String get manageCategoriesFilterWithItems => 'Con elementos';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return '$categoryCount categorías, $customCount personalizadas, $itemCount elementos';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return 'Ninguna categoría coincide con \"$query\"';
  }

  @override
  String get manageCategoriesNoneInFilter => 'No hay categorías en este filtro';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos, personalizada',
      one: '1 elemento, personalizada',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'Editar categoría';

  @override
  String get manageCategoriesDeleteCategory => 'Eliminar categoría';

  @override
  String categoryDetailMovedItem(String category) {
    return 'Elemento movido a \"$category\".';
  }

  @override
  String get categoryDetailAddItem => 'Añadir elemento';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciales asignadas',
      one: '1 credencial asignada',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'No hay elementos en esta categoría';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'Añade elementos a \"$category\" para organizar tu bóveda.';
  }

  @override
  String get categoryDetailAddFirstItem => 'Añadir primer elemento';

  @override
  String get categoryDetailUntitled => 'Sin título';

  @override
  String get categoryDetailOpenDetails => 'Abrir detalles';

  @override
  String get categoryDetailMoveToCategory => 'Mover a categoría';

  @override
  String get categoryDetailRemoveFromCategory => 'Quitar de la categoría';

  @override
  String get recentlyDeletedTitle => 'Eliminados recientemente';

  @override
  String get recentlyDeletedEmptyTrashTitle => '¿Vaciar papelera?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'los $count elementos',
      one: '1 elemento',
    );
    return '¿Eliminar permanentemente $_temp0? Esta acción no se puede deshacer.';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'Vaciar papelera';

  @override
  String get recentlyDeletedTrashEmptied =>
      'La papelera se vació permanentemente.';

  @override
  String get recentlyDeletedEmptyButton => 'Vaciar';

  @override
  String get recentlyDeletedPlaceholderTitle => 'La papelera está vacía';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'Los elementos eliminados permanecen aquí hasta que los quites definitivamente.';

  @override
  String get recentlyDeletedRestored => '¡Credencial restaurada!';

  @override
  String get recentlyDeletedDeleteTitle => '¿Eliminar permanentemente?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return '¿Eliminar permanentemente \"$title\"? Esta acción no se puede deshacer.';
  }

  @override
  String get recentlyDeletedItemDeleted =>
      'Elemento eliminado permanentemente.';

  @override
  String get archivedTitle => 'Archivados';

  @override
  String get archivedEmptyTitle => 'No hay elementos archivados';

  @override
  String get archivedEmptyMessage =>
      'Archiva los elementos que ya no uses para mantener ordenada tu bóveda.';

  @override
  String get archivedUnarchived => '¡Credencial desarchivada!';

  @override
  String get archivedUnarchiveAction => 'Desarchivar';

  @override
  String get receiveItemTitle => 'Recibir elemento';

  @override
  String get receiveItemDescription =>
      'Escanea un código QR de otro dispositivo con KeyNest o pega los datos de una credencial compartida.';

  @override
  String get receiveItemPasteLabel => 'O pega el código compartido';

  @override
  String get receiveItemImportButton => 'Importar código';

  @override
  String get receiveItemErrorEmpty =>
      'Primero escanea un código QR o pega un código compartido.';

  @override
  String get receiveItemErrorNoVault =>
      'No hay ninguna bóveda desbloqueada abierta. Primero desbloquea una bóveda.';

  @override
  String get receiveItemErrorInvalidOtp =>
      'URI otpauth:// no válido o no compatible (solo se admite TOTP basado en tiempo).';

  @override
  String get receiveItemErrorMalformedLink =>
      'Enlace keynest://share mal formado.';

  @override
  String get receiveItemErrorNoData =>
      'El enlace keynest://share no contiene datos de credenciales.';

  @override
  String get receiveItemErrorUnrecognized =>
      'Datos compartidos no reconocidos. Formatos admitidos: keynest://share/..., otpauth://totp/... o JSON.';

  @override
  String get receiveItemErrorCredentialImport =>
      'No se pudo importar la credencial compartida.';

  @override
  String receiveItemErrorImport(String error) {
    return 'No se pudo importar el elemento compartido: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return 'Elemento 2FA \"$title\" importado.';
  }

  @override
  String get receiveItemImported => 'Credencial compartida importada.';

  @override
  String get homeTabSecrets => 'Secretos';

  @override
  String get homeTabRecords => 'Registros';

  @override
  String get homeTabCards => 'Tarjetas';

  @override
  String get homeTabNotes => 'Notas';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'Añadir elemento';

  @override
  String get homeSwitchVault => 'Cambiar de bóveda';

  @override
  String get homeManageVaults => 'Gestionar bóvedas';

  @override
  String get homeLockVault => 'Bloquear bóveda';

  @override
  String get mainAllVaults => 'Todas las bóvedas';

  @override
  String mainSearchVaultHint(String vault) {
    return 'Buscar en $vault';
  }

  @override
  String get mainSearchAllVaultsHint => 'Buscar en todas las bóvedas';

  @override
  String get mainForward => 'Adelante';

  @override
  String get mainNewItem => 'Elemento nuevo';

  @override
  String get mainNewItemShortcut => 'Elemento nuevo (Ctrl+N)';

  @override
  String get mainNewItemButton => 'Elemento nuevo';

  @override
  String get mainMoreActions => 'Más acciones';

  @override
  String get mainFilterByCategory => 'Filtrar por categoría';

  @override
  String get mainShowAllItems => 'Mostrar todos los elementos';

  @override
  String get mainShowFavoritesOnly => 'Mostrar solo favoritos';

  @override
  String get mainClearFilter => 'Quitar filtro';

  @override
  String get mainSortEntriesBy => 'Ordenar entradas por';

  @override
  String get mainEmptyAddRecord => 'Añadir registro';

  @override
  String get mainEmptyAddCard => 'Añadir tarjeta';

  @override
  String get mainEmptyAddNote => 'Añadir nota';

  @override
  String get mainEmptyAdd2fa => 'Añadir código 2FA';

  @override
  String get mainEmptySelectRecord =>
      'Selecciona un registro de la lista para ver o editar los detalles';

  @override
  String get mainEmptySelectCard =>
      'Selecciona una tarjeta de la lista para ver o editar los detalles';

  @override
  String get mainEmptySelectNote =>
      'Selecciona una nota de la lista para ver o editar los detalles';

  @override
  String get mainEmptySelect2fa =>
      'Selecciona una cuenta 2FA de la lista para ver o editar los detalles';

  @override
  String get mainEmptySelectItem =>
      'Selecciona un elemento de la lista para ver o editar los detalles';

  @override
  String get mainClearSearch => 'Limpiar búsqueda';

  @override
  String get navRailTooltipSecrets => 'Secretos / contraseñas (Ctrl+1)';

  @override
  String get navRailTooltipRecords =>
      'Registros personales y documentos de identidad (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'Tarjetas de pago (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'Notas cifradas (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'Códigos de autenticación (Ctrl+5)';

  @override
  String get navRailFolders => 'Carpetas';

  @override
  String get navRailVaults => 'Bóvedas';

  @override
  String get navRailLock => 'Bloquear';

  @override
  String get topChipsSortNameAscending => 'Orden: A-Z';

  @override
  String get topChipsSortNameDescending => 'Orden: Z-A';

  @override
  String get topChipsSortModified => 'Orden: modificación';

  @override
  String get topChipsSortCreated => 'Orden: creación';

  @override
  String get topChipsSelectVault => 'Seleccionar bóveda';

  @override
  String get topChipsSelectVaultSubtitle =>
      'Cambia la base de datos activa o consulta todas';

  @override
  String get topChipsAllVaultItems => 'Elementos de todas las bóvedas';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'Muestra los elementos de todas las bóvedas abiertas ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'Ordenar elementos de la bóveda';

  @override
  String get topChipsSortByTitleAscending => 'Título (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'Orden alfabético';

  @override
  String get topChipsSortByTitleDescending => 'Título (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'Orden alfabético inverso';

  @override
  String get topChipsSortByDateModified => 'Fecha de modificación';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'Primero los actualizados recientemente';

  @override
  String get topChipsSortByDateCreated => 'Fecha de creación';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'Primero los más nuevos';

  @override
  String get topChipsFavorites => 'Favoritos';

  @override
  String get topChipsClearCategory => 'Quitar categoría';

  @override
  String get headerFoldersAndGroups => 'Carpetas y grupos';

  @override
  String get searchBarHint => 'Buscar en la bóveda...';

  @override
  String get searchBarSortItems => 'Ordenar elementos';

  @override
  String get searchBarListView => 'Vista de lista';

  @override
  String get searchBarGridView => 'Vista de cuadrícula';

  @override
  String get categoryPickerFilterTitle => 'Filtrar por categoría';

  @override
  String get categoryPickerChooseTitle => 'Elige una categoría';

  @override
  String get categoryPickerAll => 'Todas';

  @override
  String get categoryEditorNewTitle => 'Nueva categoría personalizada';

  @override
  String get categoryEditorName => 'Nombre de la categoría';

  @override
  String get categoryEditorEditing => 'Editando categoría';

  @override
  String get categoryEditorPreview => 'Vista previa en vivo';

  @override
  String get categoryEditorBuiltInHelp =>
      'Las categorías integradas conservan su nombre';

  @override
  String get categoryEditorNameHint =>
      'p. ej., Juegos, Criptomonedas, Impuestos';

  @override
  String get categoryEditorColor => 'Color de la categoría';

  @override
  String get categoryEditorIcon => 'Icono de la categoría';

  @override
  String get categoryEditorNameMissing => 'Introduce un nombre';

  @override
  String get categoryEditorNameTaken => 'Esta categoría ya existe';

  @override
  String get categoryEditorSaveChanges => 'Guardar cambios';

  @override
  String get categoryEditorCreate => 'Crear categoría';

  @override
  String get duplicateWarningUntitled => 'Elemento sin título';

  @override
  String get duplicateWarningTitle => 'Posible duplicado';

  @override
  String get duplicateWarningSubtitle =>
      'Ya existe una entrada con datos coincidentes';

  @override
  String duplicateWarningUsername(String username) {
    return 'Nombre de usuario: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'Abrir entrada existente';

  @override
  String get duplicateWarningSaveAnyway =>
      'Guardar como elemento nuevo de todos modos';

  @override
  String get duplicateWarningKeepEditing => 'Seguir editando';

  @override
  String get emptyStateAddPassword => 'Añadir contraseña';

  @override
  String get emptyStateAddRecord => 'Añadir registro';

  @override
  String get emptyStateAddCard => 'Añadir tarjeta';

  @override
  String get emptyStateAddNote => 'Añadir nota';

  @override
  String get emptyStateAdd2fa => 'Añadir cuenta 2FA';

  @override
  String get emptyStateDesktopSubtitle =>
      'Los elementos aparecerán aquí cuando los añadas';

  @override
  String get emptyStateNoItems => 'No hay elementos';

  @override
  String get emptyStateItemsTitle => 'Tu bóveda está vacía';

  @override
  String get emptyStateItemsSubtitle =>
      'Guarda una contraseña y aparecerá aquí.';

  @override
  String get emptyStateNoRecords => 'No hay registros';

  @override
  String get emptyStateRecordsTitle => 'Todavía no hay registros';

  @override
  String get emptyStateRecordsSubtitle =>
      'Pasaportes, licencias, cuentas bancarias y membresías.';

  @override
  String get emptyStateNoCards => 'No hay tarjetas';

  @override
  String get emptyStateCardsTitle => 'Tu cartera, protegida';

  @override
  String get emptyStateCardsSubtitle =>
      'Guarda una tarjeta de crédito o débito para usarla al pagar.';

  @override
  String get emptyStateNoNotes => 'No hay notas';

  @override
  String get emptyStateNotesTitle => 'Un lugar seguro para tus notas';

  @override
  String get emptyStateNotesSubtitle =>
      'Códigos de recuperación, códigos de puertas, cualquier cosa privada.';

  @override
  String get emptyStateNo2fa => 'No hay cuentas 2FA';

  @override
  String get emptyState2faTitle => 'Todavía no hay cuentas 2FA';

  @override
  String get emptyState2faSubtitle =>
      'Escanea un código QR o introduce una clave para obtener aquí los códigos de inicio de sesión.';

  @override
  String get popupMenuDismiss => 'Cerrar';

  @override
  String get totpTileLabel => 'Contraseña de un solo uso';

  @override
  String get totpTileReveal => 'Mostrar TOTP';

  @override
  String get totpTileHide => 'Ocultar TOTP';

  @override
  String get totpTileDeleteField => 'Eliminar campo';

  @override
  String duplicatesScanFailed(String error) {
    return 'Error en el análisis: $error';
  }

  @override
  String get duplicatesDeleteTitle => '¿Eliminar duplicado?';

  @override
  String duplicatesDeleteBody(String title) {
    return '¿Mover \"$title\" a la papelera?';
  }

  @override
  String get duplicatesItemFallback => 'Elemento';

  @override
  String get duplicatesMoveToTrash => 'Mover a la papelera';

  @override
  String get duplicatesMovedToTrash => 'Duplicado movido a la papelera';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'No se pudo eliminar el duplicado: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count duplicados?',
      one: '¿Eliminar 1 duplicado?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Mover $count elementos duplicados seleccionados a la papelera?',
      one: '¿Mover 1 elemento duplicado seleccionado a la papelera?',
    );
    return '$_temp0\n\nLas credenciales principales permanecerán completamente seguras e intactas.';
  }

  @override
  String get duplicatesBatchAction => 'Eliminar duplicados';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicados movidos a la papelera',
      one: '1 duplicado movido a la papelera',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'No se pudieron eliminar los duplicados: $error';
  }

  @override
  String get duplicatesMergeTitle => '¿Combinar elementos?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return 'Combinar \"$duplicate\" en \"$primary\". Las notas y los campos personalizados únicos se copiarán al elemento principal, y el duplicado se moverá a la papelera.';
  }

  @override
  String get duplicatesDuplicateFallback => 'Duplicado';

  @override
  String get duplicatesPrimaryFallback => 'Principal';

  @override
  String get duplicatesMergeAction => 'Combinar elementos';

  @override
  String get duplicatesMerged => '¡Combinados correctamente!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'No se pudo combinar: $error';
  }

  @override
  String get duplicatesTitle => 'Buscar duplicados';

  @override
  String get duplicatesNoVault => 'No hay ninguna bóveda activa abierta.';

  @override
  String duplicatesVaultFallback(int number) {
    return 'Bóveda $number';
  }

  @override
  String get duplicatesDeleteAll => 'Eliminar todos los duplicados';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar los $count duplicados?',
      one: '¿Eliminar 1 duplicado?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'Eliminar selección ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count duplicados seleccionados?',
      one: '¿Eliminar 1 duplicado seleccionado?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'Buscando duplicados en la bóveda ($percent%)...';
  }

  @override
  String get duplicatesScanning => 'Buscando duplicados en la bóveda...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other:
          '$groupCount grupos de duplicados ($duplicateCount duplicados en total)',
      one: '1 grupo de duplicados ($duplicateCount duplicados en total)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'Selecciona duplicados para quitarlos por lotes o elimina todos los duplicados a la vez conservando las entradas principales.';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'Eliminar todos los duplicados ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'No se encontraron duplicados';

  @override
  String get duplicatesEmptyMessage =>
      'Cada entrada de esta bóveda tiene su propio inicio de sesión y sitio web.';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'Eliminar duplicados';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicados',
      one: '1 duplicado',
    );
    return '¿Eliminar $_temp0 del grupo?';
  }

  @override
  String get duplicatesPrimaryKept => 'Principal (se conserva)';

  @override
  String get duplicatesViewPrimary => 'Ver elemento principal';

  @override
  String get duplicatesMergeIntoPrimary => 'Combinar en el principal';

  @override
  String get duplicatesDeleteTooltip => 'Eliminar duplicado';

  @override
  String get vaultHealthNoPassword => 'Sin contraseña';

  @override
  String get vaultHealthVeryWeak => 'Muy débil';

  @override
  String get vaultHealthWeak => 'Débil';

  @override
  String get vaultHealthFair => 'Aceptable';

  @override
  String get vaultHealthRatingStrong => 'Buen estado';

  @override
  String get vaultHealthRatingModerate => 'Estado moderado';

  @override
  String get vaultHealthRatingAttention => 'Requiere atención';

  @override
  String get vaultHealthRatingAction => 'Se recomienda actuar';

  @override
  String get vaultHealthTitle => 'Resumen del estado de la bóveda';

  @override
  String get vaultHealthRescan => 'Volver a analizar la bóveda';

  @override
  String get vaultHealthNoVaultTitle => 'No hay ninguna bóveda abierta.';

  @override
  String get vaultHealthNoVaultMessage =>
      'Abre una bóveda para revisar sus contraseñas, códigos y tarjetas.';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'Analizando la seguridad de la bóveda ($percent%)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'No hay datos disponibles';

  @override
  String get vaultHealthNoDataMessage =>
      'Usa el botón de la parte superior para volver a revisar la bóveda.';

  @override
  String get vaultHealthWeakTitle => 'Contraseñas débiles';

  @override
  String get vaultHealthWeakNone =>
      'Todas las contraseñas cumplen los criterios de seguridad';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contraseñas son fáciles de adivinar',
      one: '1 contraseña es fácil de adivinar',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'Sin nombre de usuario';

  @override
  String get vaultHealthReusedTitle => 'Contraseñas reutilizadas';

  @override
  String get vaultHealthReusedNone =>
      'No se detectaron contraseñas compartidas';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos de contraseñas compartidos',
      one: '1 grupo de contraseñas compartido',
    );
    return '$_temp0 entre varias cuentas';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'Abrir limpiador de duplicados';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'Reutilizada ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle =>
      'Sin verificación en dos pasos (2FA)';

  @override
  String get vaultHealthMissing2faNone =>
      'Todos los inicios de sesión tienen activa la protección TOTP / 2FA';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuentas',
      one: '1 cuenta',
    );
    return '$_temp0 sin códigos de un solo uso';
  }

  @override
  String get vaultHealthNo2faBadge => 'Sin 2FA';

  @override
  String get vaultHealthExpiredTitle => 'Tarjetas de pago caducadas';

  @override
  String get vaultHealthExpiredNone =>
      'No hay tarjetas de crédito o débito caducadas';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas superaron su fecha de caducidad',
      one: '1 tarjeta superó su fecha de caducidad',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'Tarjeta de pago';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • Cad.: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'Cad.: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'Caducada';

  @override
  String vaultHealthNoIssues(int total) {
    return 'No se encontraron problemas de seguridad en $total elementos.';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de $total elementos requieren atención.',
      one: '1 de $total elementos requiere atención.',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'Contraer';

  @override
  String get vaultHealthExpand => 'Expandir';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'Buscar tarjetas...';

  @override
  String get cardsTabCredit => 'Crédito';

  @override
  String get cardsTabDebit => 'Débito';

  @override
  String cardsTabNoMatch(String query) {
    return 'No se encontraron tarjetas que coincidan con \"$query\"';
  }

  @override
  String get cardsTabNoFavorites => 'No se encontraron tarjetas favoritas';

  @override
  String get cardsTabNoCards => 'No se encontraron tarjetas';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas',
      one: '1 tarjeta',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'Buscar notas...';

  @override
  String notesTabNoMatch(String query) {
    return 'No se encontraron notas que coincidan con \"$query\"';
  }

  @override
  String get notesTabNoFavorites => 'No se encontraron notas favoritas';

  @override
  String get notesTabNoNotes => 'No se encontraron notas';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'Nota sin título';

  @override
  String get notesTabNoContent => 'Sin contenido';

  @override
  String get recordsTabSearchHint => 'Buscar registros...';

  @override
  String recordsTabNoMatch(String query) {
    return 'No se encontraron registros para \"$query\"';
  }

  @override
  String get recordsTabNoFavorites => 'No se encontraron registros favoritos';

  @override
  String get recordsTabNoRecords => 'No se encontraron registros';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '1 registro',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'Añadir cuenta de dos factores';

  @override
  String get authenticatorScanSubtitle => 'Escanea un código QR TOTP estándar';

  @override
  String get authenticatorEnterManually => 'Introducir clave manualmente';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'Introduce la clave secreta y los datos de la cuenta';

  @override
  String get authenticatorScanTitle => 'Escanear código QR TOTP';

  @override
  String get authenticatorInvalidQrCode =>
      'No es un código QR TOTP válido. Alinea un código QR TOTP dentro del marco.';

  @override
  String get authenticatorScanNotParsed =>
      'No se pudo interpretar por completo el código escaneado. Puedes editar los campos manualmente.';

  @override
  String get authenticatorSearchHint => 'Buscar cuentas 2FA...';

  @override
  String get authenticatorAddAccount => 'Añadir cuenta';

  @override
  String authenticatorNoMatch(String query) {
    return 'No se encontraron cuentas 2FA para \"$query\"';
  }

  @override
  String get authenticatorNoFavorites =>
      'No se encontraron cuentas 2FA favoritas';

  @override
  String get authenticatorNoAccounts => 'No se encontraron cuentas 2FA';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuentas',
      one: '1 cuenta',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => 'Cuenta 2FA';

  @override
  String get authenticatorOtpCodeLabel => 'Código OTP';

  @override
  String get authenticatorViewDetails => 'Ver detalles';

  @override
  String get authenticatorEditEntry => 'Editar entrada';

  @override
  String get groupListNewGroup => 'Grupo nuevo';

  @override
  String get groupListMoreOptions => 'Más opciones';

  @override
  String get groupEditFolderIcon => 'Símbolo / icono de la carpeta';

  @override
  String get groupEditNameRequired => 'El nombre de la carpeta es obligatorio';

  @override
  String get passwordListCopyTo => 'Copiar a';

  @override
  String get passwordListMoveTo => 'Mover a';

  @override
  String get passwordListFolderFallback => 'carpeta';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos copiados a \"$folder\" en $vault.',
      one: '1 elemento copiado a \"$folder\" en $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'No se pudieron copiar los elementos: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos movidos a \"$folder\" en $vault.',
      one: '1 elemento movido a \"$folder\" en $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'No se pudieron mover los elementos: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar permanentemente $count entradas?',
      one: '¿Eliminar permanentemente 1 entrada?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count entradas?',
      one: '¿Eliminar 1 entrada?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '¿Seguro que quieres eliminar permanentemente $count elementos seleccionados? Esta acción no se puede deshacer.',
      one:
          '¿Seguro que quieres eliminar permanentemente 1 elemento seleccionado? Esta acción no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '¿Seguro que quieres eliminar $count elementos seleccionados? Se moverán a la papelera (o se eliminarán permanentemente si la papelera está desactivada).',
      one:
          '¿Seguro que quieres eliminar 1 elemento seleccionado? Se moverá a la papelera (o se eliminará permanentemente si la papelera está desactivada).',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos eliminados permanentemente.',
      one: '1 elemento eliminado permanentemente.',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos eliminados.',
      one: '1 elemento eliminado.',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'No se pudieron eliminar los elementos: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String get passwordListUpOneFolder => 'Subir una carpeta';

  @override
  String get passwordListFolderOptions => 'Opciones de la carpeta';

  @override
  String get passwordListRenameFolder => 'Renombrar carpeta';

  @override
  String get passwordListAddSubfolder => 'Añadir subcarpeta';

  @override
  String get passwordListDeleteFolder => 'Eliminar carpeta';

  @override
  String get passwordListFolderName => 'Nombre de la carpeta';

  @override
  String passwordListFolderRenamed(String name) {
    return 'Carpeta renombrada a \"$name\".';
  }

  @override
  String get passwordListErrorTitle => 'Error';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'No se pudo renombrar la carpeta: $error';
  }

  @override
  String get passwordListNewSubfolder => 'Subcarpeta nueva';

  @override
  String get passwordListFolderNameHint =>
      'p. ej., Trabajo, Banco, Redes sociales';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'Subcarpeta \"$name\" creada.';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'No se pudo crear la subcarpeta: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      '¿Eliminar carpeta permanentemente?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return '¿Eliminar permanentemente la carpeta \"$folder\" y todos sus elementos?\n\nEsta acción no se puede deshacer.';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'Carpeta \"$folder\" eliminada permanentemente.';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'No se pudo eliminar la carpeta: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => '¿Eliminar carpeta?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return '¿Eliminar la carpeta \"$folder\" y mover su contenido a la papelera?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'Carpeta \"$folder\" movida a la papelera.';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount entradas',
      one: '1 entrada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subcarpetas',
      one: '1 subcarpeta',
    );
    return '¿Seguro que quieres eliminar permanentemente todos los elementos de la papelera ($_temp0, $_temp1)?\n\nEsta acción no se puede deshacer.';
  }

  @override
  String get passwordListTrashEmptied => 'La papelera se vació correctamente.';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'No se pudo vaciar la papelera: $error';
  }

  @override
  String get passwordListFolderEmpty => 'Vacía';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount elementos',
      one: '1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subcarpetas',
      one: '1 subcarpeta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'La papelera está vacía.';

  @override
  String get passwordListNoMatch => 'No se encontraron secretos coincidentes';

  @override
  String get passwordListFolderIsEmpty => 'Esta carpeta está vacía';

  @override
  String get passwordListAddEntry => 'Añadir entrada';

  @override
  String get passwordListSecureNote => 'Nota segura';

  @override
  String get passwordListAuthenticator => 'Autenticador 2FA';

  @override
  String get passwordListAuthenticatorCode => 'Código de autenticación';

  @override
  String get passwordListRemoveFromFavorites => 'Quitar de favoritos';

  @override
  String get passwordListAddToFavorites => 'Añadir a favoritos';

  @override
  String get passwordListCopyPassword => 'Copiar contraseña';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'No se pudo guardar el favorito: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'Mover a carpeta';

  @override
  String get itemDetailDuplicate => 'Duplicar';

  @override
  String get itemDetailHistory => 'Historial';

  @override
  String itemDetailHistoryCount(int count) {
    return 'Historial ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return 'Ubicación: \"$folder\"';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return 'Se duplicó \"$title\" en $vault » $folder';
  }

  @override
  String get itemDetailDiscardTitle => '¿Descartar cambios?';

  @override
  String get itemDetailDiscardAction => 'Descartar';

  @override
  String get itemDetailKeepEditing => 'Seguir editando';

  @override
  String get itemDetailAttachments => 'Archivos adjuntos';

  @override
  String get itemDetailMoreDetails => 'Más detalles';

  @override
  String get itemDetailScanTotpTitle => 'Escanear código QR TOTP';

  @override
  String get itemDetailTotpSecretMissing => 'Introduce una clave secreta';

  @override
  String get itemDetailTotpDigits => 'Dígitos';

  @override
  String get itemDetailTotpAlgorithm => 'Algoritmo';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (predeterminado)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'Mover a otra carpeta';

  @override
  String get itemDetailRemoveFavorite => 'Quitar de favoritos';

  @override
  String get itemDetailAddFavorite => 'Añadir a favoritos';

  @override
  String get itemDetailShowValue => 'Mostrar valor';

  @override
  String get itemDetailHideValue => 'Ocultar valor';

  @override
  String get itemDetailYes => 'Sí';

  @override
  String get itemDetailNo => 'No';

  @override
  String get itemDetailTags => 'Etiquetas';

  @override
  String itemDetailLastModified(String date) {
    return 'Última modificación: $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'Creado: $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'Ver historial ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'Cambios guardados';

  @override
  String get entryDetailsFallbackName => 'Entrada';

  @override
  String get entryDetailsDeleteTitle => 'Eliminar entrada';

  @override
  String get entryDetailsDeleteConfirm =>
      '¿Seguro que quieres eliminar esta entrada?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      '¿Seguro que quieres eliminar permanentemente esta entrada? Esta acción no se puede deshacer.';

  @override
  String get entryDetailsDeletedPermanently =>
      'Entrada eliminada permanentemente.';

  @override
  String get entryDetailsTitleRequiredMessage => 'El título es obligatorio.';

  @override
  String get entryDetailsTitleRequired => 'El título es obligatorio';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'Se requiere al menos el nombre de usuario o el correo electrónico.';

  @override
  String get entryDetailsSelection => 'Selección';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'El campo \"$fieldName\" ya existe.';
  }

  @override
  String get entryDetailsProtected => 'Protegido';

  @override
  String get entryDetailsDeleteFieldTitle => 'Eliminar campo';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return '¿Seguro que quieres eliminar \"$fieldName\"?';
  }

  @override
  String get entryDetailsPasswordHistory => 'Historial de contraseñas';

  @override
  String get entryDetailsPickDate => 'Toca para elegir la fecha (AAAA-MM-DD)';

  @override
  String get entryDetailsSwitchEnabled => 'Activado';

  @override
  String get entryDetailsSwitchDisabled => 'Desactivado';

  @override
  String get entryDetailsSwitchOn => 'SÍ';

  @override
  String get entryDetailsSwitchOff => 'NO';

  @override
  String get entryDetailsOtpNoData => 'El campo OTP no contiene datos.';

  @override
  String get entryDetailsOtpUnknownFormat => 'Formato de OTP desconocido';

  @override
  String get entryDetailsOtpCode => 'Código OTP';

  @override
  String get entryDetailsRawOtpSecret => 'Secreto OTP sin procesar';

  @override
  String get entryDetailsEditTotp => 'Editar ajustes de TOTP';

  @override
  String get entryDetailsTotpSecretLabel => 'Clave secreta o URI otpauth://';

  @override
  String get entryDetailsTotpInvalidUri => 'URI otpauth:// no válido';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'Solo se admiten URI de TOTP basado en tiempo (otpauth://totp/...)';

  @override
  String get entryDetailsTotpMissingSecret =>
      'Falta el parámetro secret en el URI otpauth://';

  @override
  String get entryDetailsTotpPeriodSeconds => 'Periodo (s)';

  @override
  String get entryDetailsTotpInvalidNumber => 'No válido';

  @override
  String get entryDetailsTotpProtectHint =>
      'Mantiene el TOTP oculto con puntos en el modo de visualización hasta que lo muestres';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return 'Añadir $fieldName';
  }

  @override
  String get entryDetailsHideField => 'Ocultar campo';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'Generar contraseña ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'Abrir URL ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'Elemento sin título';

  @override
  String get entryDetailsEmail => 'Correo electrónico';

  @override
  String get entryDetailsOpenWebsite => 'Abrir sitio web';

  @override
  String get entryDetailsCopyPassword => 'Copiar contraseña';

  @override
  String get entryDetailsCopyUsername => 'Copiar usuario';

  @override
  String get entryDetailsKindLogin => 'Inicio de sesión';

  @override
  String entryDetailsKindLoginCategory(String category) {
    return 'Inicio de sesión · $category';
  }

  @override
  String passwordHistoryTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Historial de notas',
        'card': 'Historial de números de tarjeta',
        'other': 'Historial de contraseñas',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'No hay notas anteriores',
        'card': 'No hay números de tarjeta anteriores',
        'other': 'No hay contraseñas anteriores',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'Las versiones anteriores se conservan cada vez que se modifica este elemento.';

  @override
  String get passwordHistoryUnknownDate => 'Fecha desconocida';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(vacío)';

  @override
  String get passwordHistoryHide => 'Ocultar';

  @override
  String get passwordHistoryReveal => 'Mostrar';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Nota anterior',
        'card': 'Número de tarjeta anterior',
        'other': 'Contraseña anterior',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreAction(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restaurar esta nota',
        'card': 'Restaurar este número de tarjeta',
        'other': 'Restaurar esta contraseña',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': '¿Restaurar nota?',
        'card': '¿Restaurar número de tarjeta?',
        'other': '¿Restaurar contraseña?',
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
            'Tu nota actual se archivará en el historial y esta versión se restaurará en su lugar.',
        'card':
            'Tu número de tarjeta actual se archivará en el historial y esta versión se restaurará en su lugar.',
        'other':
            'Tu contraseña actual se archivará en el historial y esta versión se restaurará en su lugar.',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': '¡Nota restaurada correctamente!',
        'card': '¡Número de tarjeta restaurado correctamente!',
        'other': '¡Contraseña restaurada correctamente!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'No se pudo restaurar la nota: $error',
        'card': 'No se pudo restaurar el número de tarjeta: $error',
        'other': 'No se pudo restaurar la contraseña: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'Nota';

  @override
  String get noteDetailsDiscardConfirm =>
      'Tienes cambios sin guardar que se perderán. ¿Quieres descartarlos?';

  @override
  String get noteDetailsTitleRequired => 'El título de la nota es obligatorio.';

  @override
  String get noteDetailsContentRequired =>
      'El contenido de la nota es obligatorio.';

  @override
  String get noteDetailsSaved => 'Nota guardada en la bóveda cifrada';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'Error al guardar la nota: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'Guarda la nota antes de añadir archivos adjuntos.';

  @override
  String noteDetailsAttached(String fileName) {
    return 'Se adjuntó \"$fileName\"';
  }

  @override
  String get noteDetailsNewTitle => 'Nota nueva';

  @override
  String get noteDetailsEditTitle => 'Editar nota';

  @override
  String get noteDetailsDeleteTitle => 'Eliminar nota';

  @override
  String get noteDetailsDeleteConfirm =>
      '¿Seguro que quieres eliminar esta nota?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      '¿Seguro que quieres eliminar permanentemente esta nota? Esta acción no se puede deshacer.';

  @override
  String get noteDetailsDeletedPermanently => 'Nota eliminada permanentemente';

  @override
  String get noteDetailsDeleted => 'Nota eliminada correctamente';

  @override
  String get noteDetailsUntitled => 'Nota sin título';

  @override
  String get noteDetailsKind => 'Nota segura';

  @override
  String get noteDetailsContentLabel => 'Contenido de la nota';

  @override
  String get noteDetailsReveal => 'Mostrar nota';

  @override
  String get noteDetailsHide => 'Ocultar nota';

  @override
  String get noteDetailsEmpty => 'Esta nota está vacía.';

  @override
  String get noteDetailsAttachFile => 'Adjuntar archivo';

  @override
  String get noteDetailsTitleHint =>
      'Códigos de recuperación, código de la puerta';

  @override
  String get noteDetailsBodyHint => 'Escribe tu nota';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'Quitar archivo adjunto';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'Quitar archivo adjunto';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return '¿Quitar \"$fileName\" de la nota?';
  }

  @override
  String get noteDetailsAddFile => 'Añadir archivo';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'Guarda primero la nota para adjuntar archivos.';

  @override
  String get cardDetailsFallbackName => 'Tarjeta';

  @override
  String get cardDetailsUntitled => 'Detalles de la tarjeta';

  @override
  String get cardDetailsDeleteTitle => 'Eliminar tarjeta';

  @override
  String get cardDetailsDeleteConfirm =>
      '¿Seguro que quieres eliminar esta tarjeta de pago?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      '¿Seguro que quieres eliminar permanentemente esta tarjeta? Esta acción no se puede deshacer.';

  @override
  String get cardDetailsDeletedPermanently =>
      'Tarjeta eliminada permanentemente';

  @override
  String get cardDetailsDeleted => 'Tarjeta eliminada correctamente';

  @override
  String get cardDetailsKind => 'Tarjeta de pago';

  @override
  String get cardDetailsCardholder => 'Titular';

  @override
  String get cardDetailsNotSpecified => 'Sin especificar';

  @override
  String get cardDetailsNumber => 'Número de tarjeta';

  @override
  String get cardDetailsExpires => 'Caduca';

  @override
  String get cardDetailsSecurityCode => 'Código de seguridad';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'Número de tarjeta';

  @override
  String get paymentCardType => 'Tipo de tarjeta';

  @override
  String get paymentCardNetwork => 'Red';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/AA';

  @override
  String get paymentCardHolderPlaceholder => 'NOMBRE DEL TITULAR';

  @override
  String get addPaymentCardDiscardConfirm =>
      'Tienes cambios sin guardar en la tarjeta que se perderán. ¿Quieres descartarlos?';

  @override
  String get addPaymentCardNoVault =>
      'No hay ninguna bóveda seleccionada para guardar la tarjeta.';

  @override
  String get addPaymentCardHolderRequired =>
      'El nombre del titular es obligatorio.';

  @override
  String get addPaymentCardNumberRequired =>
      'El número de tarjeta es obligatorio.';

  @override
  String get addPaymentCardNumberInvalid =>
      'El número de tarjeta debe tener entre 13 y 19 dígitos.';

  @override
  String get addPaymentCardExpiryRequired =>
      'La fecha de caducidad es obligatoria.';

  @override
  String get addPaymentCardExpiryInvalid =>
      'Formato de fecha de caducidad no válido (se espera MM/AA).';

  @override
  String get addPaymentCardExpired => 'La tarjeta ha caducado.';

  @override
  String get addPaymentCardCvcRequired => 'El CVC es obligatorio.';

  @override
  String get addPaymentCardCvcInvalid =>
      'El CVC debe ser un código válido de 3 o 4 dígitos.';

  @override
  String get addPaymentCardSaved =>
      'Tarjeta guardada de forma segura en la bóveda';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'No se pudo guardar la tarjeta: $error';
  }

  @override
  String get addPaymentCardExpiry => 'Fecha de caducidad';

  @override
  String get addPaymentCardPreviousYear => 'Año anterior';

  @override
  String get addPaymentCardNextYear => 'Año siguiente';

  @override
  String get addPaymentCardTitle => 'Añadir tarjeta';

  @override
  String get addPaymentCardEditTitle => 'Editar tarjeta';

  @override
  String get addPaymentCardSelectExpiry => 'Seleccionar fecha de caducidad';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 dígitos';

  @override
  String get addPaymentCardTitleLabel => 'Título de la tarjeta (opcional)';

  @override
  String get addPaymentCardTitleHint => 'p. ej., Amex personal, Visa de viaje';

  @override
  String get addPaymentCardHolder => 'Nombre del titular';

  @override
  String get addPaymentCardHolderHint => 'Nombre en la tarjeta';

  @override
  String get addPaymentCardNumberHint => 'De 13 a 19 dígitos';

  @override
  String get addPaymentCardPin => 'PIN de la tarjeta (opcional)';

  @override
  String get addPaymentCardGeneratePin => 'Generar PIN aleatorio';

  @override
  String get addPaymentCardPinHint => 'De 4 a 6 dígitos';

  @override
  String get addPaymentCardNotes => 'Notas (opcional)';

  @override
  String get addPaymentCardNotesHint =>
      'Dirección de facturación, teléfono de atención al cliente, etc.';

  @override
  String get addPaymentCardAppearance => 'Apariencia';

  @override
  String get addPaymentCardColor => 'Color de la tarjeta';

  @override
  String get addPaymentCardSecondaryColor => 'Color secundario';

  @override
  String get addPaymentCardGradient => 'Degradado';

  @override
  String get addPaymentCardGradientDiagonal => 'Diagonal';

  @override
  String get addPaymentCardGradientHorizontal => 'Horizontal';

  @override
  String get addPaymentCardGradientVertical => 'Vertical';

  @override
  String get addPaymentCardFinish => 'Acabado';

  @override
  String get addPaymentCardFinishMatte => 'Mate';

  @override
  String get addPaymentCardFinishMetal => 'Metal';

  @override
  String get addPaymentCardFinishPlastic => 'Plástico';

  @override
  String get addPaymentCardOrientation => 'Orientación';

  @override
  String get addPaymentCardLandscape => 'Horizontal';

  @override
  String get addPaymentCardPortrait => 'Vertical';

  @override
  String get addPaymentCardNamePosition => 'Posición del nombre';

  @override
  String get addPaymentCardNameLeft => 'Izquierda';

  @override
  String get addPaymentCardNameCenter => 'Centro';

  @override
  String get addPaymentCardNameRight => 'Derecha';

  @override
  String get addPaymentCardSave => 'Guardar tarjeta';

  @override
  String get addPaymentCardMonthJan => 'Ene';

  @override
  String get addPaymentCardMonthFeb => 'Feb';

  @override
  String get addPaymentCardMonthMar => 'Mar';

  @override
  String get addPaymentCardMonthApr => 'Abr';

  @override
  String get addPaymentCardMonthMay => 'May';

  @override
  String get addPaymentCardMonthJun => 'Jun';

  @override
  String get addPaymentCardMonthJul => 'Jul';

  @override
  String get addPaymentCardMonthAug => 'Ago';

  @override
  String get addPaymentCardMonthSep => 'Sep';

  @override
  String get addPaymentCardMonthOct => 'Oct';

  @override
  String get addPaymentCardMonthNov => 'Nov';

  @override
  String get addPaymentCardMonthDec => 'Dic';

  @override
  String get addTwoFactorTitle => 'Añadir cuenta 2FA';

  @override
  String get addTwoFactorPaste => 'Pegar clave / URI';

  @override
  String get addTwoFactorScanInvalid =>
      'No es un código QR TOTP válido. Alinea un código QR TOTP dentro del marco.';

  @override
  String get addTwoFactorScanned =>
      'Código QR escaneado y datos rellenados correctamente';

  @override
  String get addTwoFactorScanUnsupported =>
      'El código escaneado no tiene un formato TOTP compatible';

  @override
  String get addTwoFactorClipboardEmpty => 'El portapapeles está vacío';

  @override
  String get addTwoFactorPasted => 'Datos TOTP pegados correctamente';

  @override
  String get addTwoFactorClipboardInvalid =>
      'El portapapeles no contiene datos TOTP válidos';

  @override
  String get addTwoFactorNoVault =>
      'Selecciona una bóveda de destino válida que esté abierta';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'La clave secreta debe ser una cadena Base32 válida (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'Título de la entrada *';

  @override
  String get addTwoFactorTitleHint => 'p. ej., GitHub (trabajo), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'Introduce un título';

  @override
  String get addTwoFactorSecretLabel => 'Clave secreta (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'p. ej., JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'Clave secreta Base32 no válida';

  @override
  String get addTwoFactorAccountLabel =>
      'Cuenta / nombre de usuario (opcional)';

  @override
  String get addTwoFactorAccountHint => 'p. ej., alice@example.com o user123';

  @override
  String get addTwoFactorIssuerLabel => 'Emisor / servicio (opcional)';

  @override
  String get addTwoFactorIssuerHint => 'p. ej., GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'Ajustes avanzados de TOTP';

  @override
  String get addTwoFactorPeriod => 'Periodo';

  @override
  String addTwoFactorCreated(String title) {
    return 'Cuenta 2FA \"$title\" creada';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return 'No se pudo guardar la entrada 2FA: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dígitos',
      one: '1 dígito',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'Añadir registro';

  @override
  String get addRecordSearchHint => 'Buscar tipos de registro...';

  @override
  String get addRecordNothingFound => 'No se encontraron tipos de registro';

  @override
  String get addRecordCategorySecurity => 'Seguridad';

  @override
  String get addRecordCategoryPersonal => 'Personal';

  @override
  String get addRecordCategoryTechnology => 'Tecnología';

  @override
  String get addRecordCategoryMemberships => 'Membresías y servicios';

  @override
  String get addRecordCategoryAssets => 'Bienes';

  @override
  String get barcodeScanTitle => 'Escanear código de barras';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'No se pudieron abrir los ajustes automáticamente. Activa el permiso de cámara en los ajustes del dispositivo.';

  @override
  String get barcodeScanOpenSettings => 'Abrir ajustes';

  @override
  String get barcodeScanPermissionTitle => 'Se requiere permiso de cámara';

  @override
  String get barcodeScanUnavailableTitle => 'Cámara no disponible';

  @override
  String get barcodeScanUnknownError => 'Error';

  @override
  String get barcodeScanPermissionBody =>
      'KeyNest necesita acceso a la cámara para escanear códigos QR. Permite el uso de la cámara en los ajustes de tu dispositivo o toca \"Reintentar\".';

  @override
  String get barcodeScanUnavailableBody =>
      'No se pudo acceder a la cámara del dispositivo. Puedes introducir la clave secreta o pegar el URI del código QR manualmente.';

  @override
  String get barcodeScanEnterManually => 'Introducir manualmente';

  @override
  String get barcodeScanToggleFlashlight => 'Encender o apagar linterna';

  @override
  String get barcodeScanSwitchCamera => 'Cambiar de cámara';

  @override
  String get barcodeScanAlign => 'Alinea el código QR dentro del marco';

  @override
  String get paymentCardShowNumber => 'Mostrar número de tarjeta';

  @override
  String get paymentCardHideNumber => 'Ocultar número de tarjeta';

  @override
  String get addFieldSwitchLabelPrompt => 'Etiqueta del campo de interruptor';

  @override
  String get addFieldDateLabelPrompt => 'Etiqueta del campo de fecha';

  @override
  String get addFieldNamePrompt => 'Nombre del campo';

  @override
  String get addFieldAuthenticatorTitle => 'Autenticador (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'Código de verificación de 6 dígitos en vivo';

  @override
  String get addFieldSecretTitle => 'Campo secreto / oculto';

  @override
  String get addFieldSecretSubtitle =>
      'Valor oculto para claves API, frases de recuperación';

  @override
  String get addFieldSecretLabelPrompt =>
      'Etiqueta del campo (p. ej., secreto de API, clave de seguridad)';

  @override
  String get addFieldPinTitle => 'Código PIN';

  @override
  String get addFieldPinSubtitle => 'PIN numérico o código de acceso';

  @override
  String get addFieldTextTitle => 'Campo de texto';

  @override
  String get addFieldTextSubtitle =>
      'Texto personalizado de una línea (p. ej., número de cuenta)';

  @override
  String get addFieldTextLabelPrompt =>
      'Etiqueta del campo (p. ej., n.º de cuenta, ID de miembro)';

  @override
  String get addFieldNotesSubtitle => 'Notas u observaciones adicionales';

  @override
  String get addFieldUrlTitle => 'URL / sitio web secundario';

  @override
  String get addFieldUrlSubtitle =>
      'Dirección alternativa de inicio de sesión o portal';

  @override
  String get addFieldDateTitle => 'Fecha / caducidad';

  @override
  String get addFieldDateSubtitle =>
      'Fecha de renovación o fecha señalada en el calendario';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'Etiqueta del campo de fecha (p. ej., Caduca, Fecha de renovación)';

  @override
  String get addFieldSwitchTitle => 'Interruptor / booleano';

  @override
  String get addFieldSwitchSubtitle =>
      'Interruptor de activado / desactivado para opciones booleanas';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'Etiqueta del campo (p. ej., 2FA activada, Pago automático)';

  @override
  String get addFieldTagsTitle => 'Etiquetas';

  @override
  String get addFieldTagsSubtitle =>
      'Etiquetas separadas por punto y coma (p. ej., Personal; Finanzas)';

  @override
  String get addFieldSheetTitle => 'Añadir campo personalizado';

  @override
  String get addFieldSheetSubtitle =>
      'Elige un tipo de campo especializado o un atributo personalizado';

  @override
  String get addFieldNameHint => 'Introduce un nombre';

  @override
  String get addFieldSwitchDialogTitle => 'Añadir campo de interruptor';

  @override
  String get addFieldSwitchHint => 'p. ej., 2FA activada, Pago automático';

  @override
  String get addFieldDateDialogTitle => 'Añadir fecha / caducidad';

  @override
  String get addFieldDateHint => 'p. ej., Caduca, Fecha de renovación';

  @override
  String get addFieldDateValueLabel => 'Seleccionar fecha';

  @override
  String get addFieldDateValueHint => 'Toca para seleccionar la fecha';

  @override
  String get customFieldSwitchStateOn => 'Estado: activado';

  @override
  String get customFieldSwitchStateOff => 'Estado: desactivado';

  @override
  String get customFieldSwitchEnabled => 'Activado';

  @override
  String get customFieldSwitchDisabled => 'Desactivado';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'Texto';

  @override
  String get customFieldTextSubtitle => 'p. ej., número de cuenta, IFSC, notas';

  @override
  String get customFieldHiddenTitle => 'Oculto';

  @override
  String get customFieldHiddenSubtitle => 'enmascarado como una contraseña';

  @override
  String get customFieldPinSubtitle => 'solo dígitos, enmascarado';

  @override
  String get customFieldDateTitle => 'Fecha';

  @override
  String get customFieldDateSubtitle => 'elige una fecha del calendario';

  @override
  String get customFieldSwitchSubtitle =>
      'un interruptor de activado y desactivado';

  @override
  String get customFieldAuthenticatorTitle => 'Autenticador (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'clave secreta o token TOTP';

  @override
  String get customFieldNameEmpty => 'El nombre del campo no puede estar vacío';

  @override
  String customFieldNameReserved(String name) {
    return 'El propio elemento ya usa \"$name\". Elige otro nombre.';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'El campo \"$name\" ya existe';
  }

  @override
  String get customFieldTextNameHint =>
      'p. ej., Número de cuenta, Ciclo de facturación, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'p. ej., Respuesta de seguridad, Client Secret';

  @override
  String get customFieldPinNameHint =>
      'p. ej., PIN del cajero, Código de la puerta';

  @override
  String get customFieldDateNameHint =>
      'p. ej., Fecha de emisión, Fecha de renovación';

  @override
  String get customFieldSwitchNameHint =>
      'p. ej., Pago sin contacto activado, Pago automático';

  @override
  String get customFieldDateValueLabel => 'Valor de fecha';

  @override
  String get customFieldDateValueHint =>
      'Toca para elegir la fecha (AAAA-MM-DD)';

  @override
  String get customFieldTotpValueLabel => 'Clave secreta (TOTP)';

  @override
  String get customFieldValueLabel => 'Valor del campo';

  @override
  String get customFieldPinValueHint => 'Solo dígitos';

  @override
  String get customFieldTotpValueHint =>
      'Secreto Base32 (p. ej., JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'Valor';

  @override
  String get customFieldShowValue => 'Mostrar valor';

  @override
  String get customFieldHideValue => 'Ocultar valor';

  @override
  String get customFieldScanTotpTitle => 'Escanear código QR TOTP';

  @override
  String get customFieldScanTotpInvalid =>
      'No es un código QR TOTP válido. Alinea un código QR TOTP dentro del marco.';

  @override
  String get customFieldTypeSheetTitle => 'Seleccionar tipo de campo';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Añadir autenticador (2FA)',
        'hidden': 'Añadir campo oculto',
        'pin': 'Añadir campo PIN',
        'day': 'Añadir campo de fecha',
        'yesNo': 'Añadir campo de interruptor / booleano',
        'other': 'Añadir campo de texto',
      },
    );
    return '$_temp0';
  }

  @override
  String customFieldEditTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Editar autenticador (2FA)',
        'hidden': 'Editar campo oculto',
        'pin': 'Editar campo PIN',
        'day': 'Editar campo de fecha',
        'yesNo': 'Editar campo de interruptor / booleano',
        'other': 'Editar campo de texto',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'Actualizar';

  @override
  String get customFieldsDeleteTitle => 'Eliminar campo';

  @override
  String customFieldsDeleteMessage(String name) {
    return '¿Seguro que quieres eliminar \"$name\"?';
  }

  @override
  String get customFieldsValueYes => 'Sí';

  @override
  String get customFieldsValueNo => 'No';

  @override
  String get customFieldsRemoveTooltip => 'Quitar campo';

  @override
  String get customFieldsTitle => 'Campos personalizados';

  @override
  String get keyFileTypeGroup => 'Archivos de clave (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'No se pudo leer el archivo de clave: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'Quitar archivo de clave';

  @override
  String get keyFileAttached => 'Archivo de clave adjuntado';

  @override
  String get keyFileDialogChange => 'Cambiar archivo de clave...';

  @override
  String get keyFileDialogBrowse => 'Buscar archivo de clave...';

  @override
  String get keyFileDialogApply => 'Aplicar';

  @override
  String get keyFileSaveAndGenerate =>
      'Guardar y generar archivo de clave (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting =>
      'Buscar archivo de clave existente...';

  @override
  String get keyFileDialogTitle => 'Archivo de clave de la bóveda';

  @override
  String get keyFileDialogSubtitle =>
      'Selecciona el archivo de clave necesario para descifrar esta bóveda.';

  @override
  String get keyFileDialogNoneSelected =>
      'Ningún archivo de clave seleccionado';

  @override
  String get keyFileDialogProtectionTitle => 'Protección con archivo de clave';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'Protege tu nueva bóveda con un archivo de clave además de tu contraseña maestra.';

  @override
  String get keyFileDialogGenerateNew => 'Generar nuevo (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'Usar archivo de clave existente';

  @override
  String get keyFileDialogXmlFormat => 'Archivo de clave XML v2.0';

  @override
  String get keyFileDialogRegenerate => 'Volver a generar';

  @override
  String get keyFileDialogWarningTitle => 'Requisito de seguridad importante';

  @override
  String get keyFileDialogWarningMessage =>
      'Para desbloquear tu bóveda se necesitan tanto tu contraseña maestra como este archivo de clave. Si pierdes cualquiera de los dos, tu bóveda no se podrá recuperar.';

  @override
  String get keyFileKeePassTypeGroup => 'Archivo de clave de KeePass (*.keyx)';

  @override
  String get keyFileErrorTitle => 'Error del archivo de clave';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'No se pudo generar o guardar el archivo de clave: $error';
  }

  @override
  String get keyFileInvalidTitle => 'Archivo de clave no válido';

  @override
  String get keyFileSaveFirst =>
      'Guarda el archivo de clave generado para crear la bóveda protegida.';

  @override
  String get keyFileSelectFirst =>
      'Selecciona un archivo de clave existente o cambia a la opción de generar uno nuevo.';

  @override
  String get keyFileUnnamed => 'archivo de clave';

  @override
  String get keyFileChange => 'Cambiar';

  @override
  String get keyFileConfigure => 'Configurar...';

  @override
  String get keyFileSaveAgain => 'Volver a guardar';

  @override
  String get keyFileSelectExisting => 'Seleccionar archivo de clave existente';

  @override
  String get keyFileUse => 'Usar archivo de clave';

  @override
  String get keyFileUseSubtitle =>
      'Protege esta bóveda con un archivo de clave además de la contraseña maestra.';

  @override
  String get keyFileNoticeTitle => 'Aviso de seguridad importante';

  @override
  String get keyFileNoticeMessage =>
      'Para desbloquear tu bóveda se necesitan tanto tu contraseña maestra como este archivo de clave. Guarda el archivo de clave en un lugar distinto al de tu bóveda. Si pierdes este archivo de clave, tu bóveda no se podrá recuperar.';

  @override
  String get keyFileNotConfiguredTitle => 'Archivo de clave aún sin configurar';

  @override
  String get keyFileNotConfiguredMessage =>
      'Genera un nuevo archivo .keyx o selecciona uno existente.';

  @override
  String get keyFileGenerateNew => 'Generar archivo de clave nuevo';

  @override
  String get keyFileUseExisting => 'Usar archivo de clave existente';

  @override
  String get iconSelectorChangeIcon => 'Cambiar icono';

  @override
  String get saveFileMoreOptions => 'Más opciones';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count segundos',
      one: 'Queda 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'Mostrar contraseña';

  @override
  String get textFieldHidePassword => 'Ocultar contraseña';

  @override
  String get textFieldClear => 'Borrar texto';

  @override
  String get textFieldSearchHint => 'Buscar...';

  @override
  String get moveOrCopyTitle => '¿Mover o copiar a la bóveda?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'La carpeta seleccionada está en \"$vaultName\".\n\n¿Quieres mover o copiar este elemento a la otra bóveda?';
  }

  @override
  String get moveOrCopyCopyItem => 'Copiar elemento';

  @override
  String get moveOrCopyMoveItem => 'Mover elemento';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'Elemento copiado a la carpeta \"$folderName\" de \"$vaultName\".';
  }

  @override
  String get masterPasswordChangeFailedTitle =>
      'Error al cambiar la contraseña';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'No se pudo cambiar la contraseña maestra. La bóveda sigue sin cambios, con tus credenciales actuales.\n\nError: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'Bóveda de destino';

  @override
  String get masterPasswordChangeCurrentGroup => 'Contraseña actual';

  @override
  String get masterPasswordChangeNewGroup => 'Contraseña nueva';

  @override
  String get masterPasswordChangeConfirmGroup => 'Confirmar contraseña nueva';

  @override
  String get masterPasswordChangeKeyFileGroup => 'Archivo de clave';

  @override
  String get masterPasswordChangeSubmit => 'Cambiar contraseña maestra';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'Archivo de clave nuevo: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed =>
      'Archivo de clave nuevo: seleccionado';

  @override
  String get masterPasswordChangeKeyFileAdd => 'Añadir archivo de clave';

  @override
  String get masterPasswordChangeVaultActive => 'Activa';

  @override
  String get masterPasswordChangeOpenVault => 'Abrir bóveda';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'Introduce tu contraseña maestra actual';

  @override
  String get masterPasswordChangeNewMissing =>
      'Introduce una contraseña maestra nueva';

  @override
  String get masterPasswordChangeNewTooShort =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'Confirma la contraseña maestra nueva';

  @override
  String get masterPasswordChangeMismatch =>
      'Las contraseñas nuevas no coinciden';

  @override
  String get masterPasswordChangeUnchanged =>
      'La contraseña nueva debe ser distinta de la actual';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'La contraseña maestra actual es incorrecta';

  @override
  String get masterPasswordChangeSuccess =>
      'Contraseña maestra cambiada correctamente';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'Contraseña maestra cambiada. Vuelve a seleccionar el archivo de clave la próxima vez que desbloquees.';

  @override
  String get masterPasswordChangeHeadline =>
      'Cambiar la contraseña maestra de la bóveda';

  @override
  String get masterPasswordChangeSubtitle =>
      'Confirma tu contraseña actual y después elige una nueva.';

  @override
  String get masterPasswordChangeCurrentHint =>
      'Introduce la contraseña maestra actual';

  @override
  String get masterPasswordChangeNewHint =>
      'Introduce la contraseña maestra nueva';

  @override
  String get masterPasswordChangeConfirmHint =>
      'Confirma la contraseña maestra nueva';

  @override
  String get masterPasswordChangeWarning =>
      'Asegúrate de anotar o memorizar tu contraseña nueva. Si pierdes tu contraseña maestra, tu bóveda no se podrá recuperar.';

  @override
  String get masterPasswordChangeKeyFileKept =>
      'Se conserva el archivo de clave actual';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'Se quitará el archivo de clave (la bóveda usará solo contraseña).';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'Sin archivo de clave (solo contraseña)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'No hay bóvedas abiertas';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'Primero abre o desbloquea una bóveda para cambiar su contraseña maestra.';

  @override
  String get passwordInputHidePassword => 'Ocultar contraseña';

  @override
  String get iconSelectorAddImage => 'Usar tu propia imagen';

  @override
  String get importExportNoCredential =>
      'Se requiere una contraseña maestra o un archivo de clave para la base de datos KDBX exportada.';

  @override
  String get importExportNothingSelected =>
      'No hay entradas seleccionadas que se puedan exportar.';

  @override
  String get importExportCancelled => 'Exportación cancelada.';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se exportaron correctamente $count credenciales a un KDBX cifrado.',
      one: 'Se exportó correctamente 1 credencial a un KDBX cifrado.',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se exportaron $count credenciales a $format.',
      one: 'Se exportó 1 credencial a $format.',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return 'No se pudo exportar a $format: $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return 'No se pudo importar $format: $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'Error al importar: contraseña incorrecta o archivo KDBX no válido ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'Error al importar. Tu bóveda no se modificó: $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'Réplica de la bóveda combinada. Añadidas: $added, actualizadas: $updated, eliminadas: $deleted.';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'KDBX combinado correctamente. Entradas nuevas añadidas: $added, entradas actualizadas: $updated.';
  }

  @override
  String get importExportJsonEncrypted =>
      'Las exportaciones JSON cifradas no se pueden importar directamente sin su clave de cifrado.';

  @override
  String get importExportJsonEmpty =>
      'No se encontraron credenciales válidas en el JSON.';

  @override
  String importExportComplete(String format, String details) {
    return 'Importación de $format completada: $details.';
  }

  @override
  String importExportCountAdded(int count) {
    return 'añadidas: $count';
  }

  @override
  String importExportCountUpdated(int count) {
    return 'actualizadas: $count';
  }

  @override
  String importExportCountSkipped(int count) {
    return 'duplicados omitidos: $count';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return 'Sincronizado con $provider.';
  }

  @override
  String get syncNothingToUpload =>
      'No hay nada que subir: no se encontró ninguna copia de trabajo local de esta bóveda. Guarda la bóveda y vuelve a sincronizar.';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return 'Bóveda sincronizada con $provider.';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'Proveedor no compatible: $provider';
  }

  @override
  String syncError(Object error) {
    return 'Error de sincronización: $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return 'Bóveda subida a $provider.';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return 'Se descargó la última versión de la bóveda desde $provider.';
  }

  @override
  String syncUpToDateOn(String provider) {
    return 'La bóveda está al día en $provider.';
  }

  @override
  String syncOtherCredentials(String provider) {
    return 'La bóveda remota en $provider usa credenciales maestras distintas.';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return 'Las modificaciones simultáneas en $provider persistieron tras $count intentos.';
  }

  @override
  String syncFailedWith(String provider) {
    return 'No se pudo sincronizar con $provider.';
  }

  @override
  String get syncUpToDate => 'La bóveda está al día.';

  @override
  String get syncUploaded => 'Bóveda subida correctamente.';

  @override
  String get syncDownloaded => 'Bóveda descargada y actualizada localmente.';

  @override
  String get syncDriveUpToDate => 'La bóveda de Google Drive está al día.';

  @override
  String get syncDriveMigrated =>
      'La bóveda se migró a la carpeta visible KeyNest en Google Drive.';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'Combinado. Añadidas: $added, actualizadas: $updated, eliminadas: $deleted.';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return 'Copiado al portapapeles: $label.';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return 'Copiado: $label. Se borrará automáticamente en $seconds s.';
  }

  @override
  String get biometricEnableTitle => 'Activar biometría';

  @override
  String get biometricEnableSubtitle =>
      'Autentícate para activar el desbloqueo biométrico de tu bóveda';

  @override
  String get biometricEnableReason =>
      'Activar el desbloqueo biométrico de tu bóveda';

  @override
  String get biometricUpdateTitle => 'Actualizar credenciales biométricas';

  @override
  String get biometricUpdateSubtitle =>
      'Autentícate para actualizar las credenciales biométricas';

  @override
  String get biometricUpdateReason =>
      'Actualizar las credenciales biométricas de tu bóveda';

  @override
  String get biometricUnlockTitle => 'Desbloquear KeyNest';

  @override
  String get biometricUnlockSubtitle =>
      'Verifica tu biometría para desbloquear la bóveda';

  @override
  String get biometricUnlockReason => 'Desbloquear KeyNest con biometría';

  @override
  String get vaultChangedOutside =>
      'El archivo de la bóveda se modificó fuera de KeyNest desde la última vez que se leyó.';

  @override
  String get backupWrongPassword =>
      'No se pudo abrir la copia de seguridad con la contraseña maestra actual.';

  @override
  String get backupOtherVault =>
      'La copia de seguridad pertenece a otra bóveda.';

  @override
  String get vaultWriteNotVerified =>
      'La bóveda se escribió, pero no se pudo volver a leer para verificarla. Guarda de nuevo.';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'La bóveda no se guardó por completo ($actual de $expected bytes verificados). Tus cambios siguen abiertos en la app: guarda de nuevo. La versión anterior se conservó como copia de seguridad interna.';
  }

  @override
  String get duplicateReasonIdentical =>
      'Entrada idéntica (coinciden todos los campos)';

  @override
  String get locationInternalStorage => 'Almacenamiento interno';

  @override
  String get locationSdCard => 'Tarjeta SD';

  @override
  String get locationSelected => 'Ubicación de almacenamiento seleccionada';

  @override
  String get locationCustom => 'Ubicación de almacenamiento personalizada';

  @override
  String get locationLocal => 'Almacenamiento local';

  @override
  String get cloudConfigEmailNotClientId =>
      'Esto es una dirección de correo electrónico, no un Client ID de OAuth. Introduce el Client ID que termina en .apps.googleusercontent.com';

  @override
  String get cloudConfigSecretNotClientId =>
      'Esto es un Client Secret, no un Client ID. Introduce el Client ID que termina en .apps.googleusercontent.com';

  @override
  String get cloudConfigClientIdEnding =>
      'El Client ID debe terminar en \".apps.googleusercontent.com\".';

  @override
  String get cloudConfigClientIdFormat =>
      'Formato de Client ID no válido (debe empezar por el número de proyecto, p. ej., 123456789-abcdef.apps.googleusercontent.com).';

  @override
  String get categoryGeneral => 'General';

  @override
  String get categorySocialMedia => 'Redes sociales';

  @override
  String get categoryEmail => 'Correo electrónico';

  @override
  String get categoryBanking => 'Banca';

  @override
  String get categoryMobileBanking => 'Banca móvil';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categoryEntertainment => 'Entretenimiento';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryGaming => 'Juegos';

  @override
  String get categoryCrypto => 'Criptomonedas';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryOther => 'Otros';

  @override
  String get typePaymentCard => 'Tarjeta de pago';

  @override
  String get typeSecureNote => 'Nota segura';

  @override
  String get typeTwoFactor => 'Autenticador 2FA';

  @override
  String get typeRecord => 'Registro';

  @override
  String get recordWifiPassword => 'Contraseña de Wi-Fi';

  @override
  String get recordSshKey => 'Clave SSH';

  @override
  String get recordSoftwareLicense => 'Licencia de software';

  @override
  String get recordApiCredential => 'Credencial de API';

  @override
  String get recordCombinationLock => 'Candado de combinación';

  @override
  String get recordIdCard => 'Documento de identidad';

  @override
  String get recordPassport => 'Pasaporte';

  @override
  String get recordSocialSecurityNumber => 'Número de seguridad social';

  @override
  String get recordNationalInsuranceNumber => 'N.º de National Insurance';

  @override
  String get recordTaxNumber => 'Número fiscal';

  @override
  String get recordBirthCertificate => 'Certificado de nacimiento';

  @override
  String get recordMarriageCertificate => 'Certificado de matrimonio';

  @override
  String get recordDatabase => 'Base de datos';

  @override
  String get recordServer => 'Servidor';

  @override
  String get recordFtpInfo => 'Datos de FTP';

  @override
  String get recordInternetProvider => 'Proveedor de Internet';

  @override
  String get recordWebHosting => 'Alojamiento web';

  @override
  String get recordWirelessRouter => 'Router inalámbrico';

  @override
  String get recordRewardProgram => 'Programa de recompensas';

  @override
  String get recordMembership => 'Membresía';

  @override
  String get recordVehicle => 'Vehículo';

  @override
  String get preferencesLanguageMessage =>
      'Los términos técnicos se quedan en inglés.';

  @override
  String get recordDriversLicence => 'Licencia de conducir';

  @override
  String get cardTypeCredit => 'Crédito';

  @override
  String get cardTypeDebit => 'Débito';

  @override
  String get cardNetworkAuto => 'Automática';

  @override
  String get commonEmail => 'Correo electrónico';

  @override
  String get vaultManagerTrash => 'Papelera';

  @override
  String get csvFieldTotp => 'Secreto TOTP / 2FA';

  @override
  String get csvFieldCategory => 'Carpeta / categoría';

  @override
  String get csvFieldExpiry => 'Fecha de caducidad';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'Hay varias columnas ($columns) asignadas a \'$field\'. Asigna cada campo estándar a una sola columna.';
  }

  @override
  String csvErrorEmptyName(String column) {
    return 'El nombre del campo personalizado de la columna \'$column\' no puede estar vacío.';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'Nombre de campo personalizado duplicado: \'$name\'. Da a cada campo personalizado un nombre distinto para evitar sobrescribir datos.';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'Asigna al menos una columna a \'$field\'.';
  }

  @override
  String csvColumnNumber(int number) {
    return 'Columna $number';
  }

  @override
  String get csvWarningNoUsername =>
      'No hay ninguna columna asignada a Nombre de usuario ni a Correo electrónico. Se recomienda al menos uno de los dos en las entradas de inicio de sesión.';

  @override
  String get csvIssueEmptyRow =>
      'La fila está vacía en todas las columnas asignadas.';

  @override
  String get csvIssueNoTitle => 'Falta el título o está vacío.';

  @override
  String get csvIssueNoLogin =>
      'Faltan el nombre de usuario, el correo electrónico y la contraseña.';

  @override
  String csvUntitledRow(int number) {
    return 'Sin título (fila $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'El archivo de clave está vacío (0 bytes). Un archivo de clave válido debe contener material de clave.';

  @override
  String get keyFileErrorTooLarge =>
      'El archivo de clave supera el tamaño máximo permitido de 32 MB.';

  @override
  String get keyFileErrorHash =>
      'Archivo de clave XML dañado: el hash de verificación no coincide con los datos de la clave. Es posible que el archivo de clave esté dañado.';

  @override
  String csvImportCustomDestination(String name) {
    return 'Personalizado: $name';
  }
}
