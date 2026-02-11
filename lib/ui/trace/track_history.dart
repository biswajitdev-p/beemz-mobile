part of 'trace_request.dart';

class TrackHistoryView extends StatefulWidget {
  const TrackHistoryView({Key? key}) : super(key: key);

  static const String routeName = "/trace_history";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as TrackArgument;
    return ChangeNotifierProvider(
      create: (context) => TraceProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode), argument: argument),
      child: const TrackHistoryView(),
    );
  }

  @override
  State<TrackHistoryView> createState() => _TrackHistoryViewState();
}

class _TrackHistoryViewState extends State<TrackHistoryView> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<TraceProvider>().initTabController(this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<TraceProvider>().updateCount,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleTrackingEnabled),
          actions: [
            // if (context.read<TraceProvider>().selectedTabIndex == 2) ...[
            IconButton(
              onPressed: () {
                context.read<TraceProvider>().nameController.text = "";
                context.read<TraceProvider>().contactEmailController.text = "";
                context.read<TraceProvider>().mobileController.text = "";
                context.read<TraceProvider>().country = CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode);

                showDialog(
                    context: context,
                    builder: (_) {
                      return ChangeNotifierProvider.value(
                        value: context.read<TraceProvider>(),
                        child: Consumer<TraceProvider>(builder: (context, provider, _) {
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
            // ],
          ],
        ),
        body: Column(
          children: [
            const Gap(24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(S.of(context).liveLocationNote, style: context.textTheme.displaySmall),
            ),
            const Gap(24),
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
                controller: context.read<TraceProvider>().tabController,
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
                    text: S.of(context).titleMyTracking,
                  ),
                  Tab(
                    text: S.of(context).tabLinkList,
                  ),
                  Tab(
                    text: S.of(context).btnContacts,
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: context.read<TraceProvider>().tabController,
                children: [
                  trackingEnableView(),
                  linkListView(),
                  phoneContactView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  trackingEnableView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
          child: TextField(
            controller: context.watch<TraceProvider>().searchController,
            textInputAction: TextInputAction.search,
            keyboardType: context.read<TraceProvider>().selectedSearchIndex != ReferenceSearchMode.mobile.index
                ? TextInputType.emailAddress
                : const TextInputType.numberWithOptions(signed: true, decimal: false),
            inputFormatters: [
              context.watch<TraceProvider>().selectedSearchIndex != ReferenceSearchMode.mobile.index
                  ? FilteringTextInputFormatter.singleLineFormatter
                  : FilteringTextInputFormatter.digitsOnly,
            ],
            onSubmitted: context.read<TraceProvider>().searchUser,
            onChanged: context.read<TraceProvider>().searchClear,
            decoration: InputDecoration(
              hintText: S.of(context).searchHere,
              contentPadding: EdgeInsetsDirectional.zero,
              prefixIcon: context.read<TraceProvider>().selectedSearchIndex == ReferenceSearchMode.mobile.index
                  ? CountryPicker(
                      country: context.read<TraceProvider>().country,
                      onCountrySelected: context.read<TraceProvider>().selectedCountry,
                    )
                  : const AppImage.asset(AppImages.search, height: 2, width: 2),
              suffixIcon: InkWell(
                onTap: () {
                  context.read<TraceProvider>().changeSearchMode();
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
                              context.watch<TraceProvider>().searchMode,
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
            ),
          ),
        ),
        Expanded(
          child: context.watch<TraceProvider>().searchHistoryUserList.isNullOrNotEmpty ? const SearchUserHistory() : const TrackHistory(),
        ),
      ],
    );
  }

  linkListView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
          child: TextField(
            controller: context.watch<TraceProvider>().linkListSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<TraceProvider>().searchLinkedUser,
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
          child: context.watch<TraceProvider>().linkedListSearchData.isNotEmpty
              ? ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(0.2),
                  itemCount: context.watch<TraceProvider>().linkedListSearchData.length,
                  itemBuilder: (context, index) {
                    var data = context.read<TraceProvider>().linkedListSearchData[index];
                    return ListTile(
                      onTap: () {
                        context.read<TraceProvider>().openOtherUserProfile(data.id);
                      },
                      horizontalTitleGap: 12,
                      leading: InkWell(
                        onTap: () {
                          if (data.permissions?.visibility.picture ?? true) {
                            context.read<TraceProvider>().openProfileImage(data.image ?? "");
                          }
                        },
                        child: AppImage.circleNetwork(
                          data.permissions?.visibility.picture ?? true ? Singletons.I.environment.config.imageUrl + (data.image ?? "") : "",
                          size: 40,
                          placeHolder: AppImages.userProfilePlaceHolder,
                        ),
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
                      trailing: data.trackStatus == 0
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                  decoration: BoxDecoration(
                                      color: AppColor.yellow, border: Border.all(color: AppColor.yellow), borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).btnPending,
                                    style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                  ),
                                ),
                                const Gap(8),
                                deleteIcon(context, () {
                                  context.read<TraceProvider>().deleteTraceUser(data.requestId ?? "");
                                }),
                                /*IconButton(
                                    onPressed: () {
                                      context.read<TraceProvider>().deleteTraceUser(data.id);
                                    },
                                    icon: const Icon(Icons.delete),
                                    color: context.colorScheme.error),*/
                              ],
                            )
                          : data.trackStatus == -1
                              ? InkWell(
                                  onTap: () {
                                    context.read<TraceProvider>().onTapRequest(data.id);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary,
                                        border: Border.all(color: context.colorScheme.primary),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).request,
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                    ),
                                  ),
                                )
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    liveLocationIcon(context, () {
                                      context.read<TraceProvider>().openLiveLocation(index);
                                    }),
                                    const Gap(8),
                                    trackingIcon(context, () {
                                      context.read<TraceProvider>().openNavigateView(
                                          lat: data.address?.location?.coordinates.last ?? 0,
                                          long: data.address?.location?.coordinates.first ?? 0,
                                          index: index);
                                    }),
                                    const Gap(8),
                                    locationIcon(context, () {
                                      Navigator.of(context).pushNamed(MyActivityView.routeName,
                                          arguments: TrackTrace(
                                              type: "OtherProfile",
                                              userId: data.id,
                                              name: (data.name ?? data.userName) ?? "",
                                              userImage: data.image ?? "",
                                              permissions: data.permissions));
                                    }),
                                    const Gap(8),
                                    deleteIcon(context, () {
                                      context.read<TraceProvider>().deleteTraceUser(data.id);
                                    }),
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

  phoneContactView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
          child: TextField(
            controller: context.watch<TraceProvider>().phoneContactSearchController,
            textInputAction: TextInputAction.search,
            onChanged: context.read<TraceProvider>().searchPhoneContact,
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
              var contactUserData = context.watch<TraceProvider>().beemzSearchList[index];
              return ListTile(
                horizontalTitleGap: 12,
                onTap: () {
                  context.read<TraceProvider>().openOtherUserProfile(contactUserData.userId ?? "");
                },
                leading: InkWell(
                  onTap: () {
                    if (contactUserData.permissions?.visibility.picture ?? true) {
                      context.read<TraceProvider>().openProfileImage(contactUserData.image ?? "");
                    }
                  },
                  child: AppImage.circleNetwork(
                    contactUserData.permissions?.visibility.picture ?? true
                        ? Singletons.I.environment.config.imageUrl + (contactUserData.image ?? "")
                        : "",
                    size: 46,
                    fit: BoxFit.fill,
                    placeHolder: AppImages.userProfilePlaceHolder,
                  ),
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
                trailing: contactUserData.isInviteUser
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if ((contactUserData.email).isNotEmpty && (contactUserData.mobile).isNotEmpty) ...[
                            InkWell(
                              onTap: () {
                                sendEmail(
                                    contactUserData.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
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
                                  sendEmail(contactUserData.email ?? "",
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
                      )
                    : contactUserData.trackStatus == 0
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                decoration: BoxDecoration(
                                    color: AppColor.yellow, border: Border.all(color: AppColor.yellow), borderRadius: BorderRadius.circular(8)),
                                child: Text(
                                  S.of(context).btnPending,
                                  style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                ),
                              ),
                              const Gap(8),
                              deleteIcon(context, () {
                                context.read<TraceProvider>().deleteTraceUser(contactUserData.requestId ?? "");
                              }),
                              /*IconButton(
                                  onPressed: () {
                                    context.read<TraceProvider>().deleteTraceUser(contactUserData.userId ?? "");
                                  },
                                  icon: const Icon(Icons.delete),
                                  color: context.colorScheme.error),*/
                            ],
                          )
                        : contactUserData.trackStatus == -1
                            ? InkWell(
                                onTap: () {
                                  context.read<TraceProvider>().onTapRequest(contactUserData.userId ?? "");
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      border: Border.all(color: context.colorScheme.primary),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(
                                    S.of(context).request,
                                    style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                  ),
                                ),
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  liveLocationIcon(context, () {
                                    context.read<TraceProvider>().openLiveLocation(index);
                                  }),
                                  const Gap(8),
                                  locationIcon(context, () {
                                    Navigator.of(context).pushNamed(MyActivityView.routeName,
                                        arguments: TrackTrace(
                                            type: "OtherProfile",
                                            userId: contactUserData.userId,
                                            name: (contactUserData.name),
                                            userImage: contactUserData.image ?? "",
                                            permissions: contactUserData.permissions));
                                  }),
                                  const Gap(8),
                                  /*trackingIcon(context, () {
                                    context.read<TraceProvider>().openNavigateView(
                                      lat: data.address?.location?.coordinates.last ?? 0,
                                      long: data.address?.location?.coordinates.first ?? 0,
                                    );
                                  }),*/
                                  const Gap(8),
                                  deleteIcon(context, () {
                                    context.read<TraceProvider>().deleteTraceUser(contactUserData.requestId ?? "");
                                  }),
                                ],
                              ),
              );
            },
            separatorBuilder: (context, index) => const Gap(0),
            itemCount: context.watch<TraceProvider>().beemzSearchList.length,
          ),
        ),
      ],
    );
  }

  trackingIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.track,
            color: AppColor.textPrimaryDark,
            height: 18,
          ),
        ),
      ),
    );
  }

  liveLocationIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.currentLocation,
            color: AppColor.textPrimaryDark,
          ),
        ),
      ),
    );
  }

  locationIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.liveLocation,
            color: AppColor.textPrimaryDark,
            height: 18,
          ),
        ),
      ),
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
          borderRadius: BorderRadius.all(Radius.circular(8)),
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
}

