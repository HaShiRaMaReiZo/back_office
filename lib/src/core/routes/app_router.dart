import 'package:back_officemape/src/features/auth/change_password/change_password_screen.dart';
import 'package:back_officemape/src/features/auth/login/login_screen.dart';
import 'package:back_officemape/src/features/features.dart';
import 'package:back_officemape/src/features/owner_book/confirmation/ob_confirmation_screen.dart';
import 'package:back_officemape/src/features/owner_book/journal/ob_journal_screen.dart';
import 'package:back_officemape/src/features/owner_book/update/widget/update_owner_book_status.dart';
import 'package:flutter/material.dart';

class MainMenuTab {
  MainMenuTab._();
  static String root = "/menu";
  static String contractSearch = '/menu/search-contract';
  static String qrCodeScan = '/menu/scan-qr-code';
  static String ownerBookJournal = '/menu/owner-book-journal';
  static String ownerBookConfimation = '/menu/owner-book-confirmation';

  static final Map<String, WidgetBuilder> routes = {
    root: (context) => MainMenuScreen(),
    contractSearch: (ctx) => SearchContractSreen(),
    qrCodeScan: (ctx) => ScanQRCodeScreen(),
    ownerBookJournal: (_) => ObJournalScreen.create(),
    ownerBookConfimation: (_) => ObConfirmationScreen.create(),
  };
}

class OwnerBookFunction {
  OwnerBookFunction._();
  static String root = "/owner-book";
  static String obStatus = '/status';
  static String obSignature = '/signature';
  static String obSendLink = '/send-link';

  static final Map<String, WidgetBuilder> routes = {
    root: (ctx) => UpdateOwnerBookScreen(
          initialContractId: 0,
          selectedAction: null,
        ),
    obStatus: (ctx) => UpdateOwnerBookStatus(data: null, action: ""),
    obSignature: (ctx) => SignatureScreen(
          contractId: 0,
          phoneNo: '',
        ),
    obSendLink: (ctx) => SendLinkScreen(
          contractId: 0,
          phoneNo: '',
        )
  };
}

Map<String, WidgetBuilder> routes = {
  LoginScreen.routeName: (_) => LoginScreen(),
  ChangePasswordScreen.routeName: (_) => ChangePasswordScreen.create(),
}
  ..addAll(MainMenuTab.routes)
  ..addAll(OwnerBookFunction.routes);
