import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/add_address/add_address_provider.dart';
import 'package:beemz/ui/bulk_address/bulk_argument.dart';
import 'package:beemz/ui/individual_signup/location/location.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:core/core.dart';
import 'package:country_picker/country_picker.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'bulk_address_provider.dart';

class BulkAddressView extends StatefulWidget {
  BulkAddressView({Key? key, required this.argument}) : super(key: key);
  BulkArgument argument;
  static const String routeName = "bulk_address_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as BulkArgument;
    return ChangeNotifierProvider(
      create: (context) => BulkAddressProvider(
        context,
        country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode),
        bulkAddressList: argument.bulkAddressModel
      ),
      child: BulkAddressView(argument: argument),
    );
  }

  @override
  State<BulkAddressView> createState() => _BulkAddressViewState();
}

class _BulkAddressViewState extends State<BulkAddressView> {


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<BulkAddressProvider>().bulkAddressList.clear();
        Navigator.of(context).pop();
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleAddBulkAddress),
          onBackTap: () {
            context.read<BulkAddressProvider>().bulkAddressList.clear();
            Navigator.of(context).pop();
          },
        ),
        body: Consumer<BulkAddressProvider>(
          builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Form(
                key: context.read<BulkAddressProvider>().formKey,
                child: ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      context.read<BulkAddressProvider>().index = index;
                      var businessAddress = value.bulkAddressList[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${index + 1} address',
                                style: context.textTheme.titleMedium?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                onPressed: () {
                                  value.bulkAddressList.removeAt(index);
                                },
                                icon: AppImage.asset(
                                  AppImages.delete,
                                  color: context.colorScheme.error,
                                  fit: BoxFit.cover,
                                ),
                              )
                            ],
                          ),
                          const Gap(15),
                          TextFormField(
                            controller: value.bulkAddressList[index].businessNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              hintText: (S.of(context).businessName),
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                          const Gap(24),
                          TextFormField(
                            controller: value.bulkAddressList[index].businessLocationNameController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              hintText: (S.of(context).businessLocationName),
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                          const Gap(24),
                          TextFormField(
                            controller: value.bulkAddressList[index].physicalAddressController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              hintText: (S.of(context).physicalAddress),
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                          const Gap(24),
                          OutlinedButton(
                            onPressed: () {
                              context.read<BulkAddressProvider>().openMap(businessAddress);
                            },
                            style: ButtonStyle(
                              shape: MaterialStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
                            ),
                            child: Text(
                              S.of(context).btnSelectAddressFromMap,
                              style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.primary),
                            ),
                          ),
                          const Gap(24),
                          TextFormField(
                            controller: value.bulkAddressList[index].descriptionController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              hintText: (S.of(context).Description),
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                          const Gap(24),
                          TextFormField(
                            controller: value.bulkAddressList[index].emailController,
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.next,
                            validator: validateEmail,
                            decoration: InputDecoration(
                              hintText: (S.of(context).email),
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          ),
                          const Gap(24),
                          TextFormField(
                            controller: value.bulkAddressList[index].mobileController,
                            textInputAction: TextInputAction.done,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(12),
                            ],
                            keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                            validator: validateMobileNumber,
                            decoration: InputDecoration(
                              hintText: "123 456 7890",
                              prefixIcon: CountryPicker(
                                country: context.read<BulkAddressProvider>().country,
                                onCountrySelected: context.read<BulkAddressProvider>().selectedCountry,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Gap(24);
                    },
                    itemCount: context.read<BulkAddressProvider>().bulkAddressList.length),
              ),
            );
          },
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
              padding: EdgeInsets.only(top: 15, left: 15, right: 15, bottom: context.bottomInset + 8),
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<BulkAddressProvider>().onTapSaveChanges();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).btnSubmit,
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                ),
              )),
        ),
      ),
    );
  }
}
