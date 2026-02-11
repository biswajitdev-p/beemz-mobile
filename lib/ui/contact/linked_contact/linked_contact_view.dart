import 'dart:developer';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../../generated/l10n.dart';
import '../../../widgets/common_app_bar.dart';
import 'linked_contact_provider.dart';

class LinkedContactView extends StatefulWidget {
  const LinkedContactView({Key? key}) : super(key: key);

  static const String routeName = "linked_contact_view";

  static Widget builder(BuildContext context) {
    var args = context.args as LinkData;
    /*var args = context.args as String;
    var userId = "";
    if (args.isNotEmpty) {
      userId = "/$args";
    }*/
    return ChangeNotifierProvider(
      create: (context) => LinkedContactProvider(context, userId: args.userId, linkData: args),
      child: const LinkedContactView(),
    );
  }

  @override
  State<LinkedContactView> createState() => _LinkedContactViewState();
}

bool isLinked = false;

class _LinkedContactViewState extends State<LinkedContactView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, NotificationType.SINGLE_REQUEST.value);
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(context.read<LinkedContactProvider>().isUnkLink
              ? "unlink user (${context.read<LinkedContactProvider>().unlinkUserIdList.length})"
              : context.read<LinkedContactProvider>().getTitleName()),
          actions: [
            if (context.read<LinkedContactProvider>().isUnkLink) ...[
              InkWell(
                onTap: () {
                  context.read<LinkedContactProvider>().selectUnLinkUser(UnLink.cancel);
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16,
                    top: 16,
                    bottom: 16,
                  ),
                  child: Text(
                    S.of(context).cancel,
                    style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.background, fontSize: 16),
                  ),
                ),
              ),
            ],
            context.read<LinkedContactProvider>().isUnkLink
                ? InkWell(
                    onTap: () {
                      context.read<LinkedContactProvider>().selectUnLinkUser(UnLink.selectAll);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        S.of(context).selectAll,
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.background, fontSize: 16),
                      ),
                    ),
                  )
                : (context.read<LinkedContactProvider>().linkedListSearchData.isNotEmpty && context.read<LinkedContactProvider>().linkData.isLoginUser)
                    ? InkWell(
                        onTap: () {
                          context.read<LinkedContactProvider>().selectUnLinkUser(UnLink.unlinkStart);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: AppImage.asset(
                            AppImages.unlink,
                            height: 20,
                            width: 20,
                            color: context.colorScheme.background,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!context.read<LinkedContactProvider>().isUnkLink) ...[
              const Gap(16),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: TextFormField(
                  controller: context.read<LinkedContactProvider>().searchController,
                  textInputAction: TextInputAction.search,
                  keyboardType: TextInputType.text,
                  onChanged: context.read<LinkedContactProvider>().searchData,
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
            ],
            const Gap(16),
            if ((context.read<LinkedContactProvider>().linkedListSearchData.isNotEmpty)) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 25),
                child: Text(S.of(context).linkedUserList,
                    style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.surfaceVariant, fontWeight: FontWeight.w500, letterSpacing: 0.5)),
              ),
            ],
            Expanded(
              child: context.watch<LinkedContactProvider>().linkedListSearchData.isNotEmpty
                  ? ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => const Gap(0.2),
                      itemCount: context.watch<LinkedContactProvider>().linkedListSearchData.length,
                      itemBuilder: (context, index) {
                        var data = context.read<LinkedContactProvider>().linkedListSearchData[index];
                        inspect(data);
                        print("${data.friendStatus},88888888888888888888888888888888888888888888888888888888888888888888888linked liist");
// if(data.friendStatus !=1){
  

                        return Row(
                          children: [
                            if (context.read<LinkedContactProvider>().isUnkLink && data.friendStatus == 3 ) ...[
                              const Gap(12),
                              InkWell(
                                  onTap: () {
                                    context.read<LinkedContactProvider>().userUnLink(index);
                                  },
                                  child: AppImage.asset(data.isUnLink ? AppImages.selectCheckBox : AppImages.unSelectCheckBox)),
                            ],
                            Expanded(
                              child: ListTile(
                                onTap: () {
                                  if (context.read<LinkedContactProvider>().isUnkLink) {
                                    if (data.friendStatus == 3) {
                                      context.read<LinkedContactProvider>().userUnLink(index);
                                    }
                                  } else {
                                    context.read<LinkedContactProvider>().openOtherUserProfile(data);
                                  }
                                },
                                horizontalTitleGap: 12,
                                leading: ((data.businessName ?? "").isNotEmpty &&
                                        /*!Singletons.I.pref.isBusinessSelect &&*/
                                        context.read<LinkedContactProvider>().linkData.type != 2)
                                    ? InkWell(
                                        onTap: () {
                                          //if (data.permissions?.visibility.picture ?? true) {
                                          context.read<LinkedContactProvider>().openProfileImage(data.businessImage ?? "");
                                          // }
                                        },
                                        /*child: AppImage.circleNetwork(
                                          data.permissions?.visibility.picture ?? true
                                              ? Singletons.I.environment.config.imageUrl + (data.businessImage ?? "")
                                              : "",
                                          size: 40,
                                          placeHolder: AppImages.userProfilePlaceHolder,
                                        ),*/
                                        child: AppImage.circleNetwork(
                                          Singletons.I.environment.config.imageUrl + (data.businessImage ?? ""),
                                          size: 40,
                                          placeHolder: AppImages.userProfilePlaceHolder,
                                        ),
                                      )
                                    : InkWell(
                                        onTap: () {
                                          //if (data.permissions?.visibility.picture ?? true) {
                                          context.read<LinkedContactProvider>().openProfileImage(data.image ?? "");
                                          //}
                                        },
                                        /* child: AppImage.circleNetwork(
                                          data.permissions?.visibility.picture ?? true ? Singletons.I.environment.config.imageUrl + (data.image ?? "") : "",
                                          size: 40,
                                          placeHolder: AppImages.userProfilePlaceHolder,
                                        ),*/
                                        child: AppImage.circleNetwork(
                                          Singletons.I.environment.config.imageUrl + (data.image ?? ""),
                                          size: 40,
                                          placeHolder: AppImages.userProfilePlaceHolder,
                                        ),
                                      ),
                                title: ((data.businessName ?? "").isNotEmpty &&
                                        /*!Singletons.I.pref.isBusinessSelect &&*/
                                        context.read<LinkedContactProvider>().linkData.type != 2)
                                    ? Text(
                                        "${data.businessName}",
                                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                                      )
                                    : Text(
                                        data.name ?? "${data.userName}",
                                        // (data.businessName ?? "").isEmpty ? data.name ?? "${data.userName}" : (data.businessName ?? ""),
                                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                                      ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        if (((data.businessName ?? "").isNotEmpty &&
                                            !Singletons.I.pref.isBusinessSelect &&
                                            context.read<LinkedContactProvider>().linkData.type != 2)) ...[
                                          Expanded(
                                            child: Text(
                                              "@${data.businessOwner ?? ""}",
                                              style: context.textTheme.bodyMedium?.copyWith(
                                                color: context.colorScheme.surfaceVariant,
                                              ),
                                            ),
                                          )
                                        ] else ...[
                                          Expanded(
                                            child: Text(
                                              "@${data.userName ?? data.name}",
                                              style: context.textTheme.bodyMedium?.copyWith(
                                                color: context.colorScheme.surfaceVariant,
                                              ),
                                            ),
                                          )
                                        ],
                                        const Gap(2),
                                        /*data.distance.isEmpty ? Container() : const AppImage.asset(AppImages.locationIcon),
                            Expanded(
                                  child: Text(
                                    S.of(context).textKmAway(5),
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: context.colorScheme.surfaceVariant,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                            ),*/
                                      ],
                                    ),
                                    /*if ((data.businessName ?? "").isNotEmpty && !Singletons.I.pref.isBusinessSelect && context.read<LinkedContactProvider>().linkData.type != 2) ...[
                                      const Gap(2),
                                      Row(
                                        children: [
                                          AppImage.asset(
                                            AppImages.designation,
                                            height: 12,
                                            color: context.colorScheme.surfaceVariant,
                                          ),
                                          const Gap(2),
                                          Expanded(
                                            child: Text(
                                              "${data.businessName}",
                                              style: context.textTheme.bodyMedium?.copyWith(
                                                color: context.colorScheme.surfaceVariant,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],*/
                                  ],
                                ),
                                trailing: data.friendStatus == 3
                                    ? Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              if (((data.businessName ?? "").isNotEmpty &&
                                                  !Singletons.I.pref.isBusinessSelect &&
                                                  context.read<LinkedContactProvider>().linkData.type != 2)) {
                                                context.read<LinkedContactProvider>().onTapOpenChat(data);
                                              } else {
                                                context.read<LinkedContactProvider>().onTapOpenChat(data);
                                              }
                                            },
                                            child: getChatButtonForList(
                                              contact: data.contact, // 0, 1
                                              isContactPermission: data.permissions?.acceptMessage.contact ?? true,
                                              isPublic: data.permissions?.acceptMessage.public ?? true,
                                              friendStatus: data.friendStatus,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              if (((data.businessName ?? "").isNotEmpty &&
                                                  !Singletons.I.pref.isBusinessSelect &&
                                                  context.read<LinkedContactProvider>().linkData.type != 2)) {
                                                // Log.debug("OpenBusinessLocation: ${data.businessLocation?.toJson()}");
                                                context.read<LinkedContactProvider>().openNavigateView(
                                                      lat: data.businessLocation?.coordinates.last ?? 0,
                                                      long: data.businessLocation?.coordinates.first ?? 0,
                                                    );
                                              } else {
                                                // Log.debug("OpenUserLocation: ${data.address?.toJson()}");
                                                context.read<LinkedContactProvider>().openNavigateView(
                                                      lat: data.address?.location?.coordinates.last ?? 0,
                                                      long: data.address?.location?.coordinates.first ?? 0,
                                                    );
                                              }
                                              /*Navigator.of(context)
                                                .pushNamed(MyActivityView.routeName, arguments: TrackTrace(type: "OtherProfile", userId: data.id));*/
                                            },
                                            child: getNavigateButtonForList(
                                              contact: data.contact,
                                              friendStatus: data.friendStatus,
                                              isBeemzOnly: data.permissions?.location.whileUsingApp ?? false,
                                              isPublic: data.permissions?.location.withPublic ?? true,
                                              isNotSharing: data.permissions?.location.notShared ?? false,
                                              isLinkedContact: data.permissions?.location.withLinkedContact ?? false,
                                              isNavigation: data.permissions?.visibility.navigationLocation ?? true,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              context.read<LinkedContactProvider>().onTapRideShare();
                                            },
                                            child: getRideButtonForList(
                                              buildContext: context,
                                              contact: data.contact,
                                              friendStatus: data.friendStatus,
                                              isLinkedContact: data.permissions?.location.withLinkedContact ?? false,
                                              isBeemzOnly: data.permissions?.location.whileUsingApp ?? false,
                                              isNotSharing: data.permissions?.location.notShared ?? false,
                                              isPublic: data.permissions?.location.withPublic ?? true,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          /*InkWell(
                                          onTap: () {
                                            context.read<LinkedContactProvider>().userUnLink(index);
                                          },
                                          child: Container(
                                            margin: const EdgeInsetsDirectional.all(8),
                                            height: 30,
                                            width: 30,
                                            decoration: const BoxDecoration(
                                              color: AppColor.lightCard,
                                              borderRadius: BorderRadius.all(Radius.circular(8)),
                                            ),
                                            child: Center(
                                              child: AppImage.asset(AppImages.unlink,height: 16,width: 16,color: context.colorScheme.primary,),
                                            ),
                                          ),
                                        ),*/
                                        ],
                                      )
                                    : InkWell(
                                        onTap: () {
                                          // Log.debug("GetSelectedId: ${data.id}");
                                          // Log.debug("GetMyId: ${Singletons.I.pref.userData?.id}");
                                          if ((data.friendStatus == 0 || data.friendStatus == 4) && data.id != Singletons.I.pref.userData?.id) {
                                            context.read<LinkedContactProvider>().userLink(index);
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                          decoration: BoxDecoration(
                                              color: context.colorScheme.primary,
                                              border: Border.all(color: context.colorScheme.primary),
                                              borderRadius: BorderRadius.circular(8)),
                                          child: Text(
                                            data.id == Singletons.I.pref.userData?.id ? S.of(context).you : getStatusName(data.friendStatus),
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                         
                          ],
                        );
// }
                      },
                    )
                  : Center(
                      child: Text(
                        context.read<LinkedContactProvider>().getNoDataFoundMsg(),
                        style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                      ),
                    ),
            ),
          
          ],
        ),
        bottomNavigationBar: (context.read<LinkedContactProvider>().linkData.isLoginUser)
            ? !Singletons.I.pref.isBusinessSelect
                ? BottomAppBar(
                    child: Padding(
                      padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                      child: ElevatedButton(
                        onPressed: () {
                          if (context.read<LinkedContactProvider>().isUnkLink) {
                            context.read<LinkedContactProvider>().selectUnLinkUser(UnLink.done);
                          } else {
                            context.read<LinkedContactProvider>().openRequest();
                          }
                        },
                        /*style: ElevatedButton.styleFrom(
                          backgroundColor: context.colorScheme.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        ),*/
                        child: Text(context.read<LinkedContactProvider>().isUnkLink ? S.of(context).btnUnlink : S.of(context).titleLinkRequests,
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.background)),
                      ),
                    ),
                  )
                : context.read<LinkedContactProvider>().isUnkLink
                    ? BottomAppBar(
                        child: Padding(
                          padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
                          child: ElevatedButton(
                            onPressed: () {
                              if (context.read<LinkedContactProvider>().isUnkLink) {
                                context.read<LinkedContactProvider>().selectUnLinkUser(UnLink.done);
                              } else {
                                context.read<LinkedContactProvider>().openRequest();
                              }
                            },
                            /*style: ElevatedButton.styleFrom(
                              backgroundColor: context.colorScheme.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                            ),*/
                            child: Text(context.read<LinkedContactProvider>().isUnkLink ? S.of(context).btnUnlink : S.of(context).titleLinkRequests,
                                style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.background)),
                          ),
                        ),
                      )
                    : null
            : null,
      ),
    );
  }
}
