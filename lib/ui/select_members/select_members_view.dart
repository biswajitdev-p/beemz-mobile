import 'dart:convert';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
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

import '../../permission/permission_helper.dart';
import '../group_details/group_details_view.dart';

part 'select_members_provider.dart';

class SelectMembersView extends StatefulWidget {
  const SelectMembersView({Key? key}) : super(key: key);

  static const String routeName = "select_members_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SelectMembersProvider(context),
      child: const SelectMembersView(),
    );
  }

  @override
  State<SelectMembersView> createState() => _OtherViewState();
}

class _OtherViewState extends State<SelectMembersView> with SingleTickerProviderStateMixin {
  @override
  void initState() {
    context.read<SelectMembersProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).selectedmembers),
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 20,
        onPressed: () {
          context.read<SelectMembersProvider>().onNext(context);
        },
        child: const AppImage.asset(
          AppImages.addbtn,
          width: 100,
          height: 100,
        ),
      ),
      /*context.read<SelectMembersProvider>().membersList.length > 1
          ? FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 20,
              onPressed: () {
                context.read<SelectMembersProvider>().onNext(context);
              },
              child: const AppImage.asset(
                AppImages.addbtn,
                width: 100,
                height: 100,
              ),
            )
          : null,*/
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(16),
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
              controller: context.read<SelectMembersProvider>().tabController,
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
                  text: S.of(context).contactList,
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: context.read<SelectMembersProvider>().tabController,
              children: const [
                LinkedMemberView(),
                FollowerMemberView(),
                BeemContactView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LinkedMemberView extends StatelessWidget {
  const LinkedMemberView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            child: TextFormField(
              onChanged: (value) {
                context.read<SelectMembersProvider>().searchUser(value);
            //    print("search value == $value");
              },
              controller: context.read<SelectMembersProvider>().searchController,
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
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
          const Gap(16),
          if (context.watch<SelectMembersProvider>().membersList.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).selectedmembers,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
            const Gap(6),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => const Gap(0.2),
              itemCount: context.watch<SelectMembersProvider>().membersList.length,
              itemBuilder: (context, index) {
                var data = context.read<SelectMembersProvider>().membersList[index];
                return ListTile(
                  horizontalTitleGap: 11,
                  leading: Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          context.read<SelectMembersProvider>().openProfileImage(data.image ?? "");
                        },
                        child: AppImage.circleNetwork(
                          data.permissions?.visibility.picture ?? true
                              ? Singletons.I.environment.config.imageUrl + (data.image ?? "")
                              : "",
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                      ),
                    ],
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        data.name ?? data.userName!,
                        style: context.textTheme.headlineLarge
                            ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14, color: AppColor.textPrimary),
                      ),
                      const Gap(8),
                      InkWell(
                        onTap: () {
                          context.read<SelectMembersProvider>().removeLinkMembers(index, data);
                        },
                        child: const AppImage.asset(AppImages.removebtn),
                      ),
                    ],
                  ),
                  subtitle: ((data.userStatus ?? "").isNotEmpty && (data.permissions?.visibility.status ?? true))
                      ? Row(
                          children: [
                            if (data.permissions?.visibility.status ?? true) ...[
                              Text(
                                data.userStatus ?? "",
                                style: context.textTheme.labelMedium
                                    ?.copyWith(fontWeight: FontWeight.w500, fontSize: 12, color: AppColor.primaryDark),
                              ),
                            ],
                          ],
                        )
                      : null,
                );
              },
            )
          ],
          if (context.watch<SelectMembersProvider>().searchLinkedListData.isNullOrNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).yourcontact,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
          ],
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<SelectMembersProvider>().searchLinkedListData.length,
            itemBuilder: (context, index) {
              var data = context.read<SelectMembersProvider>().searchLinkedListData[index];
              return InkWell(
                onTap: () => context.read<SelectMembersProvider>().addList(data, index),
                child: ListTile(
                  horizontalTitleGap: 11,
                  leading: Stack(
                    children: [
                      AppImage.circleNetwork(
                        data.permissions?.visibility.picture ?? true
                            ? Singletons.I.environment.config.imageUrl + (data.image ?? "")
                            : "",
                        size: 40,
                        placeHolder: AppImages.userProfilePlaceHolder,
                      ),
                    ],
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          data.name ?? data.userName ?? "",
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14, color: AppColor.textPrimary),
                        ),
                      ),
                    ],
                  ),
                  subtitle: ((data.userStatus ?? "").isNotEmpty && (data.permissions?.visibility.status ?? true))
                      ? Row(
                          children: [
                            if (data.permissions?.visibility.status ?? true) ...[
                              Text(
                                data.userStatus ?? "",
                                style: context.textTheme.labelMedium
                                    ?.copyWith(fontWeight: FontWeight.w500, fontSize: 12, color: AppColor.primaryDark),
                              ),
                            ],
                          ],
                        )
                      : null,
                ),
              );
            },
          )
        ],
      ),
    );
  }
}

