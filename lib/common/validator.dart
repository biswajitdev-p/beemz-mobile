import 'package:beemz/generated/l10n.dart';
import 'package:helpers/helpers.dart';

String? validateMobileNumber(String? value) {
  RegExp regex = RegExp(r'.{8,12}.*$');
  if (value == null) {
    return null;
  } else if (!regex.hasMatch(value.trim())) {
    return S.current.errorMobileNumberInvalid;
  } else {
    return null;
  }
}

String? validateMobileNumberOrEmail(String? mobile, String? email) {
 // print("mobile $mobile, email $email");
  RegExp regex = RegExp(r'.{8,12}.*$');
  RegExp regexEmail = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  if (email.isNullOrEmpty && mobile.isNullOrEmpty) {
    return S.current.emailOrPhoneIsRequired;
  } else if (email != null && !regexEmail.hasMatch(email.trim())) {
    return S.current.errorEmailInvalid;
  } else if (mobile != null && !regex.hasMatch(mobile.trim())) {
    return S.current.errorMobileNumberInvalid;
  } else {
    return null;
  }
}

String? validateIdNumber(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorPleaseEnterIdNumber;
  } else {
    return null;
  }
}

String? validateAddress(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterAddress;
  } else {
    return null;
  }
}

String? validateBio(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterBio;
  } /*else if (value.length <= 1000) {
    return S.current.pleaseEnterMoreText;
  }*/ else {
    return null;
  }
}

String? validateDesc(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.pleaseEnterDescription;
  } else {
    return null;
  }
}

String? validateSubject(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.pleaseEnterSubject;
  } else {
    return null;
  }
}

String? validateMessage(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorPleaseEnterMessage;
  } else {
    return null;
  }
}

String? validateStatus(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterStatus;
  } else {
    return null;
  }
}

String? validateUserName(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterUsername;
  } else {
    return null;
  }
}

String? validateBusinessName(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterBusinessName;
  } else {
    return null;
  }
}

String? validateFullName(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEnterFullName;
  } else {
    return null;
  }
}

String? validateDesignation(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorDesignation;
  } else {
    return null;
  }
}

String? validateStartTime(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorStartTime;
  } else {
    return null;
  }
}

String? validateEndTime(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.errorEndTime;
  } else {
    return null;
  }
}

String? validateReason(String? value) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return "please enter reason";
  } else {
    return null;
  }
}

String? validateEmail(String? value) {
  RegExp regex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  if (value == null) {
    return null;
  } else if (!regex.hasMatch(value.trim())) {
    return S.current.errorEmailInvalid;
  } else {
    return null;
  }
}

/*String? validatePassword(String? value) {
  if (value == null) {
    return null;
  } else if (value.isEmpty) {
    return S.current.errorPasswordIsEmpty;
  } else if (!RegExp(kPasswordPattern).hasMatch(value.trim())) {
    return S.current.errorPasswordInvalid;
  }  else {
    return null;
  }
}*/

String? validatePassword(String? value) {
  RegExp regex = RegExp(r'.{6,12}.*$');
  if (value == null) {
    return null;
  } else if (value.isEmpty) {
    return S.current.errorPasswordIsEmpty;
  } else if (!regex.hasMatch(value.trim())) {
    return S.current.passworderrorlength;
  } else {
    return null;
  }
}

String? validateConfirmPassword(String? oldValue, String? newValue) {
  if (newValue == null) {
    return null;
  } else if (newValue.isEmpty) {
    return S.current.errorPasswordIsEmpty;
  } else if (oldValue!.isEmpty) {
    return S.current.errorConfirmPasswordIsEmpty;
  } else if (oldValue != newValue) {
    return S.current.errorConfirmPassword;
  } else {
    return null;
  }
}

String? validateEmptyField(String? value, String fieldName) {
  if (value == null) {
    return null;
  } else if (value.trim().isEmpty) {
    return S.current.emptyValidation(fieldName);
  } else {
    return null;
  }
}

String? validateName(String? value) {
  String pattern = r'(^[a-z,A-Z, ,_,0-9])';
  RegExp regExp = RegExp(pattern);

  if (value == null || value.isEmpty) {
    return S.current.errorNameIsEmpty;
  } else if (!regExp.hasMatch(value)) {
    return "Name must be a-z, A-Z, 0-9 and _";
  }
  return null;
}

String? validateZipCode(String? value) {
  if (value == null) {
    return null;
  } else if (value.isEmpty) {
    return S.current.errorZipCodeIsEmpty;
  } else if (value.replaceAll(" ", "").length < 6 || value.replaceAll(" ", "").length > 6) {
    return S.current.errorZipCodeLength;
  } else {
    return null;
  }
}
