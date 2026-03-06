import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/data/remote/api_client.dart';
import 'package:back_officemape/src/core/data/remote/services/auth_service.dart';
import 'package:back_officemape/src/core/data/remote/services/common_service.dart';
import 'package:back_officemape/src/core/data/repositories/auth_repository.dart';
import 'package:back_officemape/src/core/data/repositories/contract_repository.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_journals_repository.dart';
import 'package:back_officemape/src/core/data/repositories/owner_book_status_repository.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'app_login_journal_provider.dart';
export 'contract_provider.dart';

export 'auth_provider.dart';

Future<List<SingleChildWidget>> globalProviders() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  final prefsStore = PrefsStore(sharedPrefs);
  final localAuthProvider = LocalAuthProvider(prefsStore);
  ApiClient.initialize(localAuthProvider);
  final authRepo = AuthRepository(api: AuthService(), prefsStore: prefsStore);
  final commonService = CommonService();

  return [
    Provider.value(value: prefsStore),
    Provider.value(value: authRepo),
    Provider.value(value: commonService),
    Provider.value(value: ContractRepository(commonService)),
    Provider.value(value: OwnerBookStatusRepository(commonService)),
    Provider.value(value: OwnerBookJournalsRepository(commonService)),
    ChangeNotifierProvider.value(value: localAuthProvider),
    ChangeNotifierProvider(create: (context) => AuthProvider(repo: authRepo)),
    ...backOfficeProviders,
  ];
}

List<SingleChildWidget> backOfficeProviders = [
  ChangeNotifierProxyProvider<AuthProvider, ContractProvider?>(
    create: (_) => null,
    update: (_, AuthProvider auth, previousContracts) => ContractProvider(
      auth.accessToken,
      previousContracts == null ? [] : previousContracts.items,
    ),
  ),
  //** TODO : Need to structure the app_login_journal_repository */
  ChangeNotifierProxyProvider<AuthProvider, AppLoginJournalProvider?>(
    create: (_) => null,
    update: (_, AuthProvider auth, previousJournals) => AppLoginJournalProvider(
      auth.accessToken,
      previousJournals == null ? [] : previousJournals.items,
    ),
  ),
];
