import 'dart:async';
import 'dart:typed_data';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../other_profile/other_profile_step_2/other_profile_step_2.dart';

part 'my_contact_provider.dart';

class MyContactView extends StatefulWidget {
  const MyContactView({Key? key}) : super(key: key);

  static const String routeName = "my_contact_view";

  static Widget builder(BuildContext context) {
    var arg = context.args as int?;
    return ChangeNotifierProvider(
      create: (context) => MyContactProvider(context,arg ?? 0),
      child: const MyContactView(),
    );
  }

  @override
  State<MyContactView> createState() => _MyContactViewState();
}

class _MyContactViewState extends State<MyContactView> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<MyContactProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleBeemzContacts),
        actions: [
          context.read<MyContactProvider>().isLoading
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: context.colorScheme.background,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : IconButton(
                  onPressed: () {
                    context.read<MyContactProvider>().showSyncContactDialog();
                  },
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: AppImage.asset(
                    AppImages.syncIcon,
                    color: context.colorScheme.background,
                    fit: BoxFit.cover,
                  ),
                ),
          IconButton(
            onPressed: () {
              /*showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider<MyContactProvider>.value(
                      value: context.read<MyContactProvider>(),
                      child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: AddContactView()),
                    );
                  });*/

              context.read<MyContactProvider>().nameController.text = "";
              context.read<MyContactProvider>().contactEmailController.text = "";
              context.read<MyContactProvider>().mobileController.text = "";
              context.read<MyContactProvider>().country = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

              showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider.value(
                      value: context.read<MyContactProvider>(),
                      child: Consumer<MyContactProvider>(builder: (context, provider, _) {
                        return AddPhoneContactView(
                          formKey: provider.formKey,
                          nameController: provider.nameController,
                          contactEmailController: provider.contactEmailController,
                          mobileController: provider.mobileController,
                          country: provider.country,
                          selectedCountry: provider.selectedCountry,
                          onTap: () {
                            if (provider.formKey.currentState!.validate()) {
                              Navigator.of(context).pop();
                              provider.addContact();
                            }
                          },
                        );
                      }),
                    );
                  });
            },
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: AppImage.asset(
              AppImages.addAddress,
              color: context.colorScheme.background,
              fit: BoxFit.cover,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            padding: const EdgeInsetsDirectional.all(5),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceVariant.withOpacity(0.2),
              borderRadius: BorderRadius.circular(
                28,
              ),
            ),
            child: TabBar(
              controller: context.read<MyContactProvider>().tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  25.0,
                ),
                color: context.colorScheme.background,
              ),
              labelColor: context.colorScheme.primary,
              unselectedLabelColor: context.colorScheme.onSecondary,
              tabs: [
                Tab(
                  text: S.of(context).tabBeemzUser,
                ),
                Tab(
                  text: S.of(context).tabInviteUser,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
            child: TextField(
              controller: context.watch<MyContactProvider>().searchController,
              textInputAction: TextInputAction.search,
              onChanged: context.read<MyContactProvider>().searchUser,
              decoration: InputDecoration(
                hintText: S.of(context).hintSearch,
                contentPadding: EdgeInsetsDirectional.zero,
                prefixIcon: const AppImage.asset(
                  AppImages.search,
                  height: 2,
                  width: 2,
                ),
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            child: TabBarView(
              controller: context.read<MyContactProvider>().tabController,
              children: [
                context.watch<MyContactProvider>().beemzSearchList.isNotEmpty
                    ? ListView.separated(
                        itemBuilder: (BuildContext context, int index) {
                          var contactUserData = context.watch<MyContactProvider>().beemzSearchList[index];
                          return ListTile(
                            horizontalTitleGap: 12,
                            onTap: () {
                              context.read<MyContactProvider>().openOtherUserProfile(contactUserData);
                            },
                            leading: InkWell(
                              onTap: () {
                                if (contactUserData.permissions?.visibility.picture ?? true) {
                                  context.read<MyContactProvider>().openProfileImage(contactUserData.image ?? "");
                                }
                              },
                              child: AppImage.circleNetwork(
                                contactUserData.permissions?.visibility.picture ?? true
                                    ? Singletons.I.environment.config.imageUrl + (contactUserData.image ?? "")
                                    : "",
                                //Singletons.I.environment.config.imageUrl + (contactUserData.image ?? ""),
                                size: 46,
                                fit: BoxFit.cover,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                            ),
                            title: Text(
                              contactUserData.name,
                              style: context.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!(contactUserData.mobile).isNullOrEmpty) ...[
                                  Text(
                                    contactUserData.mobile,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: context.colorScheme.surfaceVariant,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(2),
                                  Text(
                                    contactUserData.email,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: context.colorScheme.surfaceVariant,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.mobile).isNullOrEmpty &&
                                    !(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(12),
                                ],
                              ],
                            ),
                            trailing: Selector<MyContactProvider, int>(
                              selector: (context, value) => value.beemzSearchList[index].isLinked,
                              builder: (context, linkedStatus, child) {
                                return InkWell(
                                  onTap: () {
                                    context.read<MyContactProvider>().userLink(index);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary,
                                        border: Border.all(
                                          color: context.colorScheme.primary,
                                        ),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      getStatusName(linkedStatus),
                                      style: context.textTheme.displayMedium?.copyWith(
                                        color: context.colorScheme.background,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(0),
                        itemCount: context.watch<MyContactProvider>().beemzSearchList.length,
                      )
                    : Center(
                        child: Text(
                          S.of(context).noBeemzUserFound,
                          style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                        ),
                      ),
                context.watch<MyContactProvider>().inviteUserSearchList.isNotEmpty
                    ? ListView.separated(
                        itemBuilder: (BuildContext context, int index) {
                          var contactUserData = context.read<MyContactProvider>().inviteUserSearchList[index];
                          return ListTile(
                            horizontalTitleGap: 12,
                            leading: /*contactUserData.contactImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(26),
                                    child: Image.memory(getStatus
                                      contactUserData.contactImage!,
                                      height: 46,
                                      width: 46,
                                    ),
                                  )
                                : */
                                AppImage.circleNetwork(
                              (contactUserData.permissions?.visibility.picture ?? true)
                                  ? Singletons.I.environment.config.imageUrl + (contactUserData.image ?? "")
                                  : "",
                              size: 46,
                              placeHolder: AppImages.userProfilePlaceHolder,
                            ),
                            title: Text(
                              contactUserData.name,
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!(contactUserData.mobile).isNullOrEmpty) ...[
                                  Text(
                                    contactUserData.mobile,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: context.colorScheme.surfaceVariant,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(2),
                                  Text(
                                    contactUserData.email,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: context.colorScheme.surfaceVariant,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.mobile).isNullOrEmpty &&
                                    !(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(12),
                                ],
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if((contactUserData.email).isNotEmpty&&(contactUserData.mobile).isNotEmpty)...[
                                  InkWell(
                                    onTap: () {
                                      sendEmail(
                                          contactUserData.email ?? "",
                                          Singletons.I.pref.userData?.fullName ??
                                              Singletons.I.pref.userData?.userName ??
                                              "");
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                      decoration: BoxDecoration(
                                          color: context.colorScheme.primary,
                                          border: Border.all(color: context.colorScheme.primary),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Text(
                                        S.of(context).btnEmail,
                                        style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                      ),
                                    ),
                                  ),
                                  const Gap(8),
                                  InkWell(
                                    onTap: () {
                                      sendSms(
                                          contactUserData.mobile,
                                          Singletons.I.pref.userData?.fullName ??
                                              Singletons.I.pref.userData?.userName ??
                                              "");
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                      decoration: BoxDecoration(
                                          color: context.colorScheme.primary,
                                          border: Border.all(color: context.colorScheme.primary),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Text(
                                        S.of(context).btnSms,
                                        style: context.textTheme.displayMedium
                                            ?.copyWith(color: context.colorScheme.background),
                                      ),
                                    ),
                                  ),
                                ]else ...[
                                  if((contactUserData.email).isNotEmpty)...[
                                    InkWell(
                                      onTap: () {
                                        sendEmail(
                                            contactUserData.email ?? "",
                                            Singletons.I.pref.userData?.fullName ??
                                                Singletons.I.pref.userData?.userName ??
                                                "");
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary,
                                            border: Border.all(color: context.colorScheme.primary),
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).btnEmail,
                                          style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                        ),
                                      ),
                                    ),
                                  ] else if((contactUserData.mobile).isNotEmpty)...[
                                    InkWell(
                                      onTap: () {
                                        sendSms(
                                            contactUserData.mobile,
                                            Singletons.I.pref.userData?.fullName ??
                                                Singletons.I.pref.userData?.userName ??
                                                "");
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary,
                                            border: Border.all(color: context.colorScheme.primary),
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).btnSms,
                                          style: context.textTheme.displayMedium
                                              ?.copyWith(color: context.colorScheme.background),
                                        ),
                                      ),
                                    ),
                                  ],
                                  const Gap(8),
                                  InkWell(
                                    onTap: () {
                                      inviteUser(Singletons.I.pref.userData?.fullName ??
                                          Singletons.I.pref.userData?.userName ??
                                          "");
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                      decoration: BoxDecoration(
                                          color: context.colorScheme.primary,
                                          border: Border.all(color: context.colorScheme.primary),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Text(
                                        S.of(context).btnInvite,
                                        style: context.textTheme.displayMedium
                                            ?.copyWith(color: context.colorScheme.background),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(6),
                        itemCount: context.read<MyContactProvider>().inviteUserSearchList.length,
                      )
                    : Center(
                        child: Text(
                          S.of(context).noInviteUserFound,
                          style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AddContactView extends StatefulWidget {
  const AddContactView({Key? key}) : super(key: key);

  @override
  State<AddContactView> createState() => _AddContactViewState();
}

class _AddContactViewState extends State<AddContactView> {
  @override
  Widget build(BuildContext context) {
    context.read<MyContactProvider>().mobileController.text = "";
    context.read<MyContactProvider>().nameController.text = "";
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
      child: Form(
        key: context.read<MyContactProvider>().formKey,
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
              controller: context.read<MyContactProvider>().nameController,
              textInputAction: TextInputAction.next,
              validator: validateName,
              decoration: InputDecoration(
                label: Text(S.of(context).textUserName),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const Gap(8),
            TextFormField(
              controller: context.read<MyContactProvider>().mobileController,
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
                  country: context.watch<MyContactProvider>().country,
                  onCountrySelected: context.watch<MyContactProvider>().selectedCountry,
                ),
              ),
            ),
            const Gap(16),
            ElevatedButton(
              onPressed: () {
                if (context.read<MyContactProvider>().formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  context.read<MyContactProvider>().addContact();
                }
              },
              child: Text(S.of(context).titleAddContact),
            ),
          ],
        ),
      ),
    );
  }
}
