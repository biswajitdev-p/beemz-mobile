part of local_authentication;

class AuthStrings {
  final String? signInTitle;
  final String? signInHint;
  final String? hardwareNotAvailableTitle;
  final String? hardwareNotAvailableDescription;
  final String? biometricUnsupportedTitle;
  final String? biometricUnsupportedDescription;
  final String? biometricRequiredTitle;
  final String? biometricRequiredDescription;
  final String? securityCredentialRequiredTitle;
  final String? securityCredentialRequiredDescription;
  final String? goToSettingsButton;
  final String? cancelButton;
  final String? biometricLockOutTitle;
  final String? biometricLockOutDescription;
  final String? okayButton;

  const AuthStrings({
    this.signInTitle,
    this.signInHint,
    this.hardwareNotAvailableTitle,
    this.hardwareNotAvailableDescription,
    this.biometricUnsupportedTitle,
    this.biometricUnsupportedDescription,
    this.biometricRequiredTitle,
    this.biometricRequiredDescription,
    this.securityCredentialRequiredTitle,
    this.securityCredentialRequiredDescription,
    this.biometricLockOutTitle,
    this.biometricLockOutDescription,
    this.goToSettingsButton,
    this.cancelButton,
    this.okayButton,
  });

  Map<String, String> get args {
    return <String, String>{
      "signInTitle": signInTitle ?? "Authentication Required!",
      "signInHint": signInHint ?? "Verify Identity",
      "hardwareNotAvailableTitle": hardwareNotAvailableTitle ?? "Hardware not available!",
      "hardwareNotAvailableDescription":
          hardwareNotAvailableDescription ?? "No hardware available for checking biometrics.",
      "biometricUnsupportedTitle" :biometricUnsupportedTitle ?? "Biometric not supported!",
      "biometricUnsupportedDescription" : biometricUnsupportedDescription ?? "Biometric authentication is not supported in this device.",
      "biometricRequiredTitle": biometricRequiredTitle ?? "Biometric Required!",
      "biometricRequiredDescription": biometricRequiredDescription ??
          "Biometric authentication is not set up on your device. Go to ${Platform.isAndroid ? "\"Settings > Security\"" : "\"Settings > Touch ID & Passcode\""} to add biometric authentication.",
      "securityCredentialRequiredTitle": securityCredentialRequiredTitle ?? "Security credentials required!",
      "securityCredentialRequiredDescription": securityCredentialRequiredDescription ??
          "Security credentials is not set up on your device. Go to ${Platform.isAndroid ? "\"Settings > Security\"" : "\"Settings > Touch ID & Passcode\""} to add biometric authentication.",
      "biometricLockOutTitle": biometricLockOutTitle ?? "Biometric locked!",
      "biometricLockOutDescription": biometricLockOutDescription ??
          "Biometric authentication is disabled. Please lock and unlock your screen to enable it.",
      "goToSettingsButton": goToSettingsButton ?? "Go to Settings",
      "cancelButton": cancelButton ?? "Cancel",
      "okayButton": okayButton ?? "Okay"
    };
  }
}
