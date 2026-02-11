part of local_authentication;

enum AuthenticationStatus {
  Success,
  Failed,
  PermanentlyLockedOut,
  LockedOut,
  NotAvailable,
  NotEnrolled,
  NotSupported,
  HardwareNotAvailable,
  BiometricNotAvailable,
  DeviceCredentialNotSet,
  Unknown
}
