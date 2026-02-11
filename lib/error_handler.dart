part of 'main.dart';

class _ErrorHandler extends ErrorHandler {
  @override
  void onUserUnauthorized(BuildContext context) {
    if (!Singletons.I.pref.isLogin) return;
    Singletons.I.pref.clear();
    Singletons.I.pref.isFirstTime = false;
    Singletons.I.database.clearAllTables();
    Singletons.I.socket.disconnect();
    unSubscribeTopic();
    Navigator.of(context)
        .pushNamedAndRemoveUntil(LoginView.routeName, (route) => false);
  }

  void unSubscribeTopic() {
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAll);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzIos);
    FirebaseMessaging.instance
        .unsubscribeFromTopic(AppConstants.topicSubscribeBeemzAndroid);
  }

  @override
  void showError(BuildContext context, String error) {
    showAppDialog(
      context: context,
      title: S.current.labelOops,
      content: error,
      negativeButton:
          AppDialogButton(label: S.current.btnOkay, onPressed: null),
    );
  }

  @override
  void onApiException(BuildContext context, ApiException exception) {
    if (exception is TimeoutException) {
      showErrorMessage(context, S.current.errorTimeout);
    } else if (exception is InternetConnectionException) {
      showErrorMessage(context, S.current.errorNoInternet);
    }
    // else if (exception is ApiResponseException) {
    //   showErrorMessage(context, S.current.errorSomethingWentWrong);
    // }
  }

  void showErrorMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
