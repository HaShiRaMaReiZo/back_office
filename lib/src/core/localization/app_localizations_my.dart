// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get userNameHint => 'အသုံးပြုသူအမည်';

  @override
  String get passwordHint => 'စကားဝှက်';

  @override
  String get titlePassword => 'Password';

  @override
  String get errorShortPassword => 'Password must longer than 6 characters!';

  @override
  String get errorDefault => 'Oops! Something when wrong';

  @override
  String get errorDefaultServer => 'Oops! Something when wrong with server';

  @override
  String get errorNoInternet => 'No Internet';

  @override
  String get errorConnectTimeout => 'Connect timeout';

  @override
  String get errorUnauthorized => 'Unauthorized';

  @override
  String get errorUnGranted =>
      'You are not granted access this app.\nPlease contact to IT to get permission for using.';

  @override
  String errorRequired(String label) {
    return '$label လိုအပ်ပါသည်။';
  }

  @override
  String get actionLogin => 'ဝင်ပါ';

  @override
  String get actionChnagePassword => 'စကားဝှက်ပြောင်းပါ';

  @override
  String get mainMenuTitle => 'မူလစာမျက်နှာ';

  @override
  String ownerBookJournalDataLogWithParentheses(
      String oldValue, String newValue) {
    return '[$oldValue] to [$newValue]';
  }

  @override
  String ownerBookJournalDataLog(String oldValue, String newValue) {
    return '$oldValue to $newValue';
  }

  @override
  String get ownerBookStatusLabel => 'Status : ';

  @override
  String get ownerBookExpiryDateLabel => 'Expiry Date : ';

  @override
  String get ownerBookPlateNoLabel => 'Plate No : ';

  @override
  String get ownerBookRemarkLabel => 'Remark : ';

  @override
  String get ownerBookProductNameLabel => 'Product Name : ';

  @override
  String ownerBookContractLabel(String contractNo, String contractDate) {
    return '$contractNo ($contractDate)';
  }

  @override
  String parenthesesEncoded(String data) {
    return '( $data )';
  }

  @override
  String get ownerBookChassisNoLabel => 'Chassis No : ';

  @override
  String get ownerBookEngineNoLabel => 'Engine No : ';

  @override
  String get updateOwnerBook => 'UPDATE OWNER BOOK';

  @override
  String get obStatusConfirmationTitle => 'OB STATUS CONFIRMATION';

  @override
  String get todayDateLabel => 'Today';

  @override
  String get obStatusJournalTitle => 'OB STATUS JOURNAL';

  @override
  String errorEmptyContractInfo(String contractId) {
    return 'The Contract Information of ID : $contractId is empty!\nPlease contact to HO.';
  }

  @override
  String get applicationBackMessage =>
      'Please be patient while the application is being processed...\nAre you sure to back?';

  @override
  String get actionBack => 'Back';
}
