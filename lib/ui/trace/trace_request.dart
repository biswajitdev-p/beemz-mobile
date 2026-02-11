import 'dart:convert';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/permission/permission_helper.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/home/trackTraceModel.dart';
import 'package:beemz/ui/individual_signup/reference/create_reference_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/my_activity/my_activity_view.dart';
import 'package:beemz/ui/my_location_map/my_location_map_argument.dart';
import 'package:beemz/ui/my_location_map/my_location_map_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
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
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'trace_provider.dart';
part 'track_history.dart';

class TraceRequestView extends StatefulWidget {
  const TraceRequestView({Key? key}) : super(key: key);

  static const String routeName = "/trace_request";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as TrackArgument;
    return ChangeNotifierProvider(
      create: (context) => TraceProvider(context, country: CountryPickerUtils.getCountryByPhoneCode(Singletons.I.pref.myCountryCode), argument: argument),
      child: const TraceRequestView(),
    );
  }

  @override
  State<TraceRequestView> createState() => _TraceRequestViewState();
}

class _TraceRequestViewState extends State<TraceRequestView> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: context.read<TraceProvider>().updateCount,
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleTrackRequests),
        ),
        body: Column(
          children: [
            /*Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              child: TextField(
                controller: context.watch<TraceProvider>().searchController,
                textInputAction: TextInputAction.search,
                keyboardType: context.read<TraceProvider>().selectedSearchIndex == 0 ? TextInputType.emailAddress : TextInputType.phone,
                onSubmitted: context.read<TraceProvider>().searchUser,
                onChanged: context.read<TraceProvider>().searchClear,
                decoration: InputDecoration(
                  hintText: S.of(context).searchHere,
                  contentPadding: EdgeInsetsDirectional.zero,
                  prefixIcon: context.read<TraceProvider>().selectedSearchIndex == 1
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
            ),*/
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
              child: context.read<TraceProvider>().searchRequestUserList.isNullOrNotEmpty ? const SearchUserRequests() : const TrackRequests(),
            )
          ],
        ),
      ),
    );
  }
}

class TrackRequests extends StatelessWidget {
  const TrackRequests({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return context.watch<TraceProvider>().trackUserRequest.isNullOrNotEmpty
        ? ListView.separated(
            itemBuilder: (context, index) {



              var track = context.read<TraceProvider>().trackUserRequest[index];
             // Log.debug("USER PROFILE :${track.image}");
              return ListTile(
                onTap: () {
                  context.read<TraceProvider>().viewOtherProfile(track.userId ?? "");
                },
                leading: InkWell(
                  onTap: () {
                    if (track.permissions?.visibility.picture??false) {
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
                subtitle: Text(
                  track.userName.isNullOrEmpty ? S.of(context).notAvailable : "@${track.userName}",
                  style: context.textTheme.bodySmall?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (track.status == 0)
                      InkWell(
                        onTap: () {
                          context.read<TraceProvider>().onTapAccept(track.sId ?? "", index);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                          decoration: BoxDecoration(
                              color: context.colorScheme.primary,
                              border: Border.all(color: context.colorScheme.primary),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(
                            S.of(context).btnAccept,
                            style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                          ),
                        ),
                      ),
                    const Gap(8),
                    track.status == 0
                        ? InkWell(
                            onTap: () {
                              context.read<TraceProvider>().onTapReject(track.sId ?? "", index);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                              decoration: BoxDecoration(
                                  color: context.colorScheme.error.withOpacity(0.1),
                                  border: Border.all(color: context.colorScheme.error),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                S.of(context).btnReject,
                                style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.error),
                              ),
                            ),
                          )
                        : deleteIcon(context, () {
                            context.read<TraceProvider>().deleteTraceUser(track.sId ?? "");
                          }),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const Gap(6);
            },
            padding: const EdgeInsetsDirectional.all(16),
            itemCount: context.read<TraceProvider>().trackUserRequest.length)
        : Center(
            child: Text(
              S.of(context).noTrackRequestFound,
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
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
}

class SearchUserRequests extends StatelessWidget {
  const SearchUserRequests({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return context.watch<TraceProvider>().searchRequestUserList.isNullOrNotEmpty
        ? ListView.separated(
            itemBuilder: (context, index) {
              var track = context.read<TraceProvider>().searchRequestUserList[index];
              return ListTile(
                leading: AppImage.circleNetwork(
                  (track.permissions?.visibility.picture ?? true) ? Singletons.I.environment.config.imageUrl + (track.image?.profilePic ?? "") : "",
                  size: 50,
                ),
                title: Text(
                  "${track.fullName}",
                  style: context.textTheme.labelMedium?.copyWith(fontSize: 14),
                ),
                subtitle: Text(
                  track.userName.isNullOrEmpty ? S.of(context).notAvailable : "@${track.userName}",
                  style: context.textTheme.bodySmall?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                ),
                trailing: InkWell(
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
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const Gap(30);
            },
            padding: const EdgeInsetsDirectional.all(16),
            itemCount: context.read<TraceProvider>().searchRequestUserList.length,
          )
        : Center(
            child: Text(
              S.of(context).noUserFound,
              style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
            ),
          );
  }
}
