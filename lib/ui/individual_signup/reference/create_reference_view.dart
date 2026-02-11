import 'package:beemz/common/country_code_util.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/individual_signup/register_id_verification_view.dart';
import 'package:beemz/ui/login/login_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_add_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/country_picker.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:country_codes/country_codes.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:geolocator/geolocator.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'create_reference_provider.dart';

class CreateReferenceView extends StatefulWidget {
  static const String routeName = "/create_reference_view";

  const CreateReferenceView({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CreateReferenceProvider(
        context,
        country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode),
      ),
      child: const CreateReferenceView(),
    );
  }

  @override
  State<CreateReferenceView> createState() => _CreateReferenceViewState();
}

class _CreateReferenceViewState extends State<CreateReferenceView> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<CreateReferenceProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleReferences),
        actions: [
          // if (context.read<CreateReferenceProvider>().selectedTabIndex == 2) ...[
          IconButton(
            onPressed: () {
              context.read<CreateReferenceProvider>().nameController.text = "";
              context.read<CreateReferenceProvider>().contactEmailController.text = "";
              context.read<CreateReferenceProvider>().mobileController.text = "";
              context.read<CreateReferenceProvider>().country =
                  CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

              showDialog(
                  context: context,
                  builder: (_) {
                    return ChangeNotifierProvider.value(
                      value: context.read<CreateReferenceProvider>(),
                      child: Consumer<CreateReferenceProvider>(builder: (context, provider, _) {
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
          //  ],
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(0),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTrustSettingSnackBar(
                    status: Singletons.I.pref.userData?.trustDetails?.reference ?? 0, from: S.of(context).ststuaReference),
                if (/*(Singletons.I.pref.userData?.trustDetails?.address ?? 0) < 2 || */ context
                        .read<CreateReferenceProvider>()
                        .referenceIdList
                        .length <
                    3) ...[
                  const Gap(12),
                  Text(S.of(context).descReferences, style: context.textTheme.displayMedium),
                ],
              ],
            ),
          ),
          const Gap(12),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsetsDirectional.all(5),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceVariant.withOpacity(0.2),
              borderRadius: BorderRadius.circular(
                28,
              ),
            ),
            child: TabBar(
              controller: context.read<CreateReferenceProvider>().tabController,
              isScrollable: true,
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
                  text: S.of(context).titleReferences,
                ),
                Tab(
                  text: S.of(context).tabLinkList,
                ),
                Tab(
                  text: S.of(context).followerList,
                ),
                Tab(
                  text: S.of(context).btnContacts,
                ),
              ],
            ),
          ),
          const Gap(12),
          Expanded(
            child: TabBarView(
              controller: context.read<CreateReferenceProvider>().tabController,
              children: [
                referencesView(),
                linkListView(),
                followerListView(),
                phoneContactView(),
              ],
            ),
          ),
        ],
      ),
      /*bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
          child: Opacity(
            opacity: 1,
            child: BottomAppBar(
              child: Padding(
                padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                child: context
                            .read<CreateReferenceProvider>()
                            .referenceIdList
                            .length <
                        3
                    ? Text(S.of(context).descReferences, style: context.textTheme.displayMedium)
                    : const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),*/
    );
  }

  referencesView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextFormField(
            controller: context.read<CreateReferenceProvider>().searchController,
            textInputAction: TextInputAction.search,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: [
              context.watch<CreateReferenceProvider>().selectedSearchIndex != ReferenceSearchMode.mobile.index
                  ? FilteringTextInputFormatter.singleLineFormatter
                  : FilteringTextInputFormatter.digitsOnly,
            ],
            keyboardType: context.read<CreateReferenceProvider>().selectedSearchIndex != ReferenceSearchMode.mobile.index
                ? TextInputType.emailAddress
                : const TextInputType.numberWithOptions(signed: true, decimal: false),
            /*validator: context.read<CreateReferenceProvider>().searchController.text.trim().isNotEmpty
                ? context.read<CreateReferenceProvider>().selectedSearchIndex != ReferenceSearchMode.mobile.index
                    ? validateEmail
                    : validateMobileNumber
                : null,*/
            onChanged: context.read<CreateReferenceProvider>().manageList,
            onFieldSubmitted: context.read<CreateReferenceProvider>().searchUser,
            decoration: InputDecoration(
              prefixIcon: context.read<CreateReferenceProvider>().selectedSearchIndex == ReferenceSearchMode.mobile.index
                  ? CountryPicker(
                      country: context.read<CreateReferenceProvider>().country,
                      onCountrySelected: context.read<CreateReferenceProvider>().selectedCountry,
                    )
                  : null,
              suffixIcon: InkWell(
                onTap: () {
                  context.read<CreateReferenceProvider>().changeSearchMode();
                },
                child: IntrinsicHeight(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const VerticalDivider(
                              color: Colors.grey,
                            ),
                            const Gap(10),
                            Text(
                              context.watch<CreateReferenceProvider>().searchMode,
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.onSecondary, fontWeight: FontWeight.w500, fontSize: 12),
                            ),
                            const Gap(10),
                            const AppImage.asset(AppImages.iconsDownArrow, width: 10, height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              hintText: S.of(context).searchHere,
              hintStyle: context.textTheme.labelLarge
                  ?.copyWith(color: context.colorScheme.surfaceVariant, fontWeight: FontWeight.w500, fontSize: 12),
            ),
          ),
        ),
        const Gap(18),
        if (context.read<CreateReferenceProvider>().searchController.text.trim().isEmpty) ...[
          Expanded(
            child: context.watch<CreateReferenceProvider>().referenceUserList.isNotEmpty
                ? ListView.separated(
                    itemBuilder: (BuildContext context, int index) {
                      var referenceUserData = context.watch<CreateReferenceProvider>().referenceUserList[index];

               //       Log.success("referenceUserData.endorsed ::${referenceUserData.endorsed}");

                      return ListTile(
                        horizontalTitleGap: 12,
                        onTap: () {
                          context.read<CreateReferenceProvider>().openOtherUserProfile(referenceUserData.userId ?? "");
                        },
                        leading: AppImage.circleNetwork(
                          referenceUserData.permissions?.visibility.picture ?? true
                              ? Singletons.I.environment.config.imageUrl + (referenceUserData.image ?? "")
                              : "",
                          size: 46,
                          fit: BoxFit.cover,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                        title: Text(
                          referenceUserData.name ?? referenceUserData.userName ?? "",
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                        ),
                        subtitle: Text(
                          referenceUserData.userName ??
                              referenceUserData.mobile ??
                              referenceUserData.email ??
                              referenceUserData.name ??
                              "",
                          style: context.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: context.colorScheme.surfaceVariant,
                              overflow: TextOverflow.ellipsis),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            endorsedButton(context, referenceUserData.endorsed, () {}),
                            /*Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                              decoration: BoxDecoration(
                                color: context.read<CreateReferenceProvider>().getEndorsedStatusColor(referenceUserData.endorsed),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                context.read<CreateReferenceProvider>().getEndorsedStatus(referenceUserData.endorsed),
                                style: context.textTheme.displayMedium?.copyWith(
                                  fontSize: 12,
                                  color: context.colorScheme.background,
                                ),
                              ),
                            ),*/
                            if (referenceUserData.endorsed != 0) ...[
                              const Gap(8),
                              deleteIcon(context, () {
                                context
                                    .read<CreateReferenceProvider>()
                                    .deleteConfirmation(index: index, userEndorsed: UserEndorsed.search);
                              }),
                            ],
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Gap(0),
                    itemCount: context.read<CreateReferenceProvider>().referenceUserList.length,
                  )
                : Center(
                    child: Text(
                      S.of(context).noReferenceUserFound,
                      style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
          ),
        ] else ...[
          Expanded(
            child: context.watch<CreateReferenceProvider>().searchUserList.isNotEmpty
                ? ListView.separated(
                    itemBuilder: (BuildContext context, int index) {
                      var searchUserData = context.watch<CreateReferenceProvider>().searchUserList[index];
                      return ListTile(
                        horizontalTitleGap: 12,
                        onTap: () {
                          context.read<CreateReferenceProvider>().openOtherUserProfile(searchUserData.sId ?? "");
                        },
                        leading: AppImage.circleNetwork(
                          searchUserData.permissions?.visibility.picture ?? true
                              ? Singletons.I.environment.config.imageUrl + (searchUserData.image?.profilePic ?? "")
                              : "",
                          size: 46,
                          fit: BoxFit.cover,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
                        title: Text(
                          searchUserData.isNewUser == 1
                              ? searchUserData.email ?? "+${searchUserData.mobile}"
                              : searchUserData.fullName ?? searchUserData.userName ?? "",
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                        ),
                        subtitle: searchUserData.isNewUser == 0
                            ? Text(
                                "@${searchUserData.userName ?? searchUserData.fullName}",
                                style: context.textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: context.colorScheme.surfaceVariant,
                                    overflow: TextOverflow.ellipsis),
                              )
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (searchUserData.isNewUser == 1 && (searchUserData.mobile ?? "").isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendSms("${searchUserData.mobile}",
                                      Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                            ] else if (searchUserData.isNewUser == 1 && (searchUserData.email ?? "").isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  sendEmail(searchUserData.email ?? "",
                                      Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                            ] else ...[
                              InkWell(
                                onTap: () {
                                  if (!searchUserData.isRequestSent) {
                                    context
                                        .read<CreateReferenceProvider>()
                                        .sendReferenceRequest(index: index, endorsedStatus: 0, userEndorsed: UserEndorsed.search);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    // getStatusName(searchUserData.status ?? 0),
                                    searchUserData.isRequestSent ? S.of(context).requested : S.of(context).request,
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
                    itemCount: context.read<CreateReferenceProvider>().searchUserList.length,
                  )
                : Center(
                    child: Text(
                      S.of(context).noUserFound,
                      style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
          ),
        ],
      ],
    );
  }

  phoneContactView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.watch<CreateReferenceProvider>().phoneContactSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<CreateReferenceProvider>().searchPhoneContact,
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
              var contactUserData = context.watch<CreateReferenceProvider>().beemzSearchList[index];
              return ListTile(
                horizontalTitleGap: 12,
                onTap: () {
                  context.read<CreateReferenceProvider>().openOtherUserProfile(contactUserData.userId ?? "");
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
                  style: context.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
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
                    if (!(contactUserData.mobile).isNullOrEmpty && !(contactUserData.email).isNullOrEmpty) ...[
                      const Gap(12),
                    ],
                  ],
                ),
                trailing: contactUserData.isInviteUser
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              sendSms(contactUserData.mobile,
                                  Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Selector<CreateReferenceProvider, int>(
                              selector: (context, value) => value.beemzSearchList[index].isLinked,
                              builder: (context, linkedStatus, child) {
                                return endorsedButton(context, contactUserData.endorsed, () {
                                  context.read<CreateReferenceProvider>().sendReferenceRequest(
                                      index: index,
                                      endorsedStatus: contactUserData.endorsed,
                                      userEndorsed: UserEndorsed.beemzContacts);
                                });
                              }),
                          if (contactUserData.endorsed != 0) ...[
                            const Gap(8),
                            deleteIcon(context, () {
                              context
                                  .read<CreateReferenceProvider>()
                                  .deleteConfirmation(index: index, userEndorsed: UserEndorsed.beemzContacts);
                            }),
                          ],
                        ],
                      ),
              );
            },
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<CreateReferenceProvider>().beemzSearchList.length,
          ),
        ),
      ],
    );
  }

  linkListView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 24),
          child: TextField(
            controller: context.watch<CreateReferenceProvider>().linkListSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<CreateReferenceProvider>().searchLinkedUser,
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
          child: context.watch<CreateReferenceProvider>().linkedListSearchData.isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: context.watch<CreateReferenceProvider>().linkedListSearchData.length,
                  itemBuilder: (context, index) {
                    var data = context.read<CreateReferenceProvider>().linkedListSearchData[index];
                    return ListTile(
                      onTap: () {
                        context.read<CreateReferenceProvider>().openOtherUserProfile(data.id);
                      },
                      horizontalTitleGap: 12,
                      leading: AppImage.circleNetwork(
                        data.permissions?.visibility.picture ?? true
                            ? Singletons.I.environment.config.imageUrl + (data.image ?? "")
                            : "",
                        size: 40,
                        placeHolder: AppImages.userProfilePlaceHolder,
                      ),
                      title: Text(
                        data.name ?? "${data.userName}",
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            "@${data.userName ?? data.name}",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                          const Gap(2),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          endorsedButton(context, data.endorsed, () {
                            context.read<CreateReferenceProvider>().sendReferenceRequest(
                                index: index, endorsedStatus: data.endorsed, userEndorsed: UserEndorsed.linkList);
                          }),
                          if (data.endorsed != 0) ...[
                            const Gap(8),
                            deleteIcon(context, () {
                              context
                                  .read<CreateReferenceProvider>()
                                  .deleteConfirmation(index: index, userEndorsed: UserEndorsed.linkList);
                            }),
                          ],
                        ],
                      ),
                    );
                  },
                )
              : Center(
                  child: Text(
                    S.of(context).noLinkedListFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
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
            controller: context.watch<CreateReferenceProvider>().followerSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<CreateReferenceProvider>().searchFollowerUser,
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
          child: context.watch<CreateReferenceProvider>().followerSearchData.isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: context.watch<CreateReferenceProvider>().followerSearchData.length,
                  itemBuilder: (context, index) {
                    var data = context.read<CreateReferenceProvider>().followerSearchData[index];
                    return ListTile(
                      onTap: () {
                        context.read<CreateReferenceProvider>().openOtherUserProfile(data.fromUser!);
                      },
                      horizontalTitleGap: 12,
                      leading: AppImage.circleNetwork(
                        data.permission?.visibility.picture ?? true
                            ? Singletons.I.environment.config.imageUrl + (data.userImage ?? "")
                            : "",
                        size: 40,
                        placeHolder: AppImages.userProfilePlaceHolder,
                      ),
                      title: Text(
                        data.fullName ?? "${data.userName}",
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            "@${data.userName ?? data.fullName}",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                          const Gap(2),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          endorsedButton(context, data.endorsed, () {
                            context.read<CreateReferenceProvider>().sendReferenceRequest(
                                index: index, endorsedStatus: data.endorsed, userEndorsed: UserEndorsed.followerList);
                          }),
                          if (data.endorsed != 0) ...[
                            const Gap(8),
                            deleteIcon(context, () {
                              context
                                  .read<CreateReferenceProvider>()
                                  .deleteConfirmation(index: index, userEndorsed: UserEndorsed.linkList);
                            }),
                          ],
                        ],
                      ),
                    );
                  },
                )
              : Center(
                  child: Text(
                    S.of(context).noFollowerListFound,
                    style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                  ),
                ),
        ),
      ],
    );
  }

  deleteIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          color: AppColor.error.withOpacity(0.2),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.delete,
            color: AppColor.error,
            height: 18,
          ),
        ),
      ),
    );
  }

  endorsedButton(BuildContext context, int endorsed, VoidCallback onTap) {
   // Log.debug("endorsedButton endorsed ::$endorsed");

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
        decoration: BoxDecoration(
          color: context.watch<CreateReferenceProvider>().getEndorsedStatusColor(endorsed),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          context.watch<CreateReferenceProvider>().getEndorsedStatus(endorsed),
          style: context.textTheme.displayMedium?.copyWith(
            color: context.colorScheme.background,
          ),
        ),
      ),
    );
  }
}
