import 'dart:io';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/select_members/select_members_view.dart';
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

part 'new_chat_provider.dart';

class NewChatView extends StatefulWidget {
  const NewChatView({Key? key}) : super(key: key);

  static const String routeName = "new_chat_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NewChatProvider(context),
      child: const NewChatView(),
    );
  }

  @override
  State<NewChatView> createState() => _NewChatViewState();
}

class _NewChatViewState extends State<NewChatView>
    with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<NewChatProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleSelectNewContact),
        actions: [
          Theme(
            data: ThemeData.from(
                useMaterial3: false, colorScheme: context.colorScheme),
            child: PopupMenuButton<int>(
              onSelected: (index) {
                // Log.debug("GetIndex: $index");
                if (index == 1) {
                  context.read<NewChatProvider>().getLinkedUser();
                  context.read<NewChatProvider>().getContacts();
                }
                /*else if (index == 2) {
                  Log.debug("CreateGroup");
                  context.read<NewChatProvider>().onNext(context);
                } else if (index == 3) {
                  Log.debug("AddContacts");

                  context.read<NewChatProvider>().nameController.text = "";
                  context.read<NewChatProvider>().contactEmailController.text = "";
                  context.read<NewChatProvider>().mobileController.text = "";
                  context.read<NewChatProvider>().country =
                      CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

                  showDialog(
                      context: context,
                      builder: (_) {
                        return ChangeNotifierProvider.value(
                          value: context.read<NewChatProvider>(),
                          child: Consumer<NewChatProvider>(builder: (context, provider, _) {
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
                }*/
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 1,
                  child: Row(
                    children: [
                      AppImage.asset(
                        AppImages.refresh,
                        color: context.colorScheme.onSurfaceVariant,
                        height: 12,
                      ),
                      const Gap(
                        10,
                      ),
                      Text(
                        S.of(context).menuRefresh,
                        style: context.textTheme.labelLarge?.copyWith(
                            fontSize: 14,
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
                /*PopupMenuItem(
                  onTap: () {
                    */ /*Log.debug("CreateGroup");
                    Navigator.of(context).pop();
                    context.read<NewChatProvider>().onNext(context);*/ /*
                  },
                  value: 2,
                  child: Row(
                    children: [
                      AppImage.asset(
                        AppImages.createGroup,
                        color: context.colorScheme.onSurfaceVariant,
                        height: 12,
                      ),
                      const Gap(
                        10,
                      ),
                      Text(
                        S.of(context).menuCreateGroup,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 3,
                  child: Row(
                    children: [
                      AppImage.asset(
                        AppImages.addContacts,
                        color: context.colorScheme.onSurfaceVariant,
                        height: 12,
                      ),
                      const Gap(
                        10,
                      ),
                      Text(
                        S.of(context).menuAddContact,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontSize: 14, color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),*/
              ],
              offset: const Offset(0, 50),
              color: context.colorScheme.background,
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AppImage.asset(
                  AppImages.moreMenu,
                  color: context.colorScheme.background,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsetsDirectional.only(
            bottom: Platform.isAndroid ? context.bottomPadding : 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(16),
            ListTile(
              onTap: () {
                context.read<NewChatProvider>().onNext(context);
              },
              minVerticalPadding: 0,
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: AppColor.lightPurple,
                child: AppImage.asset(
                  AppImages.createGroup,
                  color: context.colorScheme.primary,
                  height: 16,
                ),
              ),
              title: Text(
                S.of(context).menuCreateGroup,
                style: context.textTheme.labelLarge?.copyWith(
                    fontSize: 14,
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const Gap(4),
            ListTile(
              onTap: () {
                //  Log.debug("AddContacts");

                context.read<NewChatProvider>().nameController.text = "";
                context.read<NewChatProvider>().contactEmailController.text =
                    "";
                context.read<NewChatProvider>().mobileController.text = "";
                context.read<NewChatProvider>().country =
                    CountryPickerUtils.getCountryByPhoneCode(
                        Singletons.I.pref.myCountryCode);

                showDialog(
                    context: context,
                    builder: (_) {
                      return ChangeNotifierProvider.value(
                        value: context.read<NewChatProvider>(),
                        child: Consumer<NewChatProvider>(
                            builder: (context, provider, _) {
                          return AddPhoneContactView(
                            formKey: provider.formKey,
                            nameController: provider.nameController,
                            contactEmailController:
                                provider.contactEmailController,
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
              minVerticalPadding: 0,
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: AppColor.lightPurple,
                child: AppImage.asset(
                  AppImages.addContacts,
                  color: context.colorScheme.primary,
                  height: 16,
                ),
              ),
              title: Text(
                S.of(context).menuAddContact,
                style: context.textTheme.labelLarge?.copyWith(
                    fontSize: 14,
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "contacts on beɘmz",
                style: context.textTheme.labelLarge?.copyWith(
                    fontSize: 16,
                    color: context.colorScheme.surfaceVariant,
                    fontWeight: FontWeight.w600),
              ),
            ),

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
                controller: context.read<NewChatProvider>().tabController,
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
                    text: S.of(context).linkedList,
                  ),
                  Tab(
                    text: S.of(context).followerList,
                  ),
                  Tab(
                    text: S.of(context).tabPhoneContacts,
                  ),
                ],
              ),
            ),
            Visibility(
              visible: false,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 18, right: 20, bottom: 12, top: 24),
                child: ElevatedButton(
                  onPressed: () {
                    context.read<NewChatProvider>().onNext(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.lightCard,
                  ),
                  child: Text(
                    S.of(context).createNewGroup,
                    style: context.textTheme.displayMedium?.copyWith(
                        color: context.colorScheme.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            // const Gap(8),
            Expanded(
              child: TabBarView(
                controller: context.read<NewChatProvider>().tabController,
                children: [
                  linkListView(),
                  followerListView(),
                  phoneContactView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  linkListView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.read<NewChatProvider>().searchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<NewChatProvider>().searchUser,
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
          child: context
                  .watch<NewChatProvider>()
                  .linkedListSearchData
                  .isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: context
                      .watch<NewChatProvider>()
                      .linkedListSearchData
                      .length,
                  itemBuilder: (context, index) {
                    var data = context
                        .watch<NewChatProvider>()
                        .linkedListSearchData[index];
                    return ListTile(
                      horizontalTitleGap: 12,
                      onTap: () => context
                          .read<NewChatProvider>()
                          .onTapOpenChat(data.id),
                      leading: (data.businessName ?? "").isNotEmpty
                          ? InkWell(
                              onTap: () {
                                context
                                    .read<NewChatProvider>()
                                    .openProfileImage(data.businessImage ?? "");
                              },
                              child: AppImage.circleNetwork(
                                Singletons.I.environment.config.imageUrl +
                                    (data.businessImage ?? ""),
                                size: 40,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                            )
                          : InkWell(
                              onTap: () {
                                if (data.permissions?.visibility.picture ??
                                    true) {
                                  context
                                      .read<NewChatProvider>()
                                      .openProfileImage(data.image ?? "");
                                }
                              },
                              child: AppImage.circleNetwork(
                                data.permissions?.visibility.picture ?? true
                                    ? Singletons.I.environment.config.imageUrl +
                                        (data.image ?? "")
                                    : "",
                                size: 40,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                            ),
                      title: (data.businessName ?? "").isNotEmpty
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    data.businessName ?? "",
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                            color: AppColor.textPrimary),
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    data.name ?? data.userName ?? "",
                                    style: context.textTheme.headlineLarge
                                        ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                            color: AppColor.textPrimary),
                                  ),
                                ),
                              ],
                            ),
                      subtitle: (data.businessName ?? "").isNotEmpty
                          ? Row(
                              children: [
                                Text(
                                  "@${data.name ?? data.userName}",
                                  style: context.textTheme.labelMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                          color: AppColor.primaryDark),
                                ),
                              ],
                            )
                          : ((data.userStatus ?? "").isNotEmpty &&
                                  (data.permissions?.visibility.status ?? true))
                              ? Row(
                                  children: [
                                    if (data.permissions?.visibility.status ??
                                        true) ...[
                                      Text(
                                        data.userStatus ?? "",
                                        style: context.textTheme.labelMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12,
                                                color: AppColor.primaryDark),
                                      ),
                                    ],
                                  ],
                                )
                              : null,
                    );
                  },
                )
              : Center(
                  child: Text(
                    S.of(context).noLinkedListFound,
                    style: context.textTheme.displayLarge
                        ?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  followerListView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.read<NewChatProvider>().searchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<NewChatProvider>().searchFollowerUser,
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
          child: context
                  .watch<NewChatProvider>()
                  .followerListSearchData
                  .isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: context
                      .watch<NewChatProvider>()
                      .followerListSearchData
                      .length,
                  itemBuilder: (context, index) {
                    var data = context
                        .watch<NewChatProvider>()
                        .followerListSearchData[index];
                    return Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            onTap: () {
                              context
                                  .read<NewChatProvider>()
                                  .onTapOpenChat(data.fromUser!);
                            },
                            horizontalTitleGap: 12,
                            leading: InkWell(
                              onTap: () {
                                if (data.permission?.visibility.picture ??
                                    true) {
                                  context
                                      .read<NewChatProvider>()
                                      .openProfileImage(data.userImage ?? "");
                                }
                              },
                              child: AppImage.circleNetwork(
                                data.permission?.visibility.picture ?? true
                                    ? Singletons.I.environment.config.imageUrl +
                                        (data.userImage ?? "")
                                    : "",
                                size: 40,
                                placeHolder: AppImages.userProfilePlaceHolder,
                              ),
                            ),
                            title: ((data.fullName ?? "").isNotEmpty &&
                                    !Singletons.I.pref.isBusinessSelect)
                                ? Text(
                                    "${data.fullName}",
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14),
                                  )
                                : Text(
                                    data.fullName ?? "${data.fullName}",
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14),
                                  ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    if (((data.fullName ?? "").isNotEmpty &&
                                        !Singletons
                                            .I.pref.isBusinessSelect)) ...[
                                      Expanded(
                                        child: Text(
                                          "@${data.fullName ?? ""}",
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                            color: context
                                                .colorScheme.surfaceVariant,
                                          ),
                                        ),
                                      )
                                    ] else ...[
                                      Expanded(
                                        child: Text(
                                          "@${data.fullName ?? data.fullName}",
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                            color: context
                                                .colorScheme.surfaceVariant,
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
                        ),
                      ],
                    );
                  },
                )
              : Center(
                  child: Text(
                    'no follower list found',
                    style: context.textTheme.displayLarge
                        ?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  phoneContactView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller:
                context.watch<NewChatProvider>().phoneContactSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<NewChatProvider>().searchPhoneContact,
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

        ///Beemz Contacts
        Expanded(
          child: ListView.separated(
            itemBuilder: (BuildContext context, int index) {
              var contactUserData =
                  context.watch<NewChatProvider>().beemzSearchList[index];
              return ListTile(
                horizontalTitleGap: 12,
                onTap: () {
                  context
                      .read<NewChatProvider>()
                      .onTapOpenChat(contactUserData.userId ?? "");
                },
                leading: InkWell(
                  onTap: () {
                    if (contactUserData.permissions?.visibility.picture ??
                        true) {
                      context
                          .read<NewChatProvider>()
                          .openProfileImage(contactUserData.image ?? "");
                    }
                  },
                  child: AppImage.circleNetwork(
                    contactUserData.permissions?.visibility.picture ?? true
                        ? Singletons.I.environment.config.imageUrl +
                            (contactUserData.image ?? "")
                        : "",
                    size: 46,
                    fit: BoxFit.fill,
                    placeHolder: AppImages.userProfilePlaceHolder,
                  ),
                ),
                title: Text(
                  contactUserData.name,
                  style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      overflow: TextOverflow.ellipsis),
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
                trailing: contactUserData.isInviteUser
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if ((contactUserData.email).isNotEmpty &&
                              (contactUserData.mobile).isNotEmpty) ...[
                            InkWell(
                              onTap: () {
                                sendEmail(
                                    contactUserData.email ?? "",
                                    Singletons.I.pref.userData?.fullName ??
                                        Singletons.I.pref.userData?.userName ??
                                        "");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    border: Border.all(
                                        color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnEmail,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color:
                                              context.colorScheme.background),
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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    border: Border.all(
                                        color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnSms,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color:
                                              context.colorScheme.background),
                                ),
                              ),
                            ),
                          ] else ...[
                            if ((contactUserData.email).isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendEmail(
                                      contactUserData.email ?? "",
                                      Singletons.I.pref.userData?.fullName ??
                                          Singletons
                                              .I.pref.userData?.userName ??
                                          "");
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(
                                          color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnEmail,
                                    style: context.textTheme.displayMedium
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.background),
                                  ),
                                ),
                              ),
                            ] else if ((contactUserData.mobile).isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendSms(
                                      contactUserData.mobile,
                                      Singletons.I.pref.userData?.fullName ??
                                          Singletons
                                              .I.pref.userData?.userName ??
                                          "");
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(
                                          color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnSms,
                                    style: context.textTheme.displayMedium
                                        ?.copyWith(
                                            color:
                                                context.colorScheme.background),
                                  ),
                                ),
                              ),
                            ],
                            const Gap(8),
                            InkWell(
                              onTap: () {
                                inviteUser(
                                    Singletons.I.pref.userData?.fullName ??
                                        Singletons.I.pref.userData?.userName ??
                                        "");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 14),
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    border: Border.all(
                                        color: context.colorScheme.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnInvite,
                                  style: context.textTheme.displayMedium
                                      ?.copyWith(
                                          color:
                                              context.colorScheme.background),
                                ),
                              ),
                            ),
                          ],
                        ],
                      )
                    : contactUserData.friendStatus == 3
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 14),
                            decoration: BoxDecoration(
                                color: context.colorScheme.primary,
                                border: Border.all(
                                    color: context.colorScheme.primary),
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(
                              S.of(context).linked,
                              style: context.textTheme.displayMedium?.copyWith(
                                  color: context.colorScheme.background),
                            ),
                          )
                        : const SizedBox.shrink(),
              );
            },
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<NewChatProvider>().beemzSearchList.length,
          ),
        ),
      ],
    );
  }
}
