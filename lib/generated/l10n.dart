// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `beɘmz`
  String get appName {
    return Intl.message(
      'beɘmz',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz`
  String get welcomeText {
    return Intl.message(
      'beɘmz',
      name: 'welcomeText',
      desc: '',
      args: [],
    );
  }

  /// `connect with trust`
  String get coupleOfClick {
    return Intl.message(
      'connect with trust',
      name: 'coupleOfClick',
      desc: '',
      args: [],
    );
  }

  /// `message`
  String get message {
    return Intl.message(
      'message',
      name: 'message',
      desc: '',
      args: [],
    );
  }

  /// `oops`
  String get labelOops {
    return Intl.message(
      'oops',
      name: 'labelOops',
      desc: '',
      args: [],
    );
  }

  /// `ok`
  String get btnOkay {
    return Intl.message(
      'ok',
      name: 'btnOkay',
      desc: '',
      args: [],
    );
  }

  /// `cancel`
  String get btnCancel {
    return Intl.message(
      'cancel',
      name: 'btnCancel',
      desc: '',
      args: [],
    );
  }

  /// `timeout, please try again or check your internet connection`
  String get errorTimeout {
    return Intl.message(
      'timeout, please try again or check your internet connection',
      name: 'errorTimeout',
      desc: '',
      args: [],
    );
  }

  /// `cannot connect, check your internet connection`
  String get errorNoInternet {
    return Intl.message(
      'cannot connect, check your internet connection',
      name: 'errorNoInternet',
      desc: '',
      args: [],
    );
  }

  /// `something went wrong! restart`
  String get errorSomethingWentWrong {
    return Intl.message(
      'something went wrong! restart',
      name: 'errorSomethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `go to settings`
  String get btnGoToSettings {
    return Intl.message(
      'go to settings',
      name: 'btnGoToSettings',
      desc: '',
      args: [],
    );
  }

  /// `permission not granted!`
  String get titlePermissionDenied {
    return Intl.message(
      'permission not granted!',
      name: 'titlePermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `permissions not granted for {permissionName}. to enable {permissionName} go to settings`
  String descPermissionDenied(Object permissionName) {
    return Intl.message(
      'permissions not granted for $permissionName. to enable $permissionName go to settings',
      name: 'descPermissionDenied',
      desc: '',
      args: [permissionName],
    );
  }

  /// `grant camera access`
  String get descCameraPermission {
    return Intl.message(
      'grant camera access',
      name: 'descCameraPermission',
      desc: '',
      args: [],
    );
  }

  /// `grant photos access`
  String get descPhotosPermission {
    return Intl.message(
      'grant photos access',
      name: 'descPhotosPermission',
      desc: '',
      args: [],
    );
  }

  /// `grant location permission`
  String get descLocationPermission {
    return Intl.message(
      'grant location permission',
      name: 'descLocationPermission',
      desc: '',
      args: [],
    );
  }

  /// `grant always location permission`
  String get descAlwaysLocationPermission {
    return Intl.message(
      'grant always location permission',
      name: 'descAlwaysLocationPermission',
      desc: '',
      args: [],
    );
  }

  /// `grant storage access`
  String get descStoragePermission {
    return Intl.message(
      'grant storage access',
      name: 'descStoragePermission',
      desc: '',
      args: [],
    );
  }

  /// `camera`
  String get permissionCamera {
    return Intl.message(
      'camera',
      name: 'permissionCamera',
      desc: '',
      args: [],
    );
  }

  /// `photos`
  String get permissionPhotos {
    return Intl.message(
      'photos',
      name: 'permissionPhotos',
      desc: '',
      args: [],
    );
  }

  /// `location`
  String get permissionLocation {
    return Intl.message(
      'location',
      name: 'permissionLocation',
      desc: '',
      args: [],
    );
  }

  /// `always location`
  String get permissionLocationAlways {
    return Intl.message(
      'always location',
      name: 'permissionLocationAlways',
      desc: '',
      args: [],
    );
  }

  /// `storage`
  String get permissionStorage {
    return Intl.message(
      'storage',
      name: 'permissionStorage',
      desc: '',
      args: [],
    );
  }

  /// `yes`
  String get btnContinue {
    return Intl.message(
      'yes',
      name: 'btnContinue',
      desc: '',
      args: [],
    );
  }

  /// `no`
  String get btnNotNow {
    return Intl.message(
      'no',
      name: 'btnNotNow',
      desc: '',
      args: [],
    );
  }

  /// `select image source`
  String get titleSelectImageSource {
    return Intl.message(
      'select image source',
      name: 'titleSelectImageSource',
      desc: '',
      args: [],
    );
  }

  /// `camera`
  String get sourceCamera {
    return Intl.message(
      'camera',
      name: 'sourceCamera',
      desc: '',
      args: [],
    );
  }

  /// `gallery`
  String get sourceGallery {
    return Intl.message(
      'gallery',
      name: 'sourceGallery',
      desc: '',
      args: [],
    );
  }

  /// `remove`
  String get btnRemove {
    return Intl.message(
      'remove',
      name: 'btnRemove',
      desc: '',
      args: [],
    );
  }

  /// `select`
  String get labelSelect {
    return Intl.message(
      'select',
      name: 'labelSelect',
      desc: '',
      args: [],
    );
  }

  /// `{field}`
  String emptyValidation(Object field) {
    return Intl.message(
      '$field',
      name: 'emptyValidation',
      desc: '',
      args: [field],
    );
  }

  /// `continue`
  String get continueLabel {
    return Intl.message(
      'continue',
      name: 'continueLabel',
      desc: '',
      args: [],
    );
  }

  /// `allow access to your location`
  String get allowAccess {
    return Intl.message(
      'allow access to your location',
      name: 'allowAccess',
      desc: '',
      args: [],
    );
  }

  /// `allow notifications`
  String get allowNotification {
    return Intl.message(
      'allow notifications',
      name: 'allowNotification',
      desc: '',
      args: [],
    );
  }

  /// `skip`
  String get skip {
    return Intl.message(
      'skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `grant access to your current location`
  String get weWillAccessLocationToGetTourCurrentLocation {
    return Intl.message(
      'grant access to your current location',
      name: 'weWillAccessLocationToGetTourCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `location`
  String get location {
    return Intl.message(
      'location',
      name: 'location',
      desc: '',
      args: [],
    );
  }

  /// `setting`
  String get setting {
    return Intl.message(
      'setting',
      name: 'setting',
      desc: '',
      args: [],
    );
  }

  /// `search product`
  String get hintSearchProduct {
    return Intl.message(
      'search product',
      name: 'hintSearchProduct',
      desc: '',
      args: [],
    );
  }

  /// `password length is advised to be 8 characters & should contain a capital letter, small letter, number & a special character [!,@,#,$,%,^,&,*,_]`
  String get errorPasswordInvalid {
    return Intl.message(
      'password length is advised to be 8 characters & should contain a capital letter, small letter, number & a special character [!,@,#,\$,%,^,&,*,_]',
      name: 'errorPasswordInvalid',
      desc: '',
      args: [],
    );
  }

  /// `email is empty`
  String get errorEmailIsEmpty {
    return Intl.message(
      'email is empty',
      name: 'errorEmailIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `invalid email id`
  String get errorEmailInvalid {
    return Intl.message(
      'invalid email id',
      name: 'errorEmailInvalid',
      desc: '',
      args: [],
    );
  }

  /// `password is empty`
  String get errorPasswordIsEmpty {
    return Intl.message(
      'password is empty',
      name: 'errorPasswordIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `passwords do not match!`
  String get errorConfirmPassword {
    return Intl.message(
      'passwords do not match!',
      name: 'errorConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `confirm password is empty`
  String get errorConfirmPasswordIsEmpty {
    return Intl.message(
      'confirm password is empty',
      name: 'errorConfirmPasswordIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `please enter mobile number!`
  String get errorMobileNumberEmpty {
    return Intl.message(
      'please enter mobile number!',
      name: 'errorMobileNumberEmpty',
      desc: '',
      args: [],
    );
  }

  /// `please enter a valid mobile number!`
  String get errorMobileNumberInvalid {
    return Intl.message(
      'please enter a valid mobile number!',
      name: 'errorMobileNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `name is empty`
  String get errorNameIsEmpty {
    return Intl.message(
      'name is empty',
      name: 'errorNameIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `please remove blank space`
  String get errorPleaseRemoveBlankSpace {
    return Intl.message(
      'please remove blank space',
      name: 'errorPleaseRemoveBlankSpace',
      desc: '',
      args: [],
    );
  }

  /// `the password is advised to be at least 8 characters`
  String get errorPasswordLength {
    return Intl.message(
      'the password is advised to be at least 8 characters',
      name: 'errorPasswordLength',
      desc: '',
      args: [],
    );
  }

  /// `zip code should be 6 digits`
  String get errorZipCodeLength {
    return Intl.message(
      'zip code should be 6 digits',
      name: 'errorZipCodeLength',
      desc: '',
      args: [],
    );
  }

  /// `zip code is empty`
  String get errorZipCodeIsEmpty {
    return Intl.message(
      'zip code is empty',
      name: 'errorZipCodeIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `skip`
  String get btnSkip {
    return Intl.message(
      'skip',
      name: 'btnSkip',
      desc: '',
      args: [],
    );
  }

  /// `discover & chat`
  String get firstIntroTitle {
    return Intl.message(
      'discover & chat',
      name: 'firstIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `connect with trusted people`
  String get firstIntroDescription {
    return Intl.message(
      'connect with trusted people',
      name: 'firstIntroDescription',
      desc: '',
      args: [],
    );
  }

  /// `ride share`
  String get secondIntroTitle {
    return Intl.message(
      'ride share',
      name: 'secondIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `travel with trust`
  String get secondIntroDescription {
    return Intl.message(
      'travel with trust',
      name: 'secondIntroDescription',
      desc: '',
      args: [],
    );
  }

  /// `social media/post/events`
  String get thirdIntroTitle {
    return Intl.message(
      'social media/post/events',
      name: 'thirdIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `let others know where & what?`
  String get thirdIntroDescription {
    return Intl.message(
      'let others know where & what?',
      name: 'thirdIntroDescription',
      desc: '',
      args: [],
    );
  }

  /// `get connected`
  String get btnGetConnected {
    return Intl.message(
      'get connected',
      name: 'btnGetConnected',
      desc: '',
      args: [],
    );
  }

  /// `connect with beɘmz`
  String get titleConnectWithBeem {
    return Intl.message(
      'connect with beɘmz',
      name: 'titleConnectWithBeem',
      desc: '',
      args: [],
    );
  }

  /// `enter mobile number`
  String get hintEnterMobileNumber {
    return Intl.message(
      'enter mobile number',
      name: 'hintEnterMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `enter email address`
  String get hintEnterEmail {
    return Intl.message(
      'enter email address',
      name: 'hintEnterEmail',
      desc: '',
      args: [],
    );
  }

  /// `remember me`
  String get textRememberMe {
    return Intl.message(
      'remember me',
      name: 'textRememberMe',
      desc: '',
      args: [],
    );
  }

  /// `forgot password?`
  String get textForgetPassword {
    return Intl.message(
      'forgot password?',
      name: 'textForgetPassword',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz`
  String get titleWelcome {
    return Intl.message(
      'beɘmz',
      name: 'titleWelcome',
      desc: '',
      args: [],
    );
  }

  /// `login to continue!`
  String get textLogInToContinue {
    return Intl.message(
      'login to continue!',
      name: 'textLogInToContinue',
      desc: '',
      args: [],
    );
  }

  /// `login`
  String get btnLogIn {
    return Intl.message(
      'login',
      name: 'btnLogIn',
      desc: '',
      args: [],
    );
  }

  /// `login with mobile number`
  String get btnLogWithMobileNumber {
    return Intl.message(
      'login with mobile number',
      name: 'btnLogWithMobileNumber',
      desc: '',
      args: [],
    );
  }

  String get textPost {
    return Intl.message(
      'Post',
      name: 'textPost',
      desc: '',
      args: [],
    );
  }

  /// `don’t have an account?`
  String get textDontHaveAnAccount {
    return Intl.message(
      'don’t have an account?',
      name: 'textDontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `sign up`
  String get textSignUp {
    return Intl.message(
      'sign up',
      name: 'textSignUp',
      desc: '',
      args: [],
    );
  }

  /// `login with mail`
  String get btnLogWithMail {
    return Intl.message(
      'login with mail',
      name: 'btnLogWithMail',
      desc: '',
      args: [],
    );
  }

  /// `reset password`
  String get titleResetPassword {
    return Intl.message(
      'reset password',
      name: 'titleResetPassword',
      desc: '',
      args: [],
    );
  }

  /// `enter your email address to receive a password reset link`
  String get descForgotPassword {
    return Intl.message(
      'enter your email address to receive a password reset link',
      name: 'descForgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `next`
  String get btnNext {
    return Intl.message(
      'next',
      name: 'btnNext',
      desc: '',
      args: [],
    );
  }

  /// `email`
  String get labelEmail {
    return Intl.message(
      'email',
      name: 'labelEmail',
      desc: '',
      args: [],
    );
  }

  /// `password`
  String get labelPassword {
    return Intl.message(
      'password',
      name: 'labelPassword',
      desc: '',
      args: [],
    );
  }

  /// `check your email for password reset instructions`
  String get descEmailVerify {
    return Intl.message(
      'check your email for password reset instructions',
      name: 'descEmailVerify',
      desc: '',
      args: [],
    );
  }

  /// `check your email`
  String get titleCheckYourEmail {
    return Intl.message(
      'check your email',
      name: 'titleCheckYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `skip, i will confirm later`
  String get textSkipIWillConfirmLater {
    return Intl.message(
      'skip, i will confirm later',
      name: 'textSkipIWillConfirmLater',
      desc: '',
      args: [],
    );
  }

  /// `create new password`
  String get titleCreateNewPassword {
    return Intl.message(
      'create new password',
      name: 'titleCreateNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `your new password is advised to be different from the previous one`
  String get descNewPassword {
    return Intl.message(
      'your new password is advised to be different from the previous one',
      name: 'descNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `confirm password`
  String get labelConfirmPassword {
    return Intl.message(
      'confirm password',
      name: 'labelConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `reset password`
  String get btnResetPassword {
    return Intl.message(
      'reset password',
      name: 'btnResetPassword',
      desc: '',
      args: [],
    );
  }

  /// `sign up to continue!`
  String get textSignUpToContinue {
    return Intl.message(
      'sign up to continue!',
      name: 'textSignUpToContinue',
      desc: '',
      args: [],
    );
  }

  /// `full name`
  String get textFullName {
    return Intl.message(
      'full name',
      name: 'textFullName',
      desc: '',
      args: [],
    );
  }

  /// `already have an account?`
  String get textAlreadyHaveAnAccount {
    return Intl.message(
      'already have an account?',
      name: 'textAlreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `login`
  String get textLogIn {
    return Intl.message(
      'login',
      name: 'textLogIn',
      desc: '',
      args: [],
    );
  }

  /// `i accept all the`
  String get textIAcceptAllThe {
    return Intl.message(
      'i accept all the',
      name: 'textIAcceptAllThe',
      desc: '',
      args: [],
    );
  }

  /// `terms & conditions`
  String get textTermsConditions {
    return Intl.message(
      'terms & conditions',
      name: 'textTermsConditions',
      desc: '',
      args: [],
    );
  }

  /// `sign up`
  String get btnSignUp {
    return Intl.message(
      'sign up',
      name: 'btnSignUp',
      desc: '',
      args: [],
    );
  }

  /// `otp verification`
  String get titleOtpVerification {
    return Intl.message(
      'otp verification',
      name: 'titleOtpVerification',
      desc: '',
      args: [],
    );
  }

  /// `enter the verification code sent to {mobileNumber}`
  String decVerifyOtp(Object mobileNumber) {
    return Intl.message(
      'enter the verification code sent to $mobileNumber',
      name: 'decVerifyOtp',
      desc: '',
      args: [mobileNumber],
    );
  }

  /// `resend`
  String get tbnResend {
    return Intl.message(
      'resend',
      name: 'tbnResend',
      desc: '',
      args: [],
    );
  }

  /// `didn’t receive a code?`
  String get textDidntReceiveACode {
    return Intl.message(
      'didn’t receive a code?',
      name: 'textDidntReceiveACode',
      desc: '',
      args: [],
    );
  }

  /// `verify`
  String get btnVerify {
    return Intl.message(
      'verify',
      name: 'btnVerify',
      desc: '',
      args: [],
    );
  }

  /// `sign up with mobile number`
  String get btnSignUpWithMobileNumber {
    return Intl.message(
      'sign up with mobile number',
      name: 'btnSignUpWithMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `sign up with mail`
  String get btnSignUpWithMail {
    return Intl.message(
      'sign up with mail',
      name: 'btnSignUpWithMail',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get textOr {
    return Intl.message(
      'or',
      name: 'textOr',
      desc: '',
      args: [],
    );
  }

  /// `select contact`
  String get selectCont {
    return Intl.message(
      'select contact',
      name: 'selectCont',
      desc: '',
      args: [],
    );
  }

  /// `profile created`
  String get profileSuccess {
    return Intl.message(
      'profile created',
      name: 'profileSuccess',
      desc: '',
      args: [],
    );
  }

  /// `your account has been created`
  String get createdSuccessfully {
    return Intl.message(
      'your account has been created',
      name: 'createdSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `continue`
  String get continueSuccess {
    return Intl.message(
      'continue',
      name: 'continueSuccess',
      desc: '',
      args: [],
    );
  }

  /// `linked list`
  String get linkedList {
    return Intl.message(
      'linked list',
      name: 'linkedList',
      desc: '',
      args: [],
    );
  }

  /// `blocked list`
  String get blockList {
    return Intl.message(
      'blocked list',
      name: 'blockList',
      desc: '',
      args: [],
    );
  }

  /// `linked contacts`
  String get linkedUserList {
    return Intl.message(
      'linked contacts',
      name: 'linkedUserList',
      desc: '',
      args: [],
    );
  }

  /// `define your user type and \n complete details`
  String get descUserSelection {
    return Intl.message(
      'define your user type and \n complete details',
      name: 'descUserSelection',
      desc: '',
      args: [],
    );
  }

  /// `sign in`
  String get textSignIn {
    return Intl.message(
      'sign in',
      name: 'textSignIn',
      desc: '',
      args: [],
    );
  }

  /// `have an account?`
  String get textHaveAnAccount {
    return Intl.message(
      'have an account?',
      name: 'textHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `reset password via mobile number`
  String get btnResetPasswordMobileNumber {
    return Intl.message(
      'reset password via mobile number',
      name: 'btnResetPasswordMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `registration`
  String get titleRegistration {
    return Intl.message(
      'registration',
      name: 'titleRegistration',
      desc: '',
      args: [],
    );
  }

  /// `name`
  String get textUserName {
    return Intl.message(
      'name',
      name: 'textUserName',
      desc: '',
      args: [],
    );
  }

  /// `status`
  String get textUserStatus {
    return Intl.message(
      'status',
      name: 'textUserStatus',
      desc: '',
      args: [],
    );
  }

  /// `referees`
  String get labelReferees {
    return Intl.message(
      'referees',
      name: 'labelReferees',
      desc: '',
      args: [],
    );
  }

  /// `upload your profile pic`
  String get uploadPhoto {
    return Intl.message(
      'upload your profile pic',
      name: 'uploadPhoto',
      desc: '',
      args: [],
    );
  }

  /// `profile picture`
  String get textProfilePicture {
    return Intl.message(
      'profile picture',
      name: 'textProfilePicture',
      desc: '',
      args: [],
    );
  }

  /// `selfie verification`
  String get textUserImageForVerification {
    return Intl.message(
      'selfie verification',
      name: 'textUserImageForVerification',
      desc: '',
      args: [],
    );
  }

  /// `enter your mobile number`
  String get decEnterYourPhoneNumber {
    return Intl.message(
      'enter your mobile number',
      name: 'decEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `secondary mobile number`
  String get decSecondaryPhoneNumber {
    return Intl.message(
      'secondary mobile number',
      name: 'decSecondaryPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `alternative mobile number`
  String get decAlternativePhoneNumber {
    return Intl.message(
      'alternative mobile number',
      name: 'decAlternativePhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `home address`
  String get decHomeAddress {
    return Intl.message(
      'home address',
      name: 'decHomeAddress',
      desc: '',
      args: [],
    );
  }

  /// `bank account number`
  String get decBankAccountNumber {
    return Intl.message(
      'bank account number',
      name: 'decBankAccountNumber',
      desc: '',
      args: [],
    );
  }

  /// `credit / debit card number`
  String get decCreditDebitCardNumber {
    return Intl.message(
      'credit / debit card number',
      name: 'decCreditDebitCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `mm/yy`
  String get decCardExpiryDate {
    return Intl.message(
      'mm/yy',
      name: 'decCardExpiryDate',
      desc: '',
      args: [],
    );
  }

  /// `cvv`
  String get decCardCVV {
    return Intl.message(
      'cvv',
      name: 'decCardCVV',
      desc: '',
      args: [],
    );
  }

  /// `complete profile`
  String get btnCompleteProfile {
    return Intl.message(
      'complete profile',
      name: 'btnCompleteProfile',
      desc: '',
      args: [],
    );
  }


  String get btnVerifyMail {
    return Intl.message(
      'verify email',
      name: 'btnVerifyMail',
      desc: '',
      args: [],
    );
  }


  String get btnVerifyBusiness {
    return Intl.message(
      'verify business',
      name: 'btnVerifyBusiness',
      desc: '',
      args: [],
    );
  }


  String get btnVerifyBusinessDoc {
    return Intl.message(
      'verify business document',
      name: 'btnVerifyBusinessDoc',
      desc: '',
      args: [],
    );
  }

  /// `permission settings`
  String get titleUserPermissionSettings {
    return Intl.message(
      'permission settings',
      name: 'titleUserPermissionSettings',
      desc: '',
      args: [],
    );
  }

  /// `what is shared/not shared`
  String get decWhatIsSharednotShared {
    return Intl.message(
      'what is shared/not shared',
      name: 'decWhatIsSharednotShared',
      desc: '',
      args: [],
    );
  }

  /// `change pic`
  String get btnChangePhoto {
    return Intl.message(
      'change pic',
      name: 'btnChangePhoto',
      desc: '',
      args: [],
    );
  }

  /// `business registration`
  String get titleBusinessRegistration {
    return Intl.message(
      'business registration',
      name: 'titleBusinessRegistration',
      desc: '',
      args: [],
    );
  }

  /// `add more`
  String get btnAddMore {
    return Intl.message(
      'add more',
      name: 'btnAddMore',
      desc: '',
      args: [],
    );
  }

  /// `business registration/license number`
  String get decBusinessRegistrationNumber {
    return Intl.message(
      'business registration/license number',
      name: 'decBusinessRegistrationNumber',
      desc: '',
      args: [],
    );
  }

  /// `advertisement message`
  String get decAdvertisementMessage {
    return Intl.message(
      'advertisement message',
      name: 'decAdvertisementMessage',
      desc: '',
      args: [],
    );
  }

  /// `business profile pic`
  String get titleBusinessPicture {
    return Intl.message(
      'business profile pic',
      name: 'titleBusinessPicture',
      desc: '',
      args: [],
    );
  }

  /// `advertisement video / photo`
  String get titleAdvertisementVideoPhoto {
    return Intl.message(
      'advertisement video / photo',
      name: 'titleAdvertisementVideoPhoto',
      desc: '',
      args: [],
    );
  }

  /// `upload media`
  String get btnUploadMedia {
    return Intl.message(
      'upload media',
      name: 'btnUploadMedia',
      desc: '',
      args: [],
    );
  }

  /// `select media type`
  String get titileSelectMediaType {
    return Intl.message(
      'select media type',
      name: 'titileSelectMediaType',
      desc: '',
      args: [],
    );
  }

  /// `image`
  String get image {
    return Intl.message(
      'image',
      name: 'image',
      desc: '',
      args: [],
    );
  }

  /// `video`
  String get video {
    return Intl.message(
      'video',
      name: 'video',
      desc: '',
      args: [],
    );
  }

  /// `select video source`
  String get titleSelectVideoSource {
    return Intl.message(
      'select video source',
      name: 'titleSelectVideoSource',
      desc: '',
      args: [],
    );
  }

  /// `record audio`
  String get decRecordAudio {
    return Intl.message(
      'record audio',
      name: 'decRecordAudio',
      desc: '',
      args: [],
    );
  }

  /// `reset password via mail`
  String get btnResetPasswordWithMail {
    return Intl.message(
      'reset password via mail',
      name: 'btnResetPasswordWithMail',
      desc: '',
      args: [],
    );
  }

  /// `connect with trust`
  String get titleExploreNow {
    return Intl.message(
      'connect with trust',
      name: 'titleExploreNow',
      desc: '',
      args: [],
    );
  }

  /// `skip`
  String get btnSkipForNow {
    return Intl.message(
      'skip',
      name: 'btnSkipForNow',
      desc: '',
      args: [],
    );
  }

  /// `save`
  String get btnComplete {
    return Intl.message(
      'save',
      name: 'btnComplete',
      desc: '',
      args: [],
    );
  }

  /// `save`
  String get titleCompleteProfile {
    return Intl.message(
      'save',
      name: 'titleCompleteProfile',
      desc: '',
      args: [],
    );
  }

  /// `you need to complete your profile to access all features`
  String get descCompleteProfile {
    return Intl.message(
      'you need to complete your profile to access all features',
      name: 'descCompleteProfile',
      desc: '',
      args: [],
    );
  }

  /// `profile`
  String get titleProfile {
    return Intl.message(
      'profile',
      name: 'titleProfile',
      desc: '',
      args: [],
    );
  }

  /// `identity number`
  String get decIdNumber {
    return Intl.message(
      'identity number',
      name: 'decIdNumber',
      desc: '',
      args: [],
    );
  }

  /// `upload identity documents`
  String get decUploadIdDocuments {
    return Intl.message(
      'upload identity documents',
      name: 'decUploadIdDocuments',
      desc: '',
      args: [],
    );
  }

  /// `select address from map`
  String get btnSelectAddressFromMap {
    return Intl.message(
      'select address from map',
      name: 'btnSelectAddressFromMap',
      desc: '',
      args: [],
    );
  }

  /// `submit`
  String get btnSubmit {
    return Intl.message(
      'submit',
      name: 'btnSubmit',
      desc: '',
      args: [],
    );
  }

  /// `references`
  String get titleReferences {
    return Intl.message(
      'references',
      name: 'titleReferences',
      desc: '',
      args: [],
    );
  }

  /// `add your references`
  String get decAddYourReferences {
    return Intl.message(
      'add your references',
      name: 'decAddYourReferences',
      desc: '',
      args: [],
    );
  }

  /// `1st reference`
  String get title1stReference {
    return Intl.message(
      '1st reference',
      name: 'title1stReference',
      desc: '',
      args: [],
    );
  }

  /// `mobile number`
  String get decPhoneNumber {
    return Intl.message(
      'mobile number',
      name: 'decPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `2nd reference`
  String get title2ndReference {
    return Intl.message(
      '2nd reference',
      name: 'title2ndReference',
      desc: '',
      args: [],
    );
  }

  /// `3rd reference`
  String get title3rdReference {
    return Intl.message(
      '3rd reference',
      name: 'title3rdReference',
      desc: '',
      args: [],
    );
  }

  /// `save changes`
  String get btnSaveChanges {
    return Intl.message(
      'save changes',
      name: 'btnSaveChanges',
      desc: '',
      args: [],
    );
  }

  /// `high quality`
  String get titleHighQuality {
    return Intl.message(
      'high quality',
      name: 'titleHighQuality',
      desc: '',
      args: [],
    );
  }

  /// `other`
  String get titleOther {
    return Intl.message(
      'other',
      name: 'titleOther',
      desc: '',
      args: [],
    );
  }

  /// `trust level`
  String get titleUserTrustLevel {
    return Intl.message(
      'trust level',
      name: 'titleUserTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `travel log`
  String get titleUserTravelLog {
    return Intl.message(
      'travel log',
      name: 'titleUserTravelLog',
      desc: '',
      args: [],
    );
  }

  /// `business employed at`
  String get titleBusinessEmployedAt {
    return Intl.message(
      'business employed at',
      name: 'titleBusinessEmployedAt',
      desc: '',
      args: [],
    );
  }

  /// `postion`
  String get titlePostion {
    return Intl.message(
      'postion',
      name: 'titlePostion',
      desc: '',
      args: [],
    );
  }

  /// `credit / wallet account`
  String get titleCreaditWalletAccount {
    return Intl.message(
      'credit / wallet account',
      name: 'titleCreaditWalletAccount',
      desc: '',
      args: [],
    );
  }

  /// `get started`
  String get btnGetStarted {
    return Intl.message(
      'get started',
      name: 'btnGetStarted',
      desc: '',
      args: [],
    );
  }

  /// `locations`
  String get titleLocations {
    return Intl.message(
      'locations',
      name: 'titleLocations',
      desc: '',
      args: [],
    );
  }

  /// `public`
  String get checkBoxPublicly {
    return Intl.message(
      'public',
      name: 'checkBoxPublicly',
      desc: '',
      args: [],
    );
  }

  /// `linked contacts`
  String get checkBoxLinkedUsers {
    return Intl.message(
      'linked contacts',
      name: 'checkBoxLinkedUsers',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz only`
  String get checkBoxWithBeemz {
    return Intl.message(
      'beɘmz only',
      name: 'checkBoxWithBeemz',
      desc: '',
      args: [],
    );
  }

  /// `not shared`
  String get checkBoxNotShared {
    return Intl.message(
      'not shared',
      name: 'checkBoxNotShared',
      desc: '',
      args: [],
    );
  }

  /// `bio`
  String get decBio {
    return Intl.message(
      'bio',
      name: 'decBio',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz user`
  String get tabBeemzUser {
    return Intl.message(
      'beɘmz user',
      name: 'tabBeemzUser',
      desc: '',
      args: [],
    );
  }

  /// `phone contacts`
  String get tabInviteUser {
    return Intl.message(
      'phone contacts',
      name: 'tabInviteUser',
      desc: '',
      args: [],
    );
  }

  /// `search`
  String get hintSearch {
    return Intl.message(
      'search',
      name: 'hintSearch',
      desc: '',
      args: [],
    );
  }

  /// `my contacts`
  String get titleMyContacts {
    return Intl.message(
      'my contacts',
      name: 'titleMyContacts',
      desc: '',
      args: [],
    );
  }

  /// `requests`
  String get titleRequests {
    return Intl.message(
      'requests',
      name: 'titleRequests',
      desc: '',
      args: [],
    );
  }

  /// `reference requests`
  String get titleReferenceRequests {
    return Intl.message(
      'reference requests',
      name: 'titleReferenceRequests',
      desc: '',
      args: [],
    );
  }

  /// `employee suggestions`
  String get titleEmployeesSuggestions {
    return Intl.message(
      'employee suggestions',
      name: 'titleEmployeesSuggestions',
      desc: '',
      args: [],
    );
  }

  /// `search this area`
  String get searchArea {
    return Intl.message(
      'search this area',
      name: 'searchArea',
      desc: '',
      args: [],
    );
  }

  /// `list of employees`
  String get descEmployeeSuggestions {
    return Intl.message(
      'list of employees',
      name: 'descEmployeeSuggestions',
      desc: '',
      args: [],
    );
  }

  /// `password is advised to be between 8 to 12 characters`
  String get passworderrorlength {
    return Intl.message(
      'password is advised to be between 8 to 12 characters',
      name: 'passworderrorlength',
      desc: '',
      args: [],
    );
  }

  /// `search`
  String get search {
    return Intl.message(
      'search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `linked`
  String get linked {
    return Intl.message(
      'linked',
      name: 'linked',
      desc: '',
      args: [],
    );
  }

  /// `link`
  String get link {
    return Intl.message(
      'link',
      name: 'link',
      desc: '',
      args: [],
    );
  }

  /// `add new address `
  String get addAddress {
    return Intl.message(
      'add new address ',
      name: 'addAddress',
      desc: '',
      args: [],
    );
  }

  /// `business name `
  String get businessName {
    return Intl.message(
      'business name ',
      name: 'businessName',
      desc: '',
      args: [],
    );
  }

  /// `business location name `
  String get businessLocationName {
    return Intl.message(
      'business location name ',
      name: 'businessLocationName',
      desc: '',
      args: [],
    );
  }

  /// `physical address`
  String get physicalAddress {
    return Intl.message(
      'physical address',
      name: 'physicalAddress',
      desc: '',
      args: [],
    );
  }

  /// `description`
  String get Description {
    return Intl.message(
      'description',
      name: 'Description',
      desc: '',
      args: [],
    );
  }

  /// `email address`
  String get email {
    return Intl.message(
      'email address',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `contact number`
  String get contNumber {
    return Intl.message(
      'contact number',
      name: 'contNumber',
      desc: '',
      args: [],
    );
  }

  /// `save address`
  String get saveAddress {
    return Intl.message(
      'save address',
      name: 'saveAddress',
      desc: '',
      args: [],
    );
  }

  /// `call`
  String get btnCall {
    return Intl.message(
      'call',
      name: 'btnCall',
      desc: '',
      args: [],
    );
  }

  /// `email`
  String get btnEmail {
    return Intl.message(
      'email',
      name: 'btnEmail',
      desc: '',
      args: [],
    );
  }

  /// `profile settings`
  String get btnProfileSetting {
    return Intl.message(
      'profile settings',
      name: 'btnProfileSetting',
      desc: '',
      args: [],
    );
  }

  /// `id verification`
  String get btnIdVerification {
    return Intl.message(
      'id verification',
      name: 'btnIdVerification',
      desc: '',
      args: [],
    );
  }

  /// `permissions`
  String get btnPermissions {
    return Intl.message(
      'permissions',
      name: 'btnPermissions',
      desc: '',
      args: [],
    );
  }

  /// `references`
  String get btnReferences {
    return Intl.message(
      'references',
      name: 'btnReferences',
      desc: '',
      args: [],
    );
  }

  /// `general settings`
  String get btnGeneralSettings {
    return Intl.message(
      'general settings',
      name: 'btnGeneralSettings',
      desc: '',
      args: [],
    );
  }

  /// `ads`
  String get btnAds {
    return Intl.message(
      'ads',
      name: 'btnAds',
      desc: '',
      args: [],
    );
  }

  /// `report problems`
  String get btnReportProblems {
    return Intl.message(
      'report problems',
      name: 'btnReportProblems',
      desc: '',
      args: [],
    );
  }

  /// `app updates`
  String get btnAppUpdates {
    return Intl.message(
      'app updates',
      name: 'btnAppUpdates',
      desc: '',
      args: [],
    );
  }

  /// `create a business account`
  String get btnCreateABusiness {
    return Intl.message(
      'create a business account',
      name: 'btnCreateABusiness',
      desc: '',
      args: [],
    );
  }

  /// `bio (max 1000 char)`
  String get decUserBioMax200Character {
    return Intl.message(
      'bio (max 1000 char)',
      name: 'decUserBioMax200Character',
      desc: '',
      args: [],
    );
  }

  /// `status`
  String get decUserStatus {
    return Intl.message(
      'status',
      name: 'decUserStatus',
      desc: '',
      args: [],
    );
  }

  /// `optional information`
  String get titleOptionalInformation {
    return Intl.message(
      'optional information',
      name: 'titleOptionalInformation',
      desc: '',
      args: [],
    );
  }

  /// `save`
  String get titleCompleteYourProfile {
    return Intl.message(
      'save',
      name: 'titleCompleteYourProfile',
      desc: '',
      args: [],
    );
  }

  /// `id verification`
  String get titleIdVerification {
    return Intl.message(
      'id verification',
      name: 'titleIdVerification',
      desc: '',
      args: [],
    );
  }

  /// `verify your id`
  String get titleVerifyYourId {
    return Intl.message(
      'verify your id',
      name: 'titleVerifyYourId',
      desc: '',
      args: [],
    );
  }

  /// `upload selfie for verification`
  String get decUploadSelfieForVerification {
    return Intl.message(
      'upload selfie for verification',
      name: 'decUploadSelfieForVerification',
      desc: '',
      args: [],
    );
  }

  /// `address`
  String get decAddress {
    return Intl.message(
      'address',
      name: 'decAddress',
      desc: '',
      args: [],
    );
  }

  /// `upload your id document`
  String get decUploadYourId {
    return Intl.message(
      'upload your id document',
      name: 'decUploadYourId',
      desc: '',
      args: [],
    );
  }

  /// `please enter id number`
  String get errorPleaseEnterIdNumber {
    return Intl.message(
      'please enter id number',
      name: 'errorPleaseEnterIdNumber',
      desc: '',
      args: [],
    );
  }

  /// `please enter address`
  String get errorEnterAddress {
    return Intl.message(
      'please enter address',
      name: 'errorEnterAddress',
      desc: '',
      args: [],
    );
  }

  /// `please enter user name`
  String get errorEnterUsername {
    return Intl.message(
      'please enter user name',
      name: 'errorEnterUsername',
      desc: '',
      args: [],
    );
  }

  /// `please enter full name`
  String get errorEnterFullName {
    return Intl.message(
      'please enter full name',
      name: 'errorEnterFullName',
      desc: '',
      args: [],
    );
  }

  /// `please enter status`
  String get errorEnterStatus {
    return Intl.message(
      'please enter status',
      name: 'errorEnterStatus',
      desc: '',
      args: [],
    );
  }

  /// `please enter bio`
  String get errorEnterBio {
    return Intl.message(
      'please enter bio',
      name: 'errorEnterBio',
      desc: '',
      args: [],
    );
  }

  /// `select location`
  String get btnSelectLocation {
    return Intl.message(
      'select location',
      name: 'btnSelectLocation',
      desc: '',
      args: [],
    );
  }

  /// `create a business account`
  String get btnCreateBusiness {
    return Intl.message(
      'create a business account',
      name: 'btnCreateBusiness',
      desc: '',
      args: [],
    );
  }

  /// `business details`
  String get titleCompleteBusinessDetails {
    return Intl.message(
      'business details',
      name: 'titleCompleteBusinessDetails',
      desc: '',
      args: [],
    );
  }

  /// `business profile pic`
  String get titleBusinessLogo {
    return Intl.message(
      'business profile pic',
      name: 'titleBusinessLogo',
      desc: '',
      args: [],
    );
  }

  /// `business name`
  String get decBusinessName {
    return Intl.message(
      'business name',
      name: 'decBusinessName',
      desc: '',
      args: [],
    );
  }

  /// `business email`
  String get decBusinessEmail {
    return Intl.message(
      'business email',
      name: 'decBusinessEmail',
      desc: '',
      args: [],
    );
  }

  /// `bio (max 200 char)`
  String get decBusinessBioMax200Character {
    return Intl.message(
      'bio (max 200 char)',
      name: 'decBusinessBioMax200Character',
      desc: '',
      args: [],
    );
  }

  /// `bio (max 1000 char)`
  String get decBusinessBioMax1000Character {
    return Intl.message(
      'bio (max 1000 char)',
      name: 'decBusinessBioMax1000Character',
      desc: '',
      args: [],
    );
  }

  /// `business category`
  String get btnBusinessCategory {
    return Intl.message(
      'business category',
      name: 'btnBusinessCategory',
      desc: '',
      args: [],
    );
  }

  /// `verification`
  String get titleVerification {
    return Intl.message(
      'verification',
      name: 'titleVerification',
      desc: '',
      args: [],
    );
  }

  /// `verify business documents`
  String get titleVerifyBusinessDocuments {
    return Intl.message(
      'verify business documents',
      name: 'titleVerifyBusinessDocuments',
      desc: '',
      args: [],
    );
  }

  /// `upload business document`
  String get lableUploadBusinessDocument {
    return Intl.message(
      'upload business document',
      name: 'lableUploadBusinessDocument',
      desc: '',
      args: [],
    );
  }

  /// `business permission settings`
  String get titleBusinessPermissionSettings {
    return Intl.message(
      'business permission settings',
      name: 'titleBusinessPermissionSettings',
      desc: '',
      args: [],
    );
  }

  /// `business advertisements`
  String get titleBusinessAdvertisement {
    return Intl.message(
      'business advertisements',
      name: 'titleBusinessAdvertisement',
      desc: '',
      args: [],
    );
  }

  /// `submit your business advertisement\n audio, video, image`
  String get decSubmitYourBusinessAdvertisementnaudioVideoImage {
    return Intl.message(
      'submit your business advertisement\n audio, video, image',
      name: 'decSubmitYourBusinessAdvertisementnaudioVideoImage',
      desc: '',
      args: [],
    );
  }

  /// `please enter message`
  String get errorPleaseEnterMessage {
    return Intl.message(
      'please enter message',
      name: 'errorPleaseEnterMessage',
      desc: '',
      args: [],
    );
  }

  /// `change media`
  String get btnChangeMedia {
    return Intl.message(
      'change media',
      name: 'btnChangeMedia',
      desc: '',
      args: [],
    );
  }

  /// `please enter business name`
  String get errorEnterBusinessName {
    return Intl.message(
      'please enter business name',
      name: 'errorEnterBusinessName',
      desc: '',
      args: [],
    );
  }

  /// `business locations`
  String get decBusinessAddress {
    return Intl.message(
      'business locations',
      name: 'decBusinessAddress',
      desc: '',
      args: [],
    );
  }

  /// `users`
  String get btnUsers {
    return Intl.message(
      'users',
      name: 'btnUsers',
      desc: '',
      args: [],
    );
  }

  /// `employees`
  String get titleEmployees {
    return Intl.message(
      'employees',
      name: 'titleEmployees',
      desc: '',
      args: [],
    );
  }

  /// `grant access to your contacts`
  String get descContactPermission {
    return Intl.message(
      'grant access to your contacts',
      name: 'descContactPermission',
      desc: '',
      args: [],
    );
  }

  /// `contact`
  String get permissionContact {
    return Intl.message(
      'contact',
      name: 'permissionContact',
      desc: '',
      args: [],
    );
  }

  /// `accept`
  String get btnAccept {
    return Intl.message(
      'accept',
      name: 'btnAccept',
      desc: '',
      args: [],
    );
  }

  /// `decline`
  String get btnDecline {
    return Intl.message(
      'decline',
      name: 'btnDecline',
      desc: '',
      args: [],
    );
  }

  /// `reject`
  String get btnReject {
    return Intl.message(
      'reject',
      name: 'btnReject',
      desc: '',
      args: [],
    );
  }

  /// `business address`
  String get businessAddress {
    return Intl.message(
      'business address',
      name: 'businessAddress',
      desc: '',
      args: [],
    );
  }

  /// `search here`
  String get searchHere {
    return Intl.message(
      'search here',
      name: 'searchHere',
      desc: '',
      args: [],
    );
  }

  /// `add new address`
  String get addNewAddress {
    return Intl.message(
      'add new address',
      name: 'addNewAddress',
      desc: '',
      args: [],
    );
  }

  /// `latitude`
  String get latitude {
    return Intl.message(
      'latitude',
      name: 'latitude',
      desc: '',
      args: [],
    );
  }

  /// `longitude`
  String get longitude {
    return Intl.message(
      'longitude',
      name: 'longitude',
      desc: '',
      args: [],
    );
  }

  /// `business settings`
  String get btnBusinessSetting {
    return Intl.message(
      'business settings',
      name: 'btnBusinessSetting',
      desc: '',
      args: [],
    );
  }

  /// `primary account holder`
  String get btnOwner {
    return Intl.message(
      'primary account holder',
      name: 'btnOwner',
      desc: '',
      args: [],
    );
  }

  /// `employees`
  String get employee {
    return Intl.message(
      'employees',
      name: 'employee',
      desc: '',
      args: [],
    );
  }

  /// `employees List`
  String get titleEmployeeList {
    return Intl.message(
      'employees List',
      name: 'titleEmployeeList',
      desc: '',
      args: [],
    );
  }

  /// `120`
  String get Number {
    return Intl.message(
      '120',
      name: 'Number',
      desc: '',
      args: [],
    );
  }

  /// `posts`
  String get posts {
    return Intl.message(
      'posts',
      name: 'posts',
      desc: '',
      args: [],
    );
  }

  /// `events`
  String get events {
    return Intl.message(
      'events',
      name: 'events',
      desc: '',
      args: [],
    );
  }

  /// `Martin Wade`
  String get userName {
    return Intl.message(
      'Martin Wade',
      name: 'userName',
      desc: '',
      args: [],
    );
  }

  /// `Surat, Gujarat`
  String get address {
    return Intl.message(
      'Surat, Gujarat',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `4`
  String get rating {
    return Intl.message(
      '4',
      name: 'rating',
      desc: '',
      args: [],
    );
  }

  /// `designation`
  String get titleDesignation {
    return Intl.message(
      'designation',
      name: 'titleDesignation',
      desc: '',
      args: [],
    );
  }

  /// `Marketing Officer`
  String get labelMarketingOfficer {
    return Intl.message(
      'Marketing Officer',
      name: 'labelMarketingOfficer',
      desc: '',
      args: [],
    );
  }

  /// `working hours`
  String get titleWorkHour {
    return Intl.message(
      'working hours',
      name: 'titleWorkHour',
      desc: '',
      args: [],
    );
  }

  /// `start time`
  String get labelStartTime {
    return Intl.message(
      'start time',
      name: 'labelStartTime',
      desc: '',
      args: [],
    );
  }

  /// `end time`
  String get labelEndTime {
    return Intl.message(
      'end time',
      name: 'labelEndTime',
      desc: '',
      args: [],
    );
  }

  /// `confirm`
  String get btnConfirm {
    return Intl.message(
      'confirm',
      name: 'btnConfirm',
      desc: '',
      args: [],
    );
  }

  /// `assign as employee`
  String get titleAssignAsEmployee {
    return Intl.message(
      'assign as employee',
      name: 'titleAssignAsEmployee',
      desc: '',
      args: [],
    );
  }

  /// `follow`
  String get follow {
    return Intl.message(
      'follow',
      name: 'follow',
      desc: '',
      args: [],
    );
  }

  /// `bio`
  String get bio {
    return Intl.message(
      'bio',
      name: 'bio',
      desc: '',
      args: [],
    );
  }

  /// `nearby people`
  String get nearbypeoples {
    return Intl.message(
      'nearby people',
      name: 'nearbypeoples',
      desc: '',
      args: [],
    );
  }

  /// `see all`
  String get seeAll {
    return Intl.message(
      'see all',
      name: 'seeAll',
      desc: '',
      args: [],
    );
  }

  /// `Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex.`
  String get biodescription {
    return Intl.message(
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex.',
      name: 'biodescription',
      desc: '',
      args: [],
    );
  }

  /// `trust level`
  String get titleTrustLevel {
    return Intl.message(
      'trust level',
      name: 'titleTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `reset`
  String get btnReset {
    return Intl.message(
      'reset',
      name: 'btnReset',
      desc: '',
      args: [],
    );
  }

  /// `filter`
  String get titleFilter {
    return Intl.message(
      'filter',
      name: 'titleFilter',
      desc: '',
      args: [],
    );
  }

  /// `apply`
  String get btnApply {
    return Intl.message(
      'apply',
      name: 'btnApply',
      desc: '',
      args: [],
    );
  }

  /// `distance`
  String get titleDistance {
    return Intl.message(
      'distance',
      name: 'titleDistance',
      desc: '',
      args: [],
    );
  }

  /// `custom distance`
  String get titleCustomDistance {
    return Intl.message(
      'custom distance',
      name: 'titleCustomDistance',
      desc: '',
      args: [],
    );
  }

  /// `write a message`
  String get writeAMessage {
    return Intl.message(
      'write a message',
      name: 'writeAMessage',
      desc: '',
      args: [],
    );
  }

  /// `file`
  String get file {
    return Intl.message(
      'file',
      name: 'file',
      desc: '',
      args: [],
    );
  }

  /// `document`
  String get document {
    return Intl.message(
      'document',
      name: 'document',
      desc: '',
      args: [],
    );
  }

  /// `audio`
  String get audio {
    return Intl.message(
      'audio',
      name: 'audio',
      desc: '',
      args: [],
    );
  }

  /// `videos`
  String get videos {
    return Intl.message(
      'videos',
      name: 'videos',
      desc: '',
      args: [],
    );
  }

  /// `gallery`
  String get gallery {
    return Intl.message(
      'gallery',
      name: 'gallery',
      desc: '',
      args: [],
    );
  }

  /// `camera`
  String get camera {
    return Intl.message(
      'camera',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `view profile`
  String get btnViewProfile {
    return Intl.message(
      'view profile',
      name: 'btnViewProfile',
      desc: '',
      args: [],
    );
  }

  /// `view profile`
  String get viewProfile {
    return Intl.message(
      'view profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `trust level`
  String get dynamicTrustLevel {
    return Intl.message(
      'trust level',
      name: 'dynamicTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `{distance} km away`
  String textKmAway(Object distance) {
    return Intl.message(
      '$distance km away',
      name: 'textKmAway',
      desc: '',
      args: [distance],
    );
  }

  /// `trust level`
  String get textTrustLevel {
    return Intl.message(
      'trust level',
      name: 'textTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `distance {distance} km`
  String textDistanceKm(Object distance) {
    return Intl.message(
      'distance $distance km',
      name: 'textDistanceKm',
      desc: '',
      args: [distance],
    );
  }

  /// `chat`
  String get titleChat {
    return Intl.message(
      'chat',
      name: 'titleChat',
      desc: '',
      args: [],
    );
  }

  /// `chat settings`
  String get chatSetting {
    return Intl.message(
      'chat settings',
      name: 'chatSetting',
      desc: '',
      args: [],
    );
  }

  /// `no chats`
  String get noChatHistory {
    return Intl.message(
      'no chats',
      name: 'noChatHistory',
      desc: '',
      args: [],
    );
  }

  /// `authorized`
  String get authorized {
    return Intl.message(
      'authorized',
      name: 'authorized',
      desc: '',
      args: [],
    );
  }

  /// `start time`
  String get decStartTime {
    return Intl.message(
      'start time',
      name: 'decStartTime',
      desc: '',
      args: [],
    );
  }

  /// `end time`
  String get decEndTime {
    return Intl.message(
      'end time',
      name: 'decEndTime',
      desc: '',
      args: [],
    );
  }

  /// `unlink employee`
  String get titleDeleteEmployee {
    return Intl.message(
      'unlink employee',
      name: 'titleDeleteEmployee',
      desc: '',
      args: [],
    );
  }

  /// `unlink`
  String get btnDelete {
    return Intl.message(
      'unlink',
      name: 'btnDelete',
      desc: '',
      args: [],
    );
  }

  /// `employee un-availability`
  String get titleEmployeesOfOnTravel {
    return Intl.message(
      'employee un-availability',
      name: 'titleEmployeesOfOnTravel',
      desc: '',
      args: [],
    );
  }

  /// `members`
  String get members {
    return Intl.message(
      'members',
      name: 'members',
      desc: '',
      args: [],
    );
  }

  /// `description`
  String get description {
    return Intl.message(
      'description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `reference site about Lorem Ipsum, giving information on its origins, as well as a random Lipsum generator.`
  String get referenceSiteAboutLoremIpsum {
    return Intl.message(
      'reference site about Lorem Ipsum, giving information on its origins, as well as a random Lipsum generator.',
      name: 'referenceSiteAboutLoremIpsum',
      desc: '',
      args: [],
    );
  }

  /// `media`
  String get tabMedia {
    return Intl.message(
      'media',
      name: 'tabMedia',
      desc: '',
      args: [],
    );
  }

  /// `links`
  String get tabLinks {
    return Intl.message(
      'links',
      name: 'tabLinks',
      desc: '',
      args: [],
    );
  }

  /// `documents`
  String get tabDocuments {
    return Intl.message(
      'documents',
      name: 'tabDocuments',
      desc: '',
      args: [],
    );
  }

  /// `view profile`
  String get viewprofile {
    return Intl.message(
      'view profile',
      name: 'viewprofile',
      desc: '',
      args: [],
    );
  }

  /// `create new group`
  String get createNewGroup {
    return Intl.message(
      'create new group',
      name: 'createNewGroup',
      desc: '',
      args: [],
    );
  }

  /// `selected members`
  String get selectedmembers {
    return Intl.message(
      'selected members',
      name: 'selectedmembers',
      desc: '',
      args: [],
    );
  }

  /// `your contacts`
  String get yourcontact {
    return Intl.message(
      'your contacts',
      name: 'yourcontact',
      desc: '',
      args: [],
    );
  }

  /// `group details`
  String get groupDetails {
    return Intl.message(
      'group details',
      name: 'groupDetails',
      desc: '',
      args: [],
    );
  }

  /// `upload group pic`
  String get uploadgroupicon {
    return Intl.message(
      'upload group pic',
      name: 'uploadgroupicon',
      desc: '',
      args: [],
    );
  }

  /// `group description`
  String get groupDesc {
    return Intl.message(
      'group description',
      name: 'groupDesc',
      desc: '',
      args: [],
    );
  }

  /// `group name`
  String get groupName {
    return Intl.message(
      'group name',
      name: 'groupName',
      desc: '',
      args: [],
    );
  }

  /// `select address from map`
  String get selectAddfromMap {
    return Intl.message(
      'select address from map',
      name: 'selectAddfromMap',
      desc: '',
      args: [],
    );
  }

  /// `make this group {private}`
  String makingGrpPrivate(Object private) {
    return Intl.message(
      'make this group $private',
      name: 'makingGrpPrivate',
      desc: '',
      args: [private],
    );
  }

  /// `9:11 am `
  String get date {
    return Intl.message(
      '9:11 am ',
      name: 'date',
      desc: '',
      args: [],
    );
  }

  /// `group members`
  String get groupMembers {
    return Intl.message(
      'group members',
      name: 'groupMembers',
      desc: '',
      args: [],
    );
  }

  /// `Happy Friends`
  String get happyFriends {
    return Intl.message(
      'Happy Friends',
      name: 'happyFriends',
      desc: '',
      args: [],
    );
  }

  /// `exit group`
  String get exitfromgrp {
    return Intl.message(
      'exit group',
      name: 'exitfromgrp',
      desc: '',
      args: [],
    );
  }

  /// `exit `
  String get exit {
    return Intl.message(
      'exit ',
      name: 'exit',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to exit "Happy Friends" `
  String get exitNotification {
    return Intl.message(
      'are you sure you want to exit "Happy Friends" ',
      name: 'exitNotification',
      desc: '',
      args: [],
    );
  }

  /// `cancel`
  String get cancel {
    return Intl.message(
      'cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `remove`
  String get remove {
    return Intl.message(
      'remove',
      name: 'remove',
      desc: '',
      args: [],
    );
  }

  /// `remove members`
  String get removemembers {
    return Intl.message(
      'remove members',
      name: 'removemembers',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to remove\n“Bessie” from this group`
  String get notificationremove {
    return Intl.message(
      'are you sure you want to remove\n“Bessie” from this group',
      name: 'notificationremove',
      desc: '',
      args: [],
    );
  }

  /// `start`
  String get start {
    return Intl.message(
      'start',
      name: 'start',
      desc: '',
      args: [],
    );
  }

  /// `transit`
  String get transit {
    return Intl.message(
      'transit',
      name: 'transit',
      desc: '',
      args: [],
    );
  }

  /// `walk`
  String get walk {
    return Intl.message(
      'walk',
      name: 'walk',
      desc: '',
      args: [],
    );
  }

  /// `two-wheeler`
  String get twowheeler {
    return Intl.message(
      'two-wheeler',
      name: 'twowheeler',
      desc: '',
      args: [],
    );
  }

  /// `driving`
  String get driving {
    return Intl.message(
      'driving',
      name: 'driving',
      desc: '',
      args: [],
    );
  }

  /// `{distance} ({duration})`
  String dynamicDistanceDuration(Object distance, Object duration) {
    return Intl.message(
      '$distance ($duration)',
      name: 'dynamicDistanceDuration',
      desc: '',
      args: [distance, duration],
    );
  }

  /// `continue as a guest`
  String get btnContinueAsAGuest {
    return Intl.message(
      'continue as a guest',
      name: 'btnContinueAsAGuest',
      desc: '',
      args: [],
    );
  }

  /// `my activities`
  String get myActivities {
    return Intl.message(
      'my activities',
      name: 'myActivities',
      desc: '',
      args: [],
    );
  }

  /// `view activities`
  String get viewActivities {
    return Intl.message(
      'view activities',
      name: 'viewActivities',
      desc: '',
      args: [],
    );
  }

  /// `online`
  String get online {
    return Intl.message(
      'online',
      name: 'online',
      desc: '',
      args: [],
    );
  }

  /// `menu`
  String get titleMenu {
    return Intl.message(
      'menu',
      name: 'titleMenu',
      desc: '',
      args: [],
    );
  }

  /// `connect with trust`
  String get hintSearchAndConnectWithTrust {
    return Intl.message(
      'connect with trust',
      name: 'hintSearchAndConnectWithTrust',
      desc: '',
      args: [],
    );
  }

  /// `track additional users?`
  String get trackLocation {
    return Intl.message(
      'track additional users?',
      name: 'trackLocation',
      desc: '',
      args: [],
    );
  }

  /// `select additional number of users to track`
  String get areYouWantToTrackMoreUser {
    return Intl.message(
      'select additional number of users to track',
      name: 'areYouWantToTrackMoreUser',
      desc: '',
      args: [],
    );
  }

  /// `track/trace`
  String get tracktrace {
    return Intl.message(
      'track/trace',
      name: 'tracktrace',
      desc: '',
      args: [],
    );
  }

  /// `track/trace history`
  String get trackHistory {
    return Intl.message(
      'track/trace history',
      name: 'trackHistory',
      desc: '',
      args: [],
    );
  }

  /// `track/trace requests`
  String get trackRequests {
    return Intl.message(
      'track/trace requests',
      name: 'trackRequests',
      desc: '',
      args: [],
    );
  }

  /// `terms of use`
  String get termsOfUse {
    return Intl.message(
      'terms of use',
      name: 'termsOfUse',
      desc: '',
      args: [],
    );
  }

  /// `lorem ipsum dolor sit amet, consectetur adipiscing elit. viverra condimentum eget purus in. consectetur eget id morbi amet amet, in. ipsum viverra pretium tellus neque. ullamcorper suspendisse aenean leo pharetra in sit semper et. amet quam placerat sem.`
  String get termsOfUseDialogue {
    return Intl.message(
      'lorem ipsum dolor sit amet, consectetur adipiscing elit. viverra condimentum eget purus in. consectetur eget id morbi amet amet, in. ipsum viverra pretium tellus neque. ullamcorper suspendisse aenean leo pharetra in sit semper et. amet quam placerat sem.',
      name: 'termsOfUseDialogue',
      desc: '',
      args: [],
    );
  }

  /// `read`
  String get btnRead {
    return Intl.message(
      'read',
      name: 'btnRead',
      desc: '',
      args: [],
    );
  }

  /// `yes`
  String get yes {
    return Intl.message(
      'yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `no`
  String get no {
    return Intl.message(
      'no',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `profile information`
  String get titleProfileInformation {
    return Intl.message(
      'profile information',
      name: 'titleProfileInformation',
      desc: '',
      args: [],
    );
  }

  /// `trust settings`
  String get titleTrustSettings {
    return Intl.message(
      'trust settings',
      name: 'titleTrustSettings',
      desc: '',
      args: [],
    );
  }

  /// `location log`
  String get titleLocationLog {
    return Intl.message(
      'location log',
      name: 'titleLocationLog',
      desc: '',
      args: [],
    );
  }

  /// `status`
  String get decBusinessStatus {
    return Intl.message(
      'status',
      name: 'decBusinessStatus',
      desc: '',
      args: [],
    );
  }

  /// `contacts`
  String get btnContacts {
    return Intl.message(
      'contacts',
      name: 'btnContacts',
      desc: '',
      args: [],
    );
  }

  /// `business information`
  String get titleBusinessInformation {
    return Intl.message(
      'business information',
      name: 'titleBusinessInformation',
      desc: '',
      args: [],
    );
  }

  /// `upload documents`
  String get uploadDocuments {
    return Intl.message(
      'upload documents',
      name: 'uploadDocuments',
      desc: '',
      args: [],
    );
  }

  /// `enter distance`
  String get hintEnterDistance {
    return Intl.message(
      'enter distance',
      name: 'hintEnterDistance',
      desc: '',
      args: [],
    );
  }

  /// `custom distance ( 0 - 150 km max )`
  String get titleDistanceRange {
    return Intl.message(
      'custom distance ( 0 - 150 km max )',
      name: 'titleDistanceRange',
      desc: '',
      args: [],
    );
  }

  /// `logout`
  String get btnLogout {
    return Intl.message(
      'logout',
      name: 'btnLogout',
      desc: '',
      args: [],
    );
  }

  /// `full name*`
  String get hintFullName {
    return Intl.message(
      'full name*',
      name: 'hintFullName',
      desc: '',
      args: [],
    );
  }

  /// `mobile number`
  String get hintPhoneNumber {
    return Intl.message(
      'mobile number',
      name: 'hintPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `email`
  String get hintEmail {
    return Intl.message(
      'email',
      name: 'hintEmail',
      desc: '',
      args: [],
    );
  }

  /// `permission`
  String get titleBusinessPermission {
    return Intl.message(
      'permission',
      name: 'titleBusinessPermission',
      desc: '',
      args: [],
    );
  }

  /// `permission`
  String get titleUserPermission {
    return Intl.message(
      'permission',
      name: 'titleUserPermission',
      desc: '',
      args: [],
    );
  }

  /// `my location log`
  String get myLocationLog {
    return Intl.message(
      'my location log',
      name: 'myLocationLog',
      desc: '',
      args: [],
    );
  }

  /// `show all`
  String get showAll {
    return Intl.message(
      'show all',
      name: 'showAll',
      desc: '',
      args: [],
    );
  }

  /// `ok`
  String get ok {
    return Intl.message(
      'ok',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `ok`
  String get verify {
    return Intl.message(
      'verify now',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `request sent`
  String get requestSent {
    return Intl.message(
      'request sent',
      name: 'requestSent',
      desc: '',
      args: [],
    );
  }

  /// `already sent`
  String get alreadySend {
    return Intl.message(
      'already sent',
      name: 'alreadySend',
      desc: '',
      args: [],
    );
  }

  /// `request already sent to the admin`
  String get requestAlreadySendToTheAdmin {
    return Intl.message(
      'request already sent to the admin',
      name: 'requestAlreadySendToTheAdmin',
      desc: '',
      args: [],
    );
  }

  /// `request sent to admin`
  String get requestSentToTheAdminForTrackUser {
    return Intl.message(
      'request sent to admin',
      name: 'requestSentToTheAdminForTrackUser',
      desc: '',
      args: [],
    );
  }

  /// `reference approvals`
  String get titleReferenceApprovals {
    return Intl.message(
      'reference approvals',
      name: 'titleReferenceApprovals',
      desc: '',
      args: [],
    );
  }

  /// `rating`
  String get textRating {
    return Intl.message(
      'rating',
      name: 'textRating',
      desc: '',
      args: [],
    );
  }

  /// `pending`
  String get btnPending {
    return Intl.message(
      'pending',
      name: 'btnPending',
      desc: '',
      args: [],
    );
  }

  /// `retry`
  String get tbnRetry {
    return Intl.message(
      'retry',
      name: 'tbnRetry',
      desc: '',
      args: [],
    );
  }

  /// `mobile or email to find people`
  String get mobileOrEmailToFindPeople {
    return Intl.message(
      'mobile or email to find people',
      name: 'mobileOrEmailToFindPeople',
      desc: '',
      args: [],
    );
  }

  /// `request`
  String get request {
    return Intl.message(
      'request',
      name: 'request',
      desc: '',
      args: [],
    );
  }

  /// `next`
  String get next {
    return Intl.message(
      'next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `otp will be sent shortly`
  String get otpWillSendAfter {
    return Intl.message(
      'otp will be sent shortly',
      name: 'otpWillSendAfter',
      desc: '',
      args: [],
    );
  }

  /// `no user found`
  String get noUserFound {
    return Intl.message(
      'no user found',
      name: 'noUserFound',
      desc: '',
      args: [],
    );
  }

  /// `no user found`
  String get noBeemzUserFound {
    return Intl.message(
      'no user found',
      name: 'noBeemzUserFound',
      desc: '',
      args: [],
    );
  }

  /// `no user found`
  String get noInviteUserFound {
    return Intl.message(
      'no user found',
      name: 'noInviteUserFound',
      desc: '',
      args: [],
    );
  }

  /// `sms`
  String get btnSms {
    return Intl.message(
      'sms',
      name: 'btnSms',
      desc: '',
      args: [],
    );
  }

  /// `invite`
  String get btnInvite {
    return Intl.message(
      'invite',
      name: 'btnInvite',
      desc: '',
      args: [],
    );
  }

  /// `no user found`
  String get noReferenceUserFound {
    return Intl.message(
      'no user found',
      name: 'noReferenceUserFound',
      desc: '',
      args: [],
    );
  }

  /// `upload your business logo`
  String get uploadYourBusinessLogo {
    return Intl.message(
      'upload your business logo',
      name: 'uploadYourBusinessLogo',
      desc: '',
      args: [],
    );
  }

  /// `you can resend shortly`
  String get youCanResendAfter {
    return Intl.message(
      'you can resend shortly',
      name: 'youCanResendAfter',
      desc: '',
      args: [],
    );
  }

  /// `remove member`
  String get removeMember {
    return Intl.message(
      'remove member',
      name: 'removeMember',
      desc: '',
      args: [],
    );
  }

  /// `add member`
  String get addMember {
    return Intl.message(
      'add member',
      name: 'addMember',
      desc: '',
      args: [],
    );
  }

  /// `delete account`
  String get titleDeleteAccount {
    return Intl.message(
      'delete account',
      name: 'titleDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz contacts`
  String get titleBeemzContacts {
    return Intl.message(
      'beɘmz contacts',
      name: 'titleBeemzContacts',
      desc: '',
      args: [],
    );
  }

  /// `home`
  String get tabHome {
    return Intl.message(
      'home',
      name: 'tabHome',
      desc: '',
      args: [],
    );
  }

  /// `socials`
  String get tabSocials {
    return Intl.message(
      'socials',
      name: 'tabSocials',
      desc: '',
      args: [],
    );
  }

  /// `chats`
  String get tabChat {
    return Intl.message(
      'chats',
      name: 'tabChat',
      desc: '',
      args: [],
    );
  }

  /// `events`
  String get tabEvents {
    return Intl.message(
      'events',
      name: 'tabEvents',
      desc: '',
      args: [],
    );
  }

  /// `rides`
  String get tabRide {
    return Intl.message(
      'rides',
      name: 'tabRide',
      desc: '',
      args: [],
    );
  }

  /// `this feature is coming soon`
  String get thisFeaturesIsNotAvailable {
    return Intl.message(
      'this feature is coming soon',
      name: 'thisFeaturesIsNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `you are already linked with this user`
  String get youAreAlreadyLinkedWithThisUser {
    return Intl.message(
      'you are already linked with this user',
      name: 'youAreAlreadyLinkedWithThisUser',
      desc: '',
      args: [],
    );
  }

  /// `reference status`
  String get titleReferenceStatus {
    return Intl.message(
      'reference status',
      name: 'titleReferenceStatus',
      desc: '',
      args: [],
    );
  }

  /// `selfie verification`
  String get titleSelfieVerification {
    return Intl.message(
      'selfie verification',
      name: 'titleSelfieVerification',
      desc: '',
      args: [],
    );
  }

  /// `select document`
  String get titleSelectDocumentDocument {
    return Intl.message(
      'select document',
      name: 'titleSelectDocumentDocument',
      desc: '',
      args: [],
    );
  }

  /// `select country`
  String get titleSelectCountry {
    return Intl.message(
      'select country',
      name: 'titleSelectCountry',
      desc: '',
      args: [],
    );
  }

  /// `select gender`
  String get titleSelectGender {
    return Intl.message(
      'select gender',
      name: 'titleSelectGender',
      desc: '',
      args: [],
    );
  }

  /// `deactivate account`
  String get titleInactiveAccount {
    return Intl.message(
      'deactivate account',
      name: 'titleInactiveAccount',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to deactivate your account?`
  String get descInactiveAccount {
    return Intl.message(
      'are you sure you want to deactivate your account?',
      name: 'descInactiveAccount',
      desc: '',
      args: [],
    );
  }

  /// `deactivate`
  String get btnInactive {
    return Intl.message(
      'deactivate',
      name: 'btnInactive',
      desc: '',
      args: [],
    );
  }

  /// `location sharing with?`
  String get locationSharingWith {
    return Intl.message(
      'location sharing with?',
      name: 'locationSharingWith',
      desc: '',
      args: [],
    );
  }

  /// `pic visibility to the public?`
  String get picVisibilityToThePublic {
    return Intl.message(
      'pic visibility to the public?',
      name: 'picVisibilityToThePublic',
      desc: '',
      args: [],
    );
  }

  /// `status visibility to the public?`
  String get statusVisibilityToThePublic {
    return Intl.message(
      'status visibility to the public?',
      name: 'statusVisibilityToThePublic',
      desc: '',
      args: [],
    );
  }

  /// `posts visibility to the public?`
  String get postsVisibilityToThePublic {
    return Intl.message(
      'posts visibility to the public?',
      name: 'postsVisibilityToThePublic',
      desc: '',
      args: [],
    );
  }

  /// `accept chats from public users?`
  String get acceptChatsFromPublicunknownUsers {
    return Intl.message(
      'accept chats from public users?',
      name: 'acceptChatsFromPublicunknownUsers',
      desc: '',
      args: [],
    );
  }

  /// `accept chats from non-linked users that are in your phone contacts?`
  String get acceptChatsFromNonlinkedUsersThatAreInYourPhone {
    return Intl.message(
      'accept chats from non-linked users that are in your phone contacts?',
      name: 'acceptChatsFromNonlinkedUsersThatAreInYourPhone',
      desc: '',
      args: [],
    );
  }

  /// `accept all marketing and 3rd party advertisements?`
  String get acceptAllMarketingAnd3rdPartyAdvertisements {
    return Intl.message(
      'accept all marketing and 3rd party advertisements?',
      name: 'acceptAllMarketingAnd3rdPartyAdvertisements',
      desc: '',
      args: [],
    );
  }

  /// `accept messages from public users?`
  String get acceptChatsmessagesFromPublicunknownUsers {
    return Intl.message(
      'accept messages from public users?',
      name: 'acceptChatsmessagesFromPublicunknownUsers',
      desc: '',
      args: [],
    );
  }

  /// `accept messages from users on your phone contact list?`
  String get acceptChatsmessagesFromUsersOnTheirPhoneContactList {
    return Intl.message(
      'accept messages from users on your phone contact list?',
      name: 'acceptChatsmessagesFromUsersOnTheirPhoneContactList',
      desc: '',
      args: [],
    );
  }

  /// `business information`
  String get businessInformation {
    return Intl.message(
      'business information',
      name: 'businessInformation',
      desc: '',
      args: [],
    );
  }

  /// `save`
  String get saveInformation {
    return Intl.message(
      'save',
      name: 'saveInformation',
      desc: '',
      args: [],
    );
  }

  /// `select primary business address on map`
  String get selectPrimaryBusinessAddressFromMap {
    return Intl.message(
      'select primary business address on map',
      name: 'selectPrimaryBusinessAddressFromMap',
      desc: '',
      args: [],
    );
  }

  /// `primary business address`
  String get primaryBusinessAddress {
    return Intl.message(
      'primary business address',
      name: 'primaryBusinessAddress',
      desc: '',
      args: [],
    );
  }

  /// `upload incorporation/registration/license document`
  String get uploadIncorporationregistrationlicenseDocument {
    return Intl.message(
      'upload incorporation/registration/license document',
      name: 'uploadIncorporationregistrationlicenseDocument',
      desc: '',
      args: [],
    );
  }

  /// `business license/registration number`
  String get businessLicenseregistrationNumber {
    return Intl.message(
      'business license/registration number',
      name: 'businessLicenseregistrationNumber',
      desc: '',
      args: [],
    );
  }

  /// `active account`
  String get titleActiveAccount {
    return Intl.message(
      'active account',
      name: 'titleActiveAccount',
      desc: '',
      args: [],
    );
  }

  /// `male`
  String get textMale {
    return Intl.message(
      'male',
      name: 'textMale',
      desc: '',
      args: [],
    );
  }

  /// `female`
  String get textFemale {
    return Intl.message(
      'female',
      name: 'textFemale',
      desc: '',
      args: [],
    );
  }

  /// `transgender`
  String get textTransgender {
    return Intl.message(
      'transgender',
      name: 'textTransgender',
      desc: '',
      args: [],
    );
  }

  /// `non-binary`
  String get textNonbinary {
    return Intl.message(
      'non-binary',
      name: 'textNonbinary',
      desc: '',
      args: [],
    );
  }

  /// `other`
  String get textOther {
    return Intl.message(
      'other',
      name: 'textOther',
      desc: '',
      args: [],
    );
  }

  /// `select gender`
  String get textSelectGender {
    return Intl.message(
      'select gender',
      name: 'textSelectGender',
      desc: '',
      args: [],
    );
  }

  /// `upload your selfie`
  String get titleUploadYourSelfie {
    return Intl.message(
      'upload your selfie',
      name: 'titleUploadYourSelfie',
      desc: '',
      args: [],
    );
  }

  /// `upload selfie`
  String get btnUploadSelfie {
    return Intl.message(
      'upload selfie',
      name: 'btnUploadSelfie',
      desc: '',
      args: [],
    );
  }

  /// `business trust settings`
  String get businessTrustSettings {
    return Intl.message(
      'business trust settings',
      name: 'businessTrustSettings',
      desc: '',
      args: [],
    );
  }

  /// `primary address`
  String get primaryAddress {
    return Intl.message(
      'primary address',
      name: 'primaryAddress',
      desc: '',
      args: [],
    );
  }

  /// `business permissions`
  String get businessPermissions {
    return Intl.message(
      'business permissions',
      name: 'businessPermissions',
      desc: '',
      args: [],
    );
  }

  /// `business locations are publicly visible`
  String get businessLocationsArePubliclyVisible {
    return Intl.message(
      'business locations are publicly visible',
      name: 'businessLocationsArePubliclyVisible',
      desc: '',
      args: [],
    );
  }

  /// `link requests`
  String get titleLinkRequests {
    return Intl.message(
      'link requests',
      name: 'titleLinkRequests',
      desc: '',
      args: [],
    );
  }

  /// `available`
  String get txtAvailable {
    return Intl.message(
      'available',
      name: 'txtAvailable',
      desc: '',
      args: [],
    );
  }

  /// `busy`
  String get txtBusy {
    return Intl.message(
      'busy',
      name: 'txtBusy',
      desc: '',
      args: [],
    );
  }

  /// `at school`
  String get txtAtSchool {
    return Intl.message(
      'at school',
      name: 'txtAtSchool',
      desc: '',
      args: [],
    );
  }

  /// `at the movies`
  String get txtAtTheMovies {
    return Intl.message(
      'at the movies',
      name: 'txtAtTheMovies',
      desc: '',
      args: [],
    );
  }

  /// `at work`
  String get txtAtWork {
    return Intl.message(
      'at work',
      name: 'txtAtWork',
      desc: '',
      args: [],
    );
  }

  /// `battery about to die`
  String get txtBatteryAboutToDie {
    return Intl.message(
      'battery about to die',
      name: 'txtBatteryAboutToDie',
      desc: '',
      args: [],
    );
  }

  /// `can't talk, beɘmz only`
  String get txtCantTalkBeemzOnly {
    return Intl.message(
      'can\'t talk, beɘmz only',
      name: 'txtCantTalkBeemzOnly',
      desc: '',
      args: [],
    );
  }

  /// `in a meeting`
  String get txtInAMeeting {
    return Intl.message(
      'in a meeting',
      name: 'txtInAMeeting',
      desc: '',
      args: [],
    );
  }

  /// `at the gym`
  String get txtAtTheGym {
    return Intl.message(
      'at the gym',
      name: 'txtAtTheGym',
      desc: '',
      args: [],
    );
  }

  /// `sleeping`
  String get txtSleeping {
    return Intl.message(
      'sleeping',
      name: 'txtSleeping',
      desc: '',
      args: [],
    );
  }

  /// `urgent calls only`
  String get txtUrgentCallsOnly {
    return Intl.message(
      'urgent calls only',
      name: 'txtUrgentCallsOnly',
      desc: '',
      args: [],
    );
  }

  /// `show on map`
  String get showOnMap {
    return Intl.message(
      'show on map',
      name: 'showOnMap',
      desc: '',
      args: [],
    );
  }

  /// `available`
  String get available {
    return Intl.message(
      'available',
      name: 'available',
      desc: '',
      args: [],
    );
  }

  /// `reason`
  String get reasonForUnavailable {
    return Intl.message(
      'reason',
      name: 'reasonForUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `select dates`
  String get selectDates {
    return Intl.message(
      'select dates',
      name: 'selectDates',
      desc: '',
      args: [],
    );
  }

  /// `employee trust level`
  String get employeeTrustLevel {
    return Intl.message(
      'employee trust level',
      name: 'employeeTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `select dates for deactivating your account`
  String get txtSelectDateForInactiveAccount {
    return Intl.message(
      'select dates for deactivating your account',
      name: 'txtSelectDateForInactiveAccount',
      desc: '',
      args: [],
    );
  }

  /// `employee requests`
  String get titleEmployeeRequest {
    return Intl.message(
      'employee requests',
      name: 'titleEmployeeRequest',
      desc: '',
      args: [],
    );
  }

  /// `primary account holder`
  String get txtPrimaryOwner {
    return Intl.message(
      'primary account holder',
      name: 'txtPrimaryOwner',
      desc: '',
      args: [],
    );
  }

  /// `pending`
  String get txtPending {
    return Intl.message(
      'pending',
      name: 'txtPending',
      desc: '',
      args: [],
    );
  }

  /// `endorsed`
  String get txtEndorsed {
    return Intl.message(
      'endorsed',
      name: 'txtEndorsed',
      desc: '',
      args: [],
    );
  }

  /// `employee`
  String get tabBeemzEmployee {
    return Intl.message(
      'employee',
      name: 'tabBeemzEmployee',
      desc: '',
      args: [],
    );
  }

  /// `invite employee`
  String get tabInviteEmployees {
    return Intl.message(
      'invite employee',
      name: 'tabInviteEmployees',
      desc: '',
      args: [],
    );
  }

  /// `no employee found`
  String get noBeemzEmployeeFound {
    return Intl.message(
      'no employee found',
      name: 'noBeemzEmployeeFound',
      desc: '',
      args: [],
    );
  }

  /// `no employee found`
  String get noInviteEmployeeFound {
    return Intl.message(
      'no employee found',
      name: 'noInviteEmployeeFound',
      desc: '',
      args: [],
    );
  }

  /// `rejected`
  String get txtRejected {
    return Intl.message(
      'rejected',
      name: 'txtRejected',
      desc: '',
      args: [],
    );
  }

  /// `1 km`
  String get filter1km {
    return Intl.message(
      '1 km',
      name: 'filter1km',
      desc: '',
      args: [],
    );
  }

  /// `3 km`
  String get filter3km {
    return Intl.message(
      '3 km',
      name: 'filter3km',
      desc: '',
      args: [],
    );
  }

  /// `5 km`
  String get filter5km {
    return Intl.message(
      '5 km',
      name: 'filter5km',
      desc: '',
      args: [],
    );
  }

  /// `10 km`
  String get filter10km {
    return Intl.message(
      '10 km',
      name: 'filter10km',
      desc: '',
      args: [],
    );
  }

  /// `30 km`
  String get filter30km {
    return Intl.message(
      '30 km',
      name: 'filter30km',
      desc: '',
      args: [],
    );
  }

  /// `custom distance`
  String get filterCustomDistance {
    return Intl.message(
      'custom distance',
      name: 'filterCustomDistance',
      desc: '',
      args: [],
    );
  }

  /// `open`
  String get statusOpen {
    return Intl.message(
      'open',
      name: 'statusOpen',
      desc: '',
      args: [],
    );
  }

  /// `close`
  String get statusClose {
    return Intl.message(
      'close',
      name: 'statusClose',
      desc: '',
      args: [],
    );
  }

  /// `custom`
  String get statusCustom {
    return Intl.message(
      'custom',
      name: 'statusCustom',
      desc: '',
      args: [],
    );
  }

  /// `business status`
  String get titleBusinessStatus {
    return Intl.message(
      'business status',
      name: 'titleBusinessStatus',
      desc: '',
      args: [],
    );
  }

  /// `business profile`
  String get titleBusinessProfile {
    return Intl.message(
      'business profile',
      name: 'titleBusinessProfile',
      desc: '',
      args: [],
    );
  }

  /// `create business`
  String get titleCreateBusiness {
    return Intl.message(
      'create business',
      name: 'titleCreateBusiness',
      desc: '',
      args: [],
    );
  }

  /// `personal profile`
  String get titlePersonalProfile {
    return Intl.message(
      'personal profile',
      name: 'titlePersonalProfile',
      desc: '',
      args: [],
    );
  }

  /// `chats`
  String get titleChats {
    return Intl.message(
      'chats',
      name: 'titleChats',
      desc: '',
      args: [],
    );
  }

  /// `track & trace`
  String get titleTrackTrace {
    return Intl.message(
      'track & trace',
      name: 'titleTrackTrace',
      desc: '',
      args: [],
    );
  }

  /// `track requests`
  String get titleTrackRequests {
    return Intl.message(
      'track requests',
      name: 'titleTrackRequests',
      desc: '',
      args: [],
    );
  }

  /// `tracking enabled`
  String get titleTrackingEnabled {
    return Intl.message(
      'tracking enabled',
      name: 'titleTrackingEnabled',
      desc: '',
      args: [],
    );
  }

  /// `socials`
  String get titleSocials {
    return Intl.message(
      'socials',
      name: 'titleSocials',
      desc: '',
      args: [],
    );
  }

  /// `events`
  String get titleEvents {
    return Intl.message(
      'events',
      name: 'titleEvents',
      desc: '',
      args: [],
    );
  }

  /// `ride share`
  String get titleRideShare {
    return Intl.message(
      'ride share',
      name: 'titleRideShare',
      desc: '',
      args: [],
    );
  }

  /// `looking for a ride`
  String get titleLookingForARide {
    return Intl.message(
      'looking for a ride',
      name: 'titleLookingForARide',
      desc: '',
      args: [],
    );
  }

  /// `offering a ride`
  String get titleOfferingARide {
    return Intl.message(
      'offering a ride',
      name: 'titleOfferingARide',
      desc: '',
      args: [],
    );
  }

  /// `saved trips`
  String get titleSavedTrips {
    return Intl.message(
      'saved trips',
      name: 'titleSavedTrips',
      desc: '',
      args: [],
    );
  }

  /// `saved rides`
  String get titleSavedRides {
    return Intl.message(
      'saved rides',
      name: 'titleSavedRides',
      desc: '',
      args: [],
    );
  }

  /// `matched rides requests`
  String get titleMatchedRidesRequests {
    return Intl.message(
      'matched rides requests',
      name: 'titleMatchedRidesRequests',
      desc: '',
      args: [],
    );
  }

  /// `posted trips`
  String get titlePostedTrips {
    return Intl.message(
      'posted trips',
      name: 'titlePostedTrips',
      desc: '',
      args: [],
    );
  }

  /// `ride history`
  String get titleRideHistory {
    return Intl.message(
      'ride history',
      name: 'titleRideHistory',
      desc: '',
      args: [],
    );
  }

  /// `validate as a driver`
  String get titleValidateAsADriver {
    return Intl.message(
      'validate as a driver',
      name: 'titleValidateAsADriver',
      desc: '',
      args: [],
    );
  }

  /// `notifications`
  String get titleNotifications {
    return Intl.message(
      'notifications',
      name: 'titleNotifications',
      desc: '',
      args: [],
    );
  }

  /// `report an issue`
  String get titleReportAnIssue {
    return Intl.message(
      'report an issue',
      name: 'titleReportAnIssue',
      desc: '',
      args: [],
    );
  }

  /// `fast marketing`
  String get titleFastMarketing {
    return Intl.message(
      'fast marketing',
      name: 'titleFastMarketing',
      desc: '',
      args: [],
    );
  }

  /// `app info`
  String get titleAppSettings {
    return Intl.message(
      'app info',
      name: 'titleAppSettings',
      desc: '',
      args: [],
    );
  }

  /// `updates`
  String get titleUpdates {
    return Intl.message(
      'updates',
      name: 'titleUpdates',
      desc: '',
      args: [],
    );
  }

  /// `version`
  String get titleVersion {
    return Intl.message(
      'version',
      name: 'titleVersion',
      desc: '',
      args: [],
    );
  }

  /// `business linked list`
  String get titleBusinessLinkedList {
    return Intl.message(
      'business linked list',
      name: 'titleBusinessLinkedList',
      desc: '',
      args: [],
    );
  }

  /// `business requests`
  String get titleBusinessRequests {
    return Intl.message(
      'business requests',
      name: 'titleBusinessRequests',
      desc: '',
      args: [],
    );
  }

  /// `personal menu`
  String get titlePersonalMenu {
    return Intl.message(
      'personal menu',
      name: 'titlePersonalMenu',
      desc: '',
      args: [],
    );
  }

  /// `business menu`
  String get titleBusinessMenu {
    return Intl.message(
      'business menu',
      name: 'titleBusinessMenu',
      desc: '',
      args: [],
    );
  }

  /// `change email address`
  String get titleChangeEmailAddress {
    return Intl.message(
      'change email address',
      name: 'titleChangeEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `change mobile number`
  String get titleChangeMobileNumber {
    return Intl.message(
      'change mobile number',
      name: 'titleChangeMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `get otp`
  String get btnGetOtp {
    return Intl.message(
      'get otp',
      name: 'btnGetOtp',
      desc: '',
      args: [],
    );
  }

  /// `enter new mobile number`
  String get hintEnterNewMobileNumber {
    return Intl.message(
      'enter new mobile number',
      name: 'hintEnterNewMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `enter new email address`
  String get hintEnterNewEmailAddress {
    return Intl.message(
      'enter new email address',
      name: 'hintEnterNewEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `enter otp sent`
  String get descOtpSent {
    return Intl.message(
      'enter otp sent',
      name: 'descOtpSent',
      desc: '',
      args: [],
    );
  }

  /// `enter otp sent`
  String get descOtpSentMobile {
    return Intl.message(
      'enter otp sent',
      name: 'descOtpSentMobile',
      desc: '',
      args: [],
    );
  }

  /// `version {versionNumber}`
  String versionNumber(Object versionNumber) {
    return Intl.message(
      'version $versionNumber',
      name: 'versionNumber',
      desc: '',
      args: [versionNumber],
    );
  }

  /// `update address`
  String get updateAddress {
    return Intl.message(
      'update address',
      name: 'updateAddress',
      desc: '',
      args: [],
    );
  }

  /// `select business location`
  String get selectBusinessLocation {
    return Intl.message(
      'select business location',
      name: 'selectBusinessLocation',
      desc: '',
      args: [],
    );
  }

  /// `otp sent to registered mobile number`
  String get descChangeNameWithMobile {
    return Intl.message(
      'otp sent to registered mobile number',
      name: 'descChangeNameWithMobile',
      desc: '',
      args: [],
    );
  }

  /// `otp sent to registered email address`
  String get descChangeNameWithEmail {
    return Intl.message(
      'otp sent to registered email address',
      name: 'descChangeNameWithEmail',
      desc: '',
      args: [],
    );
  }

  /// `employee availability`
  String get employeeAvailability {
    return Intl.message(
      'employee availability',
      name: 'employeeAvailability',
      desc: '',
      args: [],
    );
  }

  /// `employee availability`
  String get titleEmployeeAvailability {
    return Intl.message(
      'employee availability',
      name: 'titleEmployeeAvailability',
      desc: '',
      args: [],
    );
  }

  /// `no list found`
  String get noEmployeeRequestListFound {
    return Intl.message(
      'no list found',
      name: 'noEmployeeRequestListFound',
      desc: '',
      args: [],
    );
  }

  /// `send`
  String get btnSend {
    return Intl.message(
      'send',
      name: 'btnSend',
      desc: '',
      args: [],
    );
  }

  /// `input reason`
  String get titleWriteToReason {
    return Intl.message(
      'input reason',
      name: 'titleWriteToReason',
      desc: '',
      args: [],
    );
  }

  /// `reject request`
  String get titleRequestReject {
    return Intl.message(
      'reject request',
      name: 'titleRequestReject',
      desc: '',
      args: [],
    );
  }

  /// `change full name`
  String get titleChangeFullName {
    return Intl.message(
      'change full name',
      name: 'titleChangeFullName',
      desc: '',
      args: [],
    );
  }

  /// `change business name`
  String get titleChangeBusinessName {
    return Intl.message(
      'change business name',
      name: 'titleChangeBusinessName',
      desc: '',
      args: [],
    );
  }

  /// `verify mobile and email`
  String get titleVerifyMobileAndEmail {
    return Intl.message(
      'verify mobile and email',
      name: 'titleVerifyMobileAndEmail',
      desc: '',
      args: [],
    );
  }

  /// `verify mobile`
  String get btnVerifyMobile {
    return Intl.message(
      'verify mobile',
      name: 'btnVerifyMobile',
      desc: '',
      args: [],
    );
  }

  /// `verify email`
  String get btnVerifyEmail {
    return Intl.message(
      'verify email',
      name: 'btnVerifyEmail',
      desc: '',
      args: [],
    );
  }

  /// `enter otp sent to {mobileEmail}`
  String enterSentOtp(Object mobileEmail) {
    return Intl.message(
      'enter otp sent to $mobileEmail',
      name: 'enterSentOtp',
      desc: '',
      args: [mobileEmail],
    );
  }

  /// `verify mobile`
  String get titleVerifyMobile {
    return Intl.message(
      'verify mobile',
      name: 'titleVerifyMobile',
      desc: '',
      args: [],
    );
  }

  /// `verify email`
  String get titleVerifyEmail {
    return Intl.message(
      'verify email',
      name: 'titleVerifyEmail',
      desc: '',
      args: [],
    );
  }

  /// `date of birth`
  String get titleDateOfBirth {
    return Intl.message(
      'date of birth',
      name: 'titleDateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `bulk upload`
  String get btnBulkUpload {
    return Intl.message(
      'bulk upload',
      name: 'btnBulkUpload',
      desc: '',
      args: [],
    );
  }

  /// `add bulk address`
  String get titleAddBulkAddress {
    return Intl.message(
      'add bulk address',
      name: 'titleAddBulkAddress',
      desc: '',
      args: [],
    );
  }

  /// `verify email or mobile`
  String get titleVerifyEmailOrMobile {
    return Intl.message(
      'verify email or mobile',
      name: 'titleVerifyEmailOrMobile',
      desc: '',
      args: [],
    );
  }

  /// `please verify email or mobile to change your business name`
  String get descBusinessNameChange {
    return Intl.message(
      'please verify email or mobile to change your business name',
      name: 'descBusinessNameChange',
      desc: '',
      args: [],
    );
  }

  /// `your business mobile number is not verified. please verify now`
  String get numberIsNotVerify {
    return Intl.message(
      'your business mobile number is not verified. please verify now',
      name: 'numberIsNotVerify',
      desc: '',
      args: [],
    );
  }

  /// `your email address is not verified. please verify now`
  String get emailAddressIsNotVerify {
    return Intl.message(
      'your email address is not verified. please verify now',
      name: 'emailAddressIsNotVerify',
      desc: '',
      args: [],
    );
  }

  /// `verify now`
  String get btnVerifyNow {
    return Intl.message(
      'verify now',
      name: 'btnVerifyNow',
      desc: '',
      args: [],
    );
  }

  /// `your business email address and mobile is not verified`
  String get descCreateBusinessVerify {
    return Intl.message(
      'your business email address and mobile is not verified',
      name: 'descCreateBusinessVerify',
      desc: '',
      args: [],
    );
  }

  /// `loading contacts, this may take a minute`
  String get descLoadingContacts {
    return Intl.message(
      'loading contacts, this may take a minute',
      name: 'descLoadingContacts',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to download the demo file?`
  String get areYouSureYouWantToDownloadDemoFile {
    return Intl.message(
      'are you sure you want to download the demo file?',
      name: 'areYouSureYouWantToDownloadDemoFile',
      desc: '',
      args: [],
    );
  }

  /// `please download demo file`
  String get pleaseDownloadDemoFile {
    return Intl.message(
      'please download demo file',
      name: 'pleaseDownloadDemoFile',
      desc: '',
      args: [],
    );
  }

  /// `verify parent/guardian email`
  String get titleVerifyParentEmailAddress {
    return Intl.message(
      'verify parent/guardian email',
      name: 'titleVerifyParentEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `verify parent/guardian mobile`
  String get titleVerifyParentMobileNumber {
    return Intl.message(
      'verify parent/guardian mobile',
      name: 'titleVerifyParentMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `parent/guardian mobile or email`
  String get titleParentMobileOrEmail {
    return Intl.message(
      'parent/guardian mobile or email',
      name: 'titleParentMobileOrEmail',
      desc: '',
      args: [],
    );
  }

  /// `parent/guardian data`
  String get titleParentData {
    return Intl.message(
      'parent/guardian data',
      name: 'titleParentData',
      desc: '',
      args: [],
    );
  }

  /// `verify parent/guardian`
  String get titleVerifyParentEmailOrMobile {
    return Intl.message(
      'verify parent/guardian',
      name: 'titleVerifyParentEmailOrMobile',
      desc: '',
      args: [],
    );
  }

  /// `please verify your identity by obatining your parent/guardians endorsement. follow the steps below`
  String get descParentGuadianIdentity {
    return Intl.message(
      'please verify your identity by obatining your parent/guardians endorsement. follow the steps below',
      name: 'descParentGuadianIdentity',
      desc: '',
      args: [],
    );
  }

  /// `offline`
  String get offline {
    return Intl.message(
      'offline',
      name: 'offline',
      desc: '',
      args: [],
    );
  }

  /// `no information available`
  String get noInformationAvailable {
    return Intl.message(
      'no information available',
      name: 'noInformationAvailable',
      desc: '',
      args: [],
    );
  }

  /// `gender`
  String get titleGender {
    return Intl.message(
      'gender',
      name: 'titleGender',
      desc: '',
      args: [],
    );
  }

  /// `not provided`
  String get notProvided {
    return Intl.message(
      'not provided',
      name: 'notProvided',
      desc: '',
      args: [],
    );
  }

  /// `search all`
  String get titleSearchAllUser {
    return Intl.message(
      'search all',
      name: 'titleSearchAllUser',
      desc: '',
      args: [],
    );
  }

  /// `global user search`
  String get titleGlobalUserSearch {
    return Intl.message(
      'global user search',
      name: 'titleGlobalUserSearch',
      desc: '',
      args: [],
    );
  }

  /// `search user`
  String get searchUser {
    return Intl.message(
      'search user',
      name: 'searchUser',
      desc: '',
      args: [],
    );
  }

  /// `no data found`
  String get noDataFound {
    return Intl.message(
      'no data found',
      name: 'noDataFound',
      desc: '',
      args: [],
    );
  }

  /// `requested`
  String get requested {
    return Intl.message(
      'requested',
      name: 'requested',
      desc: '',
      args: [],
    );
  }

  /// `add`
  String get btnAdd {
    return Intl.message(
      'add',
      name: 'btnAdd',
      desc: '',
      args: [],
    );
  }

  /// `added`
  String get btnAdded {
    return Intl.message(
      'added',
      name: 'btnAdded',
      desc: '',
      args: [],
    );
  }

  /// `business contacts`
  String get titleBusinessContacts {
    return Intl.message(
      'business contacts',
      name: 'titleBusinessContacts',
      desc: '',
      args: [],
    );
  }

  /// `global search`
  String get btnGlobalSearch {
    return Intl.message(
      'global search',
      name: 'btnGlobalSearch',
      desc: '',
      args: [],
    );
  }

  /// `create event`
  String get createEvent {
    return Intl.message(
      'create event',
      name: 'createEvent',
      desc: '',
      args: [],
    );
  }

  /// `event image/video`
  String get eventImageVideo {
    return Intl.message(
      'event image/video',
      name: 'eventImageVideo',
      desc: '',
      args: [],
    );
  }

  /// `upload photo`
  String get eventUploadPhoto {
    return Intl.message(
      'upload photo',
      name: 'eventUploadPhoto',
      desc: '',
      args: [],
    );
  }

  /// `event name`
  String get eventName {
    return Intl.message(
      'event name',
      name: 'eventName',
      desc: '',
      args: [],
    );
  }

  /// `event description`
  String get eventDesc {
    return Intl.message(
      'event description',
      name: 'eventDesc',
      desc: '',
      args: [],
    );
  }

  /// `event location`
  String get eventLocation {
    return Intl.message(
      'event location',
      name: 'eventLocation',
      desc: '',
      args: [],
    );
  }

  /// `event date`
  String get eventDate {
    return Intl.message(
      'event date',
      name: 'eventDate',
      desc: '',
      args: [],
    );
  }

  /// `event time`
  String get eventTime {
    return Intl.message(
      'event time',
      name: 'eventTime',
      desc: '',
      args: [],
    );
  }

  /// `duration (approx)`
  String get duration {
    return Intl.message(
      'duration (approx)',
      name: 'duration',
      desc: '',
      args: [],
    );
  }

  /// `private event`
  String get privateEvent {
    return Intl.message(
      'private event',
      name: 'privateEvent',
      desc: '',
      args: [],
    );
  }

  /// `event history`
  String get eventHistory {
    return Intl.message(
      'event history',
      name: 'eventHistory',
      desc: '',
      args: [],
    );
  }

  /// `upcoming`
  String get upcoming {
    return Intl.message(
      'upcoming',
      name: 'upcoming',
      desc: '',
      args: [],
    );
  }

  /// `posted`
  String get posted {
    return Intl.message(
      'posted',
      name: 'posted',
      desc: '',
      args: [],
    );
  }

  /// `cancelled`
  String get cancelled {
    return Intl.message(
      'cancelled',
      name: 'cancelled',
      desc: '',
      args: [],
    );
  }

  /// `event detail`
  String get eventDetail {
    return Intl.message(
      'event detail',
      name: 'eventDetail',
      desc: '',
      args: [],
    );
  }

  /// `direction`
  String get direction {
    return Intl.message(
      'direction',
      name: 'direction',
      desc: '',
      args: [],
    );
  }

  /// `area`
  String get area {
    return Intl.message(
      'area',
      name: 'area',
      desc: '',
      args: [],
    );
  }

  /// `full address`
  String get fullAddress {
    return Intl.message(
      'full address',
      name: 'fullAddress',
      desc: '',
      args: [],
    );
  }

  /// `created by`
  String get createdBy {
    return Intl.message(
      'created by',
      name: 'createdBy',
      desc: '',
      args: [],
    );
  }

  /// `name surname`
  String get nameSurname {
    return Intl.message(
      'name surname',
      name: 'nameSurname',
      desc: '',
      args: [],
    );
  }

  /// `Maiden Voyager Destival 2022`
  String get maidenVoyagerDestival {
    return Intl.message(
      'Maiden Voyager Destival 2022',
      name: 'maidenVoyagerDestival',
      desc: '',
      args: [],
    );
  }

  /// `read more`
  String get readMore {
    return Intl.message(
      'read more',
      name: 'readMore',
      desc: '',
      args: [],
    );
  }

  /// `ride`
  String get btnRide {
    return Intl.message(
      'ride',
      name: 'btnRide',
      desc: '',
      args: [],
    );
  }

  /// `cancel this event`
  String get btnCancelEvent {
    return Intl.message(
      'cancel this event',
      name: 'btnCancelEvent',
      desc: '',
      args: [],
    );
  }

  /// `less`
  String get less {
    return Intl.message(
      'less',
      name: 'less',
      desc: '',
      args: [],
    );
  }

  /// `reason for cancellation`
  String get reasonForCancellation {
    return Intl.message(
      'reason for cancellation',
      name: 'reasonForCancellation',
      desc: '',
      args: [],
    );
  }

  /// `write reason here`
  String get writeReason {
    return Intl.message(
      'write reason here',
      name: 'writeReason',
      desc: '',
      args: [],
    );
  }

  /// `cancel event`
  String get cancelEvent {
    return Intl.message(
      'cancel event',
      name: 'cancelEvent',
      desc: '',
      args: [],
    );
  }

  /// `go to events`
  String get btnGoToEvent {
    return Intl.message(
      'go to events',
      name: 'btnGoToEvent',
      desc: '',
      args: [],
    );
  }

  /// `your event on “27 august” at “2:00 am” on 18 august is cancelled successfully..`
  String get eventCancelledSuccessfully {
    return Intl.message(
      'your event on “27 august” at “2:00 am” on 18 august is cancelled successfully..',
      name: 'eventCancelledSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `event cancelled`
  String get eventCancelled {
    return Intl.message(
      'event cancelled',
      name: 'eventCancelled',
      desc: '',
      args: [],
    );
  }

  /// `event created`
  String get eventCreated {
    return Intl.message(
      'event created',
      name: 'eventCreated',
      desc: '',
      args: [],
    );
  }

  /// `your event on “27 august” at “2:00 am” on 18 august is created successfully..`
  String get eventCreatedSuccessFully {
    return Intl.message(
      'your event on “27 august” at “2:00 am” on 18 august is created successfully..',
      name: 'eventCreatedSuccessFully',
      desc: '',
      args: [],
    );
  }

  /// `invite people`
  String get invitePeople {
    return Intl.message(
      'invite people',
      name: 'invitePeople',
      desc: '',
      args: [],
    );
  }

  /// `go to home`
  String get goToHome {
    return Intl.message(
      'go to home',
      name: 'goToHome',
      desc: '',
      args: [],
    );
  }

  /// `main image`
  String get mainImage {
    return Intl.message(
      'main image',
      name: 'mainImage',
      desc: '',
      args: [],
    );
  }

  /// `done`
  String get btnDone {
    return Intl.message(
      'done',
      name: 'btnDone',
      desc: '',
      args: [],
    );
  }

  /// `select main cover image for event`
  String get selectMainImageForEvent {
    return Intl.message(
      'select main cover image for event',
      name: 'selectMainImageForEvent',
      desc: '',
      args: [],
    );
  }

  /// `finish`
  String get btnFinish {
    return Intl.message(
      'finish',
      name: 'btnFinish',
      desc: '',
      args: [],
    );
  }

  /// `invited`
  String get invited {
    return Intl.message(
      'invited',
      name: 'invited',
      desc: '',
      args: [],
    );
  }

  /// `reason`
  String get reason {
    return Intl.message(
      'reason',
      name: 'reason',
      desc: '',
      args: [],
    );
  }

  /// `area Range`
  String get areaRange {
    return Intl.message(
      'area Range',
      name: 'areaRange',
      desc: '',
      args: [],
    );
  }

  /// `date Range`
  String get dateRange {
    return Intl.message(
      'date Range',
      name: 'dateRange',
      desc: '',
      args: [],
    );
  }

  /// `start date - end date`
  String get startDateEndDate {
    return Intl.message(
      'start date - end date',
      name: 'startDateEndDate',
      desc: '',
      args: [],
    );
  }

  /// `event type`
  String get eventType {
    return Intl.message(
      'event type',
      name: 'eventType',
      desc: '',
      args: [],
    );
  }

  /// `please select event image`
  String get pleaseSelectEventImage {
    return Intl.message(
      'please select event image',
      name: 'pleaseSelectEventImage',
      desc: '',
      args: [],
    );
  }

  /// `please select event date`
  String get enterTheEventDate {
    return Intl.message(
      'please select event date',
      name: 'enterTheEventDate',
      desc: '',
      args: [],
    );
  }

  /// `enter the event end date`
  String get enterTheEventEndDate {
    return Intl.message(
      'enter the event end date',
      name: 'enterTheEventEndDate',
      desc: '',
      args: [],
    );
  }

  /// `please select event time`
  String get enterTheEventTime {
    return Intl.message(
      'please select event time',
      name: 'enterTheEventTime',
      desc: '',
      args: [],
    );
  }

  /// `end date`
  String get endDate {
    return Intl.message(
      'end date',
      name: 'endDate',
      desc: '',
      args: [],
    );
  }

  /// `start date`
  String get startDate {
    return Intl.message(
      'start date',
      name: 'startDate',
      desc: '',
      args: [],
    );
  }

  /// `start time`
  String get startTime {
    return Intl.message(
      'start time',
      name: 'startTime',
      desc: '',
      args: [],
    );
  }

  /// `my event`
  String get myEvent {
    return Intl.message(
      'my event',
      name: 'myEvent',
      desc: '',
      args: [],
    );
  }

  /// `add contact`
  String get titleAddContact {
    return Intl.message(
      'add contact',
      name: 'titleAddContact',
      desc: '',
      args: [],
    );
  }

  /// `add contacts directly to your phone and link with them`
  String get descAddCotact {
    return Intl.message(
      'add contacts directly to your phone and link with them',
      name: 'descAddCotact',
      desc: '',
      args: [],
    );
  }

  /// `user name`
  String get labelUserName {
    return Intl.message(
      'user name',
      name: 'labelUserName',
      desc: '',
      args: [],
    );
  }

  /// `select status`
  String get titleSelectStatus {
    return Intl.message(
      'select status',
      name: 'titleSelectStatus',
      desc: '',
      args: [],
    );
  }

  /// `phone contacts`
  String get tabPhoneContacts {
    return Intl.message(
      'phone contacts',
      name: 'tabPhoneContacts',
      desc: '',
      args: [],
    );
  }

  /// `link list`
  String get tabLinkList {
    return Intl.message(
      'link list',
      name: 'tabLinkList',
      desc: '',
      args: [],
    );
  }

  /// `reference`
  String get ststuaReference {
    return Intl.message(
      'reference',
      name: 'ststuaReference',
      desc: '',
      args: [],
    );
  }

  /// `select gender and date of birth for id verification`
  String get descIdVerification {
    return Intl.message(
      'select gender and date of birth for id verification',
      name: 'descIdVerification',
      desc: '',
      args: [],
    );
  }

  /// `select at least 3 references for your trust level`
  String get descReferences {
    return Intl.message(
      'select at least 3 references for your trust level',
      name: 'descReferences',
      desc: '',
      args: [],
    );
  }

  /// `please select category`
  String get pleaseSelectCategory {
    return Intl.message(
      'please select category',
      name: 'pleaseSelectCategory',
      desc: '',
      args: [],
    );
  }

  /// `please select location on map`
  String get pleaseSelectLocationOnMap {
    return Intl.message(
      'please select location on map',
      name: 'pleaseSelectLocationOnMap',
      desc: '',
      args: [],
    );
  }

  /// `please select gender`
  String get pleaseSelectGender {
    return Intl.message(
      'please select gender',
      name: 'pleaseSelectGender',
      desc: '',
      args: [],
    );
  }

  /// `please select date of birth`
  String get pleaseSelectDateOfBirth {
    return Intl.message(
      'please select date of birth',
      name: 'pleaseSelectDateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `please enter your id number`
  String get pleaseEnterDocumentsIdNumber {
    return Intl.message(
      'please enter your id number',
      name: 'pleaseEnterDocumentsIdNumber',
      desc: '',
      args: [],
    );
  }

  /// `please upload your id document which contains your image`
  String get pleaseSelectDocumentsPicture {
    return Intl.message(
      'please upload your id document which contains your image',
      name: 'pleaseSelectDocumentsPicture',
      desc: '',
      args: [],
    );
  }

  /// `document type`
  String get labelDocumentType {
    return Intl.message(
      'document type',
      name: 'labelDocumentType',
      desc: '',
      args: [],
    );
  }

  /// `please enter document type`
  String get pleaseEnterDocumentType {
    return Intl.message(
      'please enter document type',
      name: 'pleaseEnterDocumentType',
      desc: '',
      args: [],
    );
  }

  /// `document name`
  String get labelDocumentName {
    return Intl.message(
      'document name',
      name: 'labelDocumentName',
      desc: '',
      args: [],
    );
  }

  /// `please enter document name`
  String get pleaseEnterDocumentName {
    return Intl.message(
      'please enter document name',
      name: 'pleaseEnterDocumentName',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to logout?`
  String get areYouSureYouWantToLogout {
    return Intl.message(
      'are you sure you want to logout?',
      name: 'areYouSureYouWantToLogout',
      desc: '',
      args: [],
    );
  }

  /// `please select at least 1 user`
  String get pleaseSelectAtLeast1User {
    return Intl.message(
      'please select at least 1 user',
      name: 'pleaseSelectAtLeast1User',
      desc: '',
      args: [],
    );
  }

  /// `unlink`
  String get btnUnlink {
    return Intl.message(
      'unlink',
      name: 'btnUnlink',
      desc: '',
      args: [],
    );
  }

  /// `unavailable`
  String get statusUnavailable {
    return Intl.message(
      'unavailable',
      name: 'statusUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `business updated successfully`
  String get businessUpdatedSuccessfully {
    return Intl.message(
      'business updated successfully',
      name: 'businessUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `business created successfully`
  String get businessCreatedSuccessfully {
    return Intl.message(
      'business created successfully',
      name: 'businessCreatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `business document`
  String get titleBusinessDocument {
    return Intl.message(
      'business document',
      name: 'titleBusinessDocument',
      desc: '',
      args: [],
    );
  }

  /// `business validation`
  String get titleBusinessValidation {
    return Intl.message(
      'business validation',
      name: 'titleBusinessValidation',
      desc: '',
      args: [],
    );
  }

  /// `business employee`
  String get titleBusinessEmployee {
    return Intl.message(
      'business employee',
      name: 'titleBusinessEmployee',
      desc: '',
      args: [],
    );
  }

  /// `unavailability request`
  String get titleUunavailableRequest {
    return Intl.message(
      'unavailability request',
      name: 'titleUunavailableRequest',
      desc: '',
      args: [],
    );
  }

  /// `edit employee`
  String get titleEditEmployee {
    return Intl.message(
      'edit employee',
      name: 'titleEditEmployee',
      desc: '',
      args: [],
    );
  }

  /// `accepted`
  String get txtAccepted {
    return Intl.message(
      'accepted',
      name: 'txtAccepted',
      desc: '',
      args: [],
    );
  }

  /// `event image/video`
  String get eventImagevideo {
    return Intl.message(
      'event image/video',
      name: 'eventImagevideo',
      desc: '',
      args: [],
    );
  }

  /// `linked with`
  String get titleLinkedWith {
    return Intl.message(
      'linked with',
      name: 'titleLinkedWith',
      desc: '',
      args: [],
    );
  }

  /// `my tracking`
  String get titleMyTracking {
    return Intl.message(
      'my tracking',
      name: 'titleMyTracking',
      desc: '',
      args: [],
    );
  }

  /// `parent/guardian request`
  String get parentguardianRequest {
    return Intl.message(
      'parent/guardian request',
      name: 'parentguardianRequest',
      desc: '',
      args: [],
    );
  }

  /// `all business activity`
  String get allBusinessActivity {
    return Intl.message(
      'all business activity',
      name: 'allBusinessActivity',
      desc: '',
      args: [],
    );
  }

  /// `display employee designation on profile view?`
  String get displayEmployerDesignationOnProfileView {
    return Intl.message(
      'display employee designation on profile view?',
      name: 'displayEmployerDesignationOnProfileView',
      desc: '',
      args: [],
    );
  }

  /// `update event`
  String get updateEvent {
    return Intl.message(
      'update event',
      name: 'updateEvent',
      desc: '',
      args: [],
    );
  }

  /// `update`
  String get update {
    return Intl.message(
      'update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `business locations`
  String get businessLocations {
    return Intl.message(
      'business locations',
      name: 'businessLocations',
      desc: '',
      args: [],
    );
  }

  /// `parent / guardian confirmation`
  String get parentConfirmation {
    return Intl.message(
      'parent / guardian confirmation',
      name: 'parentConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `delete`
  String get delete {
    return Intl.message(
      'delete',
      name: 'delete',
      desc: '',
      args: [],
    );
  }

  /// `delete tracking`
  String get titleDeleteTracking {
    return Intl.message(
      'delete tracking',
      name: 'titleDeleteTracking',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to remove the tracked user?`
  String get areYouSureYouWantToDeleteTracking {
    return Intl.message(
      'are you sure you want to remove the tracked user?',
      name: 'areYouSureYouWantToDeleteTracking',
      desc: '',
      args: [],
    );
  }

  /// `assign an employee`
  String get titleAssignAnEmployee {
    return Intl.message(
      'assign an employee',
      name: 'titleAssignAnEmployee',
      desc: '',
      args: [],
    );
  }

  /// `select new contact`
  String get titleSelectNewContact {
    return Intl.message(
      'select new contact',
      name: 'titleSelectNewContact',
      desc: '',
      args: [],
    );
  }

  /// `refresh`
  String get menuRefresh {
    return Intl.message(
      'refresh',
      name: 'menuRefresh',
      desc: '',
      args: [],
    );
  }

  /// `create group`
  String get menuCreateGroup {
    return Intl.message(
      'create group',
      name: 'menuCreateGroup',
      desc: '',
      args: [],
    );
  }

  /// `add contact`
  String get menuAddContact {
    return Intl.message(
      'add contact',
      name: 'menuAddContact',
      desc: '',
      args: [],
    );
  }

  /// `you have reached the references limit`
  String get youHaveAlreadyReachTheLimitOfReferences {
    return Intl.message(
      'you have reached the references limit',
      name: 'youHaveAlreadyReachTheLimitOfReferences',
      desc: '',
      args: [],
    );
  }

  /// `delete references`
  String get titleDeleteReferences {
    return Intl.message(
      'delete references',
      name: 'titleDeleteReferences',
      desc: '',
      args: [],
    );
  }

  /// `notifications`
  String get notifications {
    return Intl.message(
      'notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `notification`
  String get notification {
    return Intl.message(
      'notification',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to delete this reference?`
  String get areYouSureYouWantToDeleteReferences {
    return Intl.message(
      'are you sure you want to delete this reference?',
      name: 'areYouSureYouWantToDeleteReferences',
      desc: '',
      args: [],
    );
  }

  /// `please enter description`
  String get pleaseEnterDescription {
    return Intl.message(
      'please enter description',
      name: 'pleaseEnterDescription',
      desc: '',
      args: [],
    );
  }

  /// `please enable location permissions to use the function`
  String get yourLocationPermissionIsDisabled {
    return Intl.message(
      'please enable location permissions to use the function',
      name: 'yourLocationPermissionIsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `branch`
  String get branch {
    return Intl.message(
      'branch',
      name: 'branch',
      desc: '',
      args: [],
    );
  }

  /// `subject`
  String get subject {
    return Intl.message(
      'subject',
      name: 'subject',
      desc: '',
      args: [],
    );
  }

  /// `please enter subject`
  String get pleaseEnterSubject {
    return Intl.message(
      'please enter subject',
      name: 'pleaseEnterSubject',
      desc: '',
      args: [],
    );
  }

  /// `please enter designation`
  String get pleaseEnterDesignation {
    return Intl.message(
      'please enter designation',
      name: 'pleaseEnterDesignation',
      desc: '',
      args: [],
    );
  }

  /// `no event found`
  String get noEventFound {
    return Intl.message(
      'no event found',
      name: 'noEventFound',
      desc: '',
      args: [],
    );
  }

  /// `send`
  String get send {
    return Intl.message(
      'send',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `please wait a minute for processing`
  String get pleaseWaitAMinuteForProcessing {
    return Intl.message(
      'please wait a minute for processing',
      name: 'pleaseWaitAMinuteForProcessing',
      desc: '',
      args: [],
    );
  }

  /// `no location available`
  String get noLocationAvailable {
    return Intl.message(
      'your location is not shared',
      name: 'noLocationAvailable',
      desc: '',
      args: [],
    );
  }

  /// `subject is required`
  String get subjectIsRequired {
    return Intl.message(
      'subject is required',
      name: 'subjectIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `forward to...`
  String get titleForwardTo {
    return Intl.message(
      'forward to...',
      name: 'titleForwardTo',
      desc: '',
      args: [],
    );
  }

  /// `report an issue`
  String get submitReportAnIssue {
    return Intl.message(
      'report an issue',
      name: 'submitReportAnIssue',
      desc: '',
      args: [],
    );
  }

  /// `working days`
  String get workingDays {
    return Intl.message(
      'working days',
      name: 'workingDays',
      desc: '',
      args: [],
    );
  }

  /// `google rating`
  String get googleRating {
    return Intl.message(
      'google rating',
      name: 'googleRating',
      desc: '',
      args: [],
    );
  }

  /// `website :`
  String get website {
    return Intl.message(
      'website :',
      name: 'website',
      desc: '',
      args: [],
    );
  }

  /// `phone no :`
  String get phoneNo {
    return Intl.message(
      'phone no :',
      name: 'phoneNo',
      desc: '',
      args: [],
    );
  }

  /// `authorise employees`
  String get authoriseEmployeesToRespond {
    return Intl.message(
      'authorise employees',
      name: 'authoriseEmployeesToRespond',
      desc: '',
      args: [],
    );
  }

  /// `group description`
  String get groupDescription {
    return Intl.message(
      'group description',
      name: 'groupDescription',
      desc: '',
      args: [],
    );
  }

  /// `clear all`
  String get clearAll {
    return Intl.message(
      'clear all',
      name: 'clearAll',
      desc: '',
      args: [],
    );
  }

  /// `delete for me`
  String get deleteForMe {
    return Intl.message(
      'delete for me',
      name: 'deleteForMe',
      desc: '',
      args: [],
    );
  }

  /// `delete for everyone`
  String get deleteForEveryone {
    return Intl.message(
      'delete for everyone',
      name: 'deleteForEveryone',
      desc: '',
      args: [],
    );
  }

  /// `delete message?`
  String get deleteMessage {
    return Intl.message(
      'delete message?',
      name: 'deleteMessage',
      desc: '',
      args: [],
    );
  }

  /// `confirmation`
  String get confirmation {
    return Intl.message(
      'confirmation',
      name: 'confirmation',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to delete the chat?`
  String get areYouSureYouWantToDeleteTheChat {
    return Intl.message(
      'are you sure you want to delete the chat?',
      name: 'areYouSureYouWantToDeleteTheChat',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to clear the chat?`
  String get areYouSureYouWantToClearTheChat {
    return Intl.message(
      'are you sure you want to clear the chat?',
      name: 'areYouSureYouWantToClearTheChat',
      desc: '',
      args: [],
    );
  }

  /// `clear chat`
  String get clearChat {
    return Intl.message(
      'clear chat',
      name: 'clearChat',
      desc: '',
      args: [],
    );
  }

  /// `restore chat backup`
  String get restoreChatBackup {
    return Intl.message(
      'restore chat backup',
      name: 'restoreChatBackup',
      desc: '',
      args: [],
    );
  }

  /// `chat backup`
  String get chatBackup {
    return Intl.message(
      'chat backup',
      name: 'chatBackup',
      desc: '',
      args: [],
    );
  }

  /// `thanks for your submission, we will review and advise asap`
  String get thanksForYourSubmissionWeWillReviewAndAdviseAsap {
    return Intl.message(
      'thanks for your submission, we will review and advise asap',
      name: 'thanksForYourSubmissionWeWillReviewAndAdviseAsap',
      desc: '',
      args: [],
    );
  }

  /// `terms & conditions`
  String get termsConditions {
    return Intl.message(
      'terms & conditions',
      name: 'termsConditions',
      desc: '',
      args: [],
    );
  }

  /// `privacy policy`
  String get privacyPolicy {
    return Intl.message(
      'privacy policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `edit`
  String get edit {
    return Intl.message(
      'edit',
      name: 'edit',
      desc: '',
      args: [],
    );
  }

  /// `copy`
  String get copy {
    return Intl.message(
      'copy',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  /// `forward`
  String get forward {
    return Intl.message(
      'forward',
      name: 'forward',
      desc: '',
      args: [],
    );
  }

  /// `add document`
  String get addDocument {
    return Intl.message(
      'add document',
      name: 'addDocument',
      desc: '',
      args: [],
    );
  }

  /// `remove tracked user`
  String get titleTrackUserDelete {
    return Intl.message(
      'remove tracked user',
      name: 'titleTrackUserDelete',
      desc: '',
      args: [],
    );
  }

  /// `are you sure want to remove the user ?`
  String get areYouSureWantToDeleteUser {
    return Intl.message(
      'are you sure want to remove the user ?',
      name: 'areYouSureWantToDeleteUser',
      desc: '',
      args: [],
    );
  }

  /// `delete employee`
  String get titleDeleteAssignEmployee {
    return Intl.message(
      'delete employee',
      name: 'titleDeleteAssignEmployee',
      desc: '',
      args: [],
    );
  }

  /// `are you sure want to delete the employee ?`
  String get areYouSureWantToDeleteAssignEmployee {
    return Intl.message(
      'are you sure want to delete the employee ?',
      name: 'areYouSureWantToDeleteAssignEmployee',
      desc: '',
      args: [],
    );
  }

  /// `delete address`
  String get titleDeleteAddress {
    return Intl.message(
      'delete address',
      name: 'titleDeleteAddress',
      desc: '',
      args: [],
    );
  }

  /// `email or mobile number is required`
  String get emailOrPhoneIsRequired {
    return Intl.message(
      'email or mobile number is required',
      name: 'emailOrPhoneIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `delete your business`
  String get deleteYourBusiness {
    return Intl.message(
      'delete your business',
      name: 'deleteYourBusiness',
      desc: '',
      args: [],
    );
  }

  /// `delete your account`
  String get deleteYourAccount {
    return Intl.message(
      'delete your account',
      name: 'deleteYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to delete your account?`
  String get areYouSureYouWantToDeleteYourAccountMention {
    return Intl.message(
      'are you sure you want to delete your account?',
      name: 'areYouSureYouWantToDeleteYourAccountMention',
      desc: '',
      args: [],
    );
  }

  /// `reason`
  String get writeYourReason {
    return Intl.message(
      'reason',
      name: 'writeYourReason',
      desc: '',
      args: [],
    );
  }

  /// `send delete request`
  String get sendDeleteRequest {
    return Intl.message(
      'send delete request',
      name: 'sendDeleteRequest',
      desc: '',
      args: [],
    );
  }

  /// `policy`
  String get policy {
    return Intl.message(
      'policy',
      name: 'policy',
      desc: '',
      args: [],
    );
  }

  /// `privacy and policy`
  String get privacyAndPolicy {
    return Intl.message(
      'privacy and policy',
      name: 'privacyAndPolicy',
      desc: '',
      args: [],
    );
  }

  /// `terms and conditions`
  String get termsAndConditions {
    return Intl.message(
      'terms and conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `primary account holder`
  String get primaryAccountHolder {
    return Intl.message(
      'primary account holder',
      name: 'primaryAccountHolder',
      desc: '',
      args: [],
    );
  }

  /// `please enter valid reason`
  String get pleaseEnterValidReason {
    return Intl.message(
      'please enter valid reason',
      name: 'pleaseEnterValidReason',
      desc: '',
      args: [],
    );
  }

  /// `info`
  String get info {
    return Intl.message(
      'info',
      name: 'info',
      desc: '',
      args: [],
    );
  }

  /// `message info`
  String get messageInfo {
    return Intl.message(
      'message info',
      name: 'messageInfo',
      desc: '',
      args: [],
    );
  }

  /// `delivered at`
  String get deliveredAt {
    return Intl.message(
      'delivered at',
      name: 'deliveredAt',
      desc: '',
      args: [],
    );
  }

  /// `read at :`
  String get readAt {
    return Intl.message(
      'read at :',
      name: 'readAt',
      desc: '',
      args: [],
    );
  }

  /// `exit group`
  String get exitGroup {
    return Intl.message(
      'exit group',
      name: 'exitGroup',
      desc: '',
      args: [],
    );
  }

  /// `are you sure want to exit group ?`
  String get areYouSureWantToExitGroup {
    return Intl.message(
      'are you sure want to exit group ?',
      name: 'areYouSureWantToExitGroup',
      desc: '',
      args: [],
    );
  }

  /// `you're no longer a participant`
  String get youreNoLongerAParticipant {
    return Intl.message(
      'you\'re no longer a participant',
      name: 'youreNoLongerAParticipant',
      desc: '',
      args: [],
    );
  }

  /// `business updated successfully`
  String get businessUpdateSuccessfully {
    return Intl.message(
      'business updated successfully',
      name: 'businessUpdateSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `business added successfully`
  String get businessAddedSuccessfully {
    return Intl.message(
      'business added successfully',
      name: 'businessAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `assign`
  String get assign {
    return Intl.message(
      'assign',
      name: 'assign',
      desc: '',
      args: [],
    );
  }

  /// `intro audio`
  String get introAudio {
    return Intl.message(
      'intro audio',
      name: 'introAudio',
      desc: '',
      args: [],
    );
  }

  /// `please upload business documents`
  String get pleaseUploadBusinessDocuments {
    return Intl.message(
      'please upload business documents',
      name: 'pleaseUploadBusinessDocuments',
      desc: '',
      args: [],
    );
  }

  /// `please enter mobile number or email address`
  String get pleaseEnterMobileNumberOrEmailAddress {
    return Intl.message(
      'please enter mobile number or email address',
      name: 'pleaseEnterMobileNumberOrEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `4 star trust level required`
  String get requiredMinimum4TrustLevelForCreateBusiness {
    return Intl.message(
      '4 star trust level required',
      name: 'requiredMinimum4TrustLevelForCreateBusiness',
      desc: '',
      args: [],
    );
  }

  /// `archived`
  String get archived {
    return Intl.message(
      'archived',
      name: 'archived',
      desc: '',
      args: [],
    );
  }

  /// `conversation has been closed`
  String get conversationHasBeenClosed {
    return Intl.message(
      'conversation has been closed',
      name: 'conversationHasBeenClosed',
      desc: '',
      args: [],
    );
  }

  /// `contact`
  String get contact {
    return Intl.message(
      'contact',
      name: 'contact',
      desc: '',
      args: [],
    );
  }

  /// `you have blocked this user`
  String get youHaveBlockedThisUser {
    return Intl.message(
      'you have blocked this user',
      name: 'youHaveBlockedThisUser',
      desc: '',
      args: [],
    );
  }

  /// `you have been blocked by this user`
  String get youHaveBeenBlockedByThisUser {
    return Intl.message(
      'you have been blocked by this user',
      name: 'youHaveBeenBlockedByThisUser',
      desc: '',
      args: [],
    );
  }

  /// `typing...`
  String get typing {
    return Intl.message(
      'typing...',
      name: 'typing',
      desc: '',
      args: [],
    );
  }

  /// `archived data not found`
  String get archivedDataNotFound {
    return Intl.message(
      'archived data not found',
      name: 'archivedDataNotFound',
      desc: '',
      args: [],
    );
  }

  /// `yesterday`
  String get yesterday {
    return Intl.message(
      'yesterday',
      name: 'yesterday',
      desc: '',
      args: [],
    );
  }

  /// `customer`
  String get customer {
    return Intl.message(
      'customer',
      name: 'customer',
      desc: '',
      args: [],
    );
  }

  /// `mute`
  String get mute {
    return Intl.message(
      'mute',
      name: 'mute',
      desc: '',
      args: [],
    );
  }

  /// `unmute`
  String get unmute {
    return Intl.message(
      'unmute',
      name: 'unmute',
      desc: '',
      args: [],
    );
  }

  /// `close`
  String get close {
    return Intl.message(
      'close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `open`
  String get open {
    return Intl.message(
      'open',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `you have been blocked`
  String get youHaveBeenBlocked {
    return Intl.message(
      'you have been blocked',
      name: 'youHaveBeenBlocked',
      desc: '',
      args: [],
    );
  }

  /// `slide to cancel`
  String get slideToCancel {
    return Intl.message(
      'slide to cancel',
      name: 'slideToCancel',
      desc: '',
      args: [],
    );
  }

  /// `tap lock to stop`
  String get tapLockToStop {
    return Intl.message(
      'tap lock to stop',
      name: 'tapLockToStop',
      desc: '',
      args: [],
    );
  }

  /// `do you want to assign an employee to this chat?`
  String get doYouWantToAssignAnEmployeeToThisChat {
    return Intl.message(
      'do you want to assign an employee to this chat?',
      name: 'doYouWantToAssignAnEmployeeToThisChat',
      desc: '',
      args: [],
    );
  }

  /// `select any employee`
  String get selectAnyEmployee {
    return Intl.message(
      'select any employee',
      name: 'selectAnyEmployee',
      desc: '',
      args: [],
    );
  }

  /// `added`
  String get added {
    return Intl.message(
      'added',
      name: 'added',
      desc: '',
      args: [],
    );
  }

  /// `you blocked this user`
  String get youBlockedThisUser {
    return Intl.message(
      'you blocked this user',
      name: 'youBlockedThisUser',
      desc: '',
      args: [],
    );
  }

  /// `admin/s`
  String get admins {
    return Intl.message(
      'admin/s',
      name: 'admins',
      desc: '',
      args: [],
    );
  }

  /// `you`
  String get you {
    return Intl.message(
      'you',
      name: 'you',
      desc: '',
      args: [],
    );
  }

  /// `send contact`
  String get sendContact {
    return Intl.message(
      'send contact',
      name: 'sendContact',
      desc: '',
      args: [],
    );
  }

  /// `no contact found`
  String get noContactFound {
    return Intl.message(
      'no contact found',
      name: 'noContactFound',
      desc: '',
      args: [],
    );
  }

  /// `no chat found`
  String get noChatFound {
    return Intl.message(
      'no chat found',
      name: 'noChatFound',
      desc: '',
      args: [],
    );
  }

  /// `file is too large`
  String get fileIsTooLarge {
    return Intl.message(
      'file is too large',
      name: 'fileIsTooLarge',
      desc: '',
      args: [],
    );
  }

  /// `file not supported`
  String get fileNotSupported {
    return Intl.message(
      'file not supported',
      name: 'fileNotSupported',
      desc: '',
      args: [],
    );
  }

  /// `unblock`
  String get unblock {
    return Intl.message(
      'unblock',
      name: 'unblock',
      desc: '',
      args: [],
    );
  }

  /// `block`
  String get block {
    return Intl.message(
      'block',
      name: 'block',
      desc: '',
      args: [],
    );
  }

  /// `today`
  String get today {
    return Intl.message(
      'today',
      name: 'today',
      desc: '',
      args: [],
    );
  }

  /// `forwarded`
  String get forwarded {
    return Intl.message(
      'forwarded',
      name: 'forwarded',
      desc: '',
      args: [],
    );
  }

  /// `edited`
  String get edited {
    return Intl.message(
      'edited',
      name: 'edited',
      desc: '',
      args: [],
    );
  }

  /// `this message was deleted`
  String get thisMessageWasDeleted {
    return Intl.message(
      'this message was deleted',
      name: 'thisMessageWasDeleted',
      desc: '',
      args: [],
    );
  }

  /// `chat restored successfully`
  String get chatBackupRestoreSuccessfully {
    return Intl.message(
      'chat restored successfully',
      name: 'chatBackupRestoreSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `no backup found`
  String get noBackupFound {
    return Intl.message(
      'no backup found',
      name: 'noBackupFound',
      desc: '',
      args: [],
    );
  }

  /// `chat backup completed`
  String get chatBackupSuccessfully {
    return Intl.message(
      'chat backup completed',
      name: 'chatBackupSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `no chat for backup`
  String get noChatForBackup {
    return Intl.message(
      'no chat for backup',
      name: 'noChatForBackup',
      desc: '',
      args: [],
    );
  }

  /// `voice note`
  String get voiceNote {
    return Intl.message(
      'voice note',
      name: 'voiceNote',
      desc: '',
      args: [],
    );
  }

  /// `unlink user`
  String get unlinkUser {
    return Intl.message(
      'unlink user',
      name: 'unlinkUser',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to unlink the selected user?`
  String get areYouSureYouWantToUnlinkSelectedUserAnd {
    return Intl.message(
      'are you sure you want to unlink the selected user?',
      name: 'areYouSureYouWantToUnlinkSelectedUserAnd',
      desc: '',
      args: [],
    );
  }

  /// `select all`
  String get selectAll {
    return Intl.message(
      'select all',
      name: 'selectAll',
      desc: '',
      args: [],
    );
  }

  /// `no request found`
  String get noRequestFound {
    return Intl.message(
      'no request found',
      name: 'noRequestFound',
      desc: '',
      args: [],
    );
  }

  /// `no reference request found`
  String get noReferenceRequestFound {
    return Intl.message(
      'no reference request found',
      name: 'noReferenceRequestFound',
      desc: '',
      args: [],
    );
  }

  /// `(unavailable)`
  String get unavailable {
    return Intl.message(
      '(unavailable)',
      name: 'unavailable',
      desc: '',
      args: [],
    );
  }

  /// `please input designation`
  String get pleaseSelectDesignation {
    return Intl.message(
      'please input designation',
      name: 'pleaseSelectDesignation',
      desc: '',
      args: [],
    );
  }

  /// `please select times`
  String get pleaseSelectProperTime {
    return Intl.message(
      'please select times',
      name: 'pleaseSelectProperTime',
      desc: '',
      args: [],
    );
  }

  /// `link contact`
  String get linkContact {
    return Intl.message(
      'link contact',
      name: 'linkContact',
      desc: '',
      args: [],
    );
  }

  /// `link employee`
  String get youCanLinkAsEmployeeByClickOnLinkButton {
    return Intl.message(
      'link employee',
      name: 'youCanLinkAsEmployeeByClickOnLinkButton',
      desc: '',
      args: [],
    );
  }

  /// `no contact found`
  String get noLinkContactFound {
    return Intl.message(
      'no contact found',
      name: 'noLinkContactFound',
      desc: '',
      args: [],
    );
  }

  /// `not available`
  String get notAvailable {
    return Intl.message(
      'not available',
      name: 'notAvailable',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to delete this employee?`
  String get areYouSureYouWantToDeleteThisEmployee {
    return Intl.message(
      'are you sure you want to delete this employee?',
      name: 'areYouSureYouWantToDeleteThisEmployee',
      desc: '',
      args: [],
    );
  }

  /// `please enter valid custom distance`
  String get pleaseEnterValidCustomDistance {
    return Intl.message(
      'please enter valid custom distance',
      name: 'pleaseEnterValidCustomDistance',
      desc: '',
      args: [],
    );
  }

  /// `km`
  String get km {
    return Intl.message(
      'km',
      name: 'km',
      desc: '',
      args: [],
    );
  }

  /// `enter your mobile number to get otp`
  String get enterYourMobileNumberToGetOtp {
    return Intl.message(
      'enter your mobile number to get otp',
      name: 'enterYourMobileNumberToGetOtp',
      desc: '',
      args: [],
    );
  }

  /// `enter your email address to get otp`
  String get enterYourEmailAddressToGetOtp {
    return Intl.message(
      'enter your email address to get otp',
      name: 'enterYourEmailAddressToGetOtp',
      desc: '',
      args: [],
    );
  }

  /// `please select location from map`
  String get pleaseSelectLocationFromMap {
    return Intl.message(
      'please select location from map',
      name: 'pleaseSelectLocationFromMap',
      desc: '',
      args: [],
    );
  }

  /// `please enter group description`
  String get pleaseEnterGroupDescription {
    return Intl.message(
      'please enter group description',
      name: 'pleaseEnterGroupDescription',
      desc: '',
      args: [],
    );
  }

  /// `please enter address`
  String get pleaseEnterAddress {
    return Intl.message(
      'please enter address',
      name: 'pleaseEnterAddress',
      desc: '',
      args: [],
    );
  }

  /// `no employee found`
  String get noEmployeeFound {
    return Intl.message(
      'no employee found',
      name: 'noEmployeeFound',
      desc: '',
      args: [],
    );
  }

  /// `select message subject`
  String get selectMessageSubject {
    return Intl.message(
      'select message subject',
      name: 'selectMessageSubject',
      desc: '',
      args: [],
    );
  }

  /// `personal message`
  String get personalMessage {
    return Intl.message(
      'personal message',
      name: 'personalMessage',
      desc: '',
      args: [],
    );
  }

  /// `register your business to enable chat`
  String get theRegisterYourBusinessToEnableChatMsgMustBe {
    return Intl.message(
      'register your business to enable chat',
      name: 'theRegisterYourBusinessToEnableChatMsgMustBe',
      desc: '',
      args: [],
    );
  }

  /// `(private)`
  String get private {
    return Intl.message(
      '(private)',
      name: 'private',
      desc: '',
      args: [],
    );
  }

  /// `(public)`
  String get public {
    return Intl.message(
      '(public)',
      name: 'public',
      desc: '',
      args: [],
    );
  }

  /// `otp successfully verified`
  String get otpSuccessfullyVerify {
    return Intl.message(
      'otp successfully verified',
      name: 'otpSuccessfullyVerify',
      desc: '',
      args: [],
    );
  }

  /// `secondary mobile number`
  String get secondaryMobileNumber {
    return Intl.message(
      'secondary mobile number',
      name: 'secondaryMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `alternative mobile number`
  String get alternativeMobileNumber {
    return Intl.message(
      'alternative mobile number',
      name: 'alternativeMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `email otp`
  String get emailOtp {
    return Intl.message(
      'email otp',
      name: 'emailOtp',
      desc: '',
      args: [],
    );
  }

  /// `mobile otp`
  String get mobileOtp {
    return Intl.message(
      'mobile otp',
      name: 'mobileOtp',
      desc: '',
      args: [],
    );
  }

  /// `select location on map first and then modify the street address, if needed`
  String get selectCoordinateFromMapAndYouCanModifyTheHome {
    return Intl.message(
      'select location on map first and then modify the street address, if needed',
      name: 'selectCoordinateFromMapAndYouCanModifyTheHome',
      desc: '',
      args: [],
    );
  }

  /// `search your location`
  String get searchYourLocation {
    return Intl.message(
      'search your location',
      name: 'searchYourLocation',
      desc: '',
      args: [],
    );
  }

  /// `search location`
  String get searchLocation {
    return Intl.message(
      'search location',
      name: 'searchLocation',
      desc: '',
      args: [],
    );
  }

  /// `mobile`
  String get mobile {
    return Intl.message(
      'mobile',
      name: 'mobile',
      desc: '',
      args: [],
    );
  }

  /// `name`
  String get name {
    return Intl.message(
      'name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `no linked list found`
  String get noLinkedListFound {
    return Intl.message(
      'no linked list found',
      name: 'noLinkedListFound',
      desc: '',
      args: [],
    );
  }

  /// `(optional)`
  String get optional {
    return Intl.message(
      '(optional)',
      name: 'optional',
      desc: '',
      args: [],
    );
  }

  /// `link list`
  String get linkList {
    return Intl.message(
      'link list',
      name: 'linkList',
      desc: '',
      args: [],
    );
  }

  /// `contacts`
  String get contacts {
    return Intl.message(
      'contacts',
      name: 'contacts',
      desc: '',
      args: [],
    );
  }

  /// `date of birth`
  String get dateOfBirth {
    return Intl.message(
      'date of birth',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `search for parent/guardian`
  String get searchYourParentguardian {
    return Intl.message(
      'search for parent/guardian',
      name: 'searchYourParentguardian',
      desc: '',
      args: [],
    );
  }

  /// `your parent/guardian's profile is not complete. please request them to complete their profile`
  String get parentguardianProfileIsNotCompletePleaseAskHimToComplete {
    return Intl.message(
      'your parent/guardian\'s profile is not complete. please request them to complete their profile',
      name: 'parentguardianProfileIsNotCompletePleaseAskHimToComplete',
      desc: '',
      args: [],
    );
  }

  /// `already logged in !`
  String get alreadyLogin {
    return Intl.message(
      'already logged in !',
      name: 'alreadyLogin',
      desc: '',
      args: [],
    );
  }

  /// `this account is logged in on another device. you will be logged out of the other device if you continue`
  String get thisUserAreAlreadyLoginInAnotherDeviceIfYou {
    return Intl.message(
      'this account is logged in on another device. you will be logged out of the other device if you continue',
      name: 'thisUserAreAlreadyLoginInAnotherDeviceIfYou',
      desc: '',
      args: [],
    );
  }

  /// `are you sure want to delete bulk address`
  String get areYouSureWantToDeleteBulkAddress {
    return Intl.message(
      'are you sure want to delete bulk address',
      name: 'areYouSureWantToDeleteBulkAddress',
      desc: '',
      args: [],
    );
  }

  /// `download`
  String get download {
    return Intl.message(
      'download',
      name: 'download',
      desc: '',
      args: [],
    );
  }

  /// `no location data`
  String get noLocationData {
    return Intl.message(
      'no location data',
      name: 'noLocationData',
      desc: '',
      args: [],
    );
  }

  /// `current location request`
  String get currentLocationRequest {
    return Intl.message(
      'current location request',
      name: 'currentLocationRequest',
      desc: '',
      args: [],
    );
  }

  /// `mark as all read`
  String get markAsAllRead {
    return Intl.message(
      'mark as all read',
      name: 'markAsAllRead',
      desc: '',
      args: [],
    );
  }

  /// `no notifications available`
  String get noNotificationsAvailable {
    return Intl.message(
      'no notifications available',
      name: 'noNotificationsAvailable',
      desc: '',
      args: [],
    );
  }

  /// `open chat`
  String get openChat {
    return Intl.message(
      'open chat',
      name: 'openChat',
      desc: '',
      args: [],
    );
  }

  /// `join group`
  String get joinGroup {
    return Intl.message(
      'join group',
      name: 'joinGroup',
      desc: '',
      args: [],
    );
  }

  /// `attachment`
  String get attachment {
    return Intl.message(
      'attachment',
      name: 'attachment',
      desc: '',
      args: [],
    );
  }

  /// `not verified`
  String get notVerified {
    return Intl.message(
      'not verified',
      name: 'notVerified',
      desc: '',
      args: [],
    );
  }

  /// `almost trusted`
  String get almostTrust {
    return Intl.message(
      'almost trusted',
      name: 'almostTrust',
      desc: '',
      args: [],
    );
  }

  /// `average trust`
  String get averageTrust {
    return Intl.message(
      'average trust',
      name: 'averageTrust',
      desc: '',
      args: [],
    );
  }

  /// `above average trust`
  String get aboveAverageTrust {
    return Intl.message(
      'above average trust',
      name: 'aboveAverageTrust',
      desc: '',
      args: [],
    );
  }

  /// `super trusted`
  String get superTrusted {
    return Intl.message(
      'super trusted',
      name: 'superTrusted',
      desc: '',
      args: [],
    );
  }

  /// `not trusted`
  String get notTrusted {
    return Intl.message(
      'not trusted',
      name: 'notTrusted',
      desc: '',
      args: [],
    );
  }

  /// `your trust level`
  String get yourTrustLevel {
    return Intl.message(
      'your trust level',
      name: 'yourTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `trust definition`
  String get trustDefination {
    return Intl.message(
      'trust definition',
      name: 'trustDefination',
      desc: '',
      args: [],
    );
  }

  /// `please accept the terms and conditions to proceed`
  String get pleaseAcceptTheTermsAndConditionsToProceed {
    return Intl.message(
      'please accept the terms and conditions to proceed',
      name: 'pleaseAcceptTheTermsAndConditionsToProceed',
      desc: '',
      args: [],
    );
  }

  /// `user already added or not found`
  String get searchUserAlreadyAddedOrNotFound {
    return Intl.message(
      'user already added or not found',
      name: 'searchUserAlreadyAddedOrNotFound',
      desc: '',
      args: [],
    );
  }

  /// `live location`
  String get liveLocation {
    return Intl.message(
      'live location',
      name: 'liveLocation',
      desc: '',
      args: [],
    );
  }

  /// `location is not available`
  String get locationIsNotAvailable {
    return Intl.message(
      'location is not available',
      name: 'locationIsNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `no track request found`
  String get noTrackRequestFound {
    return Intl.message(
      'no track request found',
      name: 'noTrackRequestFound',
      desc: '',
      args: [],
    );
  }

  /// `no track history found`
  String get noTrackHistoryFound {
    return Intl.message(
      'no track history found',
      name: 'noTrackHistoryFound',
      desc: '',
      args: [],
    );
  }

  /// `location permission is disabled`
  String get locationPermissionIsDisabled {
    return Intl.message(
      'location permission is disabled',
      name: 'locationPermissionIsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `please enter designation`
  String get errorDesignation {
    return Intl.message(
      'please enter designation',
      name: 'errorDesignation',
      desc: '',
      args: [],
    );
  }

  /// `please enter end time`
  String get errorEndTime {
    return Intl.message(
      'please enter end time',
      name: 'errorEndTime',
      desc: '',
      args: [],
    );
  }

  /// `please enter start time`
  String get errorStartTime {
    return Intl.message(
      'please enter start time',
      name: 'errorStartTime',
      desc: '',
      args: [],
    );
  }

  /// `travelling/temp address`
  String get temporaryAddress {
    return Intl.message(
      'travelling/temp address',
      name: 'temporaryAddress',
      desc: '',
      args: [],
    );
  }

  /// `select address from map`
  String get btnTemporaryAddressFromMap {
    return Intl.message(
      'select address from map',
      name: 'btnTemporaryAddressFromMap',
      desc: '',
      args: [],
    );
  }

  /// `both addresses updated`
  String get bothAddressUpdated {
    return Intl.message(
      'both addresses updated',
      name: 'bothAddressUpdated',
      desc: '',
      args: [],
    );
  }

  /// `temporary address updated`
  String get temporaryAddressUpdated {
    return Intl.message(
      'temporary address updated',
      name: 'temporaryAddressUpdated',
      desc: '',
      args: [],
    );
  }

  /// `home address updated`
  String get homeAddressUpdated {
    return Intl.message(
      'home address updated',
      name: 'homeAddressUpdated',
      desc: '',
      args: [],
    );
  }

  /// `home address verification will initially update in 72 hours, thereafter monthly. temporary address verification will update 24 hourly`
  String get homeAndTempValidation {
    return Intl.message(
      'home address verification will initially update in 72 hours, thereafter monthly. temporary address verification will update 24 hourly',
      name: 'homeAndTempValidation',
      desc: '',
      args: [],
    );
  }

  /// `do not search login user mobile`
  String get doNotSearchLoginUserMobile {
    return Intl.message(
      'do not search login user mobile',
      name: 'doNotSearchLoginUserMobile',
      desc: '',
      args: [],
    );
  }

  /// `do not search login user email`
  String get doNotSearchLoginUserEmail {
    return Intl.message(
      'do not search login user email',
      name: 'doNotSearchLoginUserEmail',
      desc: '',
      args: [],
    );
  }

  /// `please enter business location name`
  String get pleaseEnterBusinessLocationName {
    return Intl.message(
      'please enter business location name',
      name: 'pleaseEnterBusinessLocationName',
      desc: '',
      args: [],
    );
  }

  /// `address updated`
  String get homeAndTemporaryAddressUpdated {
    return Intl.message(
      'address updated',
      name: 'homeAndTemporaryAddressUpdated',
      desc: '',
      args: [],
    );
  }

  /// `upload document`
  String get uploadDocument {
    return Intl.message(
      'upload document',
      name: 'uploadDocument',
      desc: '',
      args: [],
    );
  }

  /// `you requested your account to be deleted, process ongoing`
  String get yourAccountIsUnderProcessOfDeleteRequest {
    return Intl.message(
      'you requested your account to be deleted, process ongoing',
      name: 'yourAccountIsUnderProcessOfDeleteRequest',
      desc: '',
      args: [],
    );
  }

  /// `your account delete request is in review. if you want to change your request send us a mail by clicking the request button`
  String get yourDeleteRequestIsUnderProcessIfCancelTheDelete {
    return Intl.message(
      'your account delete request is in review. if you want to change your request send us a mail by clicking the request button',
      name: 'yourDeleteRequestIsUnderProcessIfCancelTheDelete',
      desc: '',
      args: [],
    );
  }

  /// `alert`
  String get alert {
    return Intl.message(
      'alert',
      name: 'alert',
      desc: '',
      args: [],
    );
  }

  /// `upload`
  String get upload {
    return Intl.message(
      'upload',
      name: 'upload',
      desc: '',
      args: [],
    );
  }

  /// `OTP incorrect or some thing went wrong`
  String get otpIncorrectOrSomeThingWentWrong {
    return Intl.message(
      'OTP incorrect or some thing went wrong',
      name: 'otpIncorrectOrSomeThingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `please enter more text`
  String get pleaseEnterMoreText {
    return Intl.message(
      'please enter more text',
      name: 'pleaseEnterMoreText',
      desc: '',
      args: [],
    );
  }

  /// `note: current location is possible if the corresponding user has beɘmz open. if not the last known location is shown`
  String get liveLocationNote {
    return Intl.message(
      'note: current location is possible if the corresponding user has beɘmz open. if not the last known location is shown',
      name: 'liveLocationNote',
      desc: '',
      args: [],
    );
  }

  /// `beɘmz collects location data to enable proximity based people, place and info search, chat location, as part of user trust level validation and to enable "track & trace" with your linked contacts on a request basis; which can include when the app is closed or not in use.`
  String get locationPermissionDescription {
    return Intl.message(
      'beɘmz collects location data to enable proximity based people, place and info search, chat location, as part of user trust level validation and to enable "track & trace" with your linked contacts on a request basis; which can include when the app is closed or not in use.',
      name: 'locationPermissionDescription',
      desc: '',
      args: [],
    );
  }

  /// `location permission`
  String get locationPermission {
    return Intl.message(
      'location permission',
      name: 'locationPermission',
      desc: '',
      args: [],
    );
  }

  /// `allow`
  String get allow {
    return Intl.message(
      'allow',
      name: 'allow',
      desc: '',
      args: [],
    );
  }

  /// `route not available`
  String get routeNotAvailable {
    return Intl.message(
      'route not available',
      name: 'routeNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `no any route available for your destination`
  String get noAnyRouteAvailableForYourDestination {
    return Intl.message(
      'no any route available for your destination',
      name: 'noAnyRouteAvailableForYourDestination',
      desc: '',
      args: [],
    );
  }

  /// `enter name`
  String get hintName {
    return Intl.message(
      'enter name',
      name: 'hintName',
      desc: '',
      args: [],
    );
  }

  /// `enter subject`
  String get hintSubject {
    return Intl.message(
      'enter subject',
      name: 'hintSubject',
      desc: '',
      args: [],
    );
  }

  /// `contact us`
  String get titleContactUs {
    return Intl.message(
      'contact us',
      name: 'titleContactUs',
      desc: '',
      args: [],
    );
  }

  /// `bio metrics not available`
  String get bioMetricsNotAvailable {
    return Intl.message(
      'bio metrics not available',
      name: 'bioMetricsNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `your device does not support facial or finger print recognition, selfie verification cannot be completed`
  String get descNotAvailableBio {
    return Intl.message(
      'your device does not support facial or finger print recognition, selfie verification cannot be completed',
      name: 'descNotAvailableBio',
      desc: '',
      args: [],
    );
  }

  /// `selfie verification must be completed monthly`
  String get descSelfieVerification {
    return Intl.message(
      'selfie verification must be completed monthly',
      name: 'descSelfieVerification',
      desc: '',
      args: [],
    );
  }

  /// `id verification failed,`
  String get idVerificationFailed {
    return Intl.message(
      'id verification failed,',
      name: 'idVerificationFailed',
      desc: '',
      args: [],
    );
  }

  /// `if you have a query`
  String get ifYouHaveAQuery {
    return Intl.message(
      'if you have a query',
      name: 'ifYouHaveAQuery',
      desc: '',
      args: [],
    );
  }

  /// `selfie verification rejected`
  String get selfieVerificationRejected {
    return Intl.message(
      'selfie verification rejected',
      name: 'selfieVerificationRejected',
      desc: '',
      args: [],
    );
  }

  /// `your selfie verification has been rejected, check if your biometrics is enabled or setup correctly`
  String get descSelfieReject {
    return Intl.message(
      'your selfie verification has been rejected, check if your biometrics is enabled or setup correctly',
      name: 'descSelfieReject',
      desc: '',
      args: [],
    );
  }

  /// `no user found or their location sharing is not enabled`
  String get noUserFoundOrTheirLocationSharingIsNotEnabled {
    return Intl.message(
      'no user found or their location sharing is not enabled',
      name: 'noUserFoundOrTheirLocationSharingIsNotEnabled',
      desc: '',
      args: [],
    );
  }

  /// `sign up or login to access chat, track & trace and navigate features`
  String get signUpOrLoginToAccessChatTrackTraceAnd {
    return Intl.message(
      'sign up or login to access chat, track & trace and navigate features',
      name: 'signUpOrLoginToAccessChatTrackTraceAnd',
      desc: '',
      args: [],
    );
  }

  /// `business users`
  String get businessUsers {
    return Intl.message(
      'business users',
      name: 'businessUsers',
      desc: '',
      args: [],
    );
  }

  /// `please keep beɘmz open or in the background always to ensure accurate and updated location logs.`
  String get descLocationGet {
    return Intl.message(
      'please keep beɘmz open or in the background always to ensure accurate and updated location logs.',
      name: 'descLocationGet',
      desc: '',
      args: [],
    );
  }

  /// `update location log and trust level`
  String get titleLocationGet {
    return Intl.message(
      'update location log and trust level',
      name: 'titleLocationGet',
      desc: '',
      args: [],
    );
  }

  /// `location logs and trust system`
  String get locationLogsAndTrustSystem {
    return Intl.message(
      'location logs and trust system',
      name: 'locationLogsAndTrustSystem',
      desc: '',
      args: [],
    );
  }

  /// `please set your location sharing to “always”. this will ensure your  location logs and trust level are accurately updated. we will only fetch your location once every hour.`
  String get descLocaitonLogs {
    return Intl.message(
      'please set your location sharing to “always”. this will ensure your  location logs and trust level are accurately updated. we will only fetch your location once every hour.',
      name: 'descLocaitonLogs',
      desc: '',
      args: [],
    );
  }

  /// `searching...`
  String get searching {
    return Intl.message(
      'searching...',
      name: 'searching',
      desc: '',
      args: [],
    );
  }

  /// `enter the text`
  String get enterTheText {
    return Intl.message(
      'enter the text',
      name: 'enterTheText',
      desc: '',
      args: [],
    );
  }

  /// `something want wrong`
  String get somethingWantWrong {
    return Intl.message(
      'something want wrong',
      name: 'somethingWantWrong',
      desc: '',
      args: [],
    );
  }

  /// `comment add successfully`
  String get commentAddSuccessfully {
    return Intl.message(
      'comment add successfully',
      name: 'commentAddSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `comments`
  String get comments {
    return Intl.message(
      'comments',
      name: 'comments',
      desc: '',
      args: [],
    );
  }

  /// `write a comment`
  String get writeComment {
    return Intl.message(
      'write a comment',
      name: 'writeComment',
      desc: '',
      args: [],
    );
  }

  /// `report post`
  String get report {
    return Intl.message(
      'report post',
      name: 'report',
      desc: '',
      args: [],
    );
  }

  /// `create`
  String get create {
    return Intl.message(
      'create',
      name: 'create',
      desc: '',
      args: [],
    );
  }

  /// `post`
  String get post {
    return Intl.message(
      'post',
      name: 'post',
      desc: '',
      args: [],
    );
  }

  /// `live stream`
  String get liveStream {
    return Intl.message(
      'live stream',
      name: 'liveStream',
      desc: '',
      args: [],
    );
  }

  /// `create post`
  String get createPost {
    return Intl.message(
      'create post',
      name: 'createPost',
      desc: '',
      args: [],
    );
  }

  /// `add texts`
  String get addText {
    return Intl.message(
      'add texts',
      name: 'addText',
      desc: '',
      args: [],
    );
  }

  /// `change private to public`
  String get changeDesc {
    return Intl.message(
      'change private to public',
      name: 'changeDesc',
      desc: '',
      args: [],
    );
  }

  /// `my post`
  String get myPost {
    return Intl.message(
      'my post',
      name: 'myPost',
      desc: '',
      args: [],
    );
  }

  /// `no posts found`
  String get postNotAvailable {
    return Intl.message(
      'no posts found',
      name: 'postNotAvailable',
      desc: '',
      args: [],
    );
  }

  /// `edit post`
  String get editPost {
    return Intl.message(
      'edit post',
      name: 'editPost',
      desc: '',
      args: [],
    );
  }

  /// `update post`
  String get updatePost {
    return Intl.message(
      'update post',
      name: 'updatePost',
      desc: '',
      args: [],
    );
  }

  /// `streaming`
  String get streaming {
    return Intl.message(
      'streaming',
      name: 'streaming',
      desc: '',
      args: [],
    );
  }

  /// `submit report`
  String get submitReport {
    return Intl.message(
      'submit report',
      name: 'submitReport',
      desc: '',
      args: [],
    );
  }

  /// `apply`
  String get apply {
    return Intl.message(
      'apply',
      name: 'apply',
      desc: '',
      args: [],
    );
  }

  /// `filter`
  String get filter {
    return Intl.message(
      'filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `contact permission`
  String get contactPermission {
    return Intl.message(
      'contact permission',
      name: 'contactPermission',
      desc: '',
      args: [],
    );
  }

  /// `invite your friends or family from your phone contact list to enable chat, track and trace features`
  String get descInviteContactFrd {
    return Intl.message(
      'invite your friends or family from your phone contact list to enable chat, track and trace features',
      name: 'descInviteContactFrd',
      desc: '',
      args: [],
    );
  }

  /// `complete your profile, add a profile pic or fill in your details to improve your public visibility and trust`
  String get completeProfileDesc {
    return Intl.message(
      'complete your profile, add a profile pic or fill in your details to improve your public visibility and trust',
      name: 'completeProfileDesc',
      desc: '',
      args: [],
    );
  }

  String get completeVerifyMailDesc {
    return Intl.message(
      'email verification is required to access all functions such as chat, trust level, posts, events, etc.',
      name: 'completeVerifyMailDesc',
      desc: '',
      args: [],
    );
  }

  String get completeVerifyBusinessDesc {
    return Intl.message(
      'business verification is pending. contact the administrator to access all features.',
      name: 'completeVerifyBusinessDesc',
      desc: '',
      args: [],
    );
  }

  String get completeVerifyBusinessDocDesc {
    return Intl.message(
      'please upload the required business document using the menu option.',
      name: 'completeVerifyBusinessDocDesc',
      desc: '',
      args: [],
    );
  }

  /// `select photo and video`
  String get selectPhotoAndVideo {
    return Intl.message(
      'select photo and video',
      name: 'selectPhotoAndVideo',
      desc: '',
      args: [],
    );
  }

  /// `private`
  String get privateLabel {
    return Intl.message(
      'private',
      name: 'privateLabel',
      desc: '',
      args: [],
    );
  }

  /// `comment`
  String get comment {
    return Intl.message(
      'comment',
      name: 'comment',
      desc: '',
      args: [],
    );
  }

  /// `title`
  String get title {
    return Intl.message(
      'title',
      name: 'title',
      desc: '',
      args: [],
    );
  }

  /// `follow list`
  String get followList {
    return Intl.message(
      'follow list',
      name: 'followList',
      desc: '',
      args: [],
    );
  }

  /// `automatically delete after {x} days?`
  String deletePostInstruction(Object x) {
    return Intl.message(
      'automatically delete after $x days?',
      name: 'deletePostInstruction',
      desc: '',
      args: [x],
    );
  }

  /// `the system may delete your post after {x} days`
  String systemDeleteInfo(Object x) {
    return Intl.message(
      'the system may delete your post after $x days',
      name: 'systemDeleteInfo',
      desc: '',
      args: [x],
    );
  }

  /// `reason`
  String get writeToReason {
    return Intl.message(
      'reason',
      name: 'writeToReason',
      desc: '',
      args: [],
    );
  }

  /// ``
  String get describeYourReason {
    return Intl.message(
      '',
      name: 'describeYourReason',
      desc: '',
      args: [],
    );
  }

  /// `share`
  String get share {
    return Intl.message(
      'share',
      name: 'share',
      desc: '',
      args: [],
    );
  }

  /// `repost`
  String get repost {
    return Intl.message(
      'repost',
      name: 'repost',
      desc: '',
      args: [],
    );
  }

  /// `share something....`
  String get writeSomething {
    return Intl.message(
      'share something....',
      name: 'writeSomething',
      desc: '',
      args: [],
    );
  }

  /// `repost post`
  String get repostPost {
    return Intl.message(
      'repost post',
      name: 'repostPost',
      desc: '',
      args: [],
    );
  }

  /// `delete post`
  String get deletePost {
    return Intl.message(
      'delete post',
      name: 'deletePost',
      desc: '',
      args: [],
    );
  }

  /// `reply`
  String get reply {
    return Intl.message(
      'reply',
      name: 'reply',
      desc: '',
      args: [],
    );
  }

  /// `home address verification`
  String get homeAddressVerification {
    return Intl.message(
      'home address verification',
      name: 'homeAddressVerification',
      desc: '',
      args: [],
    );
  }

  /// `temp/travelling verification`
  String get tempAddressVerification {
    return Intl.message(
      'temp/travelling verification',
      name: 'tempAddressVerification',
      desc: '',
      args: [],
    );
  }

  /// `your home address can only be updated once a month. you will be able to update after {homeRemainingDays}`
  String homeAddressVerificationDesc(Object homeRemainingDays) {
    return Intl.message(
      'your home address can only be updated once a month. you will be able to update after $homeRemainingDays',
      name: 'homeAddressVerificationDesc',
      desc: '',
      args: [homeRemainingDays],
    );
  }

  /// `your temp/travelling address can only be updated once a day. you will be able to update after {tempRemainingHours}`
  String tempAddressVerificationDesc(Object tempRemainingHours) {
    return Intl.message(
      'your temp/travelling address can only be updated once a day. you will be able to update after $tempRemainingHours',
      name: 'tempAddressVerificationDesc',
      desc: '',
      args: [tempRemainingHours],
    );
  }

  /// `reason`
  String get rejectReason {
    return Intl.message(
      'reason',
      name: 'rejectReason',
      desc: '',
      args: [],
    );
  }

  /// `cover picture`
  String get coverPicture {
    return Intl.message(
      'cover picture',
      name: 'coverPicture',
      desc: '',
      args: [],
    );
  }

  /// `photos`
  String get photos {
    return Intl.message(
      'photos',
      name: 'photos',
      desc: '',
      args: [],
    );
  }

  /// `posts`
  String get feeds {
    return Intl.message(
      'posts',
      name: 'feeds',
      desc: '',
      args: [],
    );
  }

  /// `followers`
  String get followers {
    return Intl.message(
      'followers',
      name: 'followers',
      desc: '',
      args: [],
    );
  }

  /// `following`
  String get following {
    return Intl.message(
      'following',
      name: 'following',
      desc: '',
      args: [],
    );
  }

  /// `set as your cover pic`
  String get labelSetAsBanner {
    return Intl.message(
      'set as your cover pic',
      name: 'labelSetAsBanner',
      desc: '',
      args: [],
    );
  }

  /// `set as your profile pic`
  String get labelSetAsProfile {
    return Intl.message(
      'set as your profile pic',
      name: 'labelSetAsProfile',
      desc: '',
      args: [],
    );
  }

  /// `follower list`
  String get followerList {
    return Intl.message(
      'follower list',
      name: 'followerList',
      desc: '',
      args: [],
    );
  }

  /// `following list`
  String get followingList {
    return Intl.message(
      'following list',
      name: 'followingList',
      desc: '',
      args: [],
    );
  }

  /// `business following list`
  String get businessFollowingList {
    return Intl.message(
      'business following list',
      name: 'businessFollowingList',
      desc: '',
      args: [],
    );
  }

  /// `business follower list`
  String get businessFollowerList {
    return Intl.message(
      'business follower list',
      name: 'businessFollowerList',
      desc: '',
      args: [],
    );
  }

  /// `please select upto {count} images or videos.`
  String pleaseSelectUptoThreeImageOrVideo(Object count) {
    return Intl.message(
      'please select upto $count images or videos.',
      name: 'pleaseSelectUptoThreeImageOrVideo',
      desc: '',
      args: [count],
    );
  }

  /// `select media source`
  String get selectMediaSource {
    return Intl.message(
      'select media source',
      name: 'selectMediaSource',
      desc: '',
      args: [],
    );
  }

  /// `photo`
  String get photo {
    return Intl.message(
      'photo',
      name: 'photo',
      desc: '',
      args: [],
    );
  }

  /// `select camera source`
  String get selectCameraSource {
    return Intl.message(
      'select camera source',
      name: 'selectCameraSource',
      desc: '',
      args: [],
    );
  }

  /// `delete comment`
  String get deleteComment {
    return Intl.message(
      'delete comment',
      name: 'deleteComment',
      desc: '',
      args: [],
    );
  }

  /// `are you sure you want to delete this comment?`
  String get areYouSureDeleteThisComment {
    return Intl.message(
      'are you sure you want to delete this comment?',
      name: 'areYouSureDeleteThisComment',
      desc: '',
      args: [],
    );
  }

  /// `allow navigation to your location?`
  String get allowNavigationToYourLocation {
    return Intl.message(
      'allow navigation to your location?',
      name: 'allowNavigationToYourLocation',
      desc: '',
      args: [],
    );
  }

  /// `trust level`
  String get labelTrustLevel {
    return Intl.message(
      'trust level',
      name: 'labelTrustLevel',
      desc: '',
      args: [],
    );
  }

  /// `employee linking`
  String get employeeLinking {
    return Intl.message(
      'employee linking',
      name: 'employeeLinking',
      desc: '',
      args: [],
    );
  }

  /// `employee leave requests`
  String get employeeLeaveRequests {
    return Intl.message(
      'employee leave requests',
      name: 'employeeLeaveRequests',
      desc: '',
      args: [],
    );
  }

  /// `leave request`
  String get leaveRequest {
    return Intl.message(
      'leave request',
      name: 'leaveRequest',
      desc: '',
      args: [],
    );
  }

  /// `one field required given below:\n◉ title\n◉ description\n◉ image or video`
  String get createPostValidation {
    return Intl.message(
      'one field required given below:\n◉ title\n◉ description\n◉ image or video',
      name: 'createPostValidation',
      desc: '',
      args: [],
    );
  }

  /// `upload your cover picture`
  String get uploadYourCoverPicture {
    return Intl.message(
      'upload your cover picture',
      name: 'uploadYourCoverPicture',
      desc: '',
      args: [],
    );
  }

  /// `event color picker`
  String get hintEventColorPicker {
    return Intl.message(
      'event color picker',
      name: 'hintEventColorPicker',
      desc: '',
      args: [],
    );
  }

  /// `please select color`
  String get errorPleaseSelectColor {
    return Intl.message(
      'please select color',
      name: 'errorPleaseSelectColor',
      desc: '',
      args: [],
    );
  }

  /// `please enter the total number of guests`
  String get errorEnterTheTotalNumberOfGuest {
    return Intl.message(
      'please enter the total number of guests',
      name: 'errorEnterTheTotalNumberOfGuest',
      desc: '',
      args: [],
    );
  }

  /// `total number of guests`
  String get hintTotalNumberOfGuest {
    return Intl.message(
      'total number of guests',
      name: 'hintTotalNumberOfGuest',
      desc: '',
      args: [],
    );
  }

  /// `public event`
  String get btnPublicEvent {
    return Intl.message(
      'public event',
      name: 'btnPublicEvent',
      desc: '',
      args: [],
    );
  }

  /// `report`
  String get labelReport {
    return Intl.message(
      'report',
      name: 'labelReport',
      desc: '',
      args: [],
    );
  }

  /// `check in event`
  String get btnCheckInEvent {
    return Intl.message(
      'check in event',
      name: 'btnCheckInEvent',
      desc: '',
      args: [],
    );
  }

  /// `please enter the event name`
  String get errorPleaseEnterTheEventname {
    return Intl.message(
      'please enter the event name',
      name: 'errorPleaseEnterTheEventname',
      desc: '',
      args: [],
    );
  }

  /// `please enter an event description`
  String get errorPleaseEnterTheEventDescription {
    return Intl.message(
      'please enter an event description',
      name: 'errorPleaseEnterTheEventDescription',
      desc: '',
      args: [],
    );
  }

  /// `please select the event location`
  String get errorPleaseSelectEventLocation {
    return Intl.message(
      'please select the event location',
      name: 'errorPleaseSelectEventLocation',
      desc: '',
      args: [],
    );
  }

  /// `date`
  String get hintDate {
    return Intl.message(
      'date',
      name: 'hintDate',
      desc: '',
      args: [],
    );
  }

  /// `time`
  String get hintTIme {
    return Intl.message(
      'time',
      name: 'hintTIme',
      desc: '',
      args: [],
    );
  }

  /// `please enter the event duration`
  String get errorPleaseEnterTheEventDuration {
    return Intl.message(
      'please enter the event duration',
      name: 'errorPleaseEnterTheEventDuration',
      desc: '',
      args: [],
    );
  }

  /// `please select event type`
  String get errorPleaseSelectEventType {
    return Intl.message(
      'please select event type',
      name: 'errorPleaseSelectEventType',
      desc: '',
      args: [],
    );
  }

  /// `guest list`
  String get guestList {
    return Intl.message(
      'guest list',
      name: 'guestList',
      desc: '',
      args: [],
    );
  }

  /// `public`
  String get publicLabel {
    return Intl.message(
      'public',
      name: 'publicLabel',
      desc: '',
      args: [],
    );
  }

  /// `select camera source`
  String get labelSelectCameraSource {
    return Intl.message(
      'select camera source',
      name: 'labelSelectCameraSource',
      desc: '',
      args: [],
    );
  }

  /// `rsvp`
  String get textRsvp {
    return Intl.message(
      'rsvp',
      name: 'textRsvp',
      desc: '',
      args: [],
    );
  }

  /// `interested`
  String get textInterested {
    return Intl.message(
      'interested',
      name: 'textInterested',
      desc: '',
      args: [],
    );
  }

  /// `not interested`
  String get textNotinterested {
    return Intl.message(
      'not interested',
      name: 'textNotinterested',
      desc: '',
      args: [],
    );
  }

  /// `invite`
  String get textInvite {
    return Intl.message(
      'invite',
      name: 'textInvite',
      desc: '',
      args: [],
    );
  }

  /// `canceled`
  String get canceled {
    return Intl.message(
      'canceled',
      name: 'canceled',
      desc: '',
      args: [],
    );
  }

  /// `rsvp`
  String get rsvp {
    return Intl.message(
      'rsvp',
      name: 'rsvp',
      desc: '',
      args: [],
    );
  }

  /// `interested`
  String get interested {
    return Intl.message(
      'interested',
      name: 'interested',
      desc: '',
      args: [],
    );
  }

  /// `no guests found`
  String get labelNoGuestListFound {
    return Intl.message(
      'no guests found',
      name: 'labelNoGuestListFound',
      desc: '',
      args: [],
    );
  }

  /// `all`
  String get all {
    return Intl.message(
      'all',
      name: 'all',
      desc: '',
      args: [],
    );
  }

  /// `event filter`
  String get eventFilter {
    return Intl.message(
      'event filter',
      name: 'eventFilter',
      desc: '',
      args: [],
    );
  }

  /// `decline`
  String get decline {
    return Intl.message(
      'decline',
      name: 'decline',
      desc: '',
      args: [],
    );
  }

  /// `completed`
  String get completed {
    return Intl.message(
      'completed',
      name: 'completed',
      desc: '',
      args: [],
    );
  }

  /// `in progress`
  String get inProgress {
    return Intl.message(
      'in progress',
      name: 'inProgress',
      desc: '',
      args: [],
    );
  }

  /// `my events`
  String get myEvents {
    return Intl.message(
      'my events',
      name: 'myEvents',
      desc: '',
      args: [],
    );
  }

  /// `declined because`
  String get declinedBecause {
    return Intl.message(
      'declined because',
      name: 'declinedBecause',
      desc: '',
      args: [],
    );
  }

  /// `contact list`
  String get contactList {
    return Intl.message(
      'contact list',
      name: 'contactList',
      desc: '',
      args: [],
    );
  }

  /// `send invite`
  String get sendInvite {
    return Intl.message(
      'send invite',
      name: 'sendInvite',
      desc: '',
      args: [],
    );
  }

  /// `change permission`
  String get changePermission {
    return Intl.message(
      'change permission',
      name: 'changePermission',
      desc: '',
      args: [],
    );
  }

  /// `please select the event visibility`
  String get errorPleaseSelectTheEventVisibility {
    return Intl.message(
      'please select the event visibility',
      name: 'errorPleaseSelectTheEventVisibility',
      desc: '',
      args: [],
    );
  }

  /// `employee details`
  String get employeeDetails {
    return Intl.message(
      'employee details',
      name: 'employeeDetails',
      desc: '',
      args: [],
    );
  }

  /// `select your business schedule`
  String get selectYourBusinessSchedule {
    return Intl.message(
      'select your business schedule',
      name: 'selectYourBusinessSchedule',
      desc: '',
      args: [],
    );
  }

  /// `no follower list found`
  String get noFollowerListFound {
    return Intl.message(
      'no follower list found',
      name: 'noFollowerListFound',
      desc: '',
      args: [],
    );
  }

  /// `share your thoughts on this post …`
  String get shareYourThoughtsOnThisPost {
    return Intl.message(
      'share your thoughts on this post …',
      name: 'shareYourThoughtsOnThisPost',
      desc: '',
      args: [],
    );
  }

  /// `visibility permission`
  String get visibilityPermission {
    return Intl.message(
      'visibility permission',
      name: 'visibilityPermission',
      desc: '',
      args: [],
    );
  }

  /// `chat permission`
  String get chatPermission {
    return Intl.message(
      'chat permission',
      name: 'chatPermission',
      desc: '',
      args: [],
    );
  }

  /// `designation permission`
  String get designationPermission {
    return Intl.message(
      'designation permission',
      name: 'designationPermission',
      desc: '',
      args: [],
    );
  }

  /// `visibility`
  String get visibility {
    return Intl.message(
      'visibility',
      name: 'visibility',
      desc: '',
      args: [],
    );
  }

  /// `business location`
  String get businessLocation {
    return Intl.message(
      'business location',
      name: 'businessLocation',
      desc: '',
      args: [],
    );
  }

  /// `banner picture`
  String get bannerPicture {
    return Intl.message(
      'banner picture',
      name: 'bannerPicture',
      desc: '',
      args: [],
    );
  }

  /// `no posts found`
  String get noPostsFound {
    return Intl.message(
      'no posts found',
      name: 'noPostsFound',
      desc: '',
      args: [],
    );
  }

  /// `post location`
  String get postLocation {
    return Intl.message(
      'post location',
      name: 'postLocation',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
