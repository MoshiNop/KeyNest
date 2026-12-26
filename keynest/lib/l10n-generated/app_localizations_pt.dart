// ignore_for_file: omit_local_variable_types,unused_local_variable

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get fieldUserName => 'Usuário';

  @override
  String get fieldPassword => 'Senha';

  @override
  String get fieldWebsite => 'Site';

  @override
  String get fieldTitle => 'Título';

  @override
  String get fieldTotp => 'Senha de uso único (baseada em tempo)';

  @override
  String get selectItem => 'Selecionar';

  @override
  String get selectKeepassFile => 'Abrir um cofre';

  @override
  String get createNewFile => 'Criar novo arquivo';

  @override
  String get openLocalFile => 'Abrir arquivo local';

  @override
  String get openFile => 'Abrir arquivo';

  @override
  String get quickUnlockingFiles => 'Desbloqueando arquivos rapidamente …';

  @override
  String openFileProgress(Object fileName, Object current, Object totalCount) {
    return 'Abrindo $fileName … ($current / $totalCount)';
  }

  @override
  String get noFilesHaveBeenOpenYet => 'Nenhum arquivo foi aberto ainda.';

  @override
  String get preferenceLanguage => 'Idioma';

  @override
  String get preferenceTheme => 'Tema';

  @override
  String get preferenceThemeLight => 'Claro';

  @override
  String get preferenceThemeDark => 'Escuro';

  @override
  String get preferenceSystemDefault => 'Padrão do sistema';

  @override
  String get lockAllFiles => 'Bloquear todos os arquivos abertos';

  @override
  String get preferenceAllowScreenshots => 'Permitir capturas de tela do app';

  @override
  String get preferenceEnableAutoFill => 'Ativar preenchimento automático';

  @override
  String get enableAutofillSuggestionBanner =>
      'Você pode preencher campos em outros apps ativando o preenchimento automático!';

  @override
  String get dismissAutofillSuggestionBannerButton => 'Dispensar';

  @override
  String get enableAutofillSuggestionBannerButton => 'Ativar';

  @override
  String get preferenceAutoFillDescription =>
      'Compatível apenas com o Android Oreo (8.0) ou posterior.';

  @override
  String get preferenceTitle => 'Configurações';

  @override
  String get preferenceEnableSystemWideShortcuts =>
      'Ativar atalhos em todo o sistema';

  @override
  String get preferenceEnableSystemWideShortcutsHelp =>
      'Registra ctrl+alt+f como atalho em todo o sistema para abrir a busca.';

  @override
  String get aboutAppName => 'KeyNest';

  @override
  String get unableToLaunchUrlTitle => 'Não foi possível abrir a URL';

  @override
  String unableToLaunchUrlDescription(Object url, Object openError) {
    return 'Não foi possível abrir $url: $openError';
  }

  @override
  String get unableToLaunchUrlNoHandler =>
      'Nenhum aplicativo disponível para a URL.';

  @override
  String launchedUrl(Object url) {
    return 'URL aberta: $url';
  }

  @override
  String get menuItemGeneratePassword => 'Gerar senha';

  @override
  String get menuItemPreferences => 'Configurações';

  @override
  String get menuItemOpenAnotherFile => 'Abrir outro arquivo';

  @override
  String get menuItemSupport => 'Enviar logs';

  @override
  String get menuItemForum => 'Fórum de suporte';

  @override
  String get menuItemForumSubtitle => 'Relate problemas e obtenha ajuda';

  @override
  String get menuItemHelp => 'Ajuda';

  @override
  String get menuItemHelpSubtitle => 'Mostrar documentação';

  @override
  String get menuItemAbout => 'Sobre';

  @override
  String get passwordPlainText => 'Revelar senha';

  @override
  String get generatorPassword => 'Senha';

  @override
  String get generatePassword => 'Gerar senha';

  @override
  String get doneButtonLabel => 'Concluir';

  @override
  String get useAsDefault => 'Usar como padrão';

  @override
  String get characterSetLowerCase => 'Minúsculas (a-z)';

  @override
  String get characterSetUpperCase => 'Maiúsculas (A-Z)';

  @override
  String get characterSetNumeric => 'Números (0-9)';

  @override
  String get characterSetUmlauts => 'Tremas (ä)';

  @override
  String get characterSetSpecial => 'Especiais (@%+)';

  @override
  String get length => 'Comprimento';

  @override
  String get customLength => 'Comprimento personalizado';

  @override
  String customLengthHelperText(Object customMinLength) {
    return 'Usado apenas para comprimento > $customMinLength';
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
      other: '$numFilesString arquivos salvos: $files',
      one: '$numFilesString arquivo salvo: $files',
    );
    return '$_temp0';
  }

  @override
  String get lockFiles => 'Bloquear arquivos';

  @override
  String get searchHint => 'Buscar';

  @override
  String get searchButtonLabel => 'Buscar';

  @override
  String get clear => 'Limpar';

  @override
  String get autofillFilterPrefix => 'Filtro:';

  @override
  String get autofillMatchPrefix => 'Entradas correspondentes a:';

  @override
  String get autofillPrompt =>
      'Selecione a entrada de senha para o preenchimento automático.';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência.';

  @override
  String get noTitle => '(sem título)';

  @override
  String get noUsername => '(sem nome de usuário)';

  @override
  String get swipeCopyPassword => 'Copiar senha';

  @override
  String get swipeCopyUsername => 'Copiar nome de usuário';

  @override
  String get copyUsernameNotExists =>
      'A entrada não tem nome de usuário definido.';

  @override
  String get copyPasswordNotExists => 'A entrada não tem senha definida.';

  @override
  String get doneCopiedField => 'Copiado.';

  @override
  String copiedFieldEmpty(Object fieldName) {
    return 'O campo $fieldName está vazio.';
  }

  @override
  String get loading => 'Carregando';

  @override
  String get loadingFile => 'Carregando arquivo …';

  @override
  String get internalFile => 'Arquivo interno';

  @override
  String get internalFileSubtitle =>
      'Banco de dados criado anteriormente com o KeyNest';

  @override
  String get filePicker => 'Seletor de arquivos';

  @override
  String get filePickerSubtitle => 'Abrir arquivo do dispositivo.';

  @override
  String get credentialsAppBarTitle => 'Credenciais';

  @override
  String get masterPasswordInputLabel => 'Senha';

  @override
  String get masterPasswordIncorrectValidator => 'Senha inválida';

  @override
  String get useKeyFile => 'Usar arquivo-chave';

  @override
  String get saveMasterPasswordBiometric =>
      'Salvar a senha no armazenamento de chaves biométrico?';

  @override
  String get close => 'Fechar';

  @override
  String get errorOpenFileInvalidFileStructureTitle =>
      'Tentativa de abrir um tipo de arquivo inválido';

  @override
  String errorOpenFileInvalidFileStructureBody(Object fileName) {
    return 'O arquivo ($fileName) não parece ser um arquivo KDBX válido. Escolha um arquivo KDBX válido ou crie um novo banco de dados de senhas.';
  }

  @override
  String get loadFromUrl => 'Baixar de uma URL';

  @override
  String get loadFromUrlEnterUrl => 'Digite a URL';

  @override
  String get loadFromUrlErrorEnterFullUrl =>
      'Digite a URL completa, começando com http:// ou https://';

  @override
  String get loadFromUrlErrorInvalidUrl => 'Digite uma URL válida.';

  @override
  String get linuxAppArmorWarning =>
      'O KeyNest precisa de permissão para se comunicar com o Secret Service e armazenar as credenciais do armazenamento em nuvem.\nExecute o seguinte comando:';

  @override
  String get cancel => 'Cancelar';

  @override
  String get errorLoadFileFromSourceTitle => 'Erro ao abrir o arquivo.';

  @override
  String errorLoadFileFromSourceBody(Object source, Object error) {
    return 'Não foi possível abrir $source.\n$error';
  }

  @override
  String get errorUnlockFileTitle => 'Não foi possível abrir o arquivo';

  @override
  String errorUnlockFileBody(Object error) {
    return 'Erro desconhecido ao tentar abrir o arquivo. $error';
  }

  @override
  String get dialogContinue => 'Continuar';

  @override
  String get dialogSendErrorReport => 'Enviar relatório de erro';

  @override
  String get dialogReportErrorForum => 'Relatar erro no fórum/ajuda';

  @override
  String get groupFilterDescription =>
      'Selecione quais grupos mostrar (recursivamente)';

  @override
  String get groupFilterSelectAll => 'Selecionar tudo';

  @override
  String get groupFilterDeselectAll => 'Desmarcar tudo';

  @override
  String get createSubgroup => 'Criar subgrupo';

  @override
  String get editAction => 'Editar';

  @override
  String get masterPasswordDescription =>
      'A senha mestra é usada para criptografar com segurança seu banco de dados de senhas. Não se esqueça dela: ela não pode ser recuperada.';

  @override
  String get unsavedChangesWarningTitle => 'Alterações não salvas';

  @override
  String get unsavedChangesWarningBody =>
      'Ainda há alterações não salvas. Deseja descartar as alterações?';

  @override
  String get unsavedChangesDiscardActionLabel => 'Descartar alterações';

  @override
  String get deletePermanentlyAction => 'Excluir permanentemente';

  @override
  String get deleteAction => 'Excluir';

  @override
  String get deletedEntry => 'Entrada excluída.';

  @override
  String get successfullyDeletedGroup => 'Grupo excluído.';

  @override
  String get undoButtonLabel => 'Desfazer';

  @override
  String get saveButtonLabel => 'Salvar';

  @override
  String get webDavSettings => 'Configurações do WebDAV';

  @override
  String get webDavUrlLabel => 'URL';

  @override
  String get webDavUrlHelperText => 'URL base do seu serviço WebDAV.';

  @override
  String get webDavUrlValidatorError => 'Digite uma URL';

  @override
  String get webDavUrlValidatorInvalidUrlError =>
      'Digite uma URL válida com http:// ou https://';

  @override
  String get webDavAuthUser => 'Nome de usuário';

  @override
  String get webDavPassword => 'Senha';

  @override
  String get mergeSuccessDialogTitle => 'Banco de dados de senhas mesclado';

  @override
  String mergeSuccessDialogMessage(Object fileName, Object mergeSummary) {
    return 'Conflito detectado ao salvar $fileName; o arquivo foi mesclado com sucesso com o arquivo remoto: \n\n$mergeSummary';
  }

  @override
  String permanentlyDeleteEntryConfirm(Object title) {
    return 'Isso excluirá permanentemente a entrada de senha $title. Não será possível desfazer. Deseja continuar?';
  }

  @override
  String get permanentlyDeletedEntrySnackBar =>
      'Entrada excluída permanentemente.';

  @override
  String get initialNewGroupName => 'Novo grupo';

  @override
  String get deleteGroupErrorTitle => 'Não foi possível excluir o grupo';

  @override
  String get deleteGroupErrorBodyContainsGroup =>
      'Este grupo ainda contém outros grupos. No momento, só é possível excluir grupos vazios.';

  @override
  String get deleteGroupErrorBodyContainsEntries =>
      'Este grupo ainda contém entradas de senha. No momento, só é possível excluir grupos vazios.';

  @override
  String get groupListAppBarTitle => 'Grupos';

  @override
  String get groupListFilterAppbarTitle => 'Filtrar por grupos';

  @override
  String get clearQuickUnlock => 'Limpar armazenamento biométrico';

  @override
  String get clearQuickUnlockSubtitle => 'Remover senhas mestras salvas';

  @override
  String get unlock => 'Desbloquear arquivos';

  @override
  String get clearQuickUnlockSuccess =>
      'As senhas mestras salvas foram removidas do armazenamento biométrico.';

  @override
  String get diacOptIn => 'Aceito receber novidades e pesquisas no app.';

  @override
  String browserAutofillThirdPartyModeTitle(String browserName) {
    return 'Ativar preenchimento automático no $browserName';
  }

  @override
  String browserAutofillThirdPartyModeSubtitle(String browserName) {
    return 'O $browserName usa atualmente o próprio gerenciador de senhas. Toque para abrir as configurações dele e selecione “Preencher automaticamente usando outro serviço”; depois, reinicie o $browserName.';
  }

  @override
  String get enableAutofillDebug =>
      'Preenchimento automático: ativar depuração';

  @override
  String get enableAutofillDebugSubtitle =>
      'Mostra informações sobrepostas em cada campo de entrada';

  @override
  String get createPasswordDatabase => 'Criar banco de dados de senhas';

  @override
  String get nameNewPasswordDatabase => 'Nome do novo banco de dados';

  @override
  String get validatorNameMissing =>
      'Digite um nome para o novo banco de dados.';

  @override
  String get inputMasterPasswordText => 'Senha mestra';

  @override
  String get masterPasswordMissingCreate =>
      'Digite uma senha segura e fácil de lembrar.';

  @override
  String get createDatabaseAction => 'Criar banco de dados';

  @override
  String get databaseExistsError => 'O arquivo já existe';

  @override
  String databaseExistsErrorDescription(Object filePath) {
    return 'Erro ao tentar criar o banco de dados $filePath. O arquivo já existe. Escolha outro nome.';
  }

  @override
  String get databaseCreateDefaultName => 'SenhasPessoais';

  @override
  String passwordScore(Object score) {
    return 'Força: $score de 4';
  }

  @override
  String get entryInfoGroup => 'Grupo:';

  @override
  String sizeBytes(Object count) {
    return '$count bytes';
  }

  @override
  String get entryAddAttachment => 'Adicionar anexo';

  @override
  String get entryAttachmentSizeWarning =>
      'Os arquivos anexados serão incorporados ao arquivo de senhas. Isso pode aumentar significativamente o tempo necessário para abrir/salvar senhas.';

  @override
  String get iconPngSizeWarning =>
      'Os ícones personalizados serão incorporados ao arquivo de senhas. Isso pode aumentar significativamente o tempo necessário para abrir/salvar senhas.';

  @override
  String get notPngError => 'O arquivo escolhido não é um PNG.';

  @override
  String get entryAddField => 'Adicionar campo';

  @override
  String get swipeCopyField => 'Copiar campo';

  @override
  String get fieldRename => 'Renomear';

  @override
  String get fieldProtect => 'Proteger valor';

  @override
  String get fieldUnprotect => 'Desproteger valor';

  @override
  String get fieldPresent => 'Mostrar em tela cheia';

  @override
  String get backupButton => 'Salvar na nuvem';

  @override
  String get dismissBackupButton => 'Dispensar';

  @override
  String backupWarningMessage(Object databasename) {
    return 'Suas senhas em $databasename estão salvas apenas localmente!';
  }

  @override
  String get saveAs => 'Salvar em...';

  @override
  String get saving => 'Salvando';

  @override
  String cloudStorageAppBarTitle(Object cloudStorageName) {
    return 'Armazenamento em nuvem - $cloudStorageName';
  }

  @override
  String get cloudStorageLogInCaption =>
      'Você será redirecionado para autorizar o KeyNest a acessar seus dados.';

  @override
  String get cloudStorageLogInCode => 'Digite o código';

  @override
  String launchUrlError(Object url) {
    return 'Não foi possível abrir a URL. Acesse $url';
  }

  @override
  String cloudStorageLogInActionLabel(Object cloudStorageName) {
    return 'Entrar no $cloudStorageName';
  }

  @override
  String cloudStorageAuthCodeDialogTitle(Object cloudStorageName) {
    return 'Autenticação no $cloudStorageName';
  }

  @override
  String get cloudStorageAuthCodeLabel => 'Código de autenticação';

  @override
  String get cloudStorageAuthErrorTitle => 'Erro na autenticação';

  @override
  String cloudStorageAuthErrorMessage(
    Object cloudStorageName,
    Object errorMessage,
  ) {
    return 'Erro ao tentar autenticar no $cloudStorageName: $errorMessage';
  }

  @override
  String get cloudStorageSearchBoxLabel => 'Termo de busca';

  @override
  String cloudStorageItemsInFolder(Object itemCount) {
    return 'Itens nesta pasta: $itemCount.';
  }

  @override
  String get errorWhileSavingTitle => 'Erro ao salvar';

  @override
  String errorWhileSavingBody(Object errorMessage) {
    return 'Não foi possível salvar o arquivo: $errorMessage';
  }

  @override
  String get databaseDoesNotSupportSaving =>
      'Este banco de dados não permite salvar. Abra um arquivo de banco de dados local ou use \"Salvar em...\".';

  @override
  String get otpInvalidKeyTitle => 'Chave inválida';

  @override
  String get otpInvalidKeyBody =>
      'O texto informado não é um código TOTP base32 válido. Verifique o que você digitou.';

  @override
  String get otpUnsupportedMigrationTitle => 'Migração de OTP não compatível';

  @override
  String otpUnsupportedMigrationBody(Object uriCount) {
    return 'No momento, só aceitamos migrações de um único item. Recebidos: $uriCount';
  }

  @override
  String get otpPromptTitle => 'Autenticação baseada em tempo';

  @override
  String get otpPromptHelperText => 'Digite a chave baseada em tempo.';

  @override
  String otpErrorMessageGeneration(Object errorMessage) {
    return 'Não foi possível mostrar o código: $errorMessage';
  }

  @override
  String get otpCopySecretActionLabel => 'Copiar chave secreta';

  @override
  String get otpEntryLabel => 'Código de uso único';

  @override
  String get entryFieldActionRevealField => 'Mostrar campo protegido';

  @override
  String get entryAttachmentOpenActionLabel => 'Abrir';

  @override
  String get entryAttachmentShareActionLabel => 'Compartilhar';

  @override
  String get entryAttachmentShareSubject => 'Anexo';

  @override
  String get entryAttachmentSaveActionLabel => 'Salvar no dispositivo';

  @override
  String get entryAttachmentRemoveActionLabel => 'Remover';

  @override
  String entryAttachmentRemoveConfirm(Object attachmentLabel) {
    return 'Deseja mesmo excluir $attachmentLabel?';
  }

  @override
  String get entryRenameFieldPromptTitle => 'Renomear campo';

  @override
  String get removerecentfile => 'Ocultar';

  @override
  String get entryRenameFieldPromptLabel => 'Digite o novo nome do campo';

  @override
  String get promptDialogPasteActionTooltip => 'Colar da área de transferência';

  @override
  String get promptDialogPasteHint =>
      'Dica: se precisar colar, experimente o botão à esquerda ;-)';

  @override
  String get genericErrorDialogTitle => 'Erro ao executar a ação';

  @override
  String genericErrorDialogBody(Object errorMessage) {
    return 'Ocorreu um erro inesperado. $errorMessage';
  }

  @override
  String get saveAsEntryLocalFile => 'Arquivo local';

  @override
  String get fileTypePngs => 'Imagens (png)';

  @override
  String get selectIconDialogAction => 'Selecionar ícone';

  @override
  String get passwordFilterHideDeleted => 'Ocultar entradas excluídas';

  @override
  String get passwordFilterOnlyDeleted => 'Entradas excluídas';

  @override
  String changesWithoutSaving(Object fileName) {
    return 'Você fez alterações em \"$fileName\", que não permite gravar alterações.';
  }

  @override
  String get changesSaveLocally => 'Salvar localmente';

  @override
  String get databaseRenameInputLabel => 'Digite o nome do banco de dados';

  @override
  String get databasePath => 'Caminho';

  @override
  String get databaseColor => 'Cor';

  @override
  String get databaseColorChoose =>
      'Selecione uma cor para diferenciar os arquivos.';

  @override
  String get databaseAutofill => 'Preenchimento automático';

  @override
  String get databaseAutofillSubtitle =>
      'Oferecer as entradas deste banco de dados quando apps e sites pedirem uma senha.';

  @override
  String get databaseAutofillCopyWarning =>
      'Uma cópia criptografada deste banco de dados é mantida para o preenchimento automático até você desativá-lo ou fechar o banco de dados.';

  @override
  String get databaseAutofillNeedsKdbx4 =>
      'O preenchimento automático requer KDBX 4. Atualize este banco de dados abaixo para usá-lo.';

  @override
  String get databaseAutofillSystemHint =>
      'Ative também o KeyNest em Ajustes › Geral › Preenchimento Automático e Senhas.';

  @override
  String get databaseKdbxVersion => 'Versão do arquivo KDBX';

  @override
  String databaseKdbxUpgradeVersion(Object versionName) {
    return 'Atualizar para $versionName';
  }

  @override
  String get databaseKdbxUpgradeSuccessful =>
      'Arquivo atualizado e salvo com sucesso.';

  @override
  String get databaseReload => 'Recarregar e mesclar';

  @override
  String progressStatus(Object statusProgress) {
    return 'Status: $statusProgress';
  }

  @override
  String finishedMerge(Object status) {
    return 'Mesclagem concluída $status';
  }

  @override
  String get closeAndLockFile => 'Fechar/bloquear';

  @override
  String get addNewPasswordButtonLabel => 'Adicionar nova senha';

  @override
  String get unnamedGroupPlaceholder => '(Sem nome)';

  @override
  String get editGroupScreenTitle => 'Editar grupo';

  @override
  String get editGroupGroupNameLabel => 'Nome do grupo';

  @override
  String get files => 'Arquivos';

  @override
  String get newGroupDialogTitle => 'Novo grupo';

  @override
  String get newGroupDialogInputLabel => 'Nome do novo grupo';

  @override
  String get groupActionShowPasswords => 'Mostrar senhas';

  @override
  String get groupActionDelete => 'Excluir';

  @override
  String get logoutTooltip => 'Sair';

  @override
  String get shareCodeInputDialogScan => 'Ler QR Code';

  @override
  String get changeMasterPasswordActionLabel => 'Alterar senha mestra';

  @override
  String get changeMasterPasswordScreenTitle => 'Alterar senha mestra';

  @override
  String get shortcutCopyUsername => 'Copiar nome de usuário';

  @override
  String get shortcutCopyPassword => 'Copiar senha';

  @override
  String get shortcutCopyTotp => 'Copiar TOTP';

  @override
  String get shortcutMoveUp => 'Selecionar a senha anterior';

  @override
  String get shortcutMoveDown => 'Selecionar a próxima senha';

  @override
  String get shortcutGeneratePassword => 'Gerar senha';

  @override
  String get shortcutCopyUrl => 'Copiar URL';

  @override
  String get shortcutOpenUrl => 'Abrir URL';

  @override
  String get shortcutCancelSearch => 'Cancelar busca';

  @override
  String get shortcutShortcutHelp => 'Ajuda dos atalhos de teclado';

  @override
  String get shortcutHelpTitle => 'Atalhos de teclado';

  @override
  String unexpectedError(String error) {
    return 'Erro inesperado: $error';
  }

  @override
  String get scanQrCodeTitle => 'Ler QR Code.';

  @override
  String get unsavedChangesKeptTitle => 'Alterações ainda não gravadas';

  @override
  String unsavedChangesKeptMessage(String fileName) {
    return 'O KeyNest não conseguiu gravar suas alterações mais recentes em $fileName. Elas ficam guardadas de forma criptografada neste dispositivo e serão adicionadas na próxima vez que você abrir o arquivo.';
  }

  @override
  String unsavedChangesRecovered(String fileName) {
    return 'As alterações que não puderam ser salvas antes foram adicionadas a $fileName.';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonRemove => 'Remover';

  @override
  String get commonTryAgain => 'Tentar novamente';

  @override
  String get commonRefresh => 'Atualizar';

  @override
  String get commonSelectAll => 'Selecionar tudo';

  @override
  String get commonDeselectAll => 'Desmarcar tudo';

  @override
  String get commonCreate => 'Criar';

  @override
  String get commonImport => 'Importar';

  @override
  String get commonExport => 'Exportar';

  @override
  String get commonRename => 'Renomear';

  @override
  String get commonMove => 'Mover';

  @override
  String get commonRestore => 'Restaurar';

  @override
  String get commonUsername => 'Nome de usuário';

  @override
  String get commonPassword => 'Senha';

  @override
  String get commonNotes => 'Notas';

  @override
  String get commonVault => 'Cofre';

  @override
  String get commonCategory => 'Categoria';

  @override
  String get commonFolder => 'Pasta';

  @override
  String get vaultManagerBadgeLocal => 'LOCAL';

  @override
  String get vaultManagerBadgeVault => 'COFRE';

  @override
  String get vaultManagerTitle => 'Cofres e pastas';

  @override
  String get vaultManagerSyncAll => 'Sincronizar todos os cofres';

  @override
  String get vaultManagerAddOrOpen => 'Adicionar / abrir cofre';

  @override
  String get vaultManagerOpenVaultGroup => 'Cofre aberto';

  @override
  String vaultManagerOpenVaultsGroup(int count) {
    return 'Cofres abertos ($count)';
  }

  @override
  String get vaultManagerShowAllEntries => 'Mostrar todas as entradas';

  @override
  String get vaultManagerNewVault => 'Novo cofre';

  @override
  String get vaultManagerOpenVault => 'Abrir cofre';

  @override
  String get vaultManagerEmptyTitle => 'Nenhum cofre aberto';

  @override
  String get vaultManagerEmptyMessage =>
      'Abra um banco de dados .kdbx existente ou crie um novo cofre criptografado.';

  @override
  String vaultManagerVaultContents(int items, int folders) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items itens',
      one: '$items item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders pastas',
      one: '$folders pasta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get vaultManagerExpand => 'Expandir';

  @override
  String get vaultManagerCollapse => 'Recolher';

  @override
  String get vaultManagerVaultOptions => 'Opções do cofre';

  @override
  String get vaultManagerAddRootFolder => 'Adicionar pasta raiz';

  @override
  String get vaultManagerSyncVault => 'Sincronizar cofre';

  @override
  String get vaultManagerFilterToVault => 'Mostrar só este cofre';

  @override
  String get vaultManagerMoveVault => 'Mover cofre';

  @override
  String get vaultManagerCloseOrLock => 'Fechar / bloquear cofre';

  @override
  String get vaultManagerDisconnectOrRemove => 'Desconectar / remover cofre';

  @override
  String get vaultManagerFolders => 'Pastas';

  @override
  String get vaultManagerNewFolderButton => 'Nova pasta';

  @override
  String get vaultManagerNoSubfolders =>
      'Nenhuma subpasta. Todas as entradas estão na raiz.';

  @override
  String get vaultManagerViewEntries => 'Ver entradas';

  @override
  String get vaultManagerRestoreFolder => 'Restaurar pasta';

  @override
  String get vaultManagerPermanentlyDelete => 'Excluir permanentemente';

  @override
  String get vaultManagerAddSubfolder => 'Adicionar subpasta';

  @override
  String get vaultManagerMoveFolder => 'Mover pasta';

  @override
  String get vaultManagerDeleteFolder => 'Excluir pasta';

  @override
  String get vaultManagerEmptyTrash => 'Esvaziar lixeira';

  @override
  String get vaultManagerMoveConfirm =>
      'Tem certeza de que deseja mover este cofre? O arquivo do cofre será transferido para o destino selecionado.';

  @override
  String get vaultManagerMoveChooseNext =>
      'Em seguida, escolha onde o cofre deve ser armazenado. A partir daí, o KeyNest usará o novo arquivo.';

  @override
  String get vaultManagerCurrentLocation => 'Local atual:';

  @override
  String get vaultManagerNewDestination => 'Novo destino:';

  @override
  String get vaultManagerChooseLocation => 'Escolher local';

  @override
  String get vaultManagerMoveOnlyLocal =>
      'Somente cofres locais podem ser movidos para outro local.';

  @override
  String get vaultManagerMoveWhileSyncing =>
      'Não é possível mover o cofre durante a sincronização. Aguarde a conclusão da sincronização.';

  @override
  String get vaultManagerMoveSameDestination =>
      'O destino selecionado é igual ao local atual.';

  @override
  String get vaultManagerSelectDestinationFolder =>
      'Selecionar pasta de destino';

  @override
  String get vaultManagerFileType => 'Banco de dados KeePass (*.kdbx)';

  @override
  String get vaultManagerFileExistsTitle => 'O arquivo já existe';

  @override
  String vaultManagerFileExistsMessage(String fileName) {
    return 'Já existe um arquivo chamado \"$fileName\" neste destino. Deseja substituí-lo?';
  }

  @override
  String get vaultManagerOverwrite => 'Substituir';

  @override
  String vaultManagerSelectDestinationFailed(Object error) {
    return 'Não foi possível selecionar o destino: $error';
  }

  @override
  String get vaultManagerMoveIntegrityFailed =>
      'O arquivo de destino falhou na verificação de integridade.';

  @override
  String get vaultManagerMoveNotCreated =>
      'O arquivo de destino não pôde ser criado ou está vazio.';

  @override
  String get vaultManagerMoveInvalidKdbx =>
      'O arquivo de destino não é um arquivo KDBX válido.';

  @override
  String get vaultManagerMoveNoPath => 'Nenhum caminho de destino disponível.';

  @override
  String vaultManagerMovedOriginalKept(String destination, String source) {
    return 'Cofre movido para $destination. O arquivo antigo em $source ainda está lá e não é mais usado: exclua-o quando não precisar dele.';
  }

  @override
  String vaultManagerMoved(String destination) {
    return 'Cofre movido com sucesso para $destination';
  }

  @override
  String vaultManagerMoveFailed(Object error) {
    return 'Falha ao mover o cofre: $error';
  }

  @override
  String get vaultManagerErrorTitle => 'Erro';

  @override
  String get vaultManagerCloseTitle => 'Fechar cofre?';

  @override
  String vaultManagerCloseMessage(String vault) {
    return 'Tem certeza de que deseja bloquear e fechar \"$vault\"? As alterações não salvas serão salvas antes do fechamento.';
  }

  @override
  String get vaultManagerClose => 'Fechar cofre';

  @override
  String vaultManagerClosed(String vault) {
    return 'Cofre $vault fechado.';
  }

  @override
  String vaultManagerCloseFailed(Object error) {
    return 'Não foi possível fechar o cofre: $error';
  }

  @override
  String get vaultManagerDisconnectTitle => 'Desconectar cofre?';

  @override
  String vaultManagerDisconnectMessage(String vault) {
    return 'Tem certeza de que deseja desconectar \"$vault\" do KeyNest?';
  }

  @override
  String get vaultManagerDisconnectNotice =>
      'O arquivo original do seu banco de dados KDBX no disco NÃO será excluído nem modificado. Isso apenas desconecta e remove o cofre do KeyNest, para que ele não seja mais aberto nem lembrado nos seus cofres recentes. Você pode reabri-lo a qualquer momento usando \"Abrir cofre existente\".';

  @override
  String get vaultManagerDisconnect => 'Desconectar cofre';

  @override
  String vaultManagerDisconnected(String vault) {
    return 'Cofre \"$vault\" desconectado. O arquivo original está seguro no disco.';
  }

  @override
  String vaultManagerDisconnectFailed(Object error) {
    return 'Não foi possível desconectar o cofre: $error';
  }

  @override
  String get vaultManagerNewFolderTitle => 'Nova pasta';

  @override
  String get vaultManagerFolderName => 'Nome da pasta';

  @override
  String get vaultManagerFolderNameHint =>
      'ex.: Trabalho, Bancos, Redes sociais';

  @override
  String vaultManagerCreateFolderFailed(Object error) {
    return 'Falha ao criar a pasta: $error';
  }

  @override
  String get vaultManagerRenameFolder => 'Renomear pasta';

  @override
  String vaultManagerRenameFolderFailed(Object error) {
    return 'Falha ao renomear a pasta: $error';
  }

  @override
  String vaultManagerRootFolder(String vault) {
    return 'Pasta raiz ($vault)';
  }

  @override
  String vaultManagerMoveFolderFailed(Object error) {
    return 'Falha ao mover a pasta: $error';
  }

  @override
  String get vaultManagerDeleteFolderTitle => 'Excluir pasta?';

  @override
  String vaultManagerDeleteFolderMessage(String folder) {
    return 'Excluir a pasta \"$folder\" e mover o conteúdo dela para a lixeira?';
  }

  @override
  String vaultManagerDeleteFolderFailed(Object error) {
    return 'Falha ao excluir a pasta: $error';
  }

  @override
  String get vaultManagerPurgeFolderTitle => 'Excluir pasta permanentemente?';

  @override
  String vaultManagerPurgeFolder(String folder) {
    return 'Excluir permanentemente a pasta \"$folder\"?\n\nIsso removerá esta pasta permanentemente.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String vaultManagerPurgeFolderWithEntries(String folder, int entries) {
    String _temp0 = intl.Intl.pluralLogic(
      entries,
      locale: localeName,
      other: '$entries entradas',
      one: '$entries entrada',
    );
    return 'Excluir permanentemente a pasta \"$folder\"?\n\nIsso removerá permanentemente esta pasta e $_temp0.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String vaultManagerPurgeFolderWithSubfolders(String folder, int subfolders) {
    String _temp0 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subpastas',
      one: '$subfolders subpasta',
    );
    return 'Excluir permanentemente a pasta \"$folder\"?\n\nIsso removerá permanentemente esta pasta e $_temp0.\n\nEsta ação não pode ser desfeita.';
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
      one: '$entries entrada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolders,
      locale: localeName,
      other: '$subfolders subpastas',
      one: '$subfolders subpasta',
    );
    return 'Excluir permanentemente a pasta \"$folder\"?\n\nIsso removerá permanentemente esta pasta, $_temp0 e $_temp1.\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String vaultManagerFolderPurged(String folder) {
    return '\"$folder\" foi excluída permanentemente.';
  }

  @override
  String vaultManagerPurgeFolderFailed(Object error) {
    return 'Falha ao excluir a pasta permanentemente: $error';
  }

  @override
  String vaultManagerFolderRestored(String folder) {
    return '\"$folder\" foi restaurada na raiz.';
  }

  @override
  String vaultManagerRestoreFolderFailed(Object error) {
    return 'Falha ao restaurar a pasta: $error';
  }

  @override
  String get vaultManagerEmptyTrashTitle => 'Esvaziar lixeira?';

  @override
  String get vaultManagerEmptyTrashMessage =>
      'Excluir permanentemente todas as pastas e entradas da lixeira? Esta ação não pode ser desfeita.';

  @override
  String get vaultManagerTrashEmptied => 'Lixeira esvaziada permanentemente.';

  @override
  String vaultManagerEmptyTrashFailed(Object error) {
    return 'Falha ao esvaziar a lixeira: $error';
  }

  @override
  String get vaultManagerAddTitle => 'Adicionar cofre KDBX';

  @override
  String get vaultManagerCreateNew => 'Criar novo cofre';

  @override
  String get vaultManagerCreateNewSubtitle =>
      'Configure um novo banco de dados KDBX criptografado com uma senha mestra';

  @override
  String get vaultManagerOpenExisting => 'Abrir cofre existente';

  @override
  String get vaultManagerOpenExistingSubtitle =>
      'Escolha um arquivo .kdbx do seu dispositivo e desbloqueie com a senha mestra';

  @override
  String get vaultManagerUnnamedFile => 'banco de dados';

  @override
  String get vaultManagerEmptyFileTitle => 'Arquivo vazio';

  @override
  String vaultManagerEmptyFileMessage(String fileName) {
    return 'O arquivo selecionado \"$fileName\" está vazio (0 bytes).';
  }

  @override
  String get vaultManagerInvalidFileTitle => 'Arquivo inválido';

  @override
  String vaultManagerInvalidFileMessage(String fileName) {
    return 'O arquivo \"$fileName\" não é um banco de dados KeePass (.kdbx) válido.';
  }

  @override
  String get vaultManagerInvalidSelectedFile =>
      'O arquivo selecionado não é um banco de dados KeePass (.kdbx) válido.';

  @override
  String vaultManagerAlreadyOpen(String vault) {
    return 'O cofre \"$vault\" já está aberto.';
  }

  @override
  String get vaultManagerCreateTitle => 'Criar cofre KDBX';

  @override
  String get vaultManagerVaultName => 'Nome do cofre';

  @override
  String get vaultManagerVaultNameMissing => 'Digite um nome para o cofre';

  @override
  String get vaultManagerPasswordMissing => 'Digite uma senha mestra';

  @override
  String get vaultManagerPasswordTooShort =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get vaultManagerConfirmPassword => 'Confirmar senha mestra';

  @override
  String get vaultManagerPasswordMismatch => 'As senhas não coincidem';

  @override
  String get vaultManagerBiometricDetail =>
      'Desbloqueie este cofre rapidamente com biometria';

  @override
  String get vaultManagerSaveLocation => 'Local de salvamento';

  @override
  String get vaultManagerAppStorageDefault => 'Armazenamento do app (padrão)';

  @override
  String get vaultManagerResetLocation => 'Redefinir';

  @override
  String get vaultManagerChangeLocation => 'Alterar local';

  @override
  String get vaultManagerCustomLocation => 'Escolher local personalizado';

  @override
  String get vaultManagerCreateFootnote =>
      'Isso cria um arquivo KDBX 100% padrão com criptografia Argon2/AES, compatível com todos os aplicativos KeePass.';

  @override
  String get vaultManagerCreate => 'Criar cofre';

  @override
  String vaultManagerCreated(String fileName) {
    return 'Cofre \"$fileName\" criado e aberto!';
  }

  @override
  String get vaultManagerCreationFailedTitle => 'Falha na criação';

  @override
  String get vaultManagerNameTaken =>
      'Já existe um cofre com este nome. Escolha outro nome ou local.';

  @override
  String vaultManagerCreationFailed(Object error) {
    return 'Falha ao criar o cofre: $error';
  }

  @override
  String get cloudBrowserKeyNestDocuments => 'Documentos do KeyNest';

  @override
  String get cloudBrowserKeyNestStorage => 'Armazenamento do KeyNest';

  @override
  String get cloudBrowserDocuments => 'Documentos';

  @override
  String get cloudBrowserAppStorage => 'Armazenamento do app';

  @override
  String cloudBrowserSelectDirectoryFailed(Object error) {
    return 'Não foi possível selecionar a pasta: $error';
  }

  @override
  String get cloudBrowserDeleteTitle => 'Excluir cofre da nuvem?';

  @override
  String cloudBrowserDeleteMessage(String vault, String provider) {
    return 'Tem certeza de que deseja excluir permanentemente \"$vault\" do $provider?';
  }

  @override
  String get cloudBrowserVaultLabel => 'Cofre:';

  @override
  String get cloudBrowserSizeLabel => 'Tamanho:';

  @override
  String get cloudBrowserLocationLabel => 'Local:';

  @override
  String get cloudBrowserDeleteWarning =>
      'AVISO: esta ação exclui o arquivo do cofre diretamente do seu armazenamento em nuvem. Dependendo do seu provedor de nuvem, isso pode ser irreversível ou impossível de recuperar pelo KeyNest.';

  @override
  String get cloudBrowserDeleteOpenNote =>
      'Observação: este cofre está aberto no KeyNest no momento. Ao excluí-lo, a sessão ativa será fechada e desvinculada com segurança.';

  @override
  String get cloudBrowserDeleteFromCloud => 'Excluir da nuvem';

  @override
  String cloudBrowserDeleted(String vault, String provider) {
    return '\"$vault\" foi excluído do $provider com sucesso.';
  }

  @override
  String cloudBrowserDeletedSyncOff(String vault, String provider) {
    return '\"$vault\" foi excluído do $provider com sucesso. A sincronização foi desativada para o cofre local vinculado.';
  }

  @override
  String cloudBrowserDeleteFailed(Object error) {
    return 'Falha ao excluir o cofre: $error';
  }

  @override
  String get cloudBrowserDeleteSelectedTitle => 'Excluir cofres selecionados?';

  @override
  String cloudBrowserDeleteSelectedMessage(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres',
      one: '$count cofre',
    );
    return 'Tem certeza de que deseja excluir permanentemente $_temp0 do $provider?';
  }

  @override
  String get cloudBrowserDeleteSelectedWarning =>
      'AVISO: esta ação exclui os arquivos diretamente do seu armazenamento em nuvem. Esta operação não pode ser desfeita pelo KeyNest.';

  @override
  String cloudBrowserDeletedSelected(int count, String provider) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres excluídos',
      one: '$count cofre excluído',
    );
    return '$_temp0 do $provider com sucesso.';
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
      other: '$count cofres excluídos',
      one: '$count cofre excluído',
    );
    String _temp1 = intl.Intl.pluralLogic(
      detached,
      locale: localeName,
      other: '$detached cofres locais vinculados',
      one: '$detached cofre local vinculado',
    );
    return '$_temp0 do $provider com sucesso. A sincronização foi desativada para $_temp1.';
  }

  @override
  String cloudBrowserDeleteSelectedFailed(Object error) {
    return 'Falha ao excluir os cofres: $error';
  }

  @override
  String get cloudBrowserImportToLocal => 'Importar para o dispositivo';

  @override
  String cloudBrowserImportMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres',
      one: '$count cofre',
    );
    return 'Importar $_temp0 para o armazenamento local? Os cofres originais na nuvem não serão modificados nem excluídos.';
  }

  @override
  String get cloudBrowserDestinationLabel => 'Pasta de destino:';

  @override
  String get cloudBrowserChangeDestination => 'Alterar';

  @override
  String get cloudBrowserStartImport => 'Iniciar importação';

  @override
  String get cloudBrowserAuthorizeFolder =>
      'Autorize o acesso à pasta de destino.';

  @override
  String cloudBrowserDirectoryInaccessible(Object error) {
    return 'A pasta de destino está inacessível: $error';
  }

  @override
  String cloudBrowserInvalidDownload(String fileName) {
    return 'O arquivo baixado \"$fileName\" não é um cofre KDBX criptografado válido.';
  }

  @override
  String get cloudBrowserFileExistsTitle => 'O arquivo já existe';

  @override
  String cloudBrowserFileExistsMessage(String fileName, String destination) {
    return 'Já existe um cofre local chamado \"$fileName\" em \"$destination\". Deseja substituí-lo ou salvar com um novo nome?';
  }

  @override
  String get cloudBrowserKeepBoth => 'Manter ambos (renomear)';

  @override
  String get cloudBrowserOverwrite => 'Substituir';

  @override
  String get cloudBrowserNothingImported => 'Nada foi importado.';

  @override
  String cloudBrowserImported(int count, String destination) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres importados',
      one: '$count cofre importado',
    );
    return '$_temp0 para $destination.';
  }

  @override
  String cloudBrowserImportFailed(Object error) {
    return 'Falha ao importar o cofre: $error';
  }

  @override
  String cloudBrowserTitle(String provider) {
    return 'Explorar $provider';
  }

  @override
  String get cloudBrowserDeleteSelected => 'Excluir selecionados da nuvem';

  @override
  String cloudBrowserLoadFailed(String provider, Object error) {
    return 'Não foi possível carregar os cofres do $provider: $error';
  }

  @override
  String cloudBrowserAvailableVaults(int count) {
    return 'Cofres disponíveis ($count)';
  }

  @override
  String get cloudBrowserEmptyTitle =>
      'Nenhum arquivo de cofre .kdbx encontrado';

  @override
  String cloudBrowserEmptyMessage(String provider) {
    return 'Crie ou envie cofres para a pasta \"KeyNest\" no $provider.';
  }

  @override
  String get cloudBrowserInfoTitle => 'Armazenamento e portabilidade do cofre';

  @override
  String cloudBrowserInfoMessage(String provider) {
    return '• Abrir no KeyNest: abre o cofre diretamente do $provider. As alterações são sincronizadas automaticamente.\n• Importar para o dispositivo: baixa uma cópia .kdbx independente e criptografada para o armazenamento do seu dispositivo.';
  }

  @override
  String get cloudBrowserOpenInKeyNest => 'Abrir no KeyNest';

  @override
  String cloudBrowserSize(String size) {
    return 'Tamanho: $size';
  }

  @override
  String cloudBrowserModified(String date) {
    return 'Modificado: $date';
  }

  @override
  String get cloudBrowserLinked => 'Vinculado / aberto';

  @override
  String get cloudManagementDisconnectTitle => 'Desconectar conta?';

  @override
  String cloudManagementDisconnectMessage(String provider) {
    return 'Tem certeza de que deseja desconectar o $provider? Seus cofres locais permanecerão completamente intactos.';
  }

  @override
  String get cloudManagementDisconnect => 'Desconectar';

  @override
  String get cloudManagementNothingToSync =>
      'Nenhum cofre aberto no momento para sincronizar.';

  @override
  String get cloudManagementNoneChecked =>
      'Nenhum cofre foi marcado para sincronização. Marque pelo menos um cofre abaixo.';

  @override
  String cloudManagementSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres sincronizados',
      one: '$count cofre sincronizado',
    );
    return '$_temp0 com sucesso.';
  }

  @override
  String cloudManagementSyncedWithErrors(int succeeded, int failed) {
    return 'Sincronização concluída: $succeeded com sucesso, $failed com erros.';
  }

  @override
  String cloudManagementSyncError(Object error) {
    return 'Falha na sincronização: $error';
  }

  @override
  String cloudManagementTitle(String provider) {
    return 'Sincronização com $provider';
  }

  @override
  String get cloudManagementBrowse => 'Explorar cofres na nuvem';

  @override
  String get cloudManagementConnected => 'Conectado';

  @override
  String cloudManagementFolder(String folder) {
    return 'Pasta: $folder';
  }

  @override
  String get cloudManagementPerVaultTitle => 'Sincronização por cofre';

  @override
  String cloudManagementPerVaultMessage(String provider) {
    return 'Selecione os cofres que deseja sincronizar com sua conta do $provider. Os cofres desmarcados nunca serão enviados.';
  }

  @override
  String get cloudManagementEmptyTitle =>
      'Nenhum cofre está aberto no momento.';

  @override
  String get cloudManagementEmptyMessage =>
      'Abra ou importe um cofre no KeyNest para configurar a sincronização dele com a nuvem.';

  @override
  String get cloudManagementSyncing => 'Sincronizando...';

  @override
  String get cloudManagementSyncSelected => 'Sincronizar cofres selecionados';

  @override
  String cloudManagementSyncedAt(String date) {
    return 'Sincronizado: $date';
  }

  @override
  String get cloudManagementSyncedStatus => 'Sincronizado';

  @override
  String get cloudManagementConflict => 'Conflito';

  @override
  String get cloudManagementSyncFailed => 'Falha na sincronização';

  @override
  String get cloudManagementConfigured => 'Configurado para sincronizar';

  @override
  String get cloudManagementSyncDisabled => 'Sincronização desativada';

  @override
  String get cloudManagementCloudVault => 'Cofre na nuvem';

  @override
  String get cloudManagementSyncNow => 'Sincronizar este cofre agora';

  @override
  String get cloudManagementSynchronized => 'Sincronizado.';

  @override
  String get cloudConnectFieldsMissing =>
      'Preencha todos os campos de servidor e login.';

  @override
  String cloudConnectFailed(Object error) {
    return 'Falha na conexão: $error';
  }

  @override
  String get cloudConnectNotConfigured =>
      'A conexão com a nuvem não está configurada corretamente. Entre em contato com o administrador do app.';

  @override
  String get cloudConnectDropboxOpened =>
      'O Dropbox foi aberto no seu navegador. Entre na sua conta e toque em \"Permitir\". O Dropbox mostrará um código de autorização na tela.';

  @override
  String cloudConnectDropboxLaunchFailed(Object error) {
    return 'Falha ao abrir o navegador para a autorização do Dropbox: $error';
  }

  @override
  String cloudConnectDropboxCancelled(String error) {
    return 'A autorização do Dropbox foi cancelada: $error';
  }

  @override
  String cloudConnectSuccess(String provider) {
    return 'Conectado ao $provider com sucesso!';
  }

  @override
  String cloudConnectDropboxFailed(Object error) {
    return 'Falha na autorização do Dropbox: $error';
  }

  @override
  String get cloudConnectDropboxCodeExpired =>
      'O código de autorização expirou ou é inválido. Clique em \"Conectar com o Dropbox\" para obter um novo código.';

  @override
  String get cloudConnectDropboxTokenMissing =>
      'Digite seu token de acesso do Dropbox.';

  @override
  String cloudConnectDropboxTokenFailed(Object error) {
    return 'Falha na autenticação do Dropbox: $error';
  }

  @override
  String get cloudConnectGoogleCancelled => 'O login do Google foi cancelado.';

  @override
  String cloudConnectGoogleError10(String packageName) {
    return 'Erro de configuração do Google Cloud (Developer Error 10). O nome do pacote Android ($packageName) e a impressão digital de assinatura SHA-1 devem ser adicionados ao seu cliente OAuth no Google Cloud Console.';
  }

  @override
  String get cloudConnectGoogleError12500 =>
      'Erro no login do Google (12500). Verifique se a tela de consentimento OAuth está configurada e se os usuários de teste foram adicionados no Google Cloud Console.';

  @override
  String get cloudConnectGoogleDisconnected =>
      'Conta do Google Drive desconectada com sucesso. Os cofres locais foram preservados.';

  @override
  String get cloudConnectDropboxDisconnected =>
      'Conta do Dropbox desconectada com sucesso.';

  @override
  String cloudConnectDisconnectFailed(String provider, Object error) {
    return 'Falha ao desconectar o $provider: $error';
  }

  @override
  String cloudConnectTitle(String provider) {
    return 'Conectar $provider';
  }

  @override
  String get cloudConnectWebDavSubtitle =>
      'Sincronize seu cofre com Nextcloud, ownCloud ou WebDAV personalizado';

  @override
  String get cloudConnectDropboxSubtitle =>
      'Sincronize seu cofre de senhas com sua conta do Dropbox';

  @override
  String get cloudConnectGoogleSubtitle =>
      'Armazene e sincronize bancos de dados de senhas diretamente no Google Drive';

  @override
  String cloudConnectOtherSubtitle(String provider) {
    return 'Configure a sincronização em nuvem com o $provider';
  }

  @override
  String get cloudConnectWebDavUrl => 'URL do servidor WebDAV';

  @override
  String get cloudConnectWebDavUser => 'Nome de usuário / e-mail';

  @override
  String get cloudConnectWebDavPassword => 'Senha / senha de app';

  @override
  String get cloudConnectShowPassword => 'Mostrar senha';

  @override
  String get cloudConnectHidePassword => 'Ocultar senha';

  @override
  String get cloudConnectWebDavButton => 'Conectar e verificar WebDAV';

  @override
  String get cloudConnectDropboxModeBrowser => 'OAuth 2.0 (navegador)';

  @override
  String get cloudConnectDropboxModeToken => 'Token de acesso';

  @override
  String get cloudConnectDropboxInfoTitle => 'Autorização OAuth 2.0 PKCE';

  @override
  String get cloudConnectDropboxInfoMessage =>
      'Conecte sua conta do Dropbox com segurança para sincronizar seus cofres KDBX criptografados. O KeyNest abre o Dropbox no seu navegador, onde você entra na conta e concede o acesso.';

  @override
  String get cloudConnectDropboxButton => 'Conectar com o Dropbox';

  @override
  String get cloudConnectDropboxStepsTitle => 'Dropbox aberto no navegador';

  @override
  String get cloudConnectDropboxSteps =>
      '1. No navegador, entre na sua conta e toque em \"Permitir\".\n2. O Dropbox mostrará um código de autorização na tela.\n3. Copie o código e cole-o abaixo para concluir a conexão:';

  @override
  String get cloudConnectDropboxCode => 'Código de autorização do Dropbox';

  @override
  String get cloudConnectDropboxCodeHint =>
      'Cole o código de autorização do Dropbox...';

  @override
  String get cloudConnectPaste => 'Colar da área de transferência';

  @override
  String get cloudConnectReopenBrowser => 'Reabrir navegador';

  @override
  String get cloudConnectStartOver => 'Cancelar / recomeçar';

  @override
  String get cloudConnectComplete => 'Concluir conexão';

  @override
  String get cloudConnectDropboxTokenInfo =>
      'Gere um token de acesso no Dropbox Developer Console (App Console -> Permissions -> Generate Token).';

  @override
  String get cloudConnectDropboxToken => 'Token de acesso do Dropbox';

  @override
  String get cloudConnectShowToken => 'Mostrar token';

  @override
  String get cloudConnectHideToken => 'Ocultar token';

  @override
  String get cloudConnectDropboxConsole => 'Abrir o Dropbox App Console';

  @override
  String get cloudConnectDropboxTokenButton => 'Conectar com token de acesso';

  @override
  String get cloudConnectGoogleInfoTitle => 'Sincronização com o Google Drive';

  @override
  String get cloudConnectGoogleInfoMessage =>
      'Conecte sua conta do Google Drive para armazenar e sincronizar com segurança seus cofres de senhas criptografados entre dispositivos. Ao tocar em conectar, a tela de login oficial do Google será aberta para você conceder o acesso.';

  @override
  String cloudConnectConnectedTo(String provider) {
    return 'Conectado ao $provider';
  }

  @override
  String cloudConnectStorageLocation(String folder, String provider) {
    return 'Local de armazenamento: $folder no $provider';
  }

  @override
  String get cloudConnectReady => 'Pronto para sincronizar cofres';

  @override
  String get cloudConnectDisconnect => 'Desconectar';

  @override
  String get cloudConnectManagementTitle => 'Gerenciamento de cofres';

  @override
  String get cloudConnectManageSync => 'Gerenciar sincronização dos cofres';

  @override
  String get cloudConnectManageSyncSubtitle =>
      'Escolha quais cofres sincronizar e execute a sincronização manual';

  @override
  String get cloudConnectBrowse => 'Explorar e importar cofres da nuvem';

  @override
  String get cloudConnectBrowseSubtitle =>
      'Veja e importe arquivos KDBX armazenados na sua nuvem';

  @override
  String vaultSyncUpToDate(String vaults) {
    return 'Atualizados: $vaults';
  }

  @override
  String vaultSyncFailed(String vaults) {
    return 'Não sincronizados: $vaults';
  }

  @override
  String get selectFileIntro =>
      'Abra um cofre KeePass (.kdbx) ou crie um novo.';

  @override
  String get selectFileOnComputer => 'Neste computador';

  @override
  String get selectFileOnDevice => 'Neste dispositivo';

  @override
  String get selectFileOpenComputerSubtitle =>
      'Um arquivo .kdbx neste computador';

  @override
  String get selectFileOpenDeviceSubtitle =>
      'Um arquivo .kdbx do armazenamento ou dos documentos do celular';

  @override
  String get selectFileCreateComputerSubtitle =>
      'Um novo banco de dados criptografado no seu computador';

  @override
  String get selectFileCreateDeviceSubtitle =>
      'Um novo banco de dados criptografado no seu dispositivo';

  @override
  String get selectFileCloudStorage => 'Armazenamento em nuvem';

  @override
  String get selectFileRecentVaults => 'Cofres recentes';

  @override
  String get selectFileVaultOptions => 'Opções do cofre';

  @override
  String get selectFileFileType => 'Bancos de dados KeePass (*.kdbx)';

  @override
  String get selectFileUnnamedFile => 'banco de dados';

  @override
  String get selectFileEmptyTitle => 'Arquivo vazio';

  @override
  String selectFileEmptyMessage(String fileName) {
    return 'O arquivo selecionado \"$fileName\" está vazio (0 bytes). Selecione um arquivo KeePass (.kdbx) válido.';
  }

  @override
  String get selectFileIncompleteTitle => 'Arquivo incompleto / corrompido';

  @override
  String selectFileIncompleteMessage(String fileName) {
    return 'O arquivo selecionado \"$fileName\" contém dados provisórios de uma criação ou um salvamento incompleto. Selecione um arquivo .kdbx válido ou crie um novo banco de dados.';
  }

  @override
  String get selectFileInvalidTitle => 'Arquivo KeePass inválido';

  @override
  String selectFileInvalidMessage(String fileName) {
    return 'O arquivo \"$fileName\" não tem uma estrutura de cabeçalho KeePass válida. Verifique se este é um arquivo de banco de dados .kdbx legítimo.';
  }

  @override
  String get selectFilePickerErrorTitle => 'Erro ao abrir o arquivo';

  @override
  String selectFilePickerErrorMessage(Object error) {
    return 'Não foi possível acessar o arquivo selecionado: $error';
  }

  @override
  String credentialsKeyFileDamaged(String fileName) {
    return 'O arquivo-chave \"$fileName\" está danificado ou é inválido. Localize e selecione o arquivo correto.';
  }

  @override
  String credentialsKeyFileConfigured(String fileName) {
    return 'O cofre está configurado com o arquivo-chave \"$fileName\". Localize-o e selecione-o.';
  }

  @override
  String credentialsKeyFileRequired(String fileName) {
    return 'Este cofre está protegido com o arquivo-chave \"$fileName\". Localize e selecione o arquivo-chave para desbloquear.';
  }

  @override
  String get credentialsInvalidKeyFileTitle => 'Arquivo-chave inválido';

  @override
  String get credentialsDeselectKeyFile => 'Desmarcar arquivo-chave';

  @override
  String get credentialsInvalidPassword =>
      'Senha mestra inválida ou arquivo-chave ausente. Se este cofre exigir um arquivo-chave, selecione-o abaixo.';

  @override
  String get credentialsDecryptionFailed =>
      'Falha na descriptografia. A senha mestra ou o arquivo-chave está incorreto.';

  @override
  String get credentialsAlreadyOpenTitle => 'Cofre já aberto';

  @override
  String credentialsAlreadyOpenMessage(String vault) {
    return 'O banco de dados \"$vault\" já está aberto no KeyNest.';
  }

  @override
  String get manageFileUpgradeConfirm =>
      'A atualização para KDBX 4 (Argon2) é irreversível, e programas mais antigos com KDBX 3 não conseguirão abrir este banco de dados. Continuar?';

  @override
  String get createFilePasswordFirst =>
      'Digite uma senha mestra antes de escolher o local do arquivo.';

  @override
  String get createFileConfirmFirst =>
      'Confirme sua senha mestra para que os dois campos coincidam.';

  @override
  String get createFileConfirmPassword => 'Confirmar senha mestra';

  @override
  String get createFileConfirmPasswordMissing => 'Confirme sua senha mestra.';

  @override
  String get createFilePasswordMismatch => 'As senhas não coincidem.';

  @override
  String get createFileLocationTitle => 'Onde salvar';

  @override
  String get createFileThisComputer => 'Este computador';

  @override
  String get createFilePhoneFolder => 'Pasta do celular';

  @override
  String createFileSelectedPath(String path) {
    return 'Selecionado: $path';
  }

  @override
  String get createFileComputerSubtitle =>
      'Documentos, Área de Trabalho ou qualquer pasta que você escolher';

  @override
  String get createFilePhoneSubtitle =>
      'Armazenamento do celular, Documentos ou cartão SD';

  @override
  String get createFilePathLabel => 'Caminho da pasta ou nome do arquivo';

  @override
  String get createFilePathHint => 'Digite o caminho da pasta...';

  @override
  String get createFileBrowsePicker =>
      'Procurar com o seletor de arquivos do sistema';

  @override
  String get createFileDocuments => 'Documentos';

  @override
  String get createFilePhoneStorage => 'Armazenamento do celular';

  @override
  String get createFileBrowseFilesystem => 'Explorar sistema de arquivos';

  @override
  String get createFileAppStorage => 'Armazenamento do app';

  @override
  String get createFileAppStorageSubtitle =>
      'Mantido dentro do KeyNest, oculto dos gerenciadores de arquivos';

  @override
  String get createFileCloudStorage => 'Armazenamento em nuvem';

  @override
  String createFileCloudTarget(String destination) {
    return 'Destino: $destination';
  }

  @override
  String get createFileCloudSubtitle =>
      'Dropbox, Google Drive, Nextcloud ou WebDAV';

  @override
  String createFileConnectProvider(String provider) {
    return '$provider (conectar)';
  }

  @override
  String get createFilePathMissing =>
      'Selecione ou digite um caminho de arquivo válido.';

  @override
  String get createFileCloudTargetMissing =>
      'Selecione um destino de armazenamento em nuvem.';

  @override
  String get lockedScreenUnlockFailed =>
      'Isso não desbloqueou o KeyNest. Tente novamente ou digite sua senha mestra.';

  @override
  String get lockedScreenBiometricFailed =>
      'A autenticação biométrica foi cancelada ou falhou.';

  @override
  String get lockedScreenTitle => 'O KeyNest está bloqueado';

  @override
  String get lockedScreenMessage =>
      'Desbloqueie para ver suas senhas e seus itens.';

  @override
  String get lockedScreenUnlockBiometrics => 'Desbloquear com biometria';

  @override
  String get lockedScreenEnterPassword => 'Digitar senha mestra';

  @override
  String get lockedScreenOpenOther => 'Abrir outro cofre';

  @override
  String get cloudStorageBrowseFolders => 'Explorar pastas';

  @override
  String get cloudStorageSearchFiles => 'Buscar arquivos';

  @override
  String cloudStorageLoadFailed(String provider, Object error) {
    return 'Não foi possível carregar os arquivos do $provider. Verifique sua conexão e tente novamente.\n\n$error';
  }

  @override
  String get preferencesSecurityHeader => 'Segurança';

  @override
  String get preferencesChangeMasterPasswordSubtitle =>
      'Atualize a senha mestra dos cofres abertos';

  @override
  String get preferencesLockAllSubtitle =>
      'Bloqueie e proteja instantaneamente todos os cofres abertos';

  @override
  String get preferencesClearQuickUnlockConfirm =>
      'Tem certeza de que deseja limpar as credenciais do desbloqueio rápido e fechar todos os cofres abertos?';

  @override
  String get preferencesAllowScreenshotsSubtitle =>
      'Desativado por padrão por segurança';

  @override
  String get preferencesVaultStorageHeader => 'Cofre e armazenamento';

  @override
  String get preferencesManageVaultsTitle => 'Gerenciar cofres e pastas';

  @override
  String preferencesManageVaultsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres ativos',
      one: '$count cofre ativo',
    );
    return '$_temp0 • Organizar hierarquia';
  }

  @override
  String get preferencesVaultMergeHeader => 'Mesclagem de cofres';

  @override
  String get preferencesMergeVaultsSubtitle =>
      'Combine entradas e hierarquias de pastas de vários cofres abertos';

  @override
  String get preferencesCloudHeader => 'Sua própria nuvem';

  @override
  String get preferencesGoogleDriveSubtitle =>
      'Sincronize bancos de dados de cofres com o Google Drive sem complicação';

  @override
  String get preferencesDropboxSubtitle =>
      'Conecte e sincronize com sua conta do Dropbox';

  @override
  String get preferencesWebDavSubtitle =>
      'Conecte Nextcloud, ownCloud ou um servidor WebDAV personalizado';

  @override
  String get preferencesSyncOpenVaultsTitle =>
      'Sincronizar cofres abertos agora';

  @override
  String get preferencesSyncOpenVaultsBusy =>
      'Sincronizando cofres abertos com o armazenamento, aguarde…';

  @override
  String get preferencesSyncOpenVaultsSubtitle =>
      'Forçar a sincronização do armazenamento em nuvem com o cache local';

  @override
  String get preferencesAutoLockHeader => 'Segurança e bloqueio automático';

  @override
  String get preferencesAutoLockTitle => 'Bloqueio automático do cofre';

  @override
  String preferencesAutoLockTimeout(String duration) {
    return 'Tempo limite: $duration';
  }

  @override
  String get preferencesClipboardClearTitle =>
      'Limpeza automática da área de transferência';

  @override
  String preferencesClipboardClearAfter(String duration) {
    return 'Limpar dados secretos copiados após: $duration';
  }

  @override
  String get preferencesDataHeader => 'Dados';

  @override
  String get preferencesImportExportSubtitle =>
      'Exportar KDBX, CSV, JSON • Importar Bitwarden, LastPass, CSV';

  @override
  String get preferencesVaultHealthTitle => 'Visão geral da saúde do cofre';

  @override
  String get preferencesVaultHealthSubtitle =>
      'Verifique senhas fracas, duplicatas, 2FA e validade de cartões';

  @override
  String get preferencesDuplicatesTitle => 'Encontrar e limpar duplicatas';

  @override
  String get preferencesDuplicatesSubtitle =>
      'Procure logins, sites e nomes de usuário iguais';

  @override
  String get preferencesCategoriesTitle => 'Gerenciar categorias';

  @override
  String get preferencesCategoriesSubtitle =>
      'Rótulos, cores e organização personalizados';

  @override
  String get preferencesRecentlyDeletedTitle => 'Excluídos recentemente';

  @override
  String get preferencesRecentlyDeletedSubtitle =>
      'Lixeira • Restaure ou exclua itens permanentemente';

  @override
  String get preferencesToolsHeader => 'Ferramentas';

  @override
  String get preferencesGeneratePasswordSubtitle =>
      'Gere senhas e frases secretas fortes';

  @override
  String get preferencesAppearanceHeader => 'Aparência';

  @override
  String get preferencesWebsiteIconsTitle => 'Buscar ícones de sites';

  @override
  String preferencesWebsiteIconsSubtitle(String fieldName) {
    return 'Quando ativado, solicita ícones de sites a serviços externos (Google, DuckDuckGo) usando os nomes de domínio do campo $fieldName.';
  }

  @override
  String get preferencesAboutTitle => 'Gerenciador de senhas KeyNest';

  @override
  String get preferencesAboutSubtitle => 'Ajuda, informações e contato';

  @override
  String get preferencesAutoLockImmediate =>
      'Imediato ao ir para segundo plano';

  @override
  String get preferencesNever => 'Nunca';

  @override
  String get preferencesNeverNotRecommended => 'Nunca (não recomendado)';

  @override
  String preferencesMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String preferencesMinutesRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos (recomendado)',
      one: '$count minuto (recomendado)',
    );
    return '$_temp0';
  }

  @override
  String preferencesSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '$count segundo',
    );
    return '$_temp0';
  }

  @override
  String preferencesSecondsRecommended(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos (recomendado)',
      one: '$count segundo (recomendado)',
    );
    return '$_temp0';
  }

  @override
  String get preferencesAutoLockMessage =>
      'Bloqueia o banco de dados quando o KeyNest vai para segundo plano.';

  @override
  String get preferencesClipboardClearMessage =>
      'Apaga automaticamente credenciais sensíveis da área de transferência após a cópia.';

  @override
  String get preferencesCloudConnected => 'Conectado';

  @override
  String get preferencesCloudConnectedSubtitle =>
      'Conectado e pronto para sincronizar';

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
    return 'Tem certeza de que deseja desconectar o $provider? Os arquivos dos seus cofres locais não serão excluídos.';
  }

  @override
  String preferencesCloudDisconnected(String provider) {
    return 'Desconectado do $provider. Seu cofre local não foi excluído.';
  }

  @override
  String preferencesCloudConnectSuccess(String provider) {
    return 'Conectado ao $provider com sucesso!';
  }

  @override
  String get preferencesCloudConnect => 'Conectar';

  @override
  String preferencesCloudSyncTitle(String provider) {
    return 'Sincronizar cofre com $provider';
  }

  @override
  String preferencesCloudRestoreTitle(String provider) {
    return 'Restaurar do backup do $provider';
  }

  @override
  String preferencesCloudBackupsTitle(String provider) {
    return 'Backups do $provider (últimos 5)';
  }

  @override
  String preferencesCloudNoOpenVaults(String provider) {
    return 'Desbloqueie ou abra seu cofre antes de sincronizar com o $provider.';
  }

  @override
  String preferencesCloudSyncing(String provider) {
    return 'Sincronizando com $provider...';
  }

  @override
  String preferencesCloudNoBackups(String provider) {
    return 'Nenhum backup local foi criado ainda. Os backups são criados automaticamente antes de cada sincronização com o $provider (os últimos 5 são mantidos).';
  }

  @override
  String get preferencesNoBackupsTitle => 'Nenhum backup disponível';

  @override
  String get preferencesCloudSyncHint =>
      'Toque para sincronizar o cofre aberto agora';

  @override
  String get preferencesCloudSyncNow => 'Sincronizar agora';

  @override
  String get preferencesCloudRestoreSubtitle =>
      'Veja e restaure um dos últimos 5 backups automáticos feitos antes da sincronização';

  @override
  String get preferencesNoOpenVaultsTitle => 'Nenhum cofre aberto';

  @override
  String get preferencesSyncCompleted => 'Sincronização concluída.';

  @override
  String get preferencesSyncFailed => 'Falha na sincronização.';

  @override
  String preferencesSyncError(String error) {
    return 'Erro de sincronização: $error';
  }

  @override
  String preferencesSyncFailedError(String error) {
    return 'Falha na sincronização: $error';
  }

  @override
  String get preferencesBackupsMessage =>
      'Uma cópia do estado atual é salva automaticamente antes de cada sincronização.';

  @override
  String get preferencesBackupVaultNotOpen =>
      'Abra o cofre correspondente para restaurá-lo';

  @override
  String get preferencesRestoreBackupTitle => 'Restaurar backup';

  @override
  String preferencesRestoreBackupConfirm(String vault, String backup) {
    return 'Tudo em \"$vault\" será substituído pelo conteúdo de $backup. O estado atual é mantido como um novo backup.';
  }

  @override
  String preferencesRestoreBackupSuccess(String vault) {
    return '\"$vault\" foi restaurado a partir do backup';
  }

  @override
  String preferencesRestoreBackupNotPossible(String reason) {
    return 'Nada foi alterado. $reason';
  }

  @override
  String preferencesRestoreBackupError(String error) {
    return 'Nada foi alterado. Não foi possível restaurar o backup: $error';
  }

  @override
  String get preferencesNoOpenVaultsToSync =>
      'Não há cofres desbloqueados ou abertos no momento para sincronizar. Abra ou desbloqueie seu banco de dados primeiro e depois use esta opção para sincronizar.';

  @override
  String preferencesSyncVaultMerged(String vault) {
    return '$vault: atualizações do armazenamento mescladas';
  }

  @override
  String preferencesSyncVaultUpToDate(String vault) {
    return '$vault: atualizado';
  }

  @override
  String preferencesSyncVaultError(String vault, String error) {
    return '$vault: erro ($error)';
  }

  @override
  String preferencesSyncAllSuccess(int count, String details) {
    return 'Todos os cofres abertos ($count) foram sincronizados com sucesso!\n$details';
  }

  @override
  String preferencesSyncIssues(String details) {
    return 'Sincronização concluída com problemas:\n$details';
  }

  @override
  String get preferencesClearQuickUnlockConfirmTitle =>
      'Limpar armazenamento biométrico?';

  @override
  String get preferencesClearQuickUnlockLocksVaults =>
      'Todos os cofres serão bloqueados, e você precisará da senha mestra para abri-los novamente.';

  @override
  String aboutBrowserError(String url) {
    return 'Não foi possível abrir o navegador. Link copiado: $url';
  }

  @override
  String get aboutTitle => 'Sobre o KeyNest';

  @override
  String get aboutRefreshTooltip => 'Atualizar informações do repositório';

  @override
  String get aboutRateLimitTitle => 'Limite de requisições da API do GitHub';

  @override
  String get aboutRateLimitMessage =>
      'Mostrando detalhes do repositório em cache. O limite será redefinido em breve.';

  @override
  String get aboutOfflineTitle => 'Visualização offline / em cache';

  @override
  String get aboutFooter =>
      'KeyNest • Gerenciador de senhas KeePass seguro\nArquitetura de conhecimento zero';

  @override
  String get aboutDescription =>
      'Gerenciador de senhas gratuito, de código aberto e multiplataforma, baseado no formato KDBX do KeePass.';

  @override
  String get aboutProjectHeader => 'Informações do projeto';

  @override
  String get aboutRepositoryTitle => 'Repositório no GitHub';

  @override
  String get aboutUserGuideTitle => 'Guia do usuário e documentação';

  @override
  String get aboutUserGuideSubtitle => 'Leia o manual oficial';

  @override
  String get aboutIssuesTitle => 'Rastreador de problemas';

  @override
  String get aboutIssuesSubtitle => 'Relate bugs e solicite recursos';

  @override
  String get aboutContributingTitle => 'Diretrizes de contribuição';

  @override
  String get aboutContributingSubtitle => 'Saiba como contribuir com o KeyNest';

  @override
  String get aboutReleaseHeader => 'Versão mais recente';

  @override
  String get aboutReleaseNoDescription =>
      'As notas da versão no GitHub descrevem o que mudou.';

  @override
  String get aboutReleaseNotes => 'Notas da versão';

  @override
  String get aboutReleaseApk => 'Arquivo APK';

  @override
  String get aboutLicensesHeader => 'Licenças de código aberto';

  @override
  String get aboutProjectLicenseTitle => 'Licença do projeto';

  @override
  String get aboutPrivacyTitle => 'Política de privacidade';

  @override
  String get aboutPrivacySubtitle =>
      'O que o KeyNest armazena e o que sai do seu dispositivo';

  @override
  String get aboutDependencyLicensesTitle =>
      'Licenças de dependências de terceiros';

  @override
  String get aboutDependencyLicensesSubtitle =>
      'Veja as licenças dos pacotes de código aberto incluídos';

  @override
  String get aboutSupportHeader => 'Ajuda e contato';

  @override
  String get aboutEmailSupportTitle => 'Enviar e-mail ao suporte do KeyNest';

  @override
  String get aboutSendLogsTitle => 'Enviar logs de diagnóstico';

  @override
  String get aboutSendLogsSubtitle =>
      'Prepare e compartilhe informações de diagnóstico com segurança';

  @override
  String get aboutLoading => 'Carregando dados do projeto KeyNest do GitHub...';

  @override
  String get appBarMenuThemeSelection => 'Seleção de tema';

  @override
  String get appBarMenuLightTheme => 'Tema claro';

  @override
  String get appBarMenuDarkTheme => 'Tema escuro';

  @override
  String get appBarMenuSendLogs => 'Enviar logs';

  @override
  String get importExportTitle => 'Importar e exportar';

  @override
  String get appBarMenuVaultHealth => 'Saúde do cofre';

  @override
  String get appBarMenuFindDuplicates => 'Encontrar duplicatas';

  @override
  String get appBarMenuSyncOpenVaults => 'Sincronizar cofres abertos';

  @override
  String get appBarMenuSendLogsSubtitle => 'Compartilhar logs de diagnóstico';

  @override
  String get importExportNoVaultForImport =>
      'Desbloqueie ou abra um cofre antes de importar.';

  @override
  String get importExportVaultUnavailable =>
      'O cofre selecionado não está mais disponível.';

  @override
  String get importExportTrashSelected =>
      'Não é possível importar para a lixeira. Selecione uma pasta ativa.';

  @override
  String get importExportNoVaultForExport =>
      'Nenhum cofre ativo aberto para exportar.';

  @override
  String get importExportExportingKdbx =>
      'Criptografando e exportando o cofre KDBX...';

  @override
  String importExportKdbxExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return 'Backup KDBX criptografado exportado com sucesso ($_temp0)!';
  }

  @override
  String get importExportExportFailed => 'Falha na exportação';

  @override
  String get importExportExportingCsv => 'Exportando senhas para CSV...';

  @override
  String importExportCsvExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais exportadas',
      one: '$count credencial exportada',
    );
    return '$_temp0 para CSV.';
  }

  @override
  String get importExportExportingJson => 'Exportando senhas para JSON...';

  @override
  String importExportJsonExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais exportadas',
      one: '$count credencial exportada',
    );
    return '$_temp0 para JSON.';
  }

  @override
  String get importExportFileTypeKdbx => 'Banco de dados KeePass';

  @override
  String importExportCredentialsTitle(String fileName) {
    return 'Digite as credenciais de $fileName';
  }

  @override
  String get importExportImportingKdbx =>
      'Descriptografando e importando KDBX...';

  @override
  String importExportKdbxImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas mescladas',
      one: '$count entrada mesclada',
    );
    return '$_temp0 do KDBX com sucesso!';
  }

  @override
  String get importExportImportFailed => 'Falha na importação';

  @override
  String importExportImportError(String error) {
    return 'Erro de importação: $error';
  }

  @override
  String get importExportFileTypeCsv => 'Arquivo CSV ou de texto';

  @override
  String get importExportReadingCsv => 'Lendo arquivo CSV...';

  @override
  String get importExportCsvEmpty =>
      'O arquivo CSV está vazio ou não tem cabeçalhos.';

  @override
  String importExportCsvImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais importadas',
      one: '$count credencial importada',
    );
    return '$_temp0 com sucesso!';
  }

  @override
  String get importExportJsonDocument => 'Documento JSON';

  @override
  String get importExportImportingJson => 'Importando credenciais do JSON...';

  @override
  String importExportJsonImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais importadas',
      one: '$count credencial importada',
    );
    return '$_temp0 do JSON!';
  }

  @override
  String get importExportCredentialsMessage =>
      'Digite a senha mestra e/ou selecione o arquivo-chave:';

  @override
  String get importExportNoKeyFile => 'Nenhum arquivo-chave selecionado';

  @override
  String get importExportKeyFileSelected => 'Arquivo-chave selecionado';

  @override
  String get importExportRemoveKeyFile => 'Remover arquivo-chave';

  @override
  String get importExportInvalidKeyFile => 'Arquivo-chave inválido';

  @override
  String get importExportFileTypeKeyFiles =>
      'Arquivos-chave (*.key, *.keyx, *.xml)';

  @override
  String get importExportBrowse => 'Procurar';

  @override
  String get importExportUnlockAndMerge => 'Desbloquear e mesclar';

  @override
  String get importExportExportKdbxTitle => 'Exportar KeePass (.kdbx)';

  @override
  String get importExportBadgeEncrypted => 'CRIPTOGRAFADO';

  @override
  String get importExportExportKdbxSubtitle =>
      'Uma cópia KDBX 4.0 protegida por senha mestra. A opção segura para backups.';

  @override
  String get importExportExportKdbx => 'Exportar KDBX';

  @override
  String get importExportExportCsvTitle => 'Exportar planilha CSV';

  @override
  String get importExportBadgeUnencrypted => 'SEM CRIPTOGRAFIA';

  @override
  String get importExportExportCsvSubtitle =>
      'Títulos, logins, senhas, URLs e chaves secretas TOTP em texto simples.';

  @override
  String get importExportExportCsv => 'Exportar CSV';

  @override
  String get importExportExportJsonTitle => 'Exportar documento JSON';

  @override
  String get importExportExportJsonSubtitle =>
      'Todos os campos das entradas e atributos personalizados em texto simples.';

  @override
  String get importExportExportJson => 'Exportar JSON';

  @override
  String get importExportImportKdbxTitle => 'Banco de dados KeePass (.kdbx)';

  @override
  String get importExportImportKdbxSubtitle =>
      'Mescle entradas de outro cofre KeePass 3.x / 4.x no seu banco de dados atual.';

  @override
  String get importExportSelectKdbx => 'Selecionar .kdbx';

  @override
  String get importExportImportCsvTitle => 'Planilha CSV (.csv)';

  @override
  String get importExportBadgeUnified => 'IMPORTAÇÃO UNIFICADA';

  @override
  String get importExportImportCsvSubtitle =>
      'Importe credenciais do Bitwarden, do LastPass ou de qualquer CSV com a importação rápida ou o mapeamento personalizado de campos.';

  @override
  String get importExportImportCsv => 'Importar CSV';

  @override
  String get importExportImportJsonSubtitle =>
      'Importe credenciais de arquivos JSON exportados do KeyNest ou do Bitwarden.';

  @override
  String get importExportImportJson => 'Importar JSON';

  @override
  String get importExportProcessing => 'Processando...';

  @override
  String get csvImportVaultUnavailable =>
      'O cofre selecionado não está mais disponível.';

  @override
  String get csvImportFailed => 'Falha na importação.';

  @override
  String get importExportRootFolder => 'Raiz';

  @override
  String get csvImportTitle => 'Importar planilha CSV';

  @override
  String csvImportFileSummary(String fileName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '$count entrada',
    );
    return '$fileName • $_temp0';
  }

  @override
  String get csvImportImporting => 'Importando e criptografando entradas...';

  @override
  String get csvImportDestination => 'Cofre de destino';

  @override
  String get csvImportChangeDestination => 'Alterar';

  @override
  String get csvImportModeQuick => 'Importação rápida';

  @override
  String get csvImportModeCustom => 'Mapeamento personalizado';

  @override
  String get csvImportModeQuickHint =>
      'A importação rápida detecta automaticamente os cabeçalhos do Bitwarden, LastPass, KeePass e de tabelas CSV genéricas.';

  @override
  String get csvImportSwitchToCustom =>
      'Mude para o mapeamento personalizado para escolher as colunas você mesmo.';

  @override
  String csvImportDetectedColumns(int count) {
    return 'Colunas detectadas ($count)';
  }

  @override
  String get csvImportCustomize => 'Personalizar atribuição de colunas →';

  @override
  String get csvImportModeCustomHint =>
      'Mapeie manualmente cada coluna para qualquer campo do KeyNest ou crie um campo personalizado. Suas seleções manuais têm prioridade sobre os nomes originais das colunas.';

  @override
  String csvImportColumnAssignments(int count) {
    return 'Atribuição de colunas ($count)';
  }

  @override
  String csvImportColumnNumber(int number) {
    return 'Col. $number';
  }

  @override
  String csvImportSample(String value) {
    return 'Exemplo: \"$value\"';
  }

  @override
  String get csvImportMapTo => 'Mapear para:';

  @override
  String get csvImportCustomFieldName => 'Nome do campo personalizado';

  @override
  String get csvImportMapToCustom =>
      'Campo personalizado (definido pelo usuário)';

  @override
  String get csvImportMapToSkip => 'Ignorar (não importar)';

  @override
  String get csvImportDuplicatesHeader => 'Duplicatas';

  @override
  String get csvImportDuplicatesSkip =>
      'Ignorar entradas duplicadas (recomendado)';

  @override
  String get csvImportDuplicatesUpdate =>
      'Atualizar entradas existentes com os novos valores';

  @override
  String get csvImportDuplicatesKeepBoth =>
      'Manter ambas (criar registros duplicados)';

  @override
  String get csvImportPreviewHeader => 'Prévia dos registros';

  @override
  String get csvImportHideSecrets => 'Ocultar dados secretos';

  @override
  String get csvImportRevealSecrets => 'Revelar dados secretos';

  @override
  String get csvImportHide => 'Ocultar';

  @override
  String get csvImportReveal => 'Revelar';

  @override
  String csvImportValidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros válidos',
      one: '$count registro válido',
    );
    return '$_temp0 (amostra)';
  }

  @override
  String csvImportIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas encontrados',
      one: '$count problema encontrado',
    );
    return '$_temp0';
  }

  @override
  String get csvImportNoRecords => 'Nenhum registro encontrado no arquivo CSV.';

  @override
  String csvImportRowNumber(int number) {
    return 'Linha #$number';
  }

  @override
  String get csvImportRowValid => 'Válida';

  @override
  String get csvImportRowInvalid => 'Inválida';

  @override
  String get csvImportEmptyValue => '(vazio)';

  @override
  String get csvImportMappingErrorTitle =>
      'Conflito de mapeamento / mapeamento incompleto';

  @override
  String get csvImportButtonBusy => 'Importando...';

  @override
  String csvImportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '$count entrada',
    );
    return 'Importar $_temp0';
  }

  @override
  String get mergeVaultsTitle => 'Mesclar cofres KDBX';

  @override
  String get mergeVaultsMerging => 'Mesclando cofres...';

  @override
  String get mergeVaultsMergingDetails =>
      'Preservando pastas, anexos e campos das entradas';

  @override
  String get mergeVaultsDestinationHeader => 'Mesclar em';

  @override
  String get mergeVaultsDestinationHint =>
      'O cofre que receberá todas as pastas e entradas mescladas.';

  @override
  String get mergeVaultsSourcesHeader => 'Mesclar de';

  @override
  String get mergeVaultsSourcesHint =>
      'Selecione os cofres cujas pastas e itens serão mesclados no destino.';

  @override
  String get mergeVaultsStrategyHeader => 'Quando uma entrada existe em ambos';

  @override
  String get mergeVaultsStrategyHint =>
      'Como tratar entradas com títulos, credenciais ou pastas idênticos.';

  @override
  String get mergeVaultsPreservationHeader => 'Cofres de origem';

  @override
  String get mergeVaultsPreservationHint =>
      'Os cofres de origem nunca são modificados nem excluídos.';

  @override
  String get mergeVaultsStart => 'Iniciar mesclagem de cofres';

  @override
  String get mergeVaultsInsufficientTitle => 'Abra um segundo cofre primeiro';

  @override
  String get mergeVaultsOneOpen =>
      'A mesclagem precisa de dois cofres abertos. Você tem um aberto.';

  @override
  String get mergeVaultsNoneOpen =>
      'A mesclagem precisa de dois cofres abertos. Você não tem nenhum aberto.';

  @override
  String get mergeVaultsOpenManager => 'Abrir gerenciador de cofres';

  @override
  String get mergeVaultsOverview =>
      'Copia pastas, entradas, anexos e campos protegidos de um ou mais cofres para outro. Os cofres de origem não são alterados.';

  @override
  String mergeVaultsVaultSize(int entryCount, int folderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount itens',
      one: '$entryCount item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folderCount,
      locale: localeName,
      other: '$folderCount pastas',
      one: '$folderCount pasta',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String mergeVaultsSelectedCount(int selectedCount, int count) {
    return 'Selecionados: $selectedCount de $count';
  }

  @override
  String get mergeVaultsStrategySmartTitle =>
      'Mesclagem inteligente (recomendado)';

  @override
  String get mergeVaultsStrategySmartSubtitle =>
      'Ignora duplicatas exatas. Nas entradas modificadas, mantém a revisão mais recente e arquiva a mais antiga no histórico.';

  @override
  String get mergeVaultsStrategyKeepTitle =>
      'Manter tudo (sem perder duplicatas)';

  @override
  String get mergeVaultsStrategyKeepSubtitle =>
      'Nunca substitui. As entradas em conflito são clonadas com o sufixo \"(Merged)\" para que todas as versões existam.';

  @override
  String get mergeVaultsStrategySkipTitle => 'Ignorar entradas em conflito';

  @override
  String get mergeVaultsStrategySkipSubtitle =>
      'Importa apenas entradas que ainda não existem no cofre de destino.';

  @override
  String get mergeVaultsPreservedTitle =>
      'Cofres de origem preservados intactos';

  @override
  String get mergeVaultsPreservedSubtitle =>
      'Os arquivos KDBX de origem no disco permanecem completamente inalterados.';

  @override
  String get mergeVaultsCloseSourcesTitle =>
      'Fechar cofres de origem após a mesclagem';

  @override
  String get mergeVaultsCloseSourcesSubtitle =>
      'Remove os cofres de origem da sessão ativa após a mesclagem no destino.';

  @override
  String get mergeVaultsNoDestination => 'Nenhum';

  @override
  String get mergeVaultsSummaryTitle => 'Resumo da prévia da mesclagem';

  @override
  String get mergeVaultsSummaryDestination => 'Destino:';

  @override
  String mergeVaultsSummarySources(int count) {
    return 'Cofres de origem ($count):';
  }

  @override
  String get mergeVaultsNoSources => 'Nenhum selecionado';

  @override
  String get mergeVaultsSummaryItems => 'Total de itens a mesclar:';

  @override
  String mergeVaultsSummaryItemCount(int itemCount, int vaultCount) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount itens',
      one: '$itemCount item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      vaultCount,
      locale: localeName,
      other: '$vaultCount cofres',
      one: '$vaultCount cofre',
    );
    return '$_temp0 em $_temp1';
  }

  @override
  String get mergeVaultsConfirmTitle => 'Confirmar mesclagem de cofres';

  @override
  String mergeVaultsConfirmMessage(int count, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres',
      one: '$count cofre',
    );
    return 'Mesclar $_temp0 em \"$vault\"?\n\nTodas as hierarquias de pastas e entradas serão combinadas com segurança de acordo com a estratégia selecionada.';
  }

  @override
  String get mergeVaultsConfirm => 'Mesclar agora';

  @override
  String get mergeVaultsSuccessTitle => 'Mesclagem concluída';

  @override
  String mergeVaultsSuccessMessage(String vault) {
    return 'Mesclagem em \"$vault\" concluída com sucesso:';
  }

  @override
  String get mergeVaultsStatAdded => 'Novas entradas adicionadas';

  @override
  String get mergeVaultsStatUpdated => 'Entradas existentes atualizadas';

  @override
  String get mergeVaultsStatDuplicates => 'Duplicatas tratadas / ignoradas';

  @override
  String get mergeVaultsStatFolders => 'Pastas criadas';

  @override
  String get mergeVaultsFailedTitle => 'Falha na mesclagem';

  @override
  String get mergeVaultsFailedMessage => 'Ocorreu um erro durante a mesclagem.';

  @override
  String get destinationPickerTitle => 'Selecionar destino';

  @override
  String get destinationPickerFolderName => 'Nome da pasta';

  @override
  String get destinationPickerNewFolder => 'Nova pasta';

  @override
  String get destinationPickerSubtitle =>
      'Escolha o cofre e a pasta de destino';

  @override
  String get destinationPickerConfirm => 'Confirmar destino';

  @override
  String get destinationPickerRootFolder => 'Pasta raiz';

  @override
  String get destinationPickerSavedIn => 'Salvo em';

  @override
  String get destinationPickerChange => 'Alterar';

  @override
  String get exportOptionsVaultEmpty =>
      'O cofre não tem entradas que possam ser exportadas.';

  @override
  String get exportOptionsNoFolder => 'Selecione uma pasta para exportar.';

  @override
  String get exportOptionsFolderEmpty =>
      'A pasta selecionada não tem entradas que possam ser exportadas.';

  @override
  String get exportOptionsNoEntries =>
      'Selecione pelo menos uma entrada para exportar.';

  @override
  String get exportOptionsNoCredentials =>
      'Defina uma senha mestra ou configure um arquivo-chave para o cofre KDBX exportado.';

  @override
  String get exportOptionsPasswordMismatch =>
      'A senha mestra de exportação e a confirmação não coincidem.';

  @override
  String exportOptionsPasswordMissing(String vault) {
    return 'Digite a senha mestra de \"$vault\" para autorizar a exportação sem criptografia.';
  }

  @override
  String exportOptionsPasswordIncorrect(String vault) {
    return 'Senha mestra incorreta para \"$vault\".';
  }

  @override
  String get exportOptionsSubtitle =>
      'Configure o escopo, os itens e a segurança da exportação';

  @override
  String exportOptionsAllOpenVaults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres',
      one: '$count cofre',
    );
    return 'Todos os cofres abertos ($_temp0)';
  }

  @override
  String exportOptionsAllOpenVaultsSelected(int count, int selectedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cofres',
      one: '$count cofre',
    );
    return 'Todos os cofres abertos ($_temp0 • selecionados: $selectedCount)';
  }

  @override
  String exportOptionsVaultSelected(String vault, int count) {
    return '$vault (selecionados: $count)';
  }

  @override
  String get exportOptionsScopeHeader => 'O que exportar';

  @override
  String get exportOptionsScopeAllVaults => 'Todos os cofres';

  @override
  String get exportOptionsScopeEntireVault => 'Cofre inteiro';

  @override
  String exportOptionsItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get exportOptionsScopeFolderSubtitle => 'Pasta e subpastas';

  @override
  String get exportOptionsScopeSelected => 'Selecionados';

  @override
  String exportOptionsChosenCount(int count) {
    return 'Escolhidos: $count';
  }

  @override
  String exportOptionsFolderItemCount(String folder, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$folder ($_temp0)';
  }

  @override
  String get exportOptionsEntriesHeader => 'Entradas';

  @override
  String get exportOptionsSearchHint => 'Buscar entradas...';

  @override
  String get exportOptionsNoResults => 'Nenhuma entrada encontrada';

  @override
  String get exportOptionsUntitled => 'Sem título';

  @override
  String get exportOptionsUnencryptedTitle =>
      'Este arquivo não será criptografado';

  @override
  String get exportOptionsUnencryptedCsv =>
      'Arquivos CSV não têm nenhuma criptografia. Todos os nomes de usuário, senhas e chaves secretas de 2FA serão armazenados em texto simples, legível por qualquer aplicativo.';

  @override
  String get exportOptionsUnencryptedJson =>
      'As exportações JSON são armazenadas em texto simples sem criptografia. Guarde este arquivo estritamente em um armazenamento offline seguro.';

  @override
  String get exportOptionsConfirmHeader => 'Confirme sua senha mestra';

  @override
  String exportOptionsConfirmLabel(String vault) {
    return 'Senha mestra de \"$vault\"';
  }

  @override
  String get exportOptionsNewPasswordHeader => 'Senha do arquivo exportado';

  @override
  String get exportOptionsNewPasswordHint =>
      'Crie uma nova senha mestra para criptografar o banco de dados KDBX exportado. Nunca reutilize credenciais sem pensar.';

  @override
  String get exportOptionsNewPasswordLabel =>
      'Nova senha mestra para exportação';

  @override
  String get exportOptionsConfirmPasswordLabel =>
      'Confirmar senha mestra de exportação';

  @override
  String get exportOptionsShowPassword => 'Mostrar senha';

  @override
  String get exportOptionsHidePassword => 'Ocultar senha';

  @override
  String get onboardingFactOffline => '100% offline e privado';

  @override
  String get onboardingFactStandard => 'Padrão aberto KDBX 4.0';

  @override
  String get onboardingWelcome => 'Boas-vindas ao KeyNest';

  @override
  String get onboardingIntro =>
      'Um gerenciador de senhas para cofres KeePass que prioriza o armazenamento local. Seus dados ficam em um arquivo controlado por você.';

  @override
  String get onboardingSetupHeader => 'Configure seu cofre';

  @override
  String get onboardingCreateVault => 'Criar novo cofre';

  @override
  String get onboardingCreateSubtitleComputer =>
      'Um novo banco de dados criptografado neste computador';

  @override
  String get onboardingCreateSubtitleDevice =>
      'Um novo banco de dados criptografado neste dispositivo';

  @override
  String get onboardingOpenVault => 'Abrir cofre existente';

  @override
  String get onboardingOpenVaultSubtitle =>
      'Um arquivo .kdbx deste dispositivo ou do armazenamento em nuvem';

  @override
  String get onboardingCompatibility =>
      'Funciona com KeePass, KeePassXC e outros apps KDBX 4.0.';

  @override
  String get supportBrowserError => 'Não foi possível abrir o navegador.';

  @override
  String get supportContactTitle => 'Falar com o suporte';

  @override
  String get supportContactMessage =>
      'Nenhum aplicativo de e-mail padrão foi detectado. Você pode entrar em contato diretamente pelo endereço:';

  @override
  String get supportCopyEmailTooltip => 'Copiar e-mail';

  @override
  String get supportEmailCopied =>
      'E-mail do suporte copiado para a área de transferência.';

  @override
  String get supportCopyAddress => 'Copiar endereço';

  @override
  String get supportLogsEmailPrompt =>
      'Seguem em anexo os logs de diagnóstico sem dados sensíveis.\nDescreva abaixo o problema ou comportamento que você observou:';

  @override
  String get supportLogsEmailOpened =>
      'Editor de e-mail aberto com os logs de diagnóstico anexados.';

  @override
  String get supportLogsTitle => 'Logs de diagnóstico preparados';

  @override
  String get supportLogsMessage =>
      'Os dados sensíveis foram removidos dos logs de diagnóstico (todos os segredos e senhas foram ocultados). Você pode copiar os logs ou enviá-los por e-mail ao suporte:';

  @override
  String supportLogsSavedFile(String fileName) {
    return 'Arquivo salvo: $fileName';
  }

  @override
  String get supportLogsPreviewTruncated => '[...cortado na prévia...]';

  @override
  String get supportCopyLogs => 'Copiar logs';

  @override
  String get supportLogsCopied =>
      'Logs de diagnóstico sem dados sensíveis copiados para a área de transferência.';

  @override
  String get supportSendEmail => 'Enviar por e-mail';

  @override
  String get supportEmailClientError =>
      'Não foi possível abrir o aplicativo de e-mail. Logs copiados para a área de transferência.';

  @override
  String get manageCategoriesTitle => 'Gerenciar categorias';

  @override
  String manageCategoriesCreated(String name) {
    return 'Categoria \"$name\" criada.';
  }

  @override
  String manageCategoriesUpdated(String name) {
    return 'Categoria \"$name\" atualizada.';
  }

  @override
  String manageCategoriesDeleteTitle(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String manageCategoriesDeleteWithItems(int count, String targetCategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return 'Esta categoria contém $_temp0 no momento.\n\nOs itens serão reatribuídos automaticamente a \"$targetCategory\" para que nenhuma credencial seja perdida.';
  }

  @override
  String get manageCategoriesDeleteEmpty =>
      'Tem certeza de que deseja excluir esta categoria personalizada?';

  @override
  String get manageCategoriesMoveAndDelete => 'Mover e excluir';

  @override
  String manageCategoriesDeletedAndMoved(
    String name,
    int count,
    String targetCategory,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos',
      one: '$count item movido',
    );
    return 'Categoria \"$name\" excluída. $_temp0 para $targetCategory.';
  }

  @override
  String manageCategoriesDeleted(String name) {
    return 'Categoria \"$name\" excluída.';
  }

  @override
  String get manageCategoriesNoVaultTitle => 'Nenhum cofre aberto';

  @override
  String get manageCategoriesNoVaultMessage =>
      'Abra ou desbloqueie um cofre para gerenciar as categorias dele.';

  @override
  String get manageCategoriesSortByName => 'Ordenar por nome';

  @override
  String get manageCategoriesSortByItemCount => 'Ordenar por número de itens';

  @override
  String get manageCategoriesNewCategory => 'Nova categoria';

  @override
  String get manageCategoriesSearchHint => 'Buscar categorias...';

  @override
  String get manageCategoriesFilterAll => 'Todas';

  @override
  String get manageCategoriesFilterCustom => 'Personalizadas';

  @override
  String get manageCategoriesFilterDefault => 'Padrão';

  @override
  String get manageCategoriesFilterWithItems => 'Com itens';

  @override
  String manageCategoriesSummary(
    int categoryCount,
    int customCount,
    int itemCount,
  ) {
    return 'Categorias: $categoryCount, personalizadas: $customCount, itens: $itemCount';
  }

  @override
  String manageCategoriesNoMatch(String query) {
    return 'Nenhuma categoria corresponde a \"$query\"';
  }

  @override
  String get manageCategoriesNoneInFilter => 'Nenhuma categoria neste filtro';

  @override
  String manageCategoriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String manageCategoriesItemCountCustom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens, personalizada',
      one: '$count item, personalizada',
    );
    return '$_temp0';
  }

  @override
  String get manageCategoriesEditCategory => 'Editar categoria';

  @override
  String get manageCategoriesDeleteCategory => 'Excluir categoria';

  @override
  String categoryDetailMovedItem(String category) {
    return 'Item movido para \"$category\".';
  }

  @override
  String get categoryDetailAddItem => 'Adicionar item';

  @override
  String categoryDetailCredentialCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais atribuídas',
      one: '$count credencial atribuída',
    );
    return '$_temp0';
  }

  @override
  String get categoryDetailEmptyTitle => 'Nenhum item nesta categoria';

  @override
  String categoryDetailEmptyMessage(String category) {
    return 'Adicione itens a \"$category\" para organizar seu cofre.';
  }

  @override
  String get categoryDetailAddFirstItem => 'Adicionar primeiro item';

  @override
  String get categoryDetailUntitled => 'Sem título';

  @override
  String get categoryDetailOpenDetails => 'Abrir detalhes';

  @override
  String get categoryDetailMoveToCategory => 'Mover para categoria';

  @override
  String get categoryDetailRemoveFromCategory => 'Remover da categoria';

  @override
  String get recentlyDeletedTitle => 'Excluídos recentemente';

  @override
  String get recentlyDeletedEmptyTrashTitle => 'Esvaziar lixeira?';

  @override
  String recentlyDeletedEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'todos os $count itens',
      one: '$count item',
    );
    return 'Excluir permanentemente $_temp0? Esta ação não pode ser desfeita.';
  }

  @override
  String get recentlyDeletedEmptyTrashAction => 'Esvaziar lixeira';

  @override
  String get recentlyDeletedTrashEmptied =>
      'Lixeira esvaziada permanentemente.';

  @override
  String get recentlyDeletedEmptyButton => 'Esvaziar';

  @override
  String get recentlyDeletedPlaceholderTitle => 'A lixeira está vazia';

  @override
  String get recentlyDeletedPlaceholderMessage =>
      'Os itens excluídos ficam aqui até você removê-los definitivamente.';

  @override
  String get recentlyDeletedRestored => 'Credencial restaurada!';

  @override
  String get recentlyDeletedDeleteTitle => 'Excluir permanentemente?';

  @override
  String recentlyDeletedDeleteBody(String title) {
    return 'Excluir permanentemente \"$title\"? Não será possível desfazer.';
  }

  @override
  String get recentlyDeletedItemDeleted => 'Item excluído permanentemente.';

  @override
  String get archivedTitle => 'Arquivados';

  @override
  String get archivedEmptyTitle => 'Nenhum item arquivado';

  @override
  String get archivedEmptyMessage =>
      'Arquive itens que você não usa mais para manter seu cofre organizado.';

  @override
  String get archivedUnarchived => 'Credencial desarquivada!';

  @override
  String get archivedUnarchiveAction => 'Desarquivar';

  @override
  String get receiveItemTitle => 'Receber item';

  @override
  String get receiveItemDescription =>
      'Leia um QR Code de outro dispositivo com o KeyNest ou cole os dados de uma credencial compartilhada.';

  @override
  String get receiveItemPasteLabel => 'Ou cole o código de compartilhamento';

  @override
  String get receiveItemImportButton => 'Importar código';

  @override
  String get receiveItemErrorEmpty =>
      'Primeiro leia um QR Code ou cole um código de compartilhamento.';

  @override
  String get receiveItemErrorNoVault =>
      'Nenhum cofre desbloqueado está aberto. Desbloqueie um cofre primeiro.';

  @override
  String get receiveItemErrorInvalidOtp =>
      'URI otpauth:// inválido ou não compatível (apenas TOTP baseado em tempo é aceito).';

  @override
  String get receiveItemErrorMalformedLink =>
      'Link keynest://share malformado.';

  @override
  String get receiveItemErrorNoData =>
      'O link keynest://share não contém dados de credencial.';

  @override
  String get receiveItemErrorUnrecognized =>
      'Dados de compartilhamento não reconhecidos. Formatos aceitos: keynest://share/..., otpauth://totp/... ou JSON.';

  @override
  String get receiveItemErrorCredentialImport =>
      'Falha ao importar a credencial compartilhada.';

  @override
  String receiveItemErrorImport(String error) {
    return 'Falha ao importar o item compartilhado: $error';
  }

  @override
  String receiveItemImported2fa(String title) {
    return 'Item 2FA \"$title\" importado.';
  }

  @override
  String get receiveItemImported => 'Credencial compartilhada importada.';

  @override
  String get homeTabSecrets => 'Segredos';

  @override
  String get homeTabRecords => 'Registros';

  @override
  String get homeTabCards => 'Cartões';

  @override
  String get homeTabNotes => 'Notas';

  @override
  String get homeTab2fa => '2FA';

  @override
  String get homeAddItem => 'Adicionar item';

  @override
  String get homeSwitchVault => 'Trocar de cofre';

  @override
  String get homeManageVaults => 'Gerenciar cofres';

  @override
  String get homeLockVault => 'Bloquear cofre';

  @override
  String get mainAllVaults => 'Todos os cofres';

  @override
  String mainSearchVaultHint(String vault) {
    return 'Buscar em $vault';
  }

  @override
  String get mainSearchAllVaultsHint => 'Buscar em todos os cofres';

  @override
  String get mainForward => 'Avançar';

  @override
  String get mainNewItem => 'Novo item';

  @override
  String get mainNewItemShortcut => 'Novo item (Ctrl+N)';

  @override
  String get mainNewItemButton => 'Novo item';

  @override
  String get mainMoreActions => 'Mais ações';

  @override
  String get mainFilterByCategory => 'Filtrar por categoria';

  @override
  String get mainShowAllItems => 'Mostrar todos os itens';

  @override
  String get mainShowFavoritesOnly => 'Mostrar apenas favoritos';

  @override
  String get mainClearFilter => 'Limpar filtro';

  @override
  String get mainSortEntriesBy => 'Ordenar entradas por';

  @override
  String get mainEmptyAddRecord => 'Adicionar registro';

  @override
  String get mainEmptyAddCard => 'Adicionar cartão';

  @override
  String get mainEmptyAddNote => 'Adicionar nota';

  @override
  String get mainEmptyAdd2fa => 'Adicionar código 2FA';

  @override
  String get mainEmptySelectRecord =>
      'Selecione um registro na lista para ver ou editar os detalhes';

  @override
  String get mainEmptySelectCard =>
      'Selecione um cartão na lista para ver ou editar os detalhes';

  @override
  String get mainEmptySelectNote =>
      'Selecione uma nota na lista para ver ou editar os detalhes';

  @override
  String get mainEmptySelect2fa =>
      'Selecione uma conta 2FA na lista para ver ou editar os detalhes';

  @override
  String get mainEmptySelectItem =>
      'Selecione um item na lista para ver ou editar os detalhes';

  @override
  String get mainClearSearch => 'Limpar busca';

  @override
  String get navRailTooltipSecrets => 'Segredos / senhas (Ctrl+1)';

  @override
  String get navRailTooltipRecords =>
      'Registros pessoais e documentos (Ctrl+2)';

  @override
  String get navRailTooltipCards => 'Cartões de pagamento (Ctrl+3)';

  @override
  String get navRailTooltipNotes => 'Notas criptografadas (Ctrl+4)';

  @override
  String get navRailTooltip2fa => 'Códigos do autenticador (Ctrl+5)';

  @override
  String get navRailFolders => 'Pastas';

  @override
  String get navRailVaults => 'Cofres';

  @override
  String get navRailLock => 'Bloquear';

  @override
  String get topChipsSortNameAscending => 'Ordem: A-Z';

  @override
  String get topChipsSortNameDescending => 'Ordem: Z-A';

  @override
  String get topChipsSortModified => 'Ordem: modificação';

  @override
  String get topChipsSortCreated => 'Ordem: criação';

  @override
  String get topChipsSelectVault => 'Selecionar cofre';

  @override
  String get topChipsSelectVaultSubtitle =>
      'Troque o banco de dados ativo ou veja todos';

  @override
  String get topChipsAllVaultItems => 'Itens de todos os cofres';

  @override
  String topChipsAllVaultItemsSubtitle(int count) {
    return 'Mostra os itens de todos os cofres abertos ($count)';
  }

  @override
  String topChipsVaultItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get topChipsSortTitle => 'Ordenar itens do cofre';

  @override
  String get topChipsSortByTitleAscending => 'Título (A → Z)';

  @override
  String get topChipsSortByTitleAscendingSubtitle => 'Ordem alfabética';

  @override
  String get topChipsSortByTitleDescending => 'Título (Z → A)';

  @override
  String get topChipsSortByTitleDescendingSubtitle =>
      'Ordem alfabética inversa';

  @override
  String get topChipsSortByDateModified => 'Data de modificação';

  @override
  String get topChipsSortByDateModifiedSubtitle =>
      'Itens atualizados recentemente primeiro';

  @override
  String get topChipsSortByDateCreated => 'Data de criação';

  @override
  String get topChipsSortByDateCreatedSubtitle => 'Itens mais novos primeiro';

  @override
  String get topChipsFavorites => 'Favoritos';

  @override
  String get topChipsClearCategory => 'Limpar categoria';

  @override
  String get headerFoldersAndGroups => 'Pastas e grupos';

  @override
  String get searchBarHint => 'Buscar no cofre...';

  @override
  String get searchBarSortItems => 'Ordenar itens';

  @override
  String get searchBarListView => 'Exibição em lista';

  @override
  String get searchBarGridView => 'Exibição em grade';

  @override
  String get categoryPickerFilterTitle => 'Filtrar por categoria';

  @override
  String get categoryPickerChooseTitle => 'Escolha uma categoria';

  @override
  String get categoryPickerAll => 'Todas';

  @override
  String get categoryEditorNewTitle => 'Nova categoria personalizada';

  @override
  String get categoryEditorName => 'Nome da categoria';

  @override
  String get categoryEditorEditing => 'Editando categoria';

  @override
  String get categoryEditorPreview => 'Prévia ao vivo';

  @override
  String get categoryEditorBuiltInHelp =>
      'As categorias integradas mantêm o próprio nome';

  @override
  String get categoryEditorNameHint => 'ex.: Jogos, Cripto, Impostos';

  @override
  String get categoryEditorColor => 'Cor da categoria';

  @override
  String get categoryEditorIcon => 'Ícone da categoria';

  @override
  String get categoryEditorNameMissing => 'Digite um nome';

  @override
  String get categoryEditorNameTaken => 'Esta categoria já existe';

  @override
  String get categoryEditorSaveChanges => 'Salvar alterações';

  @override
  String get categoryEditorCreate => 'Criar categoria';

  @override
  String get duplicateWarningUntitled => 'Item sem título';

  @override
  String get duplicateWarningTitle => 'Possível duplicata';

  @override
  String get duplicateWarningSubtitle =>
      'Já existe uma entrada com os mesmos dados';

  @override
  String duplicateWarningUsername(String username) {
    return 'Nome de usuário: $username';
  }

  @override
  String get duplicateWarningOpenExisting => 'Abrir entrada existente';

  @override
  String get duplicateWarningSaveAnyway => 'Salvar como novo item mesmo assim';

  @override
  String get duplicateWarningKeepEditing => 'Continuar editando';

  @override
  String get emptyStateAddPassword => 'Adicionar senha';

  @override
  String get emptyStateAddRecord => 'Adicionar registro';

  @override
  String get emptyStateAddCard => 'Adicionar cartão';

  @override
  String get emptyStateAddNote => 'Adicionar nota';

  @override
  String get emptyStateAdd2fa => 'Adicionar conta 2FA';

  @override
  String get emptyStateDesktopSubtitle =>
      'Os itens aparecerão aqui depois de adicionados';

  @override
  String get emptyStateNoItems => 'Nenhum item';

  @override
  String get emptyStateItemsTitle => 'Seu cofre está vazio';

  @override
  String get emptyStateItemsSubtitle => 'Salve uma senha e ela aparecerá aqui.';

  @override
  String get emptyStateNoRecords => 'Nenhum registro';

  @override
  String get emptyStateRecordsTitle => 'Nenhum registro ainda';

  @override
  String get emptyStateRecordsSubtitle =>
      'Passaportes, habilitações, contas bancárias e associações.';

  @override
  String get emptyStateNoCards => 'Nenhum cartão';

  @override
  String get emptyStateCardsTitle => 'Sua carteira, protegida';

  @override
  String get emptyStateCardsSubtitle =>
      'Salve um cartão de crédito ou débito para usar nas suas compras.';

  @override
  String get emptyStateNoNotes => 'Nenhuma nota';

  @override
  String get emptyStateNotesTitle => 'Um lugar seguro para suas notas';

  @override
  String get emptyStateNotesSubtitle =>
      'Códigos de recuperação, senhas de portas, qualquer coisa privada.';

  @override
  String get emptyStateNo2fa => 'Nenhuma conta 2FA';

  @override
  String get emptyState2faTitle => 'Nenhuma conta 2FA ainda';

  @override
  String get emptyState2faSubtitle =>
      'Leia um QR Code ou digite uma chave para receber códigos de login aqui.';

  @override
  String get popupMenuDismiss => 'Dispensar';

  @override
  String get totpTileLabel => 'Senha de uso único';

  @override
  String get totpTileReveal => 'Revelar TOTP';

  @override
  String get totpTileHide => 'Ocultar TOTP';

  @override
  String get totpTileDeleteField => 'Excluir campo';

  @override
  String duplicatesScanFailed(String error) {
    return 'Falha na verificação: $error';
  }

  @override
  String get duplicatesDeleteTitle => 'Excluir duplicata?';

  @override
  String duplicatesDeleteBody(String title) {
    return 'Mover \"$title\" para a lixeira?';
  }

  @override
  String get duplicatesItemFallback => 'Item';

  @override
  String get duplicatesMoveToTrash => 'Mover para a lixeira';

  @override
  String get duplicatesMovedToTrash => 'Duplicata movida para a lixeira';

  @override
  String duplicatesDeleteFailed(String error) {
    return 'Falha ao excluir a duplicata: $error';
  }

  @override
  String duplicatesBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count duplicatas?',
      one: 'Excluir $count duplicata?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mover $count itens duplicados selecionados para a lixeira?',
      one: 'Mover $count item duplicado selecionado para a lixeira?',
    );
    return '$_temp0\n\nAs credenciais principais permanecerão completamente seguras e intactas.';
  }

  @override
  String get duplicatesBatchAction => 'Excluir duplicatas';

  @override
  String duplicatesBatchMoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicatas movidas para a lixeira',
      one: '$count duplicata movida para a lixeira',
    );
    return '$_temp0';
  }

  @override
  String duplicatesBatchFailed(String error) {
    return 'Falha ao excluir as duplicatas: $error';
  }

  @override
  String get duplicatesMergeTitle => 'Mesclar itens?';

  @override
  String duplicatesMergeBody(String duplicate, String primary) {
    return 'Mesclar \"$duplicate\" em \"$primary\". As notas e os campos personalizados exclusivos serão copiados para o item principal, e a duplicata será movida para a lixeira.';
  }

  @override
  String get duplicatesDuplicateFallback => 'Duplicata';

  @override
  String get duplicatesPrimaryFallback => 'Principal';

  @override
  String get duplicatesMergeAction => 'Mesclar itens';

  @override
  String get duplicatesMerged => 'Mesclagem concluída com sucesso!';

  @override
  String duplicatesMergeFailed(String error) {
    return 'Falha ao mesclar: $error';
  }

  @override
  String get duplicatesTitle => 'Encontrar duplicatas';

  @override
  String get duplicatesNoVault => 'Nenhum cofre ativo aberto.';

  @override
  String duplicatesVaultFallback(int number) {
    return 'Cofre $number';
  }

  @override
  String get duplicatesDeleteAll => 'Excluir todas as duplicatas';

  @override
  String duplicatesDeleteAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir todas as $count duplicatas?',
      one: 'Excluir $count duplicata?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesSelectedCount(int count) {
    return 'Selecionados: $count';
  }

  @override
  String duplicatesDeleteSelected(int count) {
    return 'Excluir selecionados ($count)';
  }

  @override
  String duplicatesDeleteSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count duplicatas selecionadas?',
      one: 'Excluir $count duplicata selecionada?',
    );
    return '$_temp0';
  }

  @override
  String duplicatesScanningProgress(int percent) {
    return 'Procurando duplicatas no cofre ($percent%)...';
  }

  @override
  String get duplicatesScanning => 'Procurando duplicatas no cofre...';

  @override
  String duplicatesSummary(int groupCount, int duplicateCount) {
    String _temp0 = intl.Intl.pluralLogic(
      groupCount,
      locale: localeName,
      other:
          '$groupCount grupos de duplicatas (total de duplicatas: $duplicateCount)',
      one:
          '$groupCount grupo de duplicatas (total de duplicatas: $duplicateCount)',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesExplanation =>
      'Selecione duplicatas para removê-las em lote ou exclua todas de uma vez, preservando as entradas principais.';

  @override
  String duplicatesDeleteAllCount(int count) {
    return 'Excluir todas as duplicatas ($count)';
  }

  @override
  String get duplicatesEmptyTitle => 'Nenhuma duplicata encontrada';

  @override
  String get duplicatesEmptyMessage =>
      'Cada entrada deste cofre tem seu próprio login e site.';

  @override
  String duplicatesGroupItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesDeleteGroup => 'Excluir duplicatas';

  @override
  String duplicatesDeleteGroupTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicatas',
      one: '$count duplicata',
    );
    return 'Excluir $_temp0 do grupo?';
  }

  @override
  String get duplicatesPrimaryKept => 'Principal (mantido)';

  @override
  String get duplicatesViewPrimary => 'Ver item principal';

  @override
  String get duplicatesMergeIntoPrimary => 'Mesclar no principal';

  @override
  String get duplicatesDeleteTooltip => 'Excluir duplicata';

  @override
  String get vaultHealthNoPassword => 'Sem senha';

  @override
  String get vaultHealthVeryWeak => 'Muito fraca';

  @override
  String get vaultHealthWeak => 'Fraca';

  @override
  String get vaultHealthFair => 'Razoável';

  @override
  String get vaultHealthRatingStrong => 'Saúde ótima';

  @override
  String get vaultHealthRatingModerate => 'Saúde moderada';

  @override
  String get vaultHealthRatingAttention => 'Precisa de atenção';

  @override
  String get vaultHealthRatingAction => 'Ação recomendada';

  @override
  String get vaultHealthTitle => 'Visão geral da saúde do cofre';

  @override
  String get vaultHealthRescan => 'Verificar cofre novamente';

  @override
  String get vaultHealthNoVaultTitle => 'Nenhum cofre aberto.';

  @override
  String get vaultHealthNoVaultMessage =>
      'Abra um cofre para verificar as senhas, os códigos e os cartões dele.';

  @override
  String vaultHealthAnalyzing(int percent) {
    return 'Analisando a segurança do cofre ($percent%)...';
  }

  @override
  String get vaultHealthNoDataTitle => 'Nenhum dado disponível';

  @override
  String get vaultHealthNoDataMessage =>
      'Use o botão no topo para verificar o cofre novamente.';

  @override
  String get vaultHealthWeakTitle => 'Senhas fracas';

  @override
  String get vaultHealthWeakNone =>
      'Todas as senhas atendem aos critérios de força';

  @override
  String vaultHealthWeakCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count senhas são fáceis de adivinhar',
      one: '$count senha é fácil de adivinhar',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthNoUsername => 'Sem nome de usuário';

  @override
  String get vaultHealthReusedTitle => 'Senhas reutilizadas';

  @override
  String get vaultHealthReusedNone => 'Nenhuma senha reutilizada detectada';

  @override
  String vaultHealthReusedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conjuntos de senhas reutilizados',
      one: '$count conjunto de senhas reutilizado',
    );
    return '$_temp0 em várias contas';
  }

  @override
  String get vaultHealthOpenDuplicateCleaner => 'Abrir limpeza de duplicatas';

  @override
  String vaultHealthReusedBadge(int count) {
    return 'Reutilizada ($count)';
  }

  @override
  String get vaultHealthMissing2faTitle =>
      'Sem autenticação de dois fatores (2FA)';

  @override
  String get vaultHealthMissing2faNone =>
      'Todos os logins têm proteção TOTP / 2FA ativa';

  @override
  String vaultHealthMissing2faCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contas',
      one: '$count conta',
    );
    return '$_temp0 sem códigos de uso único';
  }

  @override
  String get vaultHealthNo2faBadge => 'Sem 2FA';

  @override
  String get vaultHealthExpiredTitle => 'Cartões de pagamento vencidos';

  @override
  String get vaultHealthExpiredNone =>
      'Nenhum cartão de crédito ou débito vencido';

  @override
  String vaultHealthExpiredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartões passaram da data de validade',
      one: '$count cartão passou da data de validade',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthPaymentCardFallback => 'Cartão de pagamento';

  @override
  String vaultHealthCardHolderAndExpiry(String holder, String expiry) {
    return '$holder • Val.: $expiry';
  }

  @override
  String vaultHealthCardExpiry(String expiry) {
    return 'Val.: $expiry';
  }

  @override
  String get vaultHealthExpiredBadge => 'Vencido';

  @override
  String vaultHealthNoIssues(int total) {
    return 'Nenhum problema de segurança encontrado em $total itens.';
  }

  @override
  String vaultHealthNeedAttention(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de $total itens precisam de atenção.',
      one: '$count de $total itens precisa de atenção.',
    );
    return '$_temp0';
  }

  @override
  String get vaultHealthCollapse => 'Recolher';

  @override
  String get vaultHealthExpand => 'Expandir';

  @override
  String entryCountEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '$count entrada',
    );
    return '$_temp0';
  }

  @override
  String get cardsTabSearchHint => 'Buscar cartões...';

  @override
  String get cardsTabCredit => 'Crédito';

  @override
  String get cardsTabDebit => 'Débito';

  @override
  String cardsTabNoMatch(String query) {
    return 'Nenhum cartão corresponde a \"$query\"';
  }

  @override
  String get cardsTabNoFavorites => 'Nenhum cartão favorito encontrado';

  @override
  String get cardsTabNoCards => 'Nenhum cartão encontrado';

  @override
  String cardsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartões',
      one: '$count cartão',
    );
    return '$_temp0';
  }

  @override
  String get notesTabSearchHint => 'Buscar notas...';

  @override
  String notesTabNoMatch(String query) {
    return 'Nenhuma nota corresponde a \"$query\"';
  }

  @override
  String get notesTabNoFavorites => 'Nenhuma nota favorita encontrada';

  @override
  String get notesTabNoNotes => 'Nenhuma nota encontrada';

  @override
  String notesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '$count nota',
    );
    return '$_temp0';
  }

  @override
  String get notesTabUntitled => 'Nota sem título';

  @override
  String get notesTabNoContent => 'Sem conteúdo';

  @override
  String get recordsTabSearchHint => 'Buscar registros...';

  @override
  String recordsTabNoMatch(String query) {
    return 'Nenhum registro encontrado para \"$query\"';
  }

  @override
  String get recordsTabNoFavorites => 'Nenhum registro favorito encontrado';

  @override
  String get recordsTabNoRecords => 'Nenhum registro encontrado';

  @override
  String recordsTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '$count registro',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAddTitle => 'Adicionar conta de dois fatores';

  @override
  String get authenticatorScanSubtitle => 'Leia um QR Code TOTP padrão';

  @override
  String get authenticatorEnterManually => 'Digitar chave manualmente';

  @override
  String get authenticatorEnterManuallySubtitle =>
      'Informe a chave secreta e os dados da conta';

  @override
  String get authenticatorScanTitle => 'Ler QR Code TOTP';

  @override
  String get authenticatorInvalidQrCode =>
      'Não é um QR Code TOTP válido. Alinhe um QR Code TOTP dentro da moldura.';

  @override
  String get authenticatorScanNotParsed =>
      'Não foi possível interpretar completamente o código lido. Você pode editar os campos manualmente.';

  @override
  String get authenticatorSearchHint => 'Buscar contas 2FA...';

  @override
  String get authenticatorAddAccount => 'Adicionar conta';

  @override
  String authenticatorNoMatch(String query) {
    return 'Nenhuma conta 2FA encontrada para \"$query\"';
  }

  @override
  String get authenticatorNoFavorites =>
      'Nenhuma conta 2FA favorita encontrada';

  @override
  String get authenticatorNoAccounts => 'Nenhuma conta 2FA encontrada';

  @override
  String authenticatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contas',
      one: '$count conta',
    );
    return '$_temp0';
  }

  @override
  String get authenticatorAccountFallback => 'Conta 2FA';

  @override
  String get authenticatorOtpCodeLabel => 'Código OTP';

  @override
  String get authenticatorViewDetails => 'Ver detalhes';

  @override
  String get authenticatorEditEntry => 'Editar entrada';

  @override
  String get groupListNewGroup => 'Novo grupo';

  @override
  String get groupListMoreOptions => 'Mais opções';

  @override
  String get groupEditFolderIcon => 'Símbolo / ícone da pasta';

  @override
  String get groupEditNameRequired => 'O nome da pasta é obrigatório';

  @override
  String get passwordListCopyTo => 'Copiar para';

  @override
  String get passwordListMoveTo => 'Mover para';

  @override
  String get passwordListFolderFallback => 'pasta';

  @override
  String passwordListItemsCopied(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens copiados para \"$folder\" em $vault.',
      one: '$count item copiado para \"$folder\" em $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListCopyFailed(String error) {
    return 'Falha ao copiar os itens: $error';
  }

  @override
  String passwordListItemsMoved(int count, String folder, String vault) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos para \"$folder\" em $vault.',
      one: '$count item movido para \"$folder\" em $vault.',
    );
    return '$_temp0';
  }

  @override
  String passwordListMoveFailed(String error) {
    return 'Falha ao mover os itens: $error';
  }

  @override
  String passwordListBulkDeletePermanentlyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count entradas permanentemente?',
      one: 'Excluir $count entrada permanentemente?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count entradas?',
      one: 'Excluir $count entrada?',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeletePermanentlyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tem certeza de que deseja excluir permanentemente $count itens selecionados? Esta ação não pode ser desfeita.',
      one:
          'Tem certeza de que deseja excluir permanentemente $count item selecionado? Esta ação não pode ser desfeita.',
    );
    return '$_temp0';
  }

  @override
  String passwordListBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tem certeza de que deseja excluir $count itens selecionados? Eles serão movidos para a lixeira (ou excluídos permanentemente se a lixeira estiver desativada).',
      one:
          'Tem certeza de que deseja excluir $count item selecionado? Ele será movido para a lixeira (ou excluído permanentemente se a lixeira estiver desativada).',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeletedPermanently(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos permanentemente.',
      one: '$count item excluído permanentemente.',
    );
    return '$_temp0';
  }

  @override
  String passwordListItemsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos.',
      one: '$count item excluído.',
    );
    return '$_temp0';
  }

  @override
  String passwordListDeleteFailed(String error) {
    return 'Falha ao excluir os itens: $error';
  }

  @override
  String passwordListSelectedCount(int count) {
    return 'Selecionados: $count';
  }

  @override
  String get passwordListUpOneFolder => 'Subir uma pasta';

  @override
  String get passwordListFolderOptions => 'Opções da pasta';

  @override
  String get passwordListRenameFolder => 'Renomear pasta';

  @override
  String get passwordListAddSubfolder => 'Adicionar subpasta';

  @override
  String get passwordListDeleteFolder => 'Excluir pasta';

  @override
  String get passwordListFolderName => 'Nome da pasta';

  @override
  String passwordListFolderRenamed(String name) {
    return 'Pasta renomeada para \"$name\".';
  }

  @override
  String get passwordListErrorTitle => 'Erro';

  @override
  String passwordListRenameFolderFailed(String error) {
    return 'Falha ao renomear a pasta: $error';
  }

  @override
  String get passwordListNewSubfolder => 'Nova subpasta';

  @override
  String get passwordListFolderNameHint =>
      'ex.: Trabalho, Bancos, Redes sociais';

  @override
  String passwordListSubfolderCreated(String name) {
    return 'Subpasta \"$name\" criada.';
  }

  @override
  String passwordListCreateSubfolderFailed(String error) {
    return 'Falha ao criar a subpasta: $error';
  }

  @override
  String get passwordListDeleteFolderPermanentlyTitle =>
      'Excluir pasta permanentemente?';

  @override
  String passwordListDeleteFolderPermanentlyBody(String folder) {
    return 'Excluir permanentemente a pasta \"$folder\" e todos os itens dela?\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String passwordListFolderDeletedPermanently(String folder) {
    return 'Pasta \"$folder\" excluída permanentemente.';
  }

  @override
  String passwordListDeleteFolderFailed(String error) {
    return 'Falha ao excluir a pasta: $error';
  }

  @override
  String get passwordListDeleteFolderTitle => 'Excluir pasta?';

  @override
  String passwordListDeleteFolderBody(String folder) {
    return 'Excluir a pasta \"$folder\" e mover o conteúdo dela para a lixeira?';
  }

  @override
  String passwordListFolderMovedToTrash(String folder) {
    return 'Pasta \"$folder\" movida para a lixeira.';
  }

  @override
  String passwordListEmptyTrashBody(int entryCount, int subfolderCount) {
    String _temp0 = intl.Intl.pluralLogic(
      entryCount,
      locale: localeName,
      other: '$entryCount entradas',
      one: '$entryCount entrada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subpastas',
      one: '$subfolderCount subpasta',
    );
    return 'Tem certeza de que deseja excluir permanentemente todos os itens da lixeira ($_temp0, $_temp1)?\n\nEsta ação não pode ser desfeita.';
  }

  @override
  String get passwordListTrashEmptied => 'Lixeira esvaziada com sucesso.';

  @override
  String passwordListEmptyTrashFailed(String error) {
    return 'Falha ao esvaziar a lixeira: $error';
  }

  @override
  String get passwordListFolderEmpty => 'Vazia';

  @override
  String passwordListFolderItemsAndSubfolders(
    int itemCount,
    int subfolderCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      itemCount,
      locale: localeName,
      other: '$itemCount itens',
      one: '$itemCount item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subfolderCount,
      locale: localeName,
      other: '$subfolderCount subpastas',
      one: '$subfolderCount subpasta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get passwordListTrashIsEmpty => 'A lixeira está vazia.';

  @override
  String get passwordListNoMatch => 'Nenhum segredo correspondente encontrado';

  @override
  String get passwordListFolderIsEmpty => 'Esta pasta está vazia';

  @override
  String get passwordListAddEntry => 'Adicionar entrada';

  @override
  String get passwordListSecureNote => 'Nota segura';

  @override
  String get passwordListAuthenticator => 'Autenticador 2FA';

  @override
  String get passwordListAuthenticatorCode => 'Código do autenticador';

  @override
  String get passwordListRemoveFromFavorites => 'Remover dos favoritos';

  @override
  String get passwordListAddToFavorites => 'Adicionar aos favoritos';

  @override
  String get passwordListCopyPassword => 'Copiar senha';

  @override
  String passwordListFavoriteFailed(String error) {
    return 'Falha ao salvar o favorito: $error';
  }

  @override
  String get itemDetailMoveToFolder => 'Mover para pasta';

  @override
  String get itemDetailDuplicate => 'Duplicar';

  @override
  String get itemDetailHistory => 'Histórico';

  @override
  String itemDetailHistoryCount(int count) {
    return 'Histórico ($count)';
  }

  @override
  String itemDetailPlacedIn(String folder) {
    return 'Colocado em \"$folder\"';
  }

  @override
  String itemDetailDuplicatedInto(String title, String vault, String folder) {
    return '\"$title\" duplicado em $vault » $folder';
  }

  @override
  String get itemDetailDiscardTitle => 'Descartar alterações?';

  @override
  String get itemDetailDiscardAction => 'Descartar';

  @override
  String get itemDetailKeepEditing => 'Continuar editando';

  @override
  String get itemDetailAttachments => 'Anexos';

  @override
  String get itemDetailMoreDetails => 'Mais detalhes';

  @override
  String get itemDetailScanTotpTitle => 'Ler QR Code TOTP';

  @override
  String get itemDetailTotpSecretMissing => 'Digite uma chave secreta';

  @override
  String get itemDetailTotpDigits => 'Dígitos';

  @override
  String get itemDetailTotpAlgorithm => 'Algoritmo';

  @override
  String itemDetailTotpAlgorithmDefault(String algorithm) {
    return '$algorithm (padrão)';
  }

  @override
  String get itemDetailMoveToAnotherFolder => 'Mover para outra pasta';

  @override
  String get itemDetailRemoveFavorite => 'Remover dos favoritos';

  @override
  String get itemDetailAddFavorite => 'Adicionar aos favoritos';

  @override
  String get itemDetailShowValue => 'Mostrar valor';

  @override
  String get itemDetailHideValue => 'Ocultar valor';

  @override
  String get itemDetailYes => 'Sim';

  @override
  String get itemDetailNo => 'Não';

  @override
  String get itemDetailTags => 'Tags';

  @override
  String itemDetailLastModified(String date) {
    return 'Última modificação: $date';
  }

  @override
  String itemDetailCreated(String date) {
    return 'Criado: $date';
  }

  @override
  String itemDetailViewHistory(int count) {
    return 'Ver histórico ($count)';
  }

  @override
  String get entryDetailsChangesSaved => 'Alterações salvas';

  @override
  String get entryDetailsFallbackName => 'Entrada';

  @override
  String get entryDetailsDeleteTitle => 'Excluir entrada';

  @override
  String get entryDetailsDeleteConfirm =>
      'Tem certeza de que deseja excluir esta entrada?';

  @override
  String get entryDetailsDeletePermanentlyConfirm =>
      'Tem certeza de que deseja excluir permanentemente esta entrada? Esta ação não pode ser desfeita.';

  @override
  String get entryDetailsDeletedPermanently =>
      'Entrada excluída permanentemente.';

  @override
  String get entryDetailsTitleRequiredMessage => 'O título é obrigatório.';

  @override
  String get entryDetailsTitleRequired => 'O título é obrigatório';

  @override
  String get entryDetailsUsernameOrEmailRequired =>
      'É obrigatório preencher pelo menos o nome de usuário ou o e-mail.';

  @override
  String get entryDetailsSelection => 'Seleção';

  @override
  String entryDetailsFieldExists(String fieldName) {
    return 'O campo \"$fieldName\" já existe.';
  }

  @override
  String get entryDetailsProtected => 'Protegido';

  @override
  String get entryDetailsDeleteFieldTitle => 'Excluir campo';

  @override
  String entryDetailsDeleteFieldConfirm(String fieldName) {
    return 'Tem certeza de que deseja excluir \"$fieldName\"?';
  }

  @override
  String get entryDetailsPasswordHistory => 'Histórico de senhas';

  @override
  String get entryDetailsPickDate => 'Toque para escolher a data (AAAA-MM-DD)';

  @override
  String get entryDetailsSwitchEnabled => 'Ativado';

  @override
  String get entryDetailsSwitchDisabled => 'Desativado';

  @override
  String get entryDetailsSwitchOn => 'LIGADO';

  @override
  String get entryDetailsSwitchOff => 'DESLIGADO';

  @override
  String get entryDetailsOtpNoData => 'O campo OTP não contém dados.';

  @override
  String get entryDetailsOtpUnknownFormat => 'Formato de OTP desconhecido';

  @override
  String get entryDetailsOtpCode => 'Código OTP';

  @override
  String get entryDetailsRawOtpSecret => 'Chave secreta OTP bruta';

  @override
  String get entryDetailsEditTotp => 'Editar configurações de TOTP';

  @override
  String get entryDetailsTotpSecretLabel => 'Chave secreta ou URI otpauth://';

  @override
  String get entryDetailsTotpInvalidUri => 'URI otpauth:// inválido';

  @override
  String get entryDetailsTotpNotTimeBased =>
      'Apenas URIs TOTP baseados em tempo (otpauth://totp/...) são aceitos';

  @override
  String get entryDetailsTotpMissingSecret =>
      'Falta o parâmetro secret no URI otpauth://';

  @override
  String get entryDetailsTotpPeriodSeconds => 'Período (s)';

  @override
  String get entryDetailsTotpInvalidNumber => 'Inválido';

  @override
  String get entryDetailsTotpProtectHint =>
      'Manter o TOTP oculto com pontos no modo de visualização até ser revelado';

  @override
  String entryDetailsFieldHint(String fieldName) {
    return 'Adicionar $fieldName';
  }

  @override
  String get entryDetailsHideField => 'Ocultar campo';

  @override
  String entryDetailsGeneratePasswordTooltip(String shortcut) {
    return 'Gerar senha ($shortcut)';
  }

  @override
  String entryDetailsOpenUrlTooltip(String shortcut) {
    return 'Abrir URL ($shortcut)';
  }

  @override
  String get entryDetailsUntitled => 'Item sem título';

  @override
  String get entryDetailsEmail => 'E-mail';

  @override
  String get entryDetailsOpenWebsite => 'Abrir site';

  @override
  String get entryDetailsCopyPassword => 'Copiar senha';

  @override
  String get entryDetailsCopyUsername => 'Copiar nome de usuário';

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
        'note': 'Histórico de notas',
        'card': 'Histórico de números de cartão',
        'other': 'Histórico de senhas',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryEmptyTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Nenhuma nota anterior',
        'card': 'Nenhum número de cartão anterior',
        'other': 'Nenhuma senha anterior',
      },
    );
    return '$_temp0';
  }

  @override
  String get passwordHistoryEmptyBody =>
      'As versões anteriores são mantidas sempre que este item é alterado.';

  @override
  String get passwordHistoryUnknownDate => 'Data desconhecida';

  @override
  String passwordHistoryRevision(int number) {
    return 'v$number';
  }

  @override
  String get passwordHistoryEmptyValue => '(vazio)';

  @override
  String get passwordHistoryHide => 'Ocultar';

  @override
  String get passwordHistoryReveal => 'Revelar';

  @override
  String passwordHistoryCopiedLabel(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Nota anterior',
        'card': 'Número de cartão anterior',
        'other': 'Senha anterior',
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
        'card': 'Restaurar este número de cartão',
        'other': 'Restaurar esta senha',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreTitle(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Restaurar nota?',
        'card': 'Restaurar número do cartão?',
        'other': 'Restaurar senha?',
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
            'Sua nota atual será arquivada no histórico, e esta versão será restaurada no lugar dela.',
        'card':
            'O número atual do seu cartão será arquivado no histórico, e esta versão será restaurada no lugar dele.',
        'other':
            'Sua senha atual será arquivada no histórico, e esta versão será restaurada no lugar dela.',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestored(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Nota restaurada com sucesso!',
        'card': 'Número do cartão restaurado com sucesso!',
        'other': 'Senha restaurada com sucesso!',
      },
    );
    return '$_temp0';
  }

  @override
  String passwordHistoryRestoreFailed(String type, Object error) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'note': 'Falha ao restaurar a nota: $error',
        'card': 'Falha ao restaurar o número do cartão: $error',
        'other': 'Falha ao restaurar a senha: $error',
      },
    );
    return '$_temp0';
  }

  @override
  String get noteDetailsNote => 'Nota';

  @override
  String get noteDetailsDiscardConfirm =>
      'Você tem alterações não salvas que serão perdidas. Descartá-las?';

  @override
  String get noteDetailsTitleRequired => 'O título da nota é obrigatório.';

  @override
  String get noteDetailsContentRequired => 'O conteúdo da nota é obrigatório.';

  @override
  String get noteDetailsSaved => 'Nota salva no cofre criptografado';

  @override
  String noteDetailsSaveFailed(Object error) {
    return 'Erro ao salvar a nota: $error';
  }

  @override
  String get noteDetailsSaveBeforeAttaching =>
      'Salve a nota antes de adicionar anexos.';

  @override
  String noteDetailsAttached(String fileName) {
    return '\"$fileName\" anexado';
  }

  @override
  String get noteDetailsNewTitle => 'Nova nota';

  @override
  String get noteDetailsEditTitle => 'Editar nota';

  @override
  String get noteDetailsDeleteTitle => 'Excluir nota';

  @override
  String get noteDetailsDeleteConfirm =>
      'Tem certeza de que deseja excluir esta nota?';

  @override
  String get noteDetailsDeletePermanentlyConfirm =>
      'Tem certeza de que deseja excluir permanentemente esta nota? Esta ação não pode ser desfeita.';

  @override
  String get noteDetailsDeletedPermanently => 'Nota excluída permanentemente';

  @override
  String get noteDetailsDeleted => 'Nota excluída com sucesso';

  @override
  String get noteDetailsUntitled => 'Nota sem título';

  @override
  String get noteDetailsKind => 'Nota segura';

  @override
  String get noteDetailsContentLabel => 'Conteúdo da nota';

  @override
  String get noteDetailsReveal => 'Revelar nota';

  @override
  String get noteDetailsHide => 'Ocultar nota';

  @override
  String get noteDetailsEmpty => 'Esta nota está vazia.';

  @override
  String get noteDetailsAttachFile => 'Anexar arquivo';

  @override
  String get noteDetailsTitleHint => 'Códigos de recuperação, senha da porta';

  @override
  String get noteDetailsBodyHint => 'Escreva sua nota';

  @override
  String get noteDetailsRemoveAttachmentTooltip => 'Remover anexo';

  @override
  String get noteDetailsRemoveAttachmentTitle => 'Remover anexo';

  @override
  String noteDetailsRemoveAttachmentConfirm(String fileName) {
    return 'Remover \"$fileName\" da nota?';
  }

  @override
  String get noteDetailsAddFile => 'Adicionar arquivo';

  @override
  String get noteDetailsSaveFirstToAttach =>
      'Salve a nota primeiro para anexar arquivos.';

  @override
  String get cardDetailsFallbackName => 'Cartão';

  @override
  String get cardDetailsUntitled => 'Detalhes do cartão';

  @override
  String get cardDetailsDeleteTitle => 'Excluir cartão';

  @override
  String get cardDetailsDeleteConfirm =>
      'Tem certeza de que deseja excluir este cartão de pagamento?';

  @override
  String get cardDetailsDeletePermanentlyConfirm =>
      'Tem certeza de que deseja excluir permanentemente este cartão? Esta ação não pode ser desfeita.';

  @override
  String get cardDetailsDeletedPermanently => 'Cartão excluído permanentemente';

  @override
  String get cardDetailsDeleted => 'Cartão excluído com sucesso';

  @override
  String get cardDetailsKind => 'Cartão de pagamento';

  @override
  String get cardDetailsCardholder => 'Titular';

  @override
  String get cardDetailsNotSpecified => 'Não informado';

  @override
  String get cardDetailsNumber => 'Número do cartão';

  @override
  String get cardDetailsExpires => 'Validade';

  @override
  String get cardDetailsSecurityCode => 'Código de segurança';

  @override
  String get cardDetailsCvv => 'CVV';

  @override
  String get cardDetailsPin => 'PIN';

  @override
  String get paymentCardNumber => 'Número do cartão';

  @override
  String get paymentCardType => 'Tipo de cartão';

  @override
  String get paymentCardNetwork => 'Bandeira';

  @override
  String get paymentCardExpiryPlaceholder => 'MM/AA';

  @override
  String get paymentCardHolderPlaceholder => 'NOME DO TITULAR';

  @override
  String get addPaymentCardDiscardConfirm =>
      'Você tem alterações não salvas no cartão que serão perdidas. Descartá-las?';

  @override
  String get addPaymentCardNoVault =>
      'Nenhum cofre selecionado para salvar o cartão.';

  @override
  String get addPaymentCardHolderRequired => 'O nome do titular é obrigatório.';

  @override
  String get addPaymentCardNumberRequired =>
      'O número do cartão é obrigatório.';

  @override
  String get addPaymentCardNumberInvalid =>
      'O número do cartão deve ter de 13 a 19 dígitos.';

  @override
  String get addPaymentCardExpiryRequired =>
      'A data de validade é obrigatória.';

  @override
  String get addPaymentCardExpiryInvalid =>
      'Formato de data de validade inválido (esperado: MM/AA).';

  @override
  String get addPaymentCardExpired => 'O cartão está vencido.';

  @override
  String get addPaymentCardCvcRequired => 'O CVC é obrigatório.';

  @override
  String get addPaymentCardCvcInvalid =>
      'O CVC deve ser um código válido de 3 ou 4 dígitos.';

  @override
  String get addPaymentCardSaved => 'Cartão salvo com segurança no cofre';

  @override
  String addPaymentCardSaveFailed(Object error) {
    return 'Falha ao salvar o cartão: $error';
  }

  @override
  String get addPaymentCardExpiry => 'Data de validade';

  @override
  String get addPaymentCardPreviousYear => 'Ano anterior';

  @override
  String get addPaymentCardNextYear => 'Próximo ano';

  @override
  String get addPaymentCardTitle => 'Adicionar cartão';

  @override
  String get addPaymentCardEditTitle => 'Editar cartão';

  @override
  String get addPaymentCardSelectExpiry => 'Selecionar data de validade';

  @override
  String get addPaymentCardCvc => 'CVV / CVC';

  @override
  String get addPaymentCardCvcHint => '3-4 dígitos';

  @override
  String get addPaymentCardTitleLabel => 'Título do cartão (opcional)';

  @override
  String get addPaymentCardTitleHint => 'ex.: Amex pessoal, Visa de viagem';

  @override
  String get addPaymentCardHolder => 'Nome do titular';

  @override
  String get addPaymentCardHolderHint => 'Nome no cartão';

  @override
  String get addPaymentCardNumberHint => '13 a 19 dígitos';

  @override
  String get addPaymentCardPin => 'PIN do cartão (opcional)';

  @override
  String get addPaymentCardGeneratePin => 'Gerar PIN aleatório';

  @override
  String get addPaymentCardPinHint => '4 a 6 dígitos';

  @override
  String get addPaymentCardNotes => 'Notas (opcional)';

  @override
  String get addPaymentCardNotesHint =>
      'Endereço de cobrança, telefone de atendimento etc.';

  @override
  String get addPaymentCardAppearance => 'Aparência';

  @override
  String get addPaymentCardColor => 'Cor do cartão';

  @override
  String get addPaymentCardSecondaryColor => 'Cor secundária';

  @override
  String get addPaymentCardGradient => 'Gradiente';

  @override
  String get addPaymentCardGradientDiagonal => 'Diagonal';

  @override
  String get addPaymentCardGradientHorizontal => 'Horizontal';

  @override
  String get addPaymentCardGradientVertical => 'Vertical';

  @override
  String get addPaymentCardFinish => 'Acabamento';

  @override
  String get addPaymentCardFinishMatte => 'Fosco';

  @override
  String get addPaymentCardFinishMetal => 'Metal';

  @override
  String get addPaymentCardFinishPlastic => 'Plástico';

  @override
  String get addPaymentCardOrientation => 'Orientação';

  @override
  String get addPaymentCardLandscape => 'Paisagem';

  @override
  String get addPaymentCardPortrait => 'Retrato';

  @override
  String get addPaymentCardNamePosition => 'Posição do nome';

  @override
  String get addPaymentCardNameLeft => 'Esquerda';

  @override
  String get addPaymentCardNameCenter => 'Centro';

  @override
  String get addPaymentCardNameRight => 'Direita';

  @override
  String get addPaymentCardSave => 'Salvar cartão';

  @override
  String get addPaymentCardMonthJan => 'Jan';

  @override
  String get addPaymentCardMonthFeb => 'Fev';

  @override
  String get addPaymentCardMonthMar => 'Mar';

  @override
  String get addPaymentCardMonthApr => 'Abr';

  @override
  String get addPaymentCardMonthMay => 'Mai';

  @override
  String get addPaymentCardMonthJun => 'Jun';

  @override
  String get addPaymentCardMonthJul => 'Jul';

  @override
  String get addPaymentCardMonthAug => 'Ago';

  @override
  String get addPaymentCardMonthSep => 'Set';

  @override
  String get addPaymentCardMonthOct => 'Out';

  @override
  String get addPaymentCardMonthNov => 'Nov';

  @override
  String get addPaymentCardMonthDec => 'Dez';

  @override
  String get addTwoFactorTitle => 'Adicionar conta 2FA';

  @override
  String get addTwoFactorPaste => 'Colar chave / URI';

  @override
  String get addTwoFactorScanInvalid =>
      'Não é um QR Code TOTP válido. Alinhe um QR Code TOTP dentro da moldura.';

  @override
  String get addTwoFactorScanned =>
      'QR Code lido e campos preenchidos com sucesso';

  @override
  String get addTwoFactorScanUnsupported =>
      'O código lido não está em um formato TOTP compatível';

  @override
  String get addTwoFactorClipboardEmpty => 'A área de transferência está vazia';

  @override
  String get addTwoFactorPasted => 'Dados TOTP colados com sucesso';

  @override
  String get addTwoFactorClipboardInvalid =>
      'A área de transferência não contém dados TOTP válidos';

  @override
  String get addTwoFactorNoVault =>
      'Selecione um cofre de destino aberto e válido';

  @override
  String get addTwoFactorSecretNotBase32 =>
      'A chave secreta deve ser uma sequência Base32 válida (A-Z, 2-7)';

  @override
  String get addTwoFactorTitleLabel => 'Título da entrada *';

  @override
  String get addTwoFactorTitleHint => 'ex.: GitHub (trabalho), Google, Slack';

  @override
  String get addTwoFactorTitleMissing => 'Digite um título';

  @override
  String get addTwoFactorSecretLabel => 'Chave secreta (Base32) *';

  @override
  String get addTwoFactorSecretHint => 'ex.: JBSWY3DPEHPK3PXP';

  @override
  String get addTwoFactorSecretInvalid => 'Chave secreta Base32 inválida';

  @override
  String get addTwoFactorAccountLabel => 'Conta / nome de usuário (opcional)';

  @override
  String get addTwoFactorAccountHint => 'ex.: alice@example.com ou user123';

  @override
  String get addTwoFactorIssuerLabel => 'Emissor / serviço (opcional)';

  @override
  String get addTwoFactorIssuerHint => 'ex.: GitHub, Google, Microsoft';

  @override
  String get addTwoFactorAdvanced => 'Configurações avançadas de TOTP';

  @override
  String get addTwoFactorPeriod => 'Período';

  @override
  String addTwoFactorCreated(String title) {
    return 'Conta 2FA \"$title\" criada';
  }

  @override
  String addTwoFactorSaveFailed(Object error) {
    return 'Falha ao salvar a entrada 2FA: $error';
  }

  @override
  String addTwoFactorDigitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dígitos',
      one: '$count dígito',
    );
    return '$_temp0';
  }

  @override
  String addTwoFactorSecondCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '$count segundo',
    );
    return '$_temp0';
  }

  @override
  String get addRecordTitle => 'Adicionar registro';

  @override
  String get addRecordSearchHint => 'Buscar tipos de registro...';

  @override
  String get addRecordNothingFound => 'Nenhum tipo de registro encontrado';

  @override
  String get addRecordCategorySecurity => 'Segurança';

  @override
  String get addRecordCategoryPersonal => 'Pessoal';

  @override
  String get addRecordCategoryTechnology => 'Tecnologia';

  @override
  String get addRecordCategoryMemberships => 'Associações e serviços';

  @override
  String get addRecordCategoryAssets => 'Bens';

  @override
  String get barcodeScanTitle => 'Ler código de barras';

  @override
  String get barcodeScanOpenSettingsFailed =>
      'Não foi possível abrir as configurações automaticamente. Ative a permissão da câmera nas configurações do dispositivo.';

  @override
  String get barcodeScanOpenSettings => 'Abrir configurações';

  @override
  String get barcodeScanPermissionTitle => 'Permissão da câmera necessária';

  @override
  String get barcodeScanUnavailableTitle => 'Câmera indisponível';

  @override
  String get barcodeScanUnknownError => 'Erro';

  @override
  String get barcodeScanPermissionBody =>
      'O KeyNest precisa de acesso à câmera para ler QR Codes. Conceda a permissão da câmera nas configurações do dispositivo ou toque em \"Tentar novamente\".';

  @override
  String get barcodeScanUnavailableBody =>
      'Não foi possível acessar a câmera do dispositivo. Você pode digitar a chave secreta ou colar o URI do QR Code manualmente.';

  @override
  String get barcodeScanEnterManually => 'Digitar manualmente';

  @override
  String get barcodeScanToggleFlashlight => 'Ligar/desligar lanterna';

  @override
  String get barcodeScanSwitchCamera => 'Trocar câmera';

  @override
  String get barcodeScanAlign => 'Alinhe o QR Code dentro da moldura';

  @override
  String get paymentCardShowNumber => 'Mostrar número do cartão';

  @override
  String get paymentCardHideNumber => 'Ocultar número do cartão';

  @override
  String get addFieldSwitchLabelPrompt => 'Rótulo do interruptor';

  @override
  String get addFieldDateLabelPrompt => 'Rótulo do campo de data';

  @override
  String get addFieldNamePrompt => 'Nome do campo';

  @override
  String get addFieldAuthenticatorTitle => 'Autenticador (2FA / TOTP)';

  @override
  String get addFieldAuthenticatorSubtitle =>
      'Código de verificação de 6 dígitos em tempo real';

  @override
  String get addFieldSecretTitle => 'Campo secreto / oculto';

  @override
  String get addFieldSecretSubtitle =>
      'Valor mascarado para chaves de API, frases de recuperação';

  @override
  String get addFieldSecretLabelPrompt =>
      'Rótulo do campo (ex.: segredo da API, chave de segurança)';

  @override
  String get addFieldPinTitle => 'Código PIN';

  @override
  String get addFieldPinSubtitle =>
      'PIN de segurança numérico ou código de acesso';

  @override
  String get addFieldTextTitle => 'Campo de texto';

  @override
  String get addFieldTextSubtitle =>
      'Texto personalizado de uma linha (ex.: número da conta)';

  @override
  String get addFieldTextLabelPrompt =>
      'Rótulo do campo (ex.: nº da conta, ID de membro)';

  @override
  String get addFieldNotesSubtitle => 'Notas ou observações adicionais';

  @override
  String get addFieldUrlTitle => 'URL / site secundário';

  @override
  String get addFieldUrlSubtitle => 'Endereço alternativo de login ou portal';

  @override
  String get addFieldDateTitle => 'Data / validade';

  @override
  String get addFieldDateSubtitle =>
      'Data de renovação ou outra data importante';

  @override
  String get addFieldDateExampleLabelPrompt =>
      'Rótulo do campo de data (ex.: validade, data de renovação)';

  @override
  String get addFieldSwitchTitle => 'Interruptor / booleano';

  @override
  String get addFieldSwitchSubtitle =>
      'Interruptor liga/desliga para configurações booleanas';

  @override
  String get addFieldSwitchExampleLabelPrompt =>
      'Rótulo do campo (ex.: 2FA ativado, débito automático)';

  @override
  String get addFieldTagsTitle => 'Tags / rótulos';

  @override
  String get addFieldTagsSubtitle =>
      'Tags separadas por ponto e vírgula (ex.: Pessoal; Finanças)';

  @override
  String get addFieldSheetTitle => 'Adicionar campo personalizado';

  @override
  String get addFieldSheetSubtitle =>
      'Escolha um tipo de campo especializado ou um atributo personalizado';

  @override
  String get addFieldNameHint => 'Digite o nome';

  @override
  String get addFieldSwitchDialogTitle => 'Adicionar interruptor';

  @override
  String get addFieldSwitchHint => 'ex.: 2FA ativado, débito automático';

  @override
  String get addFieldDateDialogTitle => 'Adicionar data / validade';

  @override
  String get addFieldDateHint => 'ex.: validade, data de renovação';

  @override
  String get addFieldDateValueLabel => 'Selecionar data';

  @override
  String get addFieldDateValueHint => 'Toque para selecionar a data';

  @override
  String get customFieldSwitchStateOn => 'Estado: ligado';

  @override
  String get customFieldSwitchStateOff => 'Estado: desligado';

  @override
  String get customFieldSwitchEnabled => 'Ativado';

  @override
  String get customFieldSwitchDisabled => 'Desativado';

  @override
  String get customFieldPinTitle => 'PIN';

  @override
  String get customFieldTextTitle => 'Texto';

  @override
  String get customFieldTextSubtitle => 'ex.: número da conta, IFSC, notas';

  @override
  String get customFieldHiddenTitle => 'Oculto';

  @override
  String get customFieldHiddenSubtitle => 'mascarado como uma senha';

  @override
  String get customFieldPinSubtitle => 'somente dígitos, mascarado';

  @override
  String get customFieldDateTitle => 'Data';

  @override
  String get customFieldDateSubtitle => 'escolha uma data no calendário';

  @override
  String get customFieldSwitchSubtitle => 'um interruptor liga/desliga';

  @override
  String get customFieldAuthenticatorTitle => 'Autenticador (2FA)';

  @override
  String get customFieldAuthenticatorSubtitle => 'Chave secreta ou token TOTP';

  @override
  String get customFieldNameEmpty => 'O nome do campo não pode ficar vazio';

  @override
  String customFieldNameReserved(String name) {
    return '\"$name\" é usado pelo próprio item. Escolha outro nome.';
  }

  @override
  String customFieldNameTaken(String name) {
    return 'O campo \"$name\" já existe';
  }

  @override
  String get customFieldTextNameHint =>
      'ex.: número da conta, ciclo de cobrança, IBAN';

  @override
  String get customFieldHiddenNameHint =>
      'ex.: resposta de segurança, Client Secret';

  @override
  String get customFieldPinNameHint =>
      'ex.: PIN do caixa eletrônico, senha da porta';

  @override
  String get customFieldDateNameHint =>
      'ex.: data de emissão, data de renovação';

  @override
  String get customFieldSwitchNameHint =>
      'ex.: pagamento por aproximação ativado, débito automático';

  @override
  String get customFieldDateValueLabel => 'Valor da data';

  @override
  String get customFieldDateValueHint =>
      'Toque para escolher a data (AAAA-MM-DD)';

  @override
  String get customFieldTotpValueLabel => 'Chave secreta (TOTP)';

  @override
  String get customFieldValueLabel => 'Valor do campo';

  @override
  String get customFieldPinValueHint => 'Somente dígitos';

  @override
  String get customFieldTotpValueHint =>
      'Chave secreta Base32 (ex.: JBSWY3DPEHPK3PXP)';

  @override
  String get customFieldValueHint => 'Valor';

  @override
  String get customFieldShowValue => 'Mostrar valor';

  @override
  String get customFieldHideValue => 'Ocultar valor';

  @override
  String get customFieldScanTotpTitle => 'Ler QR Code TOTP';

  @override
  String get customFieldScanTotpInvalid =>
      'Não é um QR Code TOTP válido. Alinhe um QR Code TOTP dentro da moldura.';

  @override
  String get customFieldTypeSheetTitle => 'Selecionar tipo de campo';

  @override
  String customFieldAddTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'authenticator': 'Adicionar autenticador (2FA)',
        'hidden': 'Adicionar campo oculto',
        'pin': 'Adicionar campo PIN',
        'day': 'Adicionar campo de data',
        'yesNo': 'Adicionar interruptor / campo booleano',
        'other': 'Adicionar campo de texto',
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
        'day': 'Editar campo de data',
        'yesNo': 'Editar interruptor / campo booleano',
        'other': 'Editar campo de texto',
      },
    );
    return '$_temp0';
  }

  @override
  String get customFieldUpdate => 'Atualizar';

  @override
  String get customFieldsDeleteTitle => 'Excluir campo';

  @override
  String customFieldsDeleteMessage(String name) {
    return 'Tem certeza de que deseja excluir \"$name\"?';
  }

  @override
  String get customFieldsValueYes => 'Sim';

  @override
  String get customFieldsValueNo => 'Não';

  @override
  String get customFieldsRemoveTooltip => 'Remover campo';

  @override
  String get customFieldsTitle => 'Campos personalizados';

  @override
  String get keyFileTypeGroup => 'Arquivos-chave (*.key, *.keyx, *.xml)';

  @override
  String keyFileReadFailed(Object error) {
    return 'Falha ao ler o arquivo-chave: $error';
  }

  @override
  String get keyFileRemoveTooltip => 'Remover arquivo-chave';

  @override
  String get keyFileAttached => 'Arquivo-chave anexado';

  @override
  String get keyFileDialogChange => 'Alterar arquivo-chave...';

  @override
  String get keyFileDialogBrowse => 'Procurar arquivo-chave...';

  @override
  String get keyFileDialogApply => 'Aplicar';

  @override
  String get keyFileSaveAndGenerate => 'Salvar e gerar arquivo-chave (*.keyx)';

  @override
  String get keyFileDialogBrowseExisting =>
      'Procurar arquivo-chave existente...';

  @override
  String get keyFileDialogTitle => 'Arquivo-chave do cofre';

  @override
  String get keyFileDialogSubtitle =>
      'Selecione o arquivo-chave necessário para descriptografar este cofre.';

  @override
  String get keyFileDialogNoneSelected => 'Nenhum arquivo-chave selecionado';

  @override
  String get keyFileDialogProtectionTitle => 'Proteção por arquivo-chave';

  @override
  String get keyFileDialogProtectionSubtitle =>
      'Proteja seu novo cofre com um arquivo-chave, além da sua senha mestra.';

  @override
  String get keyFileDialogGenerateNew => 'Gerar novo (*.keyx)';

  @override
  String get keyFileDialogUseExisting => 'Usar arquivo-chave existente';

  @override
  String get keyFileDialogXmlFormat => 'Arquivo-chave XML v2.0';

  @override
  String get keyFileDialogRegenerate => 'Gerar novamente';

  @override
  String get keyFileDialogWarningTitle => 'Requisito de segurança importante';

  @override
  String get keyFileDialogWarningMessage =>
      'Tanto sua senha mestra quanto este arquivo-chave são necessários para desbloquear seu cofre. Se forem perdidos, seu cofre não poderá ser recuperado.';

  @override
  String get keyFileKeePassTypeGroup => 'Arquivo-chave KeePass (*.keyx)';

  @override
  String get keyFileErrorTitle => 'Erro no arquivo-chave';

  @override
  String keyFileGenerateFailed(Object error) {
    return 'Falha ao gerar ou salvar o arquivo-chave: $error';
  }

  @override
  String get keyFileInvalidTitle => 'Arquivo-chave inválido';

  @override
  String get keyFileSaveFirst =>
      'Salve o arquivo-chave gerado para criar o cofre protegido.';

  @override
  String get keyFileSelectFirst =>
      'Selecione um arquivo-chave existente ou mude para gerar um novo arquivo-chave.';

  @override
  String get keyFileUnnamed => 'arquivo-chave';

  @override
  String get keyFileChange => 'Alterar';

  @override
  String get keyFileConfigure => 'Configurar...';

  @override
  String get keyFileSaveAgain => 'Salvar novamente';

  @override
  String get keyFileSelectExisting => 'Selecionar arquivo-chave existente';

  @override
  String get keyFileUse => 'Usar arquivo-chave';

  @override
  String get keyFileUseSubtitle =>
      'Proteja este cofre com um arquivo-chave, além da senha mestra.';

  @override
  String get keyFileNoticeTitle => 'Aviso de segurança importante';

  @override
  String get keyFileNoticeMessage =>
      'Tanto sua senha mestra quanto este arquivo-chave são necessários para desbloquear seu cofre. Guarde o arquivo-chave separado do cofre. Se você perder este arquivo-chave, seu cofre não poderá ser recuperado.';

  @override
  String get keyFileNotConfiguredTitle => 'Arquivo-chave ainda não configurado';

  @override
  String get keyFileNotConfiguredMessage =>
      'Gere um novo arquivo .keyx ou selecione um existente.';

  @override
  String get keyFileGenerateNew => 'Gerar novo arquivo-chave';

  @override
  String get keyFileUseExisting => 'Usar arquivo-chave existente';

  @override
  String get iconSelectorChangeIcon => 'Alterar ícone';

  @override
  String get saveFileMoreOptions => 'Mais opções';

  @override
  String countdownSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos restantes',
      one: '$count segundo restante',
    );
    return '$_temp0';
  }

  @override
  String get textFieldShowPassword => 'Mostrar senha';

  @override
  String get textFieldHidePassword => 'Ocultar senha';

  @override
  String get textFieldClear => 'Limpar texto';

  @override
  String get textFieldSearchHint => 'Buscar...';

  @override
  String get moveOrCopyTitle => 'Mover ou copiar para o cofre?';

  @override
  String moveOrCopyMessage(String vaultName) {
    return 'A pasta selecionada está em \"$vaultName\".\n\nDeseja mover ou copiar este item para o outro cofre?';
  }

  @override
  String get moveOrCopyCopyItem => 'Copiar item';

  @override
  String get moveOrCopyMoveItem => 'Mover item';

  @override
  String moveOrCopyCopied(String vaultName, String folderName) {
    return 'Item copiado para a pasta \"$folderName\" de \"$vaultName\".';
  }

  @override
  String get masterPasswordChangeFailedTitle => 'Falha ao alterar a senha';

  @override
  String masterPasswordChangeFailedMessage(Object error) {
    return 'Não foi possível atualizar a senha mestra. O cofre permanece inalterado, com suas credenciais atuais.\n\nErro: $error';
  }

  @override
  String get masterPasswordChangeVaultGroup => 'Cofre a alterar';

  @override
  String get masterPasswordChangeCurrentGroup => 'Senha atual';

  @override
  String get masterPasswordChangeNewGroup => 'Nova senha';

  @override
  String get masterPasswordChangeConfirmGroup => 'Confirmar nova senha';

  @override
  String get masterPasswordChangeKeyFileGroup => 'Arquivo-chave';

  @override
  String get masterPasswordChangeSubmit => 'Atualizar senha mestra';

  @override
  String masterPasswordChangeKeyFileNew(String name) {
    return 'Novo arquivo-chave: $name';
  }

  @override
  String get masterPasswordChangeKeyFileNewUnnamed =>
      'Novo arquivo-chave: selecionado';

  @override
  String get masterPasswordChangeKeyFileAdd => 'Adicionar arquivo-chave';

  @override
  String get masterPasswordChangeVaultActive => 'Ativo';

  @override
  String get masterPasswordChangeOpenVault => 'Abrir cofre';

  @override
  String get masterPasswordChangeCurrentMissing =>
      'Digite sua senha mestra atual';

  @override
  String get masterPasswordChangeNewMissing => 'Digite uma nova senha mestra';

  @override
  String get masterPasswordChangeNewTooShort =>
      'A senha deve ter pelo menos 8 caracteres';

  @override
  String get masterPasswordChangeConfirmMissing =>
      'Confirme a nova senha mestra';

  @override
  String get masterPasswordChangeMismatch => 'As novas senhas não coincidem';

  @override
  String get masterPasswordChangeUnchanged =>
      'A nova senha deve ser diferente da senha atual';

  @override
  String get masterPasswordChangeCurrentWrong =>
      'A senha mestra atual está incorreta';

  @override
  String get masterPasswordChangeSuccess => 'Senha mestra alterada com sucesso';

  @override
  String get masterPasswordChangeSuccessKeyFileForgotten =>
      'Senha mestra alterada. Selecione o arquivo-chave novamente na próxima vez que desbloquear.';

  @override
  String get masterPasswordChangeHeadline => 'Atualizar senha mestra do cofre';

  @override
  String get masterPasswordChangeSubtitle =>
      'Confirme sua senha atual e depois escolha uma nova.';

  @override
  String get masterPasswordChangeCurrentHint => 'Digite a senha mestra atual';

  @override
  String get masterPasswordChangeNewHint => 'Digite a nova senha mestra';

  @override
  String get masterPasswordChangeConfirmHint => 'Confirme a nova senha mestra';

  @override
  String get masterPasswordChangeWarning =>
      'Anote ou memorize sua nova senha. Se você perder sua senha mestra, seu cofre não poderá ser recuperado.';

  @override
  String get masterPasswordChangeKeyFileKept =>
      'Arquivo-chave atual preservado';

  @override
  String get masterPasswordChangeKeyFileRemoved =>
      'O arquivo-chave será removido (o cofre passará a usar somente senha).';

  @override
  String get masterPasswordChangeKeyFileNone =>
      'Nenhum arquivo-chave (somente senha)';

  @override
  String get masterPasswordChangeNoVaultsTitle => 'Nenhum cofre aberto';

  @override
  String get masterPasswordChangeNoVaultsMessage =>
      'Abra ou desbloqueie um cofre primeiro para alterar a senha mestra dele.';

  @override
  String get passwordInputHidePassword => 'Ocultar senha';

  @override
  String get iconSelectorAddImage => 'Usar sua própria imagem';

  @override
  String get importExportNoCredential =>
      'É necessária uma senha mestra ou um arquivo-chave para o banco de dados KDBX exportado.';

  @override
  String get importExportNothingSelected =>
      'Nenhuma entrada que possa ser exportada foi selecionada.';

  @override
  String get importExportCancelled => 'Exportação cancelada.';

  @override
  String importExportKdbxExportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count credenciais exportadas com sucesso para KDBX criptografado.',
      one: '$count credencial exportada com sucesso para KDBX criptografado.',
    );
    return '$_temp0';
  }

  @override
  String importExportFileExported(int count, String format) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credenciais exportadas para $format.',
      one: '$count credencial exportada para $format.',
    );
    return '$_temp0';
  }

  @override
  String importExportExportError(String format, Object error) {
    return 'Falha ao exportar $format: $error';
  }

  @override
  String importExportFormatImportError(String format, Object error) {
    return 'Falha ao importar $format: $error';
  }

  @override
  String importExportKdbxNotOpened(Object error) {
    return 'Falha na importação: senha incorreta ou arquivo KDBX inválido ($error)';
  }

  @override
  String importExportKdbxNotChanged(Object error) {
    return 'Falha na importação. Seu cofre não foi alterado: $error';
  }

  @override
  String importExportReplicaMerged(int added, int updated, int deleted) {
    return 'Réplica do cofre mesclada (adicionadas: $added, atualizadas: $updated, excluídas: $deleted).';
  }

  @override
  String importExportKdbxMerged(int added, int updated) {
    return 'KDBX mesclado com sucesso (novas entradas adicionadas: $added, entradas atualizadas: $updated).';
  }

  @override
  String get importExportJsonEncrypted =>
      'Exportações JSON criptografadas não podem ser importadas diretamente sem a chave de criptografia delas.';

  @override
  String get importExportJsonEmpty =>
      'Nenhum item de credencial válido encontrado no JSON.';

  @override
  String importExportComplete(String format, String details) {
    return 'Importação de $format concluída: $details.';
  }

  @override
  String importExportCountAdded(int count) {
    return '$count adicionada(s)';
  }

  @override
  String importExportCountUpdated(int count) {
    return '$count atualizada(s)';
  }

  @override
  String importExportCountSkipped(int count) {
    return '$count duplicata(s) ignorada(s)';
  }

  @override
  String syncSynchronizedWith(String provider) {
    return 'Sincronizado com $provider.';
  }

  @override
  String get syncNothingToUpload =>
      'Nada para enviar: nenhuma cópia de trabalho local deste cofre foi encontrada. Salve o cofre e sincronize novamente.';

  @override
  String syncVaultSynchronizedWith(String provider) {
    return 'Cofre sincronizado com $provider.';
  }

  @override
  String syncUnsupportedProvider(String provider) {
    return 'Provedor não compatível: $provider';
  }

  @override
  String syncError(Object error) {
    return 'Erro de sincronização: $error';
  }

  @override
  String syncUploadedTo(String provider) {
    return 'Cofre enviado para o $provider.';
  }

  @override
  String syncDownloadedFrom(String provider) {
    return 'Versão mais recente do cofre baixada do $provider.';
  }

  @override
  String syncUpToDateOn(String provider) {
    return 'O cofre está atualizado no $provider.';
  }

  @override
  String syncOtherCredentials(String provider) {
    return 'O cofre remoto no $provider usa credenciais mestras diferentes.';
  }

  @override
  String syncConcurrentChanges(String provider, int count) {
    return 'As modificações simultâneas no $provider persistiram após $count tentativas.';
  }

  @override
  String syncFailedWith(String provider) {
    return 'Falha ao sincronizar com $provider.';
  }

  @override
  String get syncUpToDate => 'O cofre está atualizado.';

  @override
  String get syncUploaded => 'Cofre enviado com sucesso.';

  @override
  String get syncDownloaded => 'Cofre baixado e atualizado localmente.';

  @override
  String get syncDriveUpToDate => 'O cofre no Google Drive está atualizado.';

  @override
  String get syncDriveMigrated =>
      'Cofre migrado para a pasta visível KeyNest no Google Drive.';

  @override
  String syncMerged(int added, int updated, int deleted) {
    return 'Mesclagem concluída (adicionadas: $added, atualizadas: $updated, excluídas: $deleted).';
  }

  @override
  String copiedLabelToClipboard(String label) {
    return 'Copiado para a área de transferência: $label.';
  }

  @override
  String copiedAutoClear(String label, int seconds) {
    return 'Copiado: $label. Limpeza automática em ${seconds}s.';
  }

  @override
  String get biometricEnableTitle => 'Ativar biometria';

  @override
  String get biometricEnableSubtitle =>
      'Autentique-se para ativar o desbloqueio biométrico do seu cofre';

  @override
  String get biometricEnableReason =>
      'Ativar o desbloqueio biométrico do seu cofre';

  @override
  String get biometricUpdateTitle => 'Atualizar credenciais biométricas';

  @override
  String get biometricUpdateSubtitle =>
      'Autentique-se para atualizar as credenciais biométricas';

  @override
  String get biometricUpdateReason =>
      'Atualizar as credenciais biométricas do seu cofre';

  @override
  String get biometricUnlockTitle => 'Desbloquear o KeyNest';

  @override
  String get biometricUnlockSubtitle =>
      'Verifique sua biometria para desbloquear seu cofre';

  @override
  String get biometricUnlockReason => 'Desbloquear o KeyNest com biometria';

  @override
  String get vaultChangedOutside =>
      'O arquivo do cofre foi modificado fora do KeyNest desde a última leitura.';

  @override
  String get backupWrongPassword =>
      'Não foi possível abrir o backup com a senha mestra atual.';

  @override
  String get backupOtherVault => 'O backup pertence a outro cofre.';

  @override
  String get vaultWriteNotVerified =>
      'O cofre foi gravado, mas não foi possível lê-lo de volta para verificá-lo. Salve novamente.';

  @override
  String vaultWriteIncomplete(int actual, int expected) {
    return 'O cofre não foi salvo por completo ($actual de $expected bytes verificados). Suas alterações ainda estão abertas no app - salve novamente. A versão anterior foi mantida como backup interno.';
  }

  @override
  String get duplicateReasonIdentical =>
      'Entrada idêntica (todos os campos coincidem)';

  @override
  String get locationInternalStorage => 'Armazenamento interno';

  @override
  String get locationSdCard => 'Cartão SD';

  @override
  String get locationSelected => 'Local de armazenamento selecionado';

  @override
  String get locationCustom => 'Local de armazenamento personalizado';

  @override
  String get locationLocal => 'Armazenamento local';

  @override
  String get cloudConfigEmailNotClientId =>
      'Este é um endereço de e-mail, não um OAuth Client ID. Digite o Client ID que termina com .apps.googleusercontent.com';

  @override
  String get cloudConfigSecretNotClientId =>
      'Este é um Client Secret, não um Client ID. Digite o Client ID que termina com .apps.googleusercontent.com';

  @override
  String get cloudConfigClientIdEnding =>
      'O Client ID deve terminar com \".apps.googleusercontent.com\".';

  @override
  String get cloudConfigClientIdFormat =>
      'Formato de Client ID inválido (deve começar com o número do projeto, ex.: 123456789-abcdef.apps.googleusercontent.com).';

  @override
  String get categoryGeneral => 'Geral';

  @override
  String get categorySocialMedia => 'Redes sociais';

  @override
  String get categoryEmail => 'E-mail';

  @override
  String get categoryBanking => 'Bancos';

  @override
  String get categoryMobileBanking => 'Banco no celular';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categoryEntertainment => 'Entretenimento';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryGaming => 'Jogos';

  @override
  String get categoryCrypto => 'Cripto';

  @override
  String get categoryPersonal => 'Pessoal';

  @override
  String get categoryOther => 'Outros';

  @override
  String get typePaymentCard => 'Cartão de pagamento';

  @override
  String get typeSecureNote => 'Nota segura';

  @override
  String get typeTwoFactor => 'Autenticador 2FA';

  @override
  String get typeRecord => 'Registro';

  @override
  String get recordWifiPassword => 'Senha do Wi-Fi';

  @override
  String get recordSshKey => 'Chave SSH';

  @override
  String get recordSoftwareLicense => 'Licença de software';

  @override
  String get recordApiCredential => 'Credencial de API';

  @override
  String get recordCombinationLock => 'Cadeado de combinação';

  @override
  String get recordIdCard => 'Carteira de identidade';

  @override
  String get recordPassport => 'Passaporte';

  @override
  String get recordSocialSecurityNumber => 'Número do Seguro Social';

  @override
  String get recordNationalInsuranceNumber => 'Nº do Seguro Nacional';

  @override
  String get recordTaxNumber => 'Número fiscal';

  @override
  String get recordBirthCertificate => 'Certidão de nascimento';

  @override
  String get recordMarriageCertificate => 'Certidão de casamento';

  @override
  String get recordDatabase => 'Banco de dados';

  @override
  String get recordServer => 'Servidor';

  @override
  String get recordFtpInfo => 'Dados de FTP';

  @override
  String get recordInternetProvider => 'Provedor de internet';

  @override
  String get recordWebHosting => 'Hospedagem web';

  @override
  String get recordWirelessRouter => 'Roteador sem fio';

  @override
  String get recordRewardProgram => 'Programa de fidelidade';

  @override
  String get recordMembership => 'Associação';

  @override
  String get recordVehicle => 'Veículo';

  @override
  String get preferencesLanguageMessage =>
      'Os termos técnicos continuam em inglês.';

  @override
  String get recordDriversLicence => 'Carteira de motorista';

  @override
  String get cardTypeCredit => 'Crédito';

  @override
  String get cardTypeDebit => 'Débito';

  @override
  String get cardNetworkAuto => 'Automática';

  @override
  String get commonEmail => 'E-mail';

  @override
  String get vaultManagerTrash => 'Lixeira';

  @override
  String get csvFieldTotp => 'Chave secreta TOTP / 2FA';

  @override
  String get csvFieldCategory => 'Pasta / categoria';

  @override
  String get csvFieldExpiry => 'Data de validade';

  @override
  String get csvFieldCvv => 'CVC / CVV';

  @override
  String csvErrorMultipleColumns(String columns, String field) {
    return 'Várias colunas ($columns) estão mapeadas para \'$field\'. Atribua cada campo padrão a apenas uma coluna.';
  }

  @override
  String csvErrorEmptyName(String column) {
    return 'O nome do campo personalizado não pode ficar vazio para a coluna \'$column\'.';
  }

  @override
  String csvErrorDuplicateName(String name) {
    return 'Nome de campo personalizado duplicado: \'$name\'. Dê a cada campo personalizado um nome diferente para evitar a substituição de dados.';
  }

  @override
  String csvErrorNoTitle(String field) {
    return 'Mapeie pelo menos uma coluna para \'$field\'.';
  }

  @override
  String csvColumnNumber(int number) {
    return 'Coluna $number';
  }

  @override
  String get csvWarningNoUsername =>
      'Nenhuma coluna está mapeada para nome de usuário ou e-mail. Recomenda-se pelo menos um deles para entradas de login.';

  @override
  String get csvIssueEmptyRow =>
      'A linha está vazia em todas as colunas mapeadas.';

  @override
  String get csvIssueNoTitle => 'O título está ausente ou vazio.';

  @override
  String get csvIssueNoLogin => 'Faltam nome de usuário, e-mail e senha.';

  @override
  String csvUntitledRow(int number) {
    return 'Sem título (linha $number)';
  }

  @override
  String get keyFileErrorEmpty =>
      'O arquivo-chave está vazio (0 bytes). Um arquivo-chave válido deve conter os dados da chave.';

  @override
  String get keyFileErrorTooLarge =>
      'O arquivo-chave excede o tamanho máximo permitido de 32 MB.';

  @override
  String get keyFileErrorHash =>
      'Arquivo-chave XML corrompido: o hash de verificação não corresponde aos dados da chave. O arquivo-chave pode estar danificado.';

  @override
  String csvImportCustomDestination(String name) {
    return 'Personalizado: $name';
  }
}