class TrackHistory extends StatelessWidget {
  const TrackHistory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return context.watch<TraceProvider>().trackUserHistory.isNotEmpty
        ? ListView.separated(
            itemBuilder: (context, index) {
              var track = context.read<TraceProvider>().trackUserHistory[index];
              return ListTile(
                leading: InkWell(
                  onTap: () {
                    if (track.permissions?.visibility.picture ?? true) {
                      context.read<TraceProvider>().openProfileImage(track.image ?? "");
                    }
                  },
                  child: AppImage.circleNetwork(
                    (track.permissions?.visibility.picture ?? true) ? Singletons.I.environment.config.imageUrl + (track.image ?? "") : "",
                    size: 50,
                  ),
                ),
                title: Text(
                  "${track.fullName}",
                  style: context.textTheme.labelMedium?.copyWith(fontSize: 14),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "@${track.userName ?? track.fullName}",
                      style: context.textTheme.bodySmall?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                    ),
                    const Gap(4),
                    Text(
                      "requested At ${track.formattedDate!}",
                      style: context.textTheme.bodySmall?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                    ),
                  ],
                ),
                trailing: track.status == 0
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                            decoration: BoxDecoration(
                                color: AppColor.yellow, border: Border.all(color: AppColor.yellow), borderRadius: BorderRadius.circular(8)),
                            child: Text(
                              S.of(context).btnPending,
                              style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                            ),
                          ),
                          const Gap(8),
                          deleteIcon(context, () {
                            context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                          }),
                          /*IconButton(
                              onPressed: () {
                                context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                              },
                              icon: const Icon(Icons.delete),
                              color: context.colorScheme.error),*/
                        ],
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          liveLocationIcon(context, () {
                            context.read<TraceProvider>().openLiveLocation(index);
                          }),
                          const Gap(8),
                          trackingIcon(context, () {
                            context.read<TraceProvider>().openNavigateView(
                                lat: track.address?.location?.coordinates.last ?? 0,
                                long: track.address?.location?.coordinates.first ?? 0,
                                index: index);
                          }),
                          const Gap(8),
                          locationIcon(context, () {
                            Navigator.of(context).pushNamed(MyActivityView.routeName,
                                arguments: TrackTrace(
                                    type: "OtherProfile",
                                    userId: track.userId,
                                    name: (track.fullName ?? track.userName) ?? "",
                                    userImage: track.image ?? "",
                                    permissions: track.permissions));
                          }),
                          const Gap(8),
                          deleteIcon(context, () {
                            context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                          }),

                          /*InkWell(
                            onTap: () {
                              context.read<TraceProvider>().openLiveLocation(index);
                            },
                            child: AppImage.asset(AppImages.currentLocation, color: context.colorScheme.primary),
                          ),
                          const Gap(8),
                          InkWell(
                            onTap: () {
                              context.read<TraceProvider>().openNavigateView(
                                    lat: track.address?.location?.coordinates.last ?? 0,
                                    long: track.address?.location?.coordinates.first ?? 0,
                                  );
                            },
                            child: AppImage.asset(
                              AppImages.track,
                              color: context.colorScheme.primary,
                              height: 18,
                            ),
                          ),
                          const Gap(8),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).pushNamed(MyActivityView.routeName,
                                  arguments: TrackTrace(type: "OtherProfile", userId: track.userId, name: (track.fullName ?? track.userName) ?? ""));
                            },
                            child: AppImage.asset(AppImages.liveLocation, color: context.colorScheme.primary, height: 18),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                            },
                            icon: const Icon(Icons.delete),
                            color: context.colorScheme.error,
                          ),*/
                        ],
                      ),
              );
            },
            separatorBuilder: (context, index) {
              return const Gap(14);
            },
            padding: const EdgeInsetsDirectional.all(12),
            itemCount: context.read<TraceProvider>().trackUserHistory.length)
        : Center(
            child: Text(
              S.of(context).noTrackHistoryFound,
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          );
  }

  trackingIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.track,
            color: AppColor.textPrimaryDark,
            height: 18,
          ),
        ),
      ),
    );
  }

  liveLocationIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.currentLocation,
            color: AppColor.textPrimaryDark,
          ),
        ),
      ),
    );
  }

  locationIcon(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: const BoxDecoration(
          color: AppColor.lightCard,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: const Center(
          child: AppImage.asset(
            AppImages.liveLocation,
            color: AppColor.textPrimaryDark,
            height: 18,
          ),
        ),
      ),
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
          borderRadius: BorderRadius.all(Radius.circular(8)),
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
}

