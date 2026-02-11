import 'dart:async';
import 'dart:io';

import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view_provider.dart';
import 'package:beemz/ui/event_ui/event_create_cancel_view.dart';
import 'package:beemz/ui/main_view/main_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'invite_people_provider.dart';

class InvitePeopleView extends StatefulWidget {
  const InvitePeopleView({Key? key}) : super(key: key);

  static const String routeName = "/invite_people_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)!.settings.arguments as InvitePeopleModel?;
    return ChangeNotifierProvider(
      create: (context) => InvitePeopleProvider(context, argument),
      child: const InvitePeopleView(),
    );
  }

  @override
  State<InvitePeopleView> createState() => _InvitePeopleViewState();
}

class _InvitePeopleViewState extends State<InvitePeopleView> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    if (context.read<InvitePeopleProvider>().tabController == null) {
      context.read<InvitePeopleProvider>().initTab(this);
    }
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          /*context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == "" ?*/
          S.of(context).invitePeople /*: S.of(context).guestList*/,
        ),
        onBackTap: () {
          if (context.read<InvitePeopleProvider>().invitePeopleModel?.isFromCreateUpdate ?? false) {
            Singletons.I.eventBus.fire(AppConstants.updateEvent);
          }
          Navigator.of(context).pop();
        },
        actions: [
          context.read<InvitePeopleProvider>().isLoading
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
              context.read<InvitePeopleProvider>().showSyncContactDialog();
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
                    return ChangeNotifierProvider<InvitePeopleProvider>.value(
                      value: context.read<InvitePeopleProvider>(),
                      child: const Dialog(insetPadding: EdgeInsets.symmetric(horizontal: 20), child: AddContactView()),
                    );
                  });*/

              context.read<InvitePeopleProvider>().nameController.text = "";
              context.read<InvitePeopleProvider>().contactEmailController.text = "";
              context.read<InvitePeopleProvider>().mobileController.text = "";
              context.read<InvitePeopleProvider>().country = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

              showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider.value(
                      value: context.read<InvitePeopleProvider>(),
                      child: Consumer<InvitePeopleProvider>(builder: (context, provider, _) {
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
      body: /*context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == ""
          ?*/
          Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsetsDirectional.all(5),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceVariant.withOpacity(0.2),
              borderRadius: BorderRadius.circular(
                28,
              ),
            ),
            child: TabBar(
              controller: context.read<InvitePeopleProvider>().tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  25.0,
                ),
                color: context.colorScheme.background,
              ),
              labelColor: context.colorScheme.primary,
              unselectedLabelColor: context.colorScheme.onSecondary,
              tabs: [
                if (context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == "") ...[
                  Tab(
                    text: S.of(context).linkList,
                  ),
                ],
                Tab(
                  text: S.of(context).followList,
                ),
                Tab(
                  text: S.of(context).contactList,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: TextFormField(
              controller: context.read<InvitePeopleProvider>().searchController,
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
              onChanged: context.read<InvitePeopleProvider>().searchInvitePeople,
              decoration: InputDecoration(
                hintText: MaterialLocalizations.of(context).searchFieldLabel,
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: context.colorScheme.surfaceVariant,
                ),
                prefixIcon: IconButton(
                  splashRadius: 24,
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                ),
              ),
            ),
          ),
          if (context.watch<InvitePeopleProvider>().tabController!.index != 2) ...[
            const Gap(12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  if (context.watch<InvitePeopleProvider>().tabController!.index == 0 &&
                      context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == "") ...[
                    SizedBox(
                      height: 24.0,
                      width: 24.0,
                      child: Checkbox(
                           side: BorderSide(
                                    color: context.theme.primaryColorDark,// Set the border color to purple
                                  ),
                                        fillColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return context.theme.primaryColorDark;
                            }
                            return context.colorScheme.surface;
                          }), 
                        value: context.watch<InvitePeopleProvider>().selectAllLinkList,
                        onChanged: (value) => context.read<InvitePeopleProvider>().onChangeCheckBox(
                              "selectAllLinkList",
                              value!,
                            ),
                      ),
                    ),
                  ] else ...[
                    SizedBox(
                      height: 24.0,
                      width: 24.0,
                      child: Checkbox(
                           side: BorderSide(
                                    color: context.theme.primaryColorDark,// Set the border color to purple
                                  ),
                                        fillColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return context.theme.primaryColorDark;
                            }
                            return context.colorScheme.surface;
                          }), 
                        value: context.watch<InvitePeopleProvider>().selectAllFollowList,
                        onChanged: (value) => context.read<InvitePeopleProvider>().onChangeCheckBox(
                              "selectAllFollowList",
                              value!,
                            ),
                      ),
                    ),
                  ],
                  const Gap(8),
                  Text(
                    "select all",
                    style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TabBarView(
                controller: context.read<InvitePeopleProvider>().tabController,
                children: [
                  if (context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == "") ...[
                    linkListView(),
                  ],
                  followListView(),
                  phoneContactView(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
          child: (context.read<InvitePeopleProvider>().invitePeopleModel?.businessId == "")
              ? context.watch<InvitePeopleProvider>().tabController!.index <= 1
                  ? getBottomFinishButton()
                  : const SizedBox.shrink()
              : context.watch<InvitePeopleProvider>().tabController!.index == 0
                  ? getBottomFinishButton()
                  : const SizedBox.shrink()),
    );
  }

  getBottomFinishButton() {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 4,
        bottom: context.bottomPadding + 12,
      ),
      child: context.watch<InvitePeopleProvider>().selectedUserList.isNotEmpty
          ? ElevatedButton(
              onPressed: context.read<InvitePeopleProvider>().onFinish,
              child: Text(
                "send invitation & finish",
                style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 16,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            )
          : ElevatedButton(
              onPressed: context.read<InvitePeopleProvider>().onFinish,
              child: Text(
                S.of(context).btnFinish,
                style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 16,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ),
    );
  }

  linkListView() {
    return Column(
      children: [
        Expanded(
          child: (context.watch<InvitePeopleProvider>().linkedListSearchData.isNotEmpty)
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(12),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  itemCount: (context.watch<InvitePeopleProvider>().linkedListSearchData.length),
                  itemBuilder: (context, index) {
                    var data = (context.watch<InvitePeopleProvider>().linkedListSearchData[index]);
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (data.isInvitations == -1) ...[
                          SizedBox(
                            height: 24.0,
                            width: 24.0,
                            child: Checkbox(
                                 side: BorderSide(
                                    color: context.theme.primaryColorDark,// Set the border color to purple
                                  ),
                                        fillColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return context.theme.primaryColorDark;
                            }
                            return context.colorScheme.surface;
                          }), 
                              value: context.watch<InvitePeopleProvider>().selectedUserList.contains(data.recipient),
                              onChanged: (value) => context.read<InvitePeopleProvider>().selectUserList(value!, data, isFromFollow: false),
                            ),
                          ),
                          const Gap(8),
                        ],
                        AppImage.circleNetwork(
                          Singletons.I.environment.config.imageUrl + (data.userImage ?? ""),
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ((data.fullName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                                    ? "${data.fullName}"
                                    : data.fullName ?? "${data.userName}",
                                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                              ),
                              const Gap(2),
                              Row(
                                children: [
                                  if (((data.userName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)) ...[
                                    Expanded(
                                      child: Text(
                                        "@ ${data.userName ?? ""}",
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: context.colorScheme.surfaceVariant,
                                        ),
                                      ),
                                    )
                                  ] else ...[
                                    Expanded(
                                      child: Text(
                                        "@ ${data.fullName ?? data.fullName}",
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: context.colorScheme.surfaceVariant,
                                        ),
                                      ),
                                    )
                                  ],
                                  const Gap(2),
                                ],
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            if (data.isInvitations == -1) {
                              context.read<InvitePeopleProvider>().sentInvitation(index, "link", data.recipient);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                                color: getBackgroundColorForInvite(data.isInvitations ?? -1),
                                border: Border.all(
                                    color: data.isInvitations == 0
                                        ? context.colorScheme.onSurface.withOpacity(0.1)
                                        : data.isInvitations == -1
                                            ? context.colorScheme.primary
                                            : AppColor.white),
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(
                              data.id == Singletons.I.pref.userData?.id ? S.of(context).you : getStatusForInvite(data.isInvitations ?? -1),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: context.textTheme.displayMedium?.copyWith(color: getTextColorForInvite(data.isInvitations ?? -1)),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                )
              : Center(
                  child: Text(
                    context.read<InvitePeopleProvider>().getNoDataFoundMsg(),
                    textAlign: TextAlign.center,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  followListView() {
    return Column(
      children: [
        Expanded(
          child: (context.watch<InvitePeopleProvider>().followingSearchData.isNotEmpty)
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(12),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  itemCount: (context.watch<InvitePeopleProvider>().followingSearchData.length),
                  itemBuilder: (context, index) {
                    var data = (context.watch<InvitePeopleProvider>().followingSearchData[index]);
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (data.isInvitations == -1) ...[
                          SizedBox(
                            height: 24.0,
                            width: 24.0,
                            child: Checkbox(
                                 side: BorderSide(
                                    color: context.theme.primaryColorDark,// Set the border color to purple
                                  ),
                                        fillColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return context.theme.primaryColorDark;
                            }
                            return context.colorScheme.surface;
                          }), 
                              value: context
                                  .watch<InvitePeopleProvider>()
                                  .selectedUserList
                                  .contains(context.watch<InvitePeopleProvider>().getFollowerUserId(data)),
                              onChanged: (value) => context.read<InvitePeopleProvider>().selectUserList(value!, data),
                            ),
                          ),
                          const Gap(8),
                        ],
                        AppImage.circleNetwork(
                          Singletons.I.environment.config.imageUrl + (data.userImage ?? ""),
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ((data.fullName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                                    ? "${data.fullName}"
                                    : data.fullName ?? "${data.userName}",
                                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                              ),
                              const Gap(2),
                              Row(
                                children: [
                                  if (((data.userName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)) ...[
                                    Expanded(
                                      child: Text(
                                        "@ ${data.userName ?? ""}",
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: context.colorScheme.surfaceVariant,
                                        ),
                                      ),
                                    )
                                  ] else ...[
                                    Expanded(
                                      child: Text(
                                        "@ ${data.fullName ?? data.fullName}",
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: context.colorScheme.surfaceVariant,
                                        ),
                                      ),
                                    )
                                  ],
                                  const Gap(2),
                                ],
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            if (data.isInvitations == -1) {
                              context
                                  .read<InvitePeopleProvider>()
                                  .sentInvitation(index, "follow", context.watch<InvitePeopleProvider>().getFollowerUserId(data));
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                                color: getBackgroundColorForInvite(data.isInvitations ?? -1),
                                border: Border.all(
                                    color: data.isInvitations == 0
                                        ? context.colorScheme.onSurface.withOpacity(0.1)
                                        : data.isInvitations == -1
                                            ? context.colorScheme.primary
                                            : AppColor.white),
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(
                              data.id == Singletons.I.pref.userData?.id ? S.of(context).you : getStatusForInvite(data.isInvitations ?? -1),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: context.textTheme.displayMedium?.copyWith(color: getTextColorForInvite(data.isInvitations ?? -1)),
                            ),
                          ),
                        ),
                      ],
                    );
                    /*return Row(
                      children: [
                        if(data.isInvitations == -1)...[
                          SizedBox(
                            height: 24.0,
                            width: 24.0,
                            child: Checkbox(
                              value: context.watch<InvitePeopleProvider>().selectedUserList.contains(data.toUser),
                              onChanged: (value) => context.read<InvitePeopleProvider>().selectUserList(value!, data),
                            ),
                          ),
                        ],
                        Expanded(
                          child: ListTile(
                            onTap: () {},
                            horizontalTitleGap: 12,
                            leading: InkWell(
                              onTap: () {},
                              child: AppImage.circleNetwork(
                                data.permission?.visibility.picture ?? true ? Singletons.I.environment.config.imageUrl + (data.userImage ?? "") : "",
                                size: 40,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                            ),
                            title: ((data.fullName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                                ? Text(
                                    "${data.fullName}",
                                    style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                                  )
                                : Text(
                                    data.fullName ?? "${data.fullName}",
                                    style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                                  ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    if (((data.userName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)) ...[
                                      Expanded(
                                        child: Text(
                                          "@${data.userName ?? ""}",
                                          style: context.textTheme.bodyMedium?.copyWith(
                                            color: context.colorScheme.surfaceVariant,
                                          ),
                                        ),
                                      )
                                    ] else ...[
                                      Expanded(
                                        child: Text(
                                          "@${data.fullName ?? data.fullName}",
                                          style: context.textTheme.bodyMedium?.copyWith(
                                            color: context.colorScheme.surfaceVariant,
                                          ),
                                        ),
                                      )
                                    ],
                                    const Gap(2),
                                  ],
                                ),
                              ],
                            ),
                            trailing: InkWell(
                              onTap: () {
                                context.read<InvitePeopleProvider>().sentInvitation(index, "follow", data.toUser);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                decoration: BoxDecoration(
                                    color: getBackgroundColorForInvite(data.isInvitations ?? -1),
                                    border: Border.all(
                                        color: data.isInvitations == 0
                                            ? context.colorScheme.onSurface.withOpacity(0.1)
                                            : data.isInvitations == -1
                                                ? context.colorScheme.primary
                                                : AppColor.white),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  data.id == Singletons.I.pref.userData?.id ? S.of(context).you : getStatusForInvite(data.isInvitations ?? 0),
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  style: context.textTheme.displayMedium?.copyWith(color: getTextColorForInvite(data.isInvitations ?? -1)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );*/
                  },
                )
              : Center(
                  child: Text(
                    context.read<InvitePeopleProvider>().getNoDataFoundMsg(),
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        )
      ],
    );
  }

  phoneContactView() {
    return Column(
      children: [
        Expanded(
          child: context.watch<InvitePeopleProvider>().inviteUserSearchList.isNotEmpty
              ? ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    var contactUserData = context.read<InvitePeopleProvider>().inviteUserSearchList[index];
                    return ListTile(
                      horizontalTitleGap: 12,
                      leading: AppImage.circleNetwork(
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
                                sendSms(
                                  contactUserData.mobile,
                                  Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "",
                                  sms: context.read<InvitePeopleProvider>().getSms(),
                                );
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
                                  sendSms(
                                    contactUserData.mobile,
                                    Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "",
                                    sms: context.read<InvitePeopleProvider>().getSms(),
                                  );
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
                                inviteUser(
                                  Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "",
                                  sms: context.read<InvitePeopleProvider>().getSms(),
                                );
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
                  separatorBuilder: (context, index) => const Gap(6),
                  itemCount: context.read<InvitePeopleProvider>().inviteUserSearchList.length,
                )
              : Center(
                  child: Text(
                    S.of(context).noInviteUserFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        )
      ],
    );
  }
}

class InvitePeopleData extends StatelessWidget {
  final LinkedListResponse invitePeople;
  final int index;

  const InvitePeopleData({Key? key, required this.invitePeople, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: AppImage.circleNetwork(
        Singletons.I.environment.config.imageUrl + (invitePeople.image ?? ""),
        size: 45,
        fit: BoxFit.cover,
      ),
      title: Text(
        invitePeople.name ?? "",
        style: context.textTheme.labelMedium?.copyWith(
          fontSize: 14,
          letterSpacing: 0.5,
        ),
      ),
      subtitle: Text(
        invitePeople.businessId ?? "",
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.surfaceVariant,
        ),
      ),
      trailing: InkWell(
        onTap: () {
          context.read<InvitePeopleProvider>().manageInviteButton(userId: invitePeople.id);
        },
        radius: 8,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 14,
          ),
          decoration: BoxDecoration(
            color: context.colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            S.of(context).btnInvite,
            style: context.textTheme.headlineLarge?.copyWith(
              fontSize: 14,
              color: context.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}