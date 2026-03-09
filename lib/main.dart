import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/core/widgets/location/show_location_permission_required.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/localization/app_localizations.dart';
import 'package:provider/single_child_widget.dart';

void main() {
  runApp(MyApp());
}

// This widget is the root of your application.
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<List<SingleChildWidget>> providers;
  final GlobalKey<NavigatorState> _key = GlobalKey();

  // bool _firstOpen = true;

  @override
  void initState() {
    super.initState();
    providers = globalProviders();
    LocationHelper.requestPermission(
      onGranted: () => {},
      onNotGranted: () => showLocationPermissionRequired(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SingleChildWidget>>(
      future: providers,
      builder: (BuildContext context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          AppLogger.d("WAITING FOR FUTURE");
          return FullscreenProgressIndicator();
        } else if (snapShot.hasError) {
          AppLogger.d('ERROR FOR FUTURE : ${snapShot.error}');

          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Error while loading dependencies : ${snapShot.error}'),
                  const SizedBox(height: 16),
                  TextButton(
                    child: const Text('Click here to retry'),
                    onPressed: () async {
                      providers = globalProviders();
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
          );
        } else {
          return MultiProvider(
            providers: snapShot.data!,
            child: Consumer<AuthProvider>(
              builder: (context, provider, widget) {
                // if (!_firstOpen && !provider.isLoggedIn) {
                //   _firstOpen = false;
                //   SchedulerBinding.instance.addPostFrameCallback((_) {
                //     _key.currentState?.pushNamedAndRemoveUntil(
                //       "/login",
                //       (_) => false,
                //     );
                //   });
                // }
                return GlobalLoaderOverlay(
                  child: MaterialApp(
                    title: 'BACK OFFICE APP',
                    debugShowCheckedModeBanner: false,
                    theme: Themes.lightTheme,
                    darkTheme: Themes.darkTheme,
                    localizationsDelegates:
                        AppLocalizations.localizationsDelegates,
                    supportedLocales: AppLocalizations.supportedLocales,
                    navigatorKey: _key,
                    initialRoute: '/login',
                    routes: routes,
                  ),
                );
              },
            ),
          );
        }
      },
    );
  }
}