class SearchUserHistory extends StatelessWidget {
  const SearchUserHistory({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return context.watch<TraceProvider>().searchHistoryUserList.isNullOrNotEmpty
        ? ListView.separated(
            itemBuilder: (context, index) {
              var track = context.read<TraceProvider>().searchHistoryUserList[index];
              return ListTile(
                  leading: AppImage.circleNetwork(
                    (track.permissions?.visibility.picture ?? true)
                        ? Singletons.I.environment.config.imageUrl + (track.image?.profilePic ?? "")
                        : "",
                    size: 50,
                  ),
                  title: Text(
                    "${track.fullName}",
                    style: context.textTheme.labelMedium?.copyWith(fontSize: 14),
                  ),
                  subtitle: Text(
                    "@${track.userName ?? track.fullName}",
                    style: context.textTheme.bodySmall?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                  ),
                  trailing: /*track.status == 0
                    ?*/
                      InkWell(
                    onTap: () {
                      context.read<TraceProvider>().onTapRequest(track.sId ?? "");
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          border: Border.all(color: context.colorScheme.primary),
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        S.of(context).request,
                        style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                      ),
                    ),
                  )
                  /*: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.of(context).pushNamed(MyActivityView.routeName,
                                  arguments:
                                      TrackTrace(type: "OtherProfile", userId: track.sId ?? "", name: (track.fullName ?? track.userName) ?? ""));
                            },
                            child: AppImage.asset(AppImages.track, color: context.colorScheme.primary),
                          ),
                          IconButton(
                              onPressed: () {
                                context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                              },
                              icon: const Icon(Icons.delete),
                              color: context.colorScheme.error),
                        ],
                      ),*/
                  );
            },
            separatorBuilder: (context, index) {
              return const Gap(14);
            },
            padding: const EdgeInsetsDirectional.all(12),
            itemCount: context.read<TraceProvider>().searchHistoryUserList.length)
        : Center(
            child: Text(
              S.of(context).noTrackRequestFound,
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          );
  }
}
