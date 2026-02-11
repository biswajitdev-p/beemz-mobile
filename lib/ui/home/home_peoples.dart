part of 'home_page_view.dart';

class HomeProfile extends StatefulWidget {
  const HomeProfile({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomePageProvider(context),
      child: const HomeProfile(),
    );
  }

  @override
  State<HomeProfile> createState() => _HomeProfileState();
}

class _HomeProfileState extends State<HomeProfile> {
  @override
  Widget build(BuildContext context) {
    var read = context.read<HomePageProvider>();
    var watch = context.watch<HomePageProvider>();
    return Scaffold(
      body: read.locationBothDataList.isNotEmpty
          ? ListView.separated(
              padding:
                  EdgeInsets.only(bottom: 8 + context.mediaQueryPadding.bottom),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var peopleData = read.locationBothDataList[index];
                if (peopleData.isBusiness &&
                    peopleData.businessIsApprove != 1) {
                  return SizedBox();
                }
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: context.colorScheme.outline),
                  ),
                  child: Container(
                    color: read.getCardColor(peopleData),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                    child: HomePageCard(
                      eventDetail: context
                          .watch<HomePageProvider>()
                          .getConvertedHomeList(peopleData),
                      isFromMap: false,
                      key: UniqueKey(),
                    ),
                  ),
                );
              },
              // itemBuilder: (context, index) {
              //   var peopleData = read.locationBothDataList[index];
              //   if (peopleData.isGoogle) {
              //     return Card(
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8),
              //         side: BorderSide(color: context.colorScheme.outline),
              //       ),
              //       elevation: 5,
              //       child: InkWell(
              //         onTap: () {
              //           read.openGoogleMapApp(
              //             placeId: peopleData.id,
              //             name: peopleData.name,
              //             latLng: LatLng(peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //           );
              //         },
              //         child: Container(
              //           decoration: ShapeDecoration(
              //             color: AppColor.green.shade200,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //               side: BorderSide(color: context.colorScheme.outline),
              //             ),
              //           ),
              //           padding: const EdgeInsets.all(16),
              //           child: Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               Row(
              //                 children: [
              //                   InkWell(
              //                     onTap: () {
              //                       context.read<HomePageProvider>().openProfileImage(peopleData.image);
              //                     },
              //                     child: AppImage.circleNetwork(peopleData.image, fit: BoxFit.fill, size: 60, placeHolder: AppImages.userProfilePlaceHolder),
              //                   ),
              //                   const Gap(16),
              //                   Expanded(
              //                     flex: 2,
              //                     child: Text(
              //                       peopleData.name,
              //                       style: context.textTheme.labelLarge?.copyWith(
              //                         color: context.colorScheme.onSurfaceVariant,
              //                         fontSize: 16,
              //                         fontWeight: FontWeight.w600,
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //               const Gap(10),
              //               Row(
              //                 children: [
              //                   Text(
              //                     S.of(context).googleRating,
              //                     maxLines: 1,
              //                     style: context.textTheme.labelLarge?.copyWith(
              //                       color: context.colorScheme.onSurfaceVariant,
              //                       fontSize: 12,
              //                       overflow: TextOverflow.ellipsis,
              //                       fontWeight: FontWeight.w500,
              //                     ),
              //                   ),
              //                   const Gap(8),
              //                   RatingBarIndicator(
              //                     itemBuilder: (context, index) => const AppImage.asset(
              //                       AppImages.fullRating,
              //                       height: 15,
              //                       width: 15,
              //                     ),
              //                     itemSize: 15,
              //                     itemCount: 5,
              //                     rating: peopleData.trustLevel,
              //                     unratedColor: AppColor.grey,
              //                   )
              //                 ],
              //               ),
              //               if ((peopleData.mobile ?? "").isNotEmpty) ...[
              //                 const Gap(10),
              //                 Row(
              //                   children: [
              //                     Text(
              //                       S.of(context).phoneNo,
              //                       maxLines: 1,
              //                       style: context.textTheme.labelLarge?.copyWith(
              //                         color: context.colorScheme.onSurfaceVariant,
              //                         fontSize: 12,
              //                         overflow: TextOverflow.ellipsis,
              //                         fontWeight: FontWeight.w500,
              //                       ),
              //                     ),
              //                     const Gap(4),
              //                     InkWell(
              //                       onTap: () {
              //                         callOnNumber(peopleData.mobile ?? "");
              //                       },
              //                       child: Text(
              //                         peopleData.mobile ?? "",
              //                         maxLines: 1,
              //                         style: context.textTheme.labelLarge?.copyWith(
              //                           color: context.colorScheme.onSurfaceVariant,
              //                           fontSize: 12,
              //                           overflow: TextOverflow.ellipsis,
              //                           fontWeight: FontWeight.w500,
              //                         ),
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               ],
              //               /*if ((peopleData.website ?? "").isNotEmpty) ...[
              //                 const Gap(10),
              //                 Row(
              //                   children: [
              //                     Text(
              //                       S.of(context).website,
              //                       maxLines: 1,
              //                       style: context.textTheme.labelLarge?.copyWith(
              //                         color: context.colorScheme.onSurfaceVariant,
              //                         fontSize: 12,
              //                         overflow: TextOverflow.ellipsis,
              //                         fontWeight: FontWeight.w500,
              //                       ),
              //                     ),
              //                     const Gap(4),
              //                     InkWell(
              //                       onTap: () {
              //                         read.launchUrlBrowser(peopleData.website ?? "");
              //                       },
              //                       child: Text(
              //                         peopleData.website ?? "",
              //                         maxLines: 1,
              //                         style: context.textTheme.labelLarge?.copyWith(
              //                           color: context.colorScheme.onSurfaceVariant,
              //                           fontSize: 12,
              //                           overflow: TextOverflow.ellipsis,
              //                           fontWeight: FontWeight.w500,
              //                         ),
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               ],*/
              //               const Gap(10),
              //               Row(
              //                 children: [
              //                   const AppImage.asset(
              //                     AppImages.locationBlack,
              //                     height: 20,
              //                     width: 20,
              //                   ),
              //                   const Gap(2),
              //                   Expanded(
              //                     child: Text(
              //                       peopleData.address,
              //                       style: context.textTheme.labelLarge?.copyWith(
              //                         color: context.colorScheme.onSurfaceVariant,
              //                         fontSize: 12,
              //                         fontWeight: FontWeight.w500,
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.end,
              //                 crossAxisAlignment: CrossAxisAlignment.center,
              //                 children: [
              //                   Expanded(
              //                     child: Text(
              //                       read.getKmAway(peopleData),
              //                       style: context.textTheme.labelLarge?.copyWith(
              //                         color: context.colorScheme.onSurfaceVariant,
              //                         fontSize: 12,
              //                         fontWeight: FontWeight.w500,
              //                       ),
              //                     ),
              //                   ),
              //                   InkWell(
              //                     onTap: () {
              //                       read.clickOnGoogleChat();
              //                     },
              //                     child: getChatButtonForList(
              //                       isContactPermission: true,
              //                       isPublic: true,
              //                       contact: 1,
              //                       friendStatus: 3,
              //                       height: 36,
              //                       width: 36,
              //                       color: AppColor.colorGreen,
              //                       iconColor: AppColor.colorDarkGreen.withOpacity(0.7),
              //                       margin: const EdgeInsets.only(top: 26, right: 12),
              //                     ),
              //                   ),
              //                   InkWell(
              //                     onTap: () {
              //                       /*Navigator.of(context).pushNamed(
              //                         MapRouteView.routeName,
              //                         arguments: MapRouteArgument(
              //                             source: LatLng(read.latitude, read.longitude),
              //                             destination: LatLng(
              //                                 peopleData.location.coordinates[1], peopleData.location.coordinates[0])),
              //                       );*/
              //                       read.openNavigateRoute(
              //                         source: LatLng(read.appOpenLatitude, read.appOpenLongitude),
              //                         destination: LatLng(peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //                       );
              //                     },
              //                     child: getNavigateButtonForList(
              //                       isNotSharing: false,
              //                       isBeemzOnly: false,
              //                       isPublic: true,
              //                       isLinkedContact: true,
              //                       isNavigation: true,
              //                       color: AppColor.colorGreen,
              //                       iconColor: AppColor.colorDarkGreen.withOpacity(0.7),
              //                       contact: 1,
              //                       friendStatus: 1,
              //                       height: 36,
              //                       width: 36,
              //                       fit: BoxFit.cover,
              //                       margin: const EdgeInsets.only(top: 26, right: 12),
              //                     ),
              //                   ),
              //                   InkWell(
              //                     onTap: () {
              //                       ScaffoldMessenger.of(context).showSnackBar(
              //                         SnackBar(
              //                           content: Text(S.of(context).thisFeaturesIsNotAvailable),
              //                         ),
              //                       );
              //                     },
              //                     child: getRideButtonForList(
              //                       buildContext: context,
              //                       isNotSharing: false,
              //                       isBeemzOnly: false,
              //                       isPublic: true,
              //                       isLinkedContact: true,
              //                       color: AppColor.colorDarkGreen.withOpacity(0.7),
              //                       bgColor: AppColor.colorGreen,
              //                       contact: 1,
              //                       friendStatus: 1,
              //                       height: 36,
              //                       width: 36,
              //                       fit: BoxFit.cover,
              //                       margin: const EdgeInsets.only(top: 26),
              //                     ),
              //                   ),
              //                 ],
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     );
              //   }
              //   else if (peopleData.isGroup) {
              //     return Card(
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8),
              //         side: BorderSide(color: context.colorScheme.outline),
              //       ),
              //       elevation: 5,
              //       child: InkWell(
              //         onTap: () {
              //           read.openGroupInfo(groupId: peopleData.id);
              //         },
              //         child: Container(
              //           decoration: ShapeDecoration(
              //             color: AppColor.navyBlue.withOpacity(0.3),
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //               side: BorderSide(color: context.colorScheme.outline),
              //             ),
              //           ),
              //           padding: const EdgeInsets.all(16),
              //           child: Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             children: [
              //               Row(
              //                 children: [
              //                   InkWell(
              //                     onTap: () {
              //                       context.read<HomePageProvider>().openProfileImage(peopleData.image);
              //                     },
              //                     child: AppImage.circleNetwork(Singletons.I.environment.config.imageUrl + peopleData.image,
              //                         fit: BoxFit.fill, size: 60, placeHolder: AppImages.userProfilePlaceHolder),
              //                   ),
              //                   const Gap(16),
              //                   Expanded(
              //                     flex: 2,
              //                     child: Row(
              //                       mainAxisSize: MainAxisSize.max,
              //                       children: [
              //                         Flexible(
              //                           child: Text(
              //                             peopleData.name,
              //                             style: context.textTheme.labelLarge?.copyWith(
              //                               color: context.colorScheme.onSurfaceVariant,
              //                               fontSize: 16,
              //                               fontWeight: FontWeight.w600,
              //                             ),
              //                             maxLines: 2,
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ),
              //                         if (peopleData.isGroup) ...[
              //                           const Gap(5),
              //                           Text(
              //                             peopleData.private == true ? S.of(context).private : S.of(context).public,
              //                             style: context.textTheme.displayMedium
              //                                 ?.copyWith(overflow: TextOverflow.ellipsis, color: context.colorScheme.onSurfaceVariant),
              //                           ),
              //                         ],
              //                       ],
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //               const Gap(10),
              //               Text(
              //                 peopleData.description ?? "",
              //                 style: context.textTheme.titleMedium?.copyWith(
              //                   color: context.colorScheme.onSurfaceVariant,
              //                   fontSize: 12,
              //                   fontWeight: FontWeight.w500,
              //                 ),
              //               ),
              //               const Gap(10),
              //               Text(
              //                 "created by ${peopleData.createdBy?.name}",
              //                 style: context.textTheme.labelLarge?.copyWith(
              //                   color: context.colorScheme.onSurfaceVariant,
              //                   fontSize: 12,
              //                   fontWeight: FontWeight.w500,
              //                 ),
              //               ),
              //               if ((peopleData.addressData?.name ?? "").isNotEmpty || (peopleData.addressData?.address ?? "").isNotEmpty) ...[
              //                 if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false)) ...[
              //                   const Gap(10),
              //                   Row(
              //                     children: [
              //                       const AppImage.asset(
              //                         AppImages.locationBlack,
              //                         height: 20,
              //                         width: 20,
              //                       ),
              //                       const Gap(2),
              //                       Expanded(
              //                         child: Text(
              //                           "${peopleData.addressData?.address ?? peopleData.addressData?.name}",
              //                           style: context.textTheme.labelLarge?.copyWith(
              //                             color: context.colorScheme.onSurfaceVariant,
              //                             fontSize: 12,
              //                             fontWeight: FontWeight.w500,
              //                           ),
              //                         ),
              //                       ),
              //                     ],
              //                   )
              //                 ],
              //               ],
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.end,
              //                 children: [
              //                   Expanded(
              //                     child: Row(
              //                       children: [
              //                         /*const AppImage.asset(
              //                           AppImages.locationBlack,
              //                           height: 20,
              //                           width: 20,
              //                         ),
              //                         const Gap(2),*/
              //                         Text(
              //                           read.getKmAway(peopleData),
              //                           style: context.textTheme.labelLarge?.copyWith(
              //                             color: context.colorScheme.onSurfaceVariant,
              //                             fontSize: 12,
              //                             fontWeight: FontWeight.w500,
              //                           ),
              //                         ),
              //                       ],
              //                     ),
              //                   ),
              //                   InkWell(
              //                     onTap: () {
              //                       context.read<HomePageProvider>().onChatTap(
              //                             peopleData.id,
              //                             convType: getConversationType(peopleData),
              //                             businessAddressId: peopleData.businessAddressId ?? "",
              //                             isFromJoin: true,
              //                           );
              //                     },
              //                     child: getChatButtonForList(
              //                       isContactPermission: true,
              //                       isPublic: true,
              //                       contact: 1,
              //                       friendStatus: 3,
              //                       height: 36,
              //                       width: 36,
              //                       color: AppColor.navyBlue,
              //                       iconColor: AppColor.pinSky,
              //                       margin: const EdgeInsets.only(top: 0, right: 0),
              //                     ),
              //                   ),
              //                 ],
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     );
              //   }
              //   else if (peopleData.isEvent) {
              //     return Card(
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8),
              //         side: BorderSide(color: context.colorScheme.outline),
              //       ),
              //       elevation: 5,
              //       child: EventDetailData(
              //         eventDetail: peopleData,
              //         onCancel: () {
              //
              //         },
              //       ),
              //     );
              //   }
              //   else {
              //     return peopleData.isBusiness
              //         ? Card(
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //               side: BorderSide(color: context.colorScheme.outline),
              //             ),
              //             elevation: 5,
              //             child: Container(
              //               decoration: ShapeDecoration(
              //                 color: AppColor.pinSky.withOpacity(0.2),
              //                 shape: RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.circular(8),
              //                   side: BorderSide(color: context.colorScheme.outline),
              //                 ),
              //               ),
              //               padding: const EdgeInsets.all(16),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Row(
              //                     children: [
              //                       InkWell(
              //                         onTap: () {
              //                           if (peopleData.visibility?.picture ?? false) {
              //                             context.read<HomePageProvider>().openProfileImage(peopleData.image);
              //                           }
              //                         },
              //                         child: AppImage.circleNetwork(
              //                             (peopleData.visibility?.picture ?? false) ? Singletons.I.environment.config.imageUrl + peopleData.image : "",
              //                             fit: BoxFit.cover,
              //                             size: 60,
              //                             placeHolder: AppImages.userProfilePlaceHolder),
              //                       ),
              //                       const Gap(16),
              //                       Expanded(
              //                         flex: 2,
              //                         child: Row(
              //                           children: [
              //                             InkWell(
              //                               onTap: () {
              //                                 Log.debug("GetPeopleData: ${peopleData.status}");
              //                                 read.userLink(index);
              //                               },
              //                               child: Container(
              //                                 padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              //                                 decoration: BoxDecoration(
              //                                     color: context.colorScheme.primary,
              //                                     border: Border.all(color: context.colorScheme.primary),
              //                                     borderRadius: BorderRadius.circular(8)),
              //                                 child: Text(
              //                                   getStatusName(peopleData.status),
              //                                   overflow: TextOverflow.ellipsis,
              //                                   textAlign: TextAlign.center,
              //                                   maxLines: 1,
              //                                   style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
              //                                 ),
              //                               ),
              //                             ),
              //                             const Gap(10),
              //                             Expanded(
              //                               child: InkWell(
              //                                 onTap: () {
              //                                   /*  read.openUserBusinessView(
              //                                     peopleData.isBusiness,
              //                                     peopleData.isGoogle,
              //                                     peopleData.isEmployee,
              //                                     peopleData.id,
              //                                     peopleData.name,
              //                                   );*/
              //
              //                                   read.openUserBusinessView(
              //                                       isBusiness: peopleData.isBusiness,
              //                                       isGoogle: peopleData.isGoogle,
              //                                       isEmployee: peopleData.isEmployee,
              //                                       userId: peopleData.id,
              //                                       name: peopleData.name,
              //                                       businessAddressId: peopleData.businessAddressId ?? "");
              //                                 },
              //                                 child: Container(
              //                                   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
              //                                   decoration: BoxDecoration(
              //                                       color: context.colorScheme.primary.withOpacity(0.2),
              //                                       border: Border.all(color: context.colorScheme.primary.withOpacity(0.2)),
              //                                       borderRadius: BorderRadius.circular(8)),
              //                                   child: Text(
              //                                     S.of(context).btnViewProfile,
              //                                     textAlign: TextAlign.center,
              //                                     overflow: TextOverflow.ellipsis,
              //                                     maxLines: 1,
              //                                     style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
              //                                   ),
              //                                 ),
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                   const Gap(10),
              //                   Row(
              //                     children: [
              //                       Expanded(
              //                         child: Column(
              //                           crossAxisAlignment: CrossAxisAlignment.start,
              //                           children: [
              //                             Text(
              //                               peopleData.fullName ?? peopleData.name,
              //                               style: context.textTheme.labelLarge?.copyWith(
              //                                 color: context.colorScheme.onSurfaceVariant,
              //                                 fontSize: 16,
              //                                 fontWeight: FontWeight.w600,
              //                               ),
              //                             ),
              //                             if (peopleData.userStatus.isNotEmpty && (peopleData.visibility?.status ?? false)) ...[
              //                               const Gap(6),
              //                               Text(
              //                                 peopleData.userStatus,
              //                                 style: context.textTheme.labelLarge?.copyWith(
              //                                   color: context.colorScheme.onSurfaceVariant,
              //                                   fontSize: 12,
              //                                   fontWeight: FontWeight.w400,
              //                                 ),
              //                               ),
              //                             ],
              //                             if (!peopleData.isBusiness) ...[
              //                               const Gap(10),
              //                               Row(
              //                                 children: [
              //                                   Text(
              //                                     S.of(context).textTrustLevel,
              //                                     maxLines: 1,
              //                                     style: context.textTheme.labelLarge?.copyWith(
              //                                       color: context.colorScheme.onSurfaceVariant,
              //                                       fontSize: 12,
              //                                       overflow: TextOverflow.ellipsis,
              //                                       fontWeight: FontWeight.w500,
              //                                     ),
              //                                   ),
              //                                   const Gap(8),
              //                                   RatingBarIndicator(
              //                                     itemBuilder: (context, index) => const AppImage.asset(
              //                                       AppImages.fullRating,
              //                                       height: 15,
              //                                       width: 15,
              //                                     ),
              //                                     itemSize: 15,
              //                                     itemCount: 5,
              //                                     rating: peopleData.trustLevel,
              //                                     unratedColor: AppColor.grey,
              //                                   )
              //                                 ],
              //                               ),
              //                             ],
              //                             if ((peopleData.mobile ?? "").isNotEmpty) ...[
              //                               const Gap(10),
              //                               InkWell(
              //                                 onTap: () {
              //                                   callOnNumber(peopleData.mobile ?? "");
              //                                 },
              //                                 child: Text(
              //                                   "phone no : ${peopleData.mobile}",
              //                                   style: context.textTheme.labelLarge?.copyWith(
              //                                     color: context.colorScheme.onSurfaceVariant,
              //                                     fontSize: 12,
              //                                     fontWeight: FontWeight.w500,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ] else if ((peopleData.email ?? "").isNotEmpty) ...[
              //                               const Gap(10),
              //                               InkWell(
              //                                 onTap: () {
              //                                   sendBusinessEmail(
              //                                       peopleData.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
              //                                 },
              //                                 child: Text(
              //                                   "email : ${peopleData.email}",
              //                                   style: context.textTheme.labelLarge?.copyWith(
              //                                     color: context.colorScheme.onSurfaceVariant,
              //                                     fontSize: 12,
              //                                     fontWeight: FontWeight.w500,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ],
              //                             const Gap(10),
              //                             Text(
              //                               peopleData.address,
              //                               style: context.textTheme.labelLarge?.copyWith(
              //                                 color: context.colorScheme.onSurfaceVariant,
              //                                 fontSize: 12,
              //                                 fontWeight: FontWeight.w500,
              //                               ),
              //                             ),
              //                             const Gap(8),
              //                             Row(
              //                               crossAxisAlignment: CrossAxisAlignment.center,
              //                               children: [
              //                                 const AppImage.asset(
              //                                   AppImages.locationBlack,
              //                                   height: 20,
              //                                   width: 20,
              //                                 ),
              //                                 const Gap(2),
              //                                 Expanded(
              //                                   child: Text(
              //                                     read.getKmAway(peopleData),
              //                                     style: context.textTheme.labelLarge?.copyWith(
              //                                       color: context.colorScheme.onSurfaceVariant,
              //                                       fontSize: 12,
              //                                       fontWeight: FontWeight.w500,
              //                                     ),
              //                                   ),
              //                                 ),
              //                                 if (peopleData.businessUserId != Singletons.I.pref.userData?.id) ...[
              //                                   read.getChatButtonForList(peopleData),
              //                                 ],
              //                                 const Gap(8),
              //                                 GestureDetector(
              //                                   onTap: () async {
              //                                     read.openNavigateRoute(
              //                                       source: LatLng(read.appOpenLatitude, read.appOpenLongitude),
              //                                       destination: LatLng(peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //                                     );
              //                                   },
              //                                   child: Container(
              //                                     height: 36,
              //                                     width: 36,
              //                                     decoration: BoxDecoration(
              //                                       color: context.colorScheme.primary.withOpacity(0.18),
              //                                       borderRadius: const BorderRadius.all(Radius.circular(8)),
              //                                     ),
              //                                     child: const Center(
              //                                       child: AppImage.asset(AppImages.navigation, fit: BoxFit.cover),
              //                                     ),
              //                                   ),
              //                                 ),
              //                                 const Gap(8),
              //                                 GestureDetector(
              //                                   onTap: () async {
              //                                     ScaffoldMessenger.of(context).showSnackBar(
              //                                       SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
              //                                     );
              //                                   },
              //                                   child: Container(
              //                                     height: 36,
              //                                     width: 36,
              //                                     decoration: BoxDecoration(
              //                                       color: context.colorScheme.primary.withOpacity(0.18),
              //                                       borderRadius: const BorderRadius.all(Radius.circular(8)),
              //                                     ),
              //                                     child: Center(
              //                                       child: AppImage.asset(
              //                                         AppImages.bottomRide,
              //                                         fit: BoxFit.cover,
              //                                         color: context.colorScheme.primary,
              //                                       ),
              //                                     ),
              //                                   ),
              //                                 ),
              //                               ],
              //                             )
              //                           ],
              //                         ),
              //                       ),
              //                       /*if (peopleData.businessUserId != Singletons.I.pref.userData?.id) ...[
              //                         read.getChatButtonForList(peopleData),
              //                       ],
              //                       const Gap(8),
              //                       GestureDetector(
              //                         onTap: () async {
              //                           read.openNavigateRoute(
              //                             source: LatLng(read.appOpenLatitude, read.appOpenLongitude),
              //                             destination: LatLng(
              //                                 peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //                           );
              //                         },
              //                         child: Container(
              //                           margin: const EdgeInsetsDirectional.only(top: 26),
              //                           height: 36,
              //                           width: 36,
              //                           decoration: BoxDecoration(
              //                             color: context.colorScheme.primary.withOpacity(0.18),
              //                             borderRadius: const BorderRadius.all(Radius.circular(8)),
              //                           ),
              //                           child: const Center(
              //                             child: AppImage.asset(AppImages.navigation, fit: BoxFit.cover),
              //                           ),
              //                         ),
              //                       ),
              //                       const Gap(8),
              //                       GestureDetector(
              //                         onTap: () async {
              //                           ScaffoldMessenger.of(context).showSnackBar(
              //                             SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
              //                           );
              //                         },
              //                         child: Container(
              //                           margin: const EdgeInsetsDirectional.only(top: 26),
              //                           height: 36,
              //                           width: 36,
              //                           decoration: BoxDecoration(
              //                             color: context.colorScheme.primary.withOpacity(0.18),
              //                             borderRadius: const BorderRadius.all(Radius.circular(8)),
              //                           ),
              //                           child: Center(
              //                             child: AppImage.asset(
              //                               AppImages.bottomRide,
              //                               fit: BoxFit.cover,
              //                               color: context.colorScheme.primary,
              //                             ),
              //                           ),
              //                         ),
              //                       ),*/
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           )
              //         : Card(
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //               side: BorderSide(color: context.colorScheme.outline),
              //             ),
              //             elevation: 5,
              //             child: Container(
              //               decoration: ShapeDecoration(
              //                 color: peopleData.isEmployee ? AppColor.sky.withOpacity(0.2) : context.colorScheme.surface,
              //                 shape: RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.circular(8),
              //                   side: BorderSide(color: context.colorScheme.outline),
              //                 ),
              //               ),
              //               padding: const EdgeInsets.all(16),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Row(
              //                     children: [
              //                       Stack(
              //                         children: [
              //                           InkWell(
              //                             child: AppImage.circleNetwork(
              //                               (peopleData.visibility?.picture ?? false) ? Singletons.I.environment.config.imageUrl + peopleData.image : "",
              //                               fit: BoxFit.cover,
              //                               size: 60,
              //                               placeHolder: AppImages.userProfilePlaceHolder,
              //                             ),
              //                             onTap: () {
              //                               if (peopleData.visibility?.picture ?? false) {
              //                                 context.read<HomePageProvider>().openProfileImage(peopleData.image);
              //                               }
              //                             },
              //                           ),
              //                           if (peopleData.online == true)
              //                             Positioned(
              //                               right: 3,
              //                               bottom: 5,
              //                               child: Transform.translate(
              //                                 offset: const Offset(3, 4),
              //                                 child: Container(
              //                                   height: 20,
              //                                   padding: const EdgeInsetsDirectional.all(6),
              //                                   decoration: BoxDecoration(
              //                                       color: AppColor.green.shade600,
              //                                       shape: BoxShape.circle,
              //                                       border: Border.all(color: AppColor.white, width: 2)),
              //                                 ),
              //                               ),
              //                             ),
              //                         ],
              //                       ),
              //                       const Gap(16),
              //                       Expanded(
              //                         flex: 2,
              //                         child: Row(
              //                           children: [
              //                             InkWell(
              //                               onTap: () {
              //                                 Log.debug("GetPeopleData: ${peopleData.status}");
              //                                 read.userLink(index);
              //                               },
              //                               child: Container(
              //                                 padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              //                                 decoration: BoxDecoration(
              //                                     color: context.colorScheme.primary,
              //                                     border: Border.all(color: context.colorScheme.primary),
              //                                     borderRadius: BorderRadius.circular(8)),
              //                                 child: Text(
              //                                   getStatusName(peopleData.status),
              //                                   overflow: TextOverflow.ellipsis,
              //                                   textAlign: TextAlign.center,
              //                                   maxLines: 1,
              //                                   style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
              //                                 ),
              //                               ),
              //                             ),
              //                             const Gap(10),
              //                             Expanded(
              //                               child: InkWell(
              //                                 onTap: () {
              //                                   Log.debug(
              //                                       "IsFromEmployee : ${isValidTimeRange(peopleData.employees?.workHour?.startTime ?? "", peopleData.employees?.workHour?.endTime ?? "")}");
              //                                   read.openUserBusinessView(
              //                                     isBusiness: peopleData.isBusiness,
              //                                     isGoogle: peopleData.isGoogle,
              //                                     isEmployee: peopleData.isEmployee,
              //                                     userId: peopleData.id,
              //                                     name: peopleData.name,
              //                                     isValidTime: isValidTimeRange(
              //                                             peopleData.employees?.workHour?.startTime ?? "", peopleData.employees?.workHour?.endTime ?? "") &&
              //                                         isTodayAvailable(peopleData.employees?.workDays ?? []) &&
              //                                         calculateDistance(
              //                                               context.read<HomePageProvider>().appOpenLatitude,
              //                                               context.read<HomePageProvider>().appOpenLongitude,
              //                                               peopleData.location.coordinates.last,
              //                                               peopleData.location.coordinates.first,
              //                                             ) <=
              //                                             1,
              //                                   );
              //                                 },
              //                                 child: Container(
              //                                   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
              //                                   decoration: BoxDecoration(
              //                                       color: context.colorScheme.primary.withOpacity(0.2),
              //                                       border: Border.all(color: context.colorScheme.primary.withOpacity(0.2)),
              //                                       borderRadius: BorderRadius.circular(8)),
              //                                   child: Text(
              //                                     S.of(context).btnViewProfile,
              //                                     textAlign: TextAlign.center,
              //                                     overflow: TextOverflow.ellipsis,
              //                                     maxLines: 1,
              //                                     style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
              //                                   ),
              //                                 ),
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                   const Gap(10),
              //                   Row(
              //                     crossAxisAlignment: CrossAxisAlignment.end,
              //                     children: [
              //                       Expanded(
              //                         child: Column(
              //                           crossAxisAlignment: CrossAxisAlignment.start,
              //                           children: [
              //                             Text(
              //                               peopleData.fullName ?? peopleData.name,
              //                               style: context.textTheme.labelLarge?.copyWith(
              //                                 color: context.colorScheme.onSurfaceVariant,
              //                                 fontSize: 16,
              //                                 fontWeight: FontWeight.w600,
              //                               ),
              //                             ),
              //                             if (peopleData.userStatus.isNotEmpty && (peopleData.visibility?.status ?? true)) ...[
              //                               const Gap(6),
              //                               Text(
              //                                 peopleData.userStatus,
              //                                 style: context.textTheme.labelLarge?.copyWith(
              //                                   color: context.colorScheme.onSurfaceVariant,
              //                                   fontSize: 12,
              //                                   fontWeight: FontWeight.w400,
              //                                 ),
              //                               ),
              //                             ],
              //                             const Gap(10),
              //                             Row(
              //                               children: [
              //                                 Text(
              //                                   S.of(context).textTrustLevel,
              //                                   maxLines: 1,
              //                                   style: context.textTheme.labelLarge?.copyWith(
              //                                     color: context.colorScheme.onSurfaceVariant,
              //                                     fontSize: 12,
              //                                     overflow: TextOverflow.ellipsis,
              //                                     fontWeight: FontWeight.w500,
              //                                   ),
              //                                 ),
              //                                 const Gap(8),
              //                                 RatingBarIndicator(
              //                                   itemBuilder: (context, index) => const AppImage.asset(
              //                                     AppImages.fullRating,
              //                                     height: 15,
              //                                     width: 15,
              //                                   ),
              //                                   itemSize: 15,
              //                                   itemCount: 5,
              //                                   rating: peopleData.trustLevel,
              //                                   unratedColor: AppColor.grey,
              //                                 )
              //                               ],
              //                             ),
              //                             /*if((peopleData.mobile ?? "").isNotEmpty)...[
              //                               const Gap(10),
              //                               InkWell(
              //                                 onTap: (){
              //                                   callOnNumber(peopleData.mobile ?? "");
              //                                 },
              //                                 child: Text(
              //                                   "phone no : ${peopleData.mobile}",
              //                                   style: context.textTheme.labelLarge?.copyWith(
              //                                     color: context.colorScheme.onSurfaceVariant,
              //                                     fontSize: 12,
              //                                     fontWeight: FontWeight.w500,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ]
              //                             else if((peopleData.email ?? "").isNotEmpty)...[
              //                               const Gap(10),
              //                               InkWell(
              //                                 onTap: (){
              //                                   sendBusinessEmail(peopleData.email ?? "", Singletons.I.pref.userData?.fullName ?? Singletons.I.pref.userData?.userName ?? "");
              //                                 },
              //                                 child: Text(
              //                                   "email : ${peopleData.email}",
              //                                   style: context.textTheme.labelLarge?.copyWith(
              //                                     color: context.colorScheme.onSurfaceVariant,
              //                                     fontSize: 12,
              //                                     fontWeight: FontWeight.w500,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ],*/
              //                             if ((peopleData.employees != null &&
              //                                     (peopleData.employees?.businessName ?? "").isNotEmpty &&
              //                                     (peopleData.visibility?.designation ?? true) &&
              //                                     (isValidTimeRange(
              //                                         peopleData.employees?.workHour?.startTime ?? "", peopleData.employees?.workHour?.endTime ?? "")) &&
              //                                     isTodayAvailable(peopleData.employees?.workDays ?? [])) &&
              //                                 calculateDistance(
              //                                       context.read<HomePageProvider>().appOpenLatitude,
              //                                       context.read<HomePageProvider>().appOpenLongitude,
              //                                       peopleData.location.coordinates.last,
              //                                       peopleData.location.coordinates.first,
              //                                     ) <=
              //                                     1) ...[
              //                               Column(
              //                                 children: [
              //                                   if (peopleData.visibility?.designation ?? true) ...[
              //                                     const Gap(8),
              //                                     Row(
              //                                       children: [
              //                                         const AppImage.asset(AppImages.bagIcon, height: 16, width: 16, fit: BoxFit.cover),
              //                                         const Gap(8),
              //                                         Expanded(
              //                                           child: Text(
              //                                             "${peopleData.employees?.businessName} ${(peopleData.visibility?.designation ?? true) ? "(${peopleData.employees?.designation})" : ""}",
              //                                             // peopleData.employees?.businessName ?? "",
              //                                             style: context.textTheme.displayMedium
              //                                                 ?.copyWith(overflow: TextOverflow.ellipsis, color: AppColor.textPrimaryLight),
              //                                             textAlign: TextAlign.start,
              //                                             maxLines: 2,
              //                                             softWrap: true,
              //                                           ),
              //                                         ),
              //                                       ],
              //                                     ),
              //                                   ],
              //                                 ],
              //                               ),
              //                             ],
              //                             if (peopleData.address.isNotEmpty) ...[
              //                               if (!(Singletons.I.pref.userData?.permissions?.location.notShared ?? false)) ...[
              //                                 const Gap(10),
              //                                 Row(
              //                                   children: [
              //                                     Expanded(
              //                                       child: Text(
              //                                         peopleData.address,
              //                                         style: context.textTheme.labelLarge?.copyWith(
              //                                           color: context.colorScheme.onSurfaceVariant,
              //                                           fontSize: 12,
              //                                           fontWeight: FontWeight.w500,
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ],
              //                                 )
              //                               ],
              //                             ],
              //                             const Gap(4),
              //                             Row(
              //                               children: [
              //                                 const AppImage.asset(
              //                                   AppImages.locationBlack,
              //                                   height: 20,
              //                                   width: 20,
              //                                 ),
              //                                 const Gap(2),
              //                                 Expanded(
              //                                   child: Text(
              //                                     read.getKmAway(peopleData),
              //                                     style: context.textTheme.labelLarge?.copyWith(
              //                                       color: context.colorScheme.onSurfaceVariant,
              //                                       fontSize: 12,
              //                                       fontWeight: FontWeight.w500,
              //                                     ),
              //                                   ),
              //                                 ),
              //                                 if (peopleData.status == 3 || (peopleData.chatPermission?.public ?? true)) ...[
              //                                   const Gap(8),
              //                                   InkWell(
              //                                     onTap: () {
              //                                       Log.success("CLICKED");
              //                                       if (Singletons.I.pref.isLogin) {
              //                                         if (peopleData.isBusiness) {
              //                                           Log.success("CLICKEDFromBusiness");
              //                                           context
              //                                               .read<HomePageProvider>()
              //                                               .openBusinessChat(peopleData.id, peopleData.name, peopleData.businessAddressId ?? "");
              //                                         } else if (peopleData.isEmployee) {
              //                                           Log.success("CLICKEDFromEmployee");
              //                                           context.read<HomePageProvider>().openEmployeeChat(peopleData.employees?.businessId ?? "",
              //                                               peopleData.name, peopleData.id, peopleData.businessAddressId ?? "");
              //                                           // .openEmployeeChat(peopleData.employees?.businessId ?? "", peopleData.name, peopleData.id);
              //                                         } else {
              //                                           context.read<HomePageProvider>().onChatTap(peopleData.id,
              //                                               convType: getConversationType(peopleData), businessAddressId: peopleData.businessAddressId ?? "");
              //                                         }
              //                                       } else {
              //                                         showDialog(
              //                                           context: context,
              //                                           builder: (ctx) => const LoginDialog(),
              //                                         );
              //                                       }
              //                                     },
              //                                     child: getChatButtonForList(
              //                                       isContactPermission: peopleData.chatPermission?.contact ?? false,
              //                                       isPublic: peopleData.chatPermission?.public ?? false,
              //                                       contact: peopleData.selfAsContact ? 1 : 0,
              //                                       margin: const EdgeInsetsDirectional.only(top: 0),
              //                                       friendStatus: peopleData.status,
              //                                       height: 36,
              //                                       width: 36,
              //                                     ),
              //                                   ),
              //                                 ],
              //                                 if (peopleData.status == 3 || peopleData.locationPermission!.withPublic) ...[
              //                                   InkWell(
              //                                     onTap: () async {
              //                                       read.openNavigateRoute(
              //                                         source: LatLng(read.appOpenLatitude, read.appOpenLongitude),
              //                                         destination: LatLng(peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //                                       );
              //                                     },
              //                                     child: getNavigateButtonForList(
              //                                         isNotSharing: peopleData.locationPermission?.notShared ?? false,
              //                                         isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
              //                                         isPublic: peopleData.locationPermission?.withPublic ?? true,
              //                                         isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? true,
              //                                         isNavigation: peopleData.visibility?.navigationLocation ?? true,
              //                                         contact: peopleData.selfAsContact ? 1 : 0,
              //                                         friendStatus: peopleData.status,
              //                                         margin: const EdgeInsetsDirectional.only(top: 0, start: 8),
              //                                         height: 36,
              //                                         width: 36,
              //                                         fit: BoxFit.cover),
              //                                   ),
              //                                 ],
              //                                 GestureDetector(
              //                                   onTap: () async {
              //                                     ScaffoldMessenger.of(context).showSnackBar(
              //                                       SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
              //                                     );
              //                                   },
              //                                   child: getRideButtonForList(
              //                                     buildContext: context,
              //                                     isNotSharing: peopleData.locationPermission?.notShared ?? false,
              //                                     isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
              //                                     isPublic: peopleData.locationPermission?.withPublic ?? true,
              //                                     isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? true,
              //                                     contact: peopleData.selfAsContact ? 1 : 0,
              //                                     friendStatus: peopleData.status,
              //                                     margin: const EdgeInsetsDirectional.only(top: 0, start: 8),
              //                                     height: 36,
              //                                     width: 36,
              //                                     fit: BoxFit.cover,
              //                                   ),
              //                                 ),
              //                               ],
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                       /*if (peopleData.status == 3 || (peopleData.chatPermission?.public ?? true)) ...[
              //                         const Gap(8),
              //                         InkWell(
              //                           onTap: () {
              //                             Log.success("CLICKED");
              //                             if (Singletons.I.pref.isLogin) {
              //                               if (peopleData.isBusiness) {
              //                                 Log.success("CLICKEDFromBusiness");
              //                                 context.read<HomePageProvider>().openBusinessChat(
              //                                     peopleData.id, peopleData.name, peopleData.businessAddressId ?? "");
              //                               } else if (peopleData.isEmployee) {
              //                                 Log.success("CLICKEDFromEmployee");
              //                                 context.read<HomePageProvider>().openEmployeeChat(
              //                                     peopleData.employees?.businessId ?? "",
              //                                     peopleData.name,
              //                                     peopleData.id,
              //                                     peopleData.businessAddressId ?? "");
              //                                 // .openEmployeeChat(peopleData.employees?.businessId ?? "", peopleData.name, peopleData.id);
              //                               } else {
              //                                 context.read<HomePageProvider>().onChatTap(peopleData.id,
              //                                     convType: getConversationType(peopleData),
              //                                     businessAddressId: peopleData.businessAddressId ?? "");
              //                               }
              //                             } else {
              //                               showDialog(
              //                                 context: context,
              //                                 builder: (ctx) => const LoginDialog(),
              //                               );
              //                             }
              //                           },
              //                           child: getChatButtonForList(
              //                             isContactPermission: peopleData.chatPermission?.contact ?? false,
              //                             isPublic: peopleData.chatPermission?.public ?? false,
              //                             contact: peopleData.selfAsContact ? 1 : 0,
              //                             margin: const EdgeInsetsDirectional.only(top: 26),
              //                             friendStatus: peopleData.status,
              //                             height: 36,
              //                             width: 36,
              //                           ),
              //                         ),
              //                       ],
              //                       if (peopleData.status == 3 || peopleData.locationPermission!.withPublic) ...[
              //                         InkWell(
              //                           onTap: () async {
              //                             read.openNavigateRoute(
              //                               source: LatLng(read.appOpenLatitude, read.appOpenLongitude),
              //                               destination: LatLng(
              //                                   peopleData.location.coordinates[1], peopleData.location.coordinates[0]),
              //                             );
              //                           },
              //                           child: getNavigateButtonForList(
              //                               isNotSharing: peopleData.locationPermission?.notShared ?? false,
              //                               isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
              //                               isPublic: peopleData.locationPermission?.withPublic ?? true,
              //                               isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? true,
              //                               contact: peopleData.selfAsContact ? 1 : 0,
              //                               friendStatus: peopleData.status,
              //                               margin: const EdgeInsetsDirectional.only(top: 26, start: 8),
              //                               height: 36,
              //                               width: 36,
              //                               fit: BoxFit.cover),
              //                         ),
              //                       ],
              //                       GestureDetector(
              //                         onTap: () async {
              //                           ScaffoldMessenger.of(context).showSnackBar(
              //                             SnackBar(content: Text(S.of(context).thisFeaturesIsNotAvailable)),
              //                           );
              //                         },
              //                         child: getRideButtonForList(
              //                           buildContext: context,
              //                           isNotSharing: peopleData.locationPermission?.notShared ?? false,
              //                           isBeemzOnly: peopleData.locationPermission?.whileUsingApp ?? false,
              //                           isPublic: peopleData.locationPermission?.withPublic ?? true,
              //                           isLinkedContact: peopleData.locationPermission?.withLinkedContact ?? true,
              //                           contact: peopleData.selfAsContact ? 1 : 0,
              //                           friendStatus: peopleData.status,
              //                           margin: const EdgeInsetsDirectional.only(top: 26, start: 8),
              //                           height: 36,
              //                           width: 36,
              //                           fit: BoxFit.cover,
              //                         ),
              //                       ),*/
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           );
              //   }
              // },
              separatorBuilder: (context, index) {
                // return Gap(!(read.locationBothDataList[index].locationPermission?.notShared ?? false) ? 16 : 0);
                return const Gap(16);
              },
              itemCount: read.locationBothDataList.length)
          : Center(
              child: Text(
                S.of(context).noDataFound,
                style: context.textTheme.displayLarge
                    ?.copyWith(color: context.colorScheme.primary),
              ),
            ),
      /*floatingActionButton: InkWell(
        onTap: read.openInboxList,
        child: Container(
          height: 40,
          width: 40,
          decoration: const BoxDecoration(
            color: AppColor.lightCard,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: const Center(
            child: AppImage.asset(AppImages.chat),
          ),
        ),
      ),*/
    );
  }

  int getConversationType(LocationBothData peopleData) {
    if (peopleData.isBusiness) {
      return ConvType.business.index + 1;
    }

    if (peopleData.isGroup) {
      return ConvType.group.index + 1;
    }

    return ConvType.user.index + 1;
  }
}

