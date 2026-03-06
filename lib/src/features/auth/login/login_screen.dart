import 'package:back_officemape/src/core/base/error.dart';
import 'package:back_officemape/src/core/core.dart';
import 'package:back_officemape/src/core/routes/app_router.dart';
import 'package:back_officemape/src/features/auth/login/viewmodel/login_view_model.dart';
import 'package:back_officemape/src/features/auth/login/widgets/login_scaffold.dart';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import 'widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';

  void goToMainMenuIfLoggedIn(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(MainMenuTab.root, (_) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginViewModel>(
      create: (context) => LoginViewModel(context.read()),
      child:
          Consumer<LoginViewModel>(builder: (context, vm, unsubscribedChild) {
        // TODO: rather than checking the current user is already authenticated in UI, better to handle it before routing
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          bool isLoggedIn = context.read<AuthProvider>().isAuthenticated;
          AppLogger.i("isLoggedIn : $isLoggedIn");
          if (isLoggedIn) goToMainMenuIfLoggedIn(context);
        });

        /// Handle CallBack for LoginSubmit State
        Future.delayed(Duration.zero, () {
          vm.submitState.maybeWhen(
            failed: (message, error) => context.showErrorDialog(
              error.errorMessage(context, message),
              onClosePressed: vm.resetSubmitState,
            ),
            success: (data) {
              if (data.isAccessGranted)
                goToMainMenuIfLoggedIn(context);
              else
                context.showErrorDialog(
                    'You are not granted access this app.\nPlease contact to IT to get permission for using.',
                    title: 'Access Denied',
                    onClosePressed: vm.resetSubmitState);
            },
            orElse: () {},
          );
        });

        return LoginScaffold(
          isBusy: vm.isLoading,
          form: LoginForm(vm: vm),
        );
      }),
    );
  }
}
