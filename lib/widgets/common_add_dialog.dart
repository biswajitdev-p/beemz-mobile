import 'package:beemz/common/validator.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

class AddPhoneContactView extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController? contactEmailController;
  final TextEditingController mobileController;
  final VoidCallback? onTap;
  final Country country;
  final ValueSetter<Country> selectedCountry;

  const AddPhoneContactView({
    Key? key,
    required this.formKey,
    required this.nameController,
    required this.contactEmailController,
    required this.mobileController,
    this.onTap,
    required this.country,
    required this.selectedCountry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).titleAddContact,
                style: context.textTheme.displayLarge,
              ),
              const Gap(16),
              Text(
                S.of(context).descAddCotact,
                textAlign: TextAlign.center,
                style: context.textTheme.labelLarge,
              ),
              const Gap(16),
              TextFormField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                validator: validateName,
                decoration: InputDecoration(
                  label: Text(S.of(context).textUserName),
                ),
                textCapitalization: TextCapitalization.words,
              ),
              const Gap(8),
              TextFormField(
                controller: contactEmailController,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value.isNullOrEmpty && mobileController.text.trim().toString().isNullOrEmpty) {
                    return "email is required";
                  } else if (!value.isNullOrEmpty) {
                    return validateEmail(value);
                  }
                  return null;
                  // return   validateMobileNumberOrEmail(mobileController.text.trim().toString(), value);
                },
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text(S.of(context).email),
                ),
              ),
              const Gap(8),
              TextFormField(
                controller: mobileController,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(12),
                ],
                keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                validator: (value) {
                  if (value.isNullOrEmpty && (contactEmailController?.text.trim().toString().isNullOrEmpty ?? false)) {
                    return "mobile is required";
                  } else if (!value.isNullOrEmpty) {
                    return validateMobileNumber(value);
                  }
                  return null;
                  // return validateMobileNumberOrEmail(value, contactEmailController?.text.trim().toString());
                },
                decoration: InputDecoration(
                  hintText: "123 456 7890",
                  prefixIcon: CountryPicker(
                    country: country,
                    onCountrySelected: selectedCountry,
                  ),
                ),
              ),
              const Gap(16),
              ElevatedButton(
                onPressed: onTap,
                child: Text(S.of(context).titleAddContact),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
