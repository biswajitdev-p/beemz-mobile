import 'dart:async';
import 'dart:math';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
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
import 'package:fluttertoast/fluttertoast.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'employee_contact_provider.dart';

class EmployeeContactView extends StatefulWidget {
  const EmployeeContactView({Key? key}) : super(key: key);

  static const String routeName = "employee_contact_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => EmployeeContactProvider(context, args),
      child: const EmployeeContactView(),
    );
  }

  @override
  State<EmployeeContactView> createState() => _EmployeeContactViewState();
}

class _EmployeeContactViewState extends State<EmployeeContactView> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<EmployeeContactProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CommonAppBar(
        title: Text(S.of(context).employeeLinking),
        actions: [
          context.read<EmployeeContactProvider>().isLoading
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
                    context.read<EmployeeContactProvider>().showSyncContactDialog();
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
                    return ChangeNotifierProvider<EmployeeContactProvider>.value(
                      value: context.read<EmployeeContactProvider>(),
                      child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: AddContactView()),
                    );
                  });*/

              context.read<EmployeeContactProvider>().nameController.text = "";
              context.read<EmployeeContactProvider>().contactEmailController.text = "";
              context.read<EmployeeContactProvider>().mobileController.text = "";
              context.read<EmployeeContactProvider>().country = CountryPickerUtils.getCountryByPhoneCode("27");

              showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider.value(
                      value: context.read<EmployeeContactProvider>(),
                      child: Consumer<EmployeeContactProvider>(builder: (context, provider, _) {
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
      body: SafeArea(
        child: Column(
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
                controller: context.read<EmployeeContactProvider>().tabController,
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
                    text: S.of(context).followList,
                  ),
                  Tab(
                    text: S.of(context).tabBeemzUser,
                  ),
                  Tab(
                    text: S.of(context).tabInviteUser,
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: context.watch<EmployeeContactProvider>().tabController,
                children: [
                  linkContact(),
                  beemzUser(),
                  inviteNewUser(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  linkContact() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.watch<EmployeeContactProvider>().searchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<EmployeeContactProvider>().searchUser,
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
        Expanded(
          child: context.watch<EmployeeContactProvider>().employeeSuggestionSearchList.isNotEmpty
              ? Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          var contactUserData = context.watch<EmployeeContactProvider>().employeeSuggestionSearchList[index];
                          return ListTile(
                            onTap: () {
                              context.read<EmployeeContactProvider>().openOtherUserProfile(contactUserData.id ?? "");
                            },
                            horizontalTitleGap: 12,
                            leading: AppImage.circleNetwork(
                              contactUserData.permissions?.visibility.picture ?? true
                                  ? "${Singletons.I.environment.config.imageUrl}${contactUserData.profilePic ?? ""}"
                                  : "",
                              size: 46,
                              placeHolder: AppImages.placeholderSquare,
                            ),
                            title: Text(
                              contactUserData.fullName ?? contactUserData.name ?? "",
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                            ),
                            subtitle: Text(
                              (contactUserData.name ?? "").isNotEmpty ? "@${contactUserData.name}" : "@${contactUserData.fullName}",
                              style: context.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                            ),
                            trailing: InkWell(
                                onTap: () {
                                  if (Singletons.I.pref.businessData?.addEmpLimit == Singletons.I.pref.businessData?.addEmpUsed) {
                                    context.read<EmployeeContactProvider>().showEmpRequest();
                                  } else if (contactUserData.employeeStatus == 0 || contactUserData.employeeStatus == 3) {
                                    context.read<EmployeeContactProvider>().startTimeController.clear();
                                    context.read<EmployeeContactProvider>().endTimeController.clear();
                                    showDialog(
                                        context: context,
                                        builder: (_) {
                                          return ChangeNotifierProvider<EmployeeContactProvider>.value(
                                            value: context.read<EmployeeContactProvider>(),
                                            child: Dialog(
                                                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                                                child: EmployeeRequestDialog(
                                                  tabIndex: context.read<EmployeeContactProvider>().tabController.index.round(),
                                                  userName: contactUserData.name ?? "",
                                                  name: contactUserData.fullName ?? "",
                                                  userId: contactUserData.id ?? "",
                                                  image: contactUserData.profilePic ?? "",
                                                )),
                                          );
                                        });
                                  }
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    /*if (contactUserData.employeeStatus ==
                                        3) ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.error
                                                .withOpacity(0.1),
                                            border: Border.all(
                                                color:
                                                    context.colorScheme.error),
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).txtRejected,
                                          style: context.textTheme.displayMedium
                                              ?.copyWith(
                                            color: context.colorScheme.error,
                                          ),
                                        ),
                                      ),
                                    ] else*/
                                    if (contactUserData.employeeStatus == 2) ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary,
                                            border: Border.all(color: context.colorScheme.primary),
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).btnAdded,
                                          style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                        ),
                                      )
                                    ] else if (contactUserData.employeeStatus == 1) ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary.withOpacity(0.1),
                                            border: Border.all(color: context.colorScheme.primary),
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).requested,
                                          style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
                                        ),
                                      ),
                                    ] else ...[
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                        decoration: BoxDecoration(
                                            color: context.colorScheme.primary,
                                            border: Border.all(color: context.colorScheme.primary),
                                            borderRadius: BorderRadius.circular(8)),
                                        child: Text(
                                          S.of(context).link,
                                          style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                        ),
                                      )
                                    ],
                                  ],
                                )),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(0),
                        itemCount: context.read<EmployeeContactProvider>().employeeSuggestionSearchList.length,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        S.of(context).youCanLinkAsEmployeeByClickOnLinkButton,
                        textAlign: TextAlign.center,
                        style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.primary, fontSize: 14),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    S.of(context).noLinkContactFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  beemzUser() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.watch<EmployeeContactProvider>().searchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<EmployeeContactProvider>().searchUser,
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
        Expanded(
          child: context.watch<EmployeeContactProvider>().beemzSearchList.isNotEmpty
              ? Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          var contactUserData = context.watch<EmployeeContactProvider>().beemzSearchList[index];
                          return ListTile(
                            horizontalTitleGap: 12,
                            onTap: () {
                              context.read<EmployeeContactProvider>().openOtherUserProfile(contactUserData.userId ?? "");
                            },
                            leading: AppImage.circleNetwork(
                              contactUserData.permissions?.visibility.picture ?? true
                                  ? Singletons.I.environment.config.imageUrl + (contactUserData.image ?? "")
                                  : "",
                              size: 46,
                              fit: BoxFit.fill,
                              placeHolder: AppImages.userProfilePlaceHolder,
                            ),
                            title: Text(
                              contactUserData.name,
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!(contactUserData.mobile).isNullOrEmpty) ...[
                                  Text(
                                    contactUserData.mobile,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(2),
                                  Text(
                                    contactUserData.email,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                        fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                                if (!(contactUserData.mobile).isNullOrEmpty && !(contactUserData.email).isNullOrEmpty) ...[
                                  const Gap(12),
                                ],
                              ],
                            ),
                            trailing: Selector<EmployeeContactProvider, int>(
                              selector: (context, value) => value.beemzSearchList[index].isEmployee,
                              builder: (context, linkedStatus, child) {
                                return InkWell(
                                  onTap: () {
                                    print("hiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
                                    /*context.read<EmployeeContactProvider>().userLink(index);*/
                                   // Log.success(Singletons.I.pref.businessData?.addEmpLimit);
                                   // Log.success(Singletons.I.pref.businessData?.addEmpUsed);

                                    setState(() {
                                      if (Singletons.I.pref.businessData?.addEmpLimit == Singletons.I.pref.businessData?.addEmpUsed) {
                                        context.read<EmployeeContactProvider>().showEmpRequest();
                                      } else if ((contactUserData.isEmployee == 0 || contactUserData.isEmployee == 3)) {
                                        context.read<EmployeeContactProvider>().startTimeController.clear();
                                        context.read<EmployeeContactProvider>().endTimeController.clear();
                                        showDialog(
                                            context: context,
                                            builder: (_) {
                                              return ChangeNotifierProvider<EmployeeContactProvider>.value(
                                                value: context.read<EmployeeContactProvider>(),
                                                child: Dialog(
                                                    insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                                                    child: EmployeeRequestDialog(
                                                      tabIndex: context.read<EmployeeContactProvider>().tabController.index.round(),
                                                      userName: contactUserData.name,
                                                      name: contactUserData.name,
                                                      userId: contactUserData.userId ?? "",
                                                      image: contactUserData.image ?? "",
                                                    )),
                                              );
                                            });
                                      }
                                    });
                                  },
                                  child: linkedStatus == 1 ? Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary.withOpacity(0.1),
                                        border: Border.all(color: context.colorScheme.primary),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).requested,
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
                                    ),
                                  ) : Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      getEmployeeStatusName(linkedStatus),
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(0),
                        itemCount: context.watch<EmployeeContactProvider>().beemzSearchList.length,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        S.of(context).youCanLinkAsEmployeeByClickOnLinkButton,
                        textAlign: TextAlign.center,
                        style: context.textTheme.headlineLarge?.copyWith(color: context.colorScheme.primary, fontSize: 14),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    S.of(context).noBeemzEmployeeFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  inviteNewUser() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.watch<EmployeeContactProvider>().searchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<EmployeeContactProvider>().searchUser,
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
        Expanded(
          child: context.watch<EmployeeContactProvider>().inviteUserSearchList.isNotEmpty
              ? ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    var contactUserData = context.read<EmployeeContactProvider>().inviteUserSearchList[index];
                    return ListTile(
                      horizontalTitleGap: 12,
                      leading: /*contactUserData.contactImage != null
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(26),
                                          child: Image.memory(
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
                                  fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                            ),
                          ],
                          if (!(contactUserData.email).isNullOrEmpty) ...[
                            const Gap(2),
                            Text(
                              contactUserData.email,
                              style: context.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                            ),
                          ],
                          if (!(contactUserData.mobile).isNullOrEmpty && !(contactUserData.email).isNullOrEmpty) ...[
                            const Gap(12),
                          ],
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if ((contactUserData.email).isNotEmpty && (contactUserData.mobile).isNotEmpty) ...[
                            InkWell(
                              onTap: () {
                                sendEmail(contactUserData.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                                sendSms(contactUserData.mobile, Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    border: Border.all(color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnSms,
                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                ),
                              ),
                            ),
                          ] else ...[
                            if ((contactUserData.email).isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendEmail(contactUserData.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                            ] else if ((contactUserData.mobile).isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendSms(contactUserData.mobile, Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnSms,
                                    style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                  ),
                                ),
                              ),
                            ],
                            const Gap(8),
                            InkWell(
                              onTap: () {
                                inviteUser(Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    border: Border.all(color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnInvite,
                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => const Gap(0),
                  itemCount: context.read<EmployeeContactProvider>().inviteUserSearchList.length,
                )
              : Center(
                  child: Text(
                    S.of(context).noInviteEmployeeFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }
}

class EmployeeRequestDialog extends StatefulWidget {
  final int tabIndex;
  final String image;
  final String name;
  final String userId;
  final String userName;

  const EmployeeRequestDialog({
    Key? key,
    required this.tabIndex,
    required this.image,
    required this.name,
    required this.userId,
    required this.userName,
  }) : super(key: key);

  @override
  State<EmployeeRequestDialog> createState() => _EmployeeRequestDialogState();
}

class _EmployeeRequestDialogState extends State<EmployeeRequestDialog> {
  @override
  Widget build(BuildContext context) {
    var tabIndex = widget.tabIndex;

    // Log.debug("Indexes ::- $tabIndex");
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).titleAssignAsEmployee,
                  style: context.textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const Gap(30),
                Row(
                  children: [
                    AppImage.circleNetwork(
                      "${Singletons.I.environment.config.imageUrl}${widget.image}",
                      size: 40,
                      placeHolder: AppImages.placeholderSquare,
                    ),
                    const Gap(12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const Gap(4),
                        Text(
                          widget.userName.isEmpty ? S.of(context).notAvailable : widget.userName,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
          const Divider(
            color: AppColor.lightGray,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).titleDesignation,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                TextFormField(
                  controller: context.watch<EmployeeContactProvider>().marketingController,
                  decoration: InputDecoration(
                    label: Text(
                      S.of(context).titleDesignation,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                  ),
                ),
                const Gap(26),
                Text(
                  S.of(context).workingDays,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var day = context.read<EmployeeContactProvider>().days[index];
                        return InkWell(
                          onTap: () {
                            context.read<EmployeeContactProvider>().onTapDaySelect(index);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: ShapeDecoration(
                              color: day.isSelect ? context.colorScheme.primary : context.colorScheme.surface,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25), side: BorderSide(color: context.colorScheme.primary)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  context.read<EmployeeContactProvider>().days[index].name,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(fontSize: 16, color: day.isSelect ? context.colorScheme.surface : context.colorScheme.primary),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const Gap(9);
                      },
                      itemCount: context.watch<EmployeeContactProvider>().days.length),
                ),
                const Gap(26),
                Text(
                  S.of(context).titleWorkHour,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: TextFormField(
                        controller: context.read<EmployeeContactProvider>().startTimeController,
                        readOnly: true,
                        onTap: () {
                          context.read<EmployeeContactProvider>().selectTime(type: 'first');
                        },
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decStartTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                    const Gap(10),
                    /*Flexible(
                      child: InkWell(
                        onTap: () {
                          context.read<EmployeeContactProvider>().selectTime(type: 'second');
                        },
                        child: Container(
                          padding: const EdgeInsetsDirectional.only(top: 16, bottom: 16, end: 40, start: 40),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColor.grey)),
                          child: Center(
                            child: context.watch<EmployeeContactProvider>().endTime == TimeOfDay.now()
                                ? Text(
                                    S.of(context).decEndTime,
                                    style: context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                    ),
                                  )
                                : Text(context.watch<EmployeeContactProvider>().endTimeText),
                          ),
                        ),
                      ),
                    ),*/
                    Flexible(
                      child: TextFormField(
                        controller: context.read<EmployeeContactProvider>().endTimeController,
                        readOnly: true,
                        onTap: () {
                          context.read<EmployeeContactProvider>().selectTime(type: 'second');
                        },
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decEndTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    )
                  ],
                ),
                const Gap(26),
                DropdownButtonFormField<BusinessAddress>(
                  isDense: true,
                  isExpanded: true,
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  selectedItemBuilder: (context) => context.read<EmployeeContactProvider>().addressList.map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${map.businessName ?? ""} - ${map.businessLocationName ?? ""}",
                            maxLines: 1,
                            style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                  items: context.read<EmployeeContactProvider>().addressList.map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return DropdownMenuItem(
                        value: map,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              map.businessName ?? "",
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const Gap(5),
                            Text(
                              map.businessLocationName ?? "",
                              style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            ),
                            const Gap(5),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (BusinessAddress? val) {
                    context.read<EmployeeContactProvider>().selectedBranch = val?.id ?? "";
                  },
                  value: context.watch<EmployeeContactProvider>().businessAddress,
                ),
                const Gap(26),
                ElevatedButton(
                    onPressed: () {
                      context.read<EmployeeContactProvider>().onTapConfirm(userId: widget.userId, tabIndex: widget.tabIndex);
                    },
                    child: Text(S.of(context).btnConfirm))
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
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
    context.read<EmployeeContactProvider>().mobileController.text = "";
    context.read<EmployeeContactProvider>().nameController.text = "";
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
      child: Form(
        key: context.read<EmployeeContactProvider>().formKey,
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
              controller: context.read<EmployeeContactProvider>().nameController,
              textInputAction: TextInputAction.next,
              validator: validateName,
              decoration: InputDecoration(
                label: Text(S.of(context).textUserName),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const Gap(8),
            TextFormField(
              controller: context.read<EmployeeContactProvider>().mobileController,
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
                  country: context.watch<EmployeeContactProvider>().country,
                  onCountrySelected: context.watch<EmployeeContactProvider>().selectedCountry,
                ),
              ),
            ),
            const Gap(16),
            ElevatedButton(
              onPressed: () {
                if (context.read<EmployeeContactProvider>().formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  context.read<EmployeeContactProvider>().addContact();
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