class FollowerMemberView extends StatelessWidget {
  const FollowerMemberView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            child: TextFormField(
              onChanged: (value) {
                context.read<SelectMembersProvider>().searchFollowerUser(value);
              },
              controller: context.read<SelectMembersProvider>().searchController,
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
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
          const Gap(16),
          if (context.watch<SelectMembersProvider>().membersFollowerList.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).selectedmembers,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
            const Gap(6),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => const Gap(0.2),
              itemCount: context.watch<SelectMembersProvider>().membersFollowerList.length,
              itemBuilder: (context, index) {
                var data = context.read<SelectMembersProvider>().membersFollowerList[index];
                return ListTile(
                  horizontalTitleGap: 12,
                  leading: InkWell(
                    onTap: () {
                      if (data.permission?.visibility.picture ?? true) {
                        context.read<SelectMembersProvider>().openProfileImage(data.userImage ?? "");
                      }
                    },
                    child: AppImage.circleNetwork(
                      data.permission?.visibility.picture ?? true
                          ? Singletons.I.environment.config.imageUrl + (data.userImage ?? "")
                          : "",
                      size: 40,
                      placeHolder: AppImages.userProfilePlaceHolder,
                    ),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ((data.fullName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                          ? Text(
                              "${data.fullName}",
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                            )
                          : Text(
                              data.fullName ?? "${data.fullName}",
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                      const Gap(8),
                      InkWell(
                        onTap: () {
                          context.read<SelectMembersProvider>().removeFollowerMembers(index, data);
                        },
                        child: const AppImage.asset(AppImages.removebtn),
                      ),
                    ],
                  ),
                  subtitle: (data.userStatus ?? "").isNotEmpty ? Row(
                    children: [
                      if (((data.userStatus ?? "").isNotEmpty)) ...[
                        Expanded(
                          child: Text(
                            data.userStatus ?? "",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                        )
                      ],
                    ],
                  ) : null,
                );
              },
            )
          ],
          if (context.watch<SelectMembersProvider>().followerListSearchData.isNullOrNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).yourcontact,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
          ],
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<SelectMembersProvider>().followerListSearchData.length,
            itemBuilder: (context, index) {
              var data = context.read<SelectMembersProvider>().followerListSearchData[index];
              return ListTile(
                onTap: () => context.read<SelectMembersProvider>().addFollowerList(data, index),
                horizontalTitleGap: 12,
                leading: InkWell(
                  onTap: () {
                    if (data.permission?.visibility.picture ?? true) {
                      context.read<SelectMembersProvider>().openProfileImage(data.userImage ?? "");
                    }
                  },
                  child: AppImage.circleNetwork(
                    data.permission?.visibility.picture ?? true
                        ? Singletons.I.environment.config.imageUrl + (data.userImage ?? "")
                        : "",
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
                subtitle: (data.userStatus ?? "").isNotEmpty ? Row(
                  children: [
                    if (((data.userStatus ?? "").isNotEmpty)) ...[
                      Expanded(
                        child: Text(
                          data.userStatus ?? "",
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      )
                    ],
                  ],
                ) : null,
              );
            },
          )
        ],
      ),
    );
  }
}

