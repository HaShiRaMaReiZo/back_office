import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_my.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('my')
  ];

  /// No description provided for @userNameHint.
  ///
  /// In en, this message translates to:
  /// **'User name'**
  String get userNameHint;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordHint;

  /// No description provided for @titlePassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get titlePassword;

  /// No description provided for @errorShortPassword.
  ///
  /// In en, this message translates to:
  /// **'Password must longer than 6 characters!'**
  String get errorShortPassword;

  /// No description provided for @errorDefault.
  ///
  /// In en, this message translates to:
  /// **'Oops! Something when wrong'**
  String get errorDefault;

  /// No description provided for @errorDefaultServer.
  ///
  /// In en, this message translates to:
  /// **'Oops! Something when wrong with server'**
  String get errorDefaultServer;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet'**
  String get errorNoInternet;

  /// No description provided for @errorConnectTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connect timeout'**
  String get errorConnectTimeout;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get errorUnauthorized;

  /// No description provided for @errorUnGranted.
  ///
  /// In en, this message translates to:
  /// **'You are not granted access this app.\nPlease contact to IT to get permission for using.'**
  String get errorUnGranted;

  /// {label} is required!
  ///
  /// In en, this message translates to:
  /// **'{label} is required!'**
  String errorRequired(String label);

  /// No description provided for @actionLogin.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get actionLogin;

  /// No description provided for @actionChnagePassword.
  ///
  /// In en, this message translates to:
  /// **'CHANGE PASSWORD'**
  String get actionChnagePassword;

  /// No description provided for @mainMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'MAIN MENU'**
  String get mainMenuTitle;

  /// {oldValue} is updated to {newValue} with Parentheses
  ///
  /// In en, this message translates to:
  /// **'[{oldValue}] to [{newValue}]'**
  String ownerBookJournalDataLogWithParentheses(
      String oldValue, String newValue);

  /// {oldValue} is updated to {newValue}
  ///
  /// In en, this message translates to:
  /// **'{oldValue} to {newValue}'**
  String ownerBookJournalDataLog(String oldValue, String newValue);

  /// No description provided for @ownerBookStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status : '**
  String get ownerBookStatusLabel;

  /// No description provided for @ownerBookExpiryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date : '**
  String get ownerBookExpiryDateLabel;

  /// No description provided for @ownerBookPlateNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Plate No : '**
  String get ownerBookPlateNoLabel;

  /// No description provided for @ownerBookRemarkLabel.
  ///
  /// In en, this message translates to:
  /// **'Remark : '**
  String get ownerBookRemarkLabel;

  /// No description provided for @ownerBookProductNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Name : '**
  String get ownerBookProductNameLabel;

  /// contract description label of owner book journal
  ///
  /// In en, this message translates to:
  /// **'{contractNo} ({contractDate})'**
  String ownerBookContractLabel(String contractNo, String contractDate);

  /// data is encoded with parentheses ()
  ///
  /// In en, this message translates to:
  /// **'( {data} )'**
  String parenthesesEncoded(String data);

  /// No description provided for @ownerBookChassisNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Chassis No : '**
  String get ownerBookChassisNoLabel;

  /// No description provided for @ownerBookEngineNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Engine No : '**
  String get ownerBookEngineNoLabel;

  /// No description provided for @updateOwnerBook.
  ///
  /// In en, this message translates to:
  /// **'UPDATE OWNER BOOK'**
  String get updateOwnerBook;

  /// No description provided for @obStatusConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'OB STATUS CONFIRMATION'**
  String get obStatusConfirmationTitle;

  /// No description provided for @todayDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayDateLabel;

  /// No description provided for @obStatusJournalTitle.
  ///
  /// In en, this message translates to:
  /// **'OB STATUS JOURNAL'**
  String get obStatusJournalTitle;

  /// contractId didn't have information
  ///
  /// In en, this message translates to:
  /// **'The Contract Information of ID : {contractId} is empty!\nPlease contact to HO.'**
  String errorEmptyContractInfo(String contractId);

  /// No description provided for @applicationBackMessage.
  ///
  /// In en, this message translates to:
  /// **'Please be patient while the application is being processed...\nAre you sure to back?'**
  String get applicationBackMessage;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;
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
      <String>['en', 'my'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'my':
      return AppLocalizationsMy();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
