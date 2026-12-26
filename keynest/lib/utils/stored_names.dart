import 'package:keynest/l10n-generated/app_localizations.dart';

/// How a category, item type, record type or card type that comes with the app
/// is shown.
///
/// These names are stored in the vault and compared by the code, so they stay
/// English there: another language, another device or another KeePass app must
/// find the same value. Only the display is translated. A name chosen by the
/// user is returned unchanged.
String storedNameLabel(AppLocalizations loc, String name) => switch (name) {
  'General' => loc.categoryGeneral,
  'Social Media' => loc.categorySocialMedia,
  'Email' => loc.categoryEmail,
  'Banking' => loc.categoryBanking,
  'Mobile Banking' => loc.categoryMobileBanking,
  'Shopping' => loc.categoryShopping,
  'Entertainment' => loc.categoryEntertainment,
  'Work' => loc.categoryWork,
  'Gaming' => loc.categoryGaming,
  'Crypto' => loc.categoryCrypto,
  'Personal' => loc.categoryPersonal,
  'Other' => loc.categoryOther,
  'Payment Card' => loc.typePaymentCard,
  'Secure Note' => loc.typeSecureNote,
  '2FA Authenticator' => loc.typeTwoFactor,
  'Record' => loc.typeRecord,
  'Credit' => loc.cardTypeCredit,
  'Debit' => loc.cardTypeDebit,
  'Auto' => loc.cardNetworkAuto,
  'Wi-Fi Password' => loc.recordWifiPassword,
  'SSH Key' => loc.recordSshKey,
  'Software License' => loc.recordSoftwareLicense,
  'API Credential' => loc.recordApiCredential,
  "Driver's Licence" => loc.recordDriversLicence,
  'Combination Lock' => loc.recordCombinationLock,
  'ID Card' => loc.recordIdCard,
  'Passport' => loc.recordPassport,
  'Social Security Number' => loc.recordSocialSecurityNumber,
  'National Insurance No' => loc.recordNationalInsuranceNumber,
  'Tax Number' => loc.recordTaxNumber,
  'Birth Certificate' => loc.recordBirthCertificate,
  'Marriage Certificate' => loc.recordMarriageCertificate,
  'Database' => loc.recordDatabase,
  'Server' => loc.recordServer,
  'FTP Info' => loc.recordFtpInfo,
  'Internet Provider' => loc.recordInternetProvider,
  'Web Hosting' => loc.recordWebHosting,
  'Wireless Router' => loc.recordWirelessRouter,
  'Reward Program' => loc.recordRewardProgram,
  'Membership' => loc.recordMembership,
  'Vehicle' => loc.recordVehicle,
  _ => name,
};
