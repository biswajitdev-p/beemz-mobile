import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/contact/followers_following_view/followers_following_view_provider.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../../../permission/permission_helper.dart';

part 'select_invite_people_provider.dart';

class SelectInvitePeopleView extends StatefulWidget {
  const SelectInvitePeopleView({Key? key}) : super(key: key);

  static const String routeName = "/select_invite_people_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as SelectInvitePeopleArguments;

    return ChangeNotifierProvider(
      create: (context) => SelectInvitePeopleProvider(context, selectInvitePeopleArguments: argument),
      child: const SelectInvitePeopleView(),
    );
  }

  @override
  State<SelectInvitePeopleView> createState() => _SelectInvitePeopleViewState();
}

class _SelectInvitePeopleViewState extends State<SelectInvitePeopleView> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    if (context.read<SelectInvitePeopleProvider>().tabController == null) {
      context.read<SelectInvitePeopleProvider>().initTab(this);
    }
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          S.of(context).invitePeople,
        ),
      ),
      body: Column(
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
              controller: context.read<SelectInvitePeopleProvider>().tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  25.0,
                ),
                color: context.colorScheme.background,
              ),
              labelColor: context.colorScheme.primary,
              unselectedLabelColor: context.colorScheme.onSecondary,
              tabs: [
                if (!context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isBusiness) ...[
                  Tab(
                    text: S.of(context).linkList,
                  ),
                ],
                Tab(
                  text: S.of(context).followList,
                ),
                if (context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isFromUpdate) ...[
                  Tab(
                    text: S.of(context).contactList,
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: Column(
              children: [
                TextFormField(
                  controller: context.read<SelectInvitePeopleProvider>().searchController,
                  textInputAction: TextInputAction.search,
                  keyboardType: TextInputType.text,
                  onChanged: context.read<SelectInvitePeopleProvider>().searchInvitePeople,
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
                const Gap(12),
                if (!context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isBusiness) ...[
                  if (context.read<SelectInvitePeopleProvider>().tabController!.index == 0) ...[
                    /// Link List
                    CustomCheckBoxListTile(
                      label: "select all",
                      onChanged: (bool? value) {
                        context.read<SelectInvitePeopleProvider>().onChangeCheckBox("selectAllLinkList", value!);
                      },
                      value: context.watch<SelectInvitePeopleProvider>().selectAllLinkList,
                    ),
                  ] else if (context.read<SelectInvitePeopleProvider>().tabController!.index == 1) ...[
                    /// Follow List
                    CustomCheckBoxListTile(
                      label: "select all",
                      onChanged: (bool? value) {
                        context.read<SelectInvitePeopleProvider>().onChangeCheckBox("selectAllFollowList", value!);
                      },
                      value: context.watch<SelectInvitePeopleProvider>().selectAllFollowList,
                    ),
                  ],
                ] else ...[
                  if (context.read<SelectInvitePeopleProvider>().tabController!.index == 0) ...[
                    /// Follow List
                    CustomCheckBoxListTile(
                      label: "select all",
                      onChanged: (bool? value) {
                        context.read<SelectInvitePeopleProvider>().onChangeCheckBox("selectAllFollowList", value!);
                      },
                      value: context.watch<SelectInvitePeopleProvider>().selectAllFollowList,
                    ),
                  ]
                ],
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TabBarView(
                controller: context.read<SelectInvitePeopleProvider>().tabController,
                children: [
                  if (!context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isBusiness) ...[
                    linkListView(),
                  ],
                  followListView(),
                  if (context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isFromUpdate) ...[
                    phoneContactView(),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: (!context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.isBusiness)
            ? context.read<SelectInvitePeopleProvider>().tabController!.index <= 1
                ? getBottomSendButton()
                : const SizedBox.shrink()
            : context.read<SelectInvitePeopleProvider>().tabController!.index == 0
                ? getBottomSendButton()
                : const SizedBox.shrink(),
      ),
    );
  }

  getBottomSendButton() {
    return Padding(
      padding: const EdgeInsets.only(
        left: 24,
        right: 24,
        top: 4,
        bottom: 12,
      ),
      child: ElevatedButton(
        onPressed: context.read<SelectInvitePeopleProvider>().onFinish,
        child: Text(
          "select",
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
          child: (context.watch<SelectInvitePeopleProvider>().linkedListSearchData.isNotEmpty)
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: (context.watch<SelectInvitePeopleProvider>().linkedListSearchData.length),
                  itemBuilder: (context, index) {
                    var data = (context.watch<SelectInvitePeopleProvider>().linkedListSearchData[index]);
                    return ListTile(
                      onTap: () {},
                      horizontalTitleGap: 12,
                      leading: AppImage.circleNetwork(
                        Singletons.I.environment.config.imageUrl + (data.image ?? ""),
                        size: 40,
                        placeHolder: AppImages.userProfilePlaceHolder,
                      ),
                      title: Text(
                        ((data.name ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect) ? "${data.name}" : data.name ?? "${data.userName}",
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
                                    "@${data.name ?? ""}",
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
                      trailing: !context.watch<SelectInvitePeopleProvider>().selectInvitePeopleArguments.alreadySelectedList.contains(data.id)
                          ? SizedBox(
                              height: 24.0,
                              width: 24.0,
                              child: Checkbox(
                                value: context.watch<SelectInvitePeopleProvider>().selectedUserList.contains(data.id),
                                onChanged: (value) => context.read<SelectInvitePeopleProvider>().selectUserList(value!, data.id ?? ""),
                              ),
                            )
                          : Text(
                              "invited",
                              style: context.textTheme.headlineLarge?.copyWith(color: AppColor.orange, fontSize: 14),
                            ),
                    );
                  },
                )
              : Center(
                  child: Text(
                    context.l10n.noUserFound,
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
          child: (context.watch<SelectInvitePeopleProvider>().followSearchData.isNotEmpty)
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: (context.watch<SelectInvitePeopleProvider>().followSearchData.length),
                  itemBuilder: (context, index) {
                    var data = (context.watch<SelectInvitePeopleProvider>().followSearchData[index]);
                    return ListTile(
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
                      trailing: !context
                              .watch<SelectInvitePeopleProvider>()
                              .selectInvitePeopleArguments
                              .alreadySelectedList
                              .contains(context.read<SelectInvitePeopleProvider>().getFollowerUserId(data))
                          ? SizedBox(
                              height: 24.0,
                              width: 24.0,
                              child: Checkbox(
                                value: context
                                    .watch<SelectInvitePeopleProvider>()
                                    .selectedUserList
                                    .contains(context.read<SelectInvitePeopleProvider>().getFollowerUserId(data)),
                                onChanged: (value) => context
                                    .read<SelectInvitePeopleProvider>()
                                    .selectUserList(value!, context.read<SelectInvitePeopleProvider>().getFollowerUserId(data) ?? ""),
                              ),
                            )
                          : Text(
                              "invited",
                              style: context.textTheme.headlineLarge?.copyWith(color: AppColor.orange, fontSize: 14),
                            ), /*SizedBox(
                        height: 24.0,
                        width: 24.0,
                        child: Checkbox(
                          value: context.watch<SelectInvitePeopleProvider>().selectedUserList.contains(context.read<SelectInvitePeopleProvider>().getId(data)),
                          onChanged: (value) => context.read<SelectInvitePeopleProvider>().selectUserList(value!, context.read<SelectInvitePeopleProvider>().getId(data) ?? ""),
                        ),
                      )*/
                    );
                  },
                )
              : Center(
                  child: Text(
                    context.l10n.noUserFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  phoneContactView() {
    return Column(
      children: [
        Expanded(
          child: context.watch<SelectInvitePeopleProvider>().inviteUserSearchList.isNotEmpty
              ? ListView.separated(
                  itemBuilder: (BuildContext context, int index) {
                    var contactUserData = context.read<SelectInvitePeopleProvider>().inviteUserSearchList[index];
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
                                  sms: context.read<SelectInvitePeopleProvider>().getSms(),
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
                                    sms: context.read<SelectInvitePeopleProvider>().getSms(),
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
                                  sms: context.read<SelectInvitePeopleProvider>().getSms(),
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
                  itemCount: context.read<SelectInvitePeopleProvider>().inviteUserSearchList.length,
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