/*class EventDetailData extends StatelessWidget {
  final LocationBothData eventDetail;
  final String? type;
  final VoidCallback? onCancel;

  const EventDetailData({Key? key, required this.eventDetail, this.type, this.onCancel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dayName = dateFormat.DateFormat('EEEE').format(dateFormat.DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    final date = dateFormat.DateFormat('dd MMM yyyy').format(dateFormat.DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(eventDetail.eventDate ?? ""));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.lightGray,
        ),
        borderRadius: BorderRadius.circular(10),
        color: context.colorScheme.onPrimary,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.surfaceVariant.withOpacity(0.2),
            blurRadius: 5,
          )
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            (eventDetail.eventImage ?? "").isNotEmpty
                ? AppImage.network(
                    Singletons.I.environment.config.imageVideo + (eventDetail.eventImage ?? ""),
                    width: 100,
                    fit: BoxFit.cover,
                    radius: 8,
                    placeHolder: AppImages.galleryPlaceholder,
                  )
                : eventDetail.eventVideo != null
                    ? Stack(
                        fit: StackFit.loose,
                        alignment: Alignment.center,
                        children: [
                          AppImage.network(
                            Singletons.I.environment.config.videoThumbNail + (eventDetail.eventVideo?.thumbnail ?? ""),
                            width: 100,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            radius: 8,
                            placeHolder: AppImages.galleryPlaceholder,
                          ),
                          const CircleAvatar(
                            child: AppImage.asset(AppImages.playIcon),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "$date at ${dateFormat.DateFormat('h:mm a').format(dateFormat.DateFormat("HH:mm:ss").parse(eventDetail.eventTime ?? "")).toString()} ($dayName)",
                    style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.onSurface,
                      letterSpacing: 0,
                      fontSize: 14,
                    ),
                  ),
                  const Gap(5),
                  Text(
                    eventDetail.eventName.toString(),
                    style: context.textTheme.headlineLarge?.copyWith(
                      fontSize: 18,
                    ),
                  ),
                  const Gap(5),
                  Row(
                    children: [
                      Text(S.of(context).labelTrustLevel, style: context.textTheme.bodyMedium),
                      const Gap(4),
                      RatingBarIndicator(
                        itemBuilder: (context, index) => const AppImage.asset(
                          AppImages.fullRating,
                          height: 15,
                          width: 15,
                        ),
                        itemCount: 5,
                        rating: eventDetail.trustLevel.toDouble() ?? 0.0,
                        itemSize: 15,
                        itemPadding: const EdgeInsets.symmetric(horizontal: 2),
                        unratedColor: AppColor.grey,
                      )
                    ],
                  ),
                  const Gap(5),
                  Text(
                    eventDetail.name,
                    style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surfaceVariant),
                  ),
                  const Gap(5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const AppImage.squareAsset(
                        size: 12,
                        AppImages.location2,
                        color: AppColor.primaryDark,
                        fit: BoxFit.scaleDown,
                      ),
                      const Gap(5),
                      Expanded(
                        child: Text(
                          eventDetail.address,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelMedium?.copyWith(
                            letterSpacing: 0,
                            color: AppColor.primaryDark,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      if (eventDetail.eventIsCancel == 1) ...[
                        if (eventDetail.id == Singletons.I.pref.userData?.id) ...[
                          Text(
                            S.of(context).cancelled,
                            textAlign: TextAlign.right,
                            style: context.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontStyle: FontStyle.italic,
                              color: context.colorScheme.error,
                            ),
                          )
                        ]
                      ],
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/
