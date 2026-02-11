part of 'email_verify_view.dart';

class EmailVerifyProvider extends BaseProvider {
  EmailVerifyProvider(super.context);

  void onBackClick() {
    Navigator.of(context).pop();
  }

  void onNext() {
    Navigator.of(context).pushReplacementNamed(NewPasswordView.routeName);
  }
}
