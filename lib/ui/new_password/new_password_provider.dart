part of 'new_password_view.dart';

class NewPasswordProvider extends BaseProvider {
  NewPasswordProvider(super.context, {required this.verifyOtpResponse});

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isShowPassword = false;
  bool isShowConfirmPassword = false;
  VerifyOtpResponse verifyOtpResponse;
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  void hideShowPassword() {
    isShowPassword = !isShowPassword;
    notifyListeners();
  }

  void hideShowConfirmPassword() {
    isShowConfirmPassword = !isShowConfirmPassword;
    notifyListeners();
  }

  void onBackClick() {
    Navigator.of(context).pop();
  }

  void resetPassword() {
    if (formKey.currentState!.validate()) {
      var forgotPasswordRequest = ForgotPasswordRequest(
          token: verifyOtpResponse.token ?? "",
          password: passwordController.text.trim(),
          confirmPassword: confirmPasswordController.text.trim(),
          device: Platform.isAndroid ? 1 : 2);

      processData(_authRepository.forgotPassword(forgotPasswordRequest), onSuccess: (data) {

        Navigator.of(context).pushNamedAndRemoveUntil(LoginView.routeName, (route) => false);
      });
    }
  }
}
