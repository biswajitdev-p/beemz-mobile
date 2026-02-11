part of '../app_scope.dart';

abstract class ErrorHandler {
  void showError(BuildContext context, String error);

  void onUserUnauthorized(BuildContext context);

  void onApiException(BuildContext context, ApiException apiException);
}