class BeemContactView extends StatelessWidget {
  const BeemContactView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            child: TextFormField(
              onChanged: (value) {
                context.read<SelectMembersProvider>().searchBeemzContactUser(value);
              },
              controller: context.read<SelectMembersProvider>().searchController,
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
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
          const Gap(16),
          if (context.watch<SelectMembersProvider>().membersBeemzUserList.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).selectedmembers,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
            const Gap(6),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => const Gap(0.2),
              itemCount: context.watch<SelectMembersProvider>().membersBeemzUserList.length,
              itemBuilder: (context, index) {
                var data = context.read<SelectMembersProvider>().membersBeemzUserList[index];
                return ListTile(
                  horizontalTitleGap: 12,
                  leading: InkWell(
                    onTap: () {
                      if (data.permissions?.visibility.picture ?? true) {
                        context.read<SelectMembersProvider>().openProfileImage(data.image ?? "");
                      }
                    },
                    child: AppImage.circleNetwork(
                      data.permissions?.visibility.picture ?? true
                          ? Singletons.I.environment.config.imageUrl + (data.image ?? "")
                          : "",
                      size: 40,
                      placeHolder: AppImages.userProfilePlaceHolder,
                    ),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ((data.name ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                          ? Text(
                              data.name,
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                            )
                          : Text(
                              data.name,
                              style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                      const Gap(8),
                      InkWell(
                        onTap: () {
                          context.read<SelectMembersProvider>().removeBeemzContactMembers(index, data);
                        },
                        child: const AppImage.asset(AppImages.removebtn),
                      ),
                    ],
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (((data.mobile).isNotEmpty)) ...[
                            Expanded(
                              child: Text(
                                data.mobile ?? "",
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colorScheme.surfaceVariant,
                                ),
                              ),
                            )
                          ],
                          const Gap(2),
                        ],
                      ),
                      Row(
                        children: [
                          if (((data.email).isNotEmpty)) ...[
                            Expanded(
                              child: Text(
                                data.email ?? "",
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
                );
              },
            )
          ],
          if (context.watch<SelectMembersProvider>().beemzSearchUserList.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: Text(
                S.of(context).yourcontact,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: AppColor.textPrimary, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.5),
              ),
            ),
          ],
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<SelectMembersProvider>().beemzSearchUserList.length,
            itemBuilder: (context, index) {
              var data = context.read<SelectMembersProvider>().beemzSearchUserList[index];
              return ListTile(
                onTap: () {
                  context.read<SelectMembersProvider>().addBeemzContact(data, index);
                },
                horizontalTitleGap: 12,
                leading: InkWell(
                  onTap: () {
                    if (data.permissions?.visibility.picture ?? true) {
                      context.read<SelectMembersProvider>().openProfileImage(data.image ?? "");
                    }
                  },
                  child: AppImage.circleNetwork(
                    data.permissions?.visibility.picture ?? true
                        ? Singletons.I.environment.config.imageUrl + (data.image ?? "")
                        : "",
                    size: 40,
                    placeHolder: AppImages.userProfilePlaceHolder,
                  ),
                ),
                title: ((data.name).isNotEmpty && !Singletons.I.pref.isBusinessSelect)
                    ? Text(
                        data.name,
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                      )
                    : Text(
                        data.name,
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (((data.mobile).isNotEmpty)) ...[
                          Expanded(
                            child: Text(
                              data.mobile ?? "",
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.surfaceVariant,
                              ),
                            ),
                          )
                        ],
                        const Gap(2),
                      ],
                    ),
                    Row(
                      children: [
                        if (((data.email).isNotEmpty)) ...[
                          Expanded(
                            child: Text(
                              data.email ?? "",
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
              );
            },
          )
        ],
      ),
    );
  }
}
