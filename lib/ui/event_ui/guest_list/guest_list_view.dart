import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:dart_extensions/dart_extensions.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'guest_list_provider.dart';

class GuestListView extends StatefulWidget {
  const GuestListView({Key? key}) : super(key: key);

  static const String routeName = "/guest_list_view";

  static Widget builder(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as GuestDataArguments;
    return ChangeNotifierProvider(
      create: (context) => GuestListProvider(context, args),
      child: const GuestListView(),
    );
  }

  @override
  State<GuestListView> createState() => _GuestListViewState();
}

class _GuestListViewState extends State<GuestListView> {
  @override
  Widget build(BuildContext context) {
    var initialState = Provider.of<GuestListProvider>(context);
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).guestList),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            /*Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "all(${initialState.eventMemberSearchList.length}),",
                  style: context.textTheme.titleLarge,
                ),
                if(!context.watch<GuestListProvider>().guestDataArguments.isPrivate)...[
                  const Gap(5),
                  Text(
                    "rsvp(${initialState.rsvpLength}),",
                    style: context.textTheme.titleLarge,
                  ),
                ],
                const Gap(5),
                Text(
                  "guest(${initialState.getGuestListCount()})",
                  style: context.textTheme.titleLarge,
                ),
              ],
            ),*/
            SizedBox(
              height: 40,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          var categoryData = initialState.categoryListData[index];
                          return InkWell(
                            onTap: () {
                              initialState.onCategorySelect(index);
                            },
                            child: Row(
                              children: [
                                /*if (index == 0) ...[
                                  const Gap(16),
                                ],*/
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: categoryData.isSelected ? context.colorScheme.primary : context.colorScheme.onPrimary,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: categoryData.isSelected ? context.colorScheme.primary : AppColor.darkGrey),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "${categoryData.catName} (${categoryData.count})",
                                        style:
                                            context.textTheme.displayMedium?.copyWith(color: categoryData.isSelected ? AppColor.onPrimary : AppColor.darkGrey),
                                      )
                                    ],
                                  ),
                                ),
                                /*if (initialState.categoryListData.length - 1 == index) ...[
                                  const Gap(16),
                                ],*/
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => const Gap(16),
                        itemCount: initialState.categoryListData.length),
                  ],
                ),
              ),
            ),
            const Gap(20),
            const Divider(),
            if (context.read<GuestListProvider>().eventMemberList.isNotEmpty) ...[
              const Gap(20),
              TextFormField(
                controller: context.read<GuestListProvider>().searchController,
                textInputAction: TextInputAction.search,
                keyboardType: TextInputType.text,
                onChanged: context.read<GuestListProvider>().searchData,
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
            ],
            const Gap(20),
            Expanded(
              child: context.read<GuestListProvider>().eventMemberSearchList.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: context.read<GuestListProvider>().eventMemberSearchList.length,
                      itemBuilder: (context, index) => GuestItem(
                        guestData: context.read<GuestListProvider>().eventMemberSearchList[index],
                        onTap: () {
                          context.read<GuestListProvider>().openOtherUserProfile(context.read<GuestListProvider>().eventMemberSearchList[index]);
                        },
                      ),
                    )
                  : Center(
                      child: Text(
                        S.of(context).labelNoGuestListFound,
                        style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                      ),
                    ),
            )
          ],
        ),
      ),
    );
  }
}

class GuestItem extends StatelessWidget {
  final EventMemberList guestData;
  final VoidCallback onTap;

  const GuestItem({Key? key, required this.guestData, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    Log.debug("userId ::${Singletons.I.pref.userData?.id} , invitedUserId : ${guestData.invitedUserId} , id :${guestData.id} , eventId :${context.read<GuestListProvider>().guestDataArguments.userId}");

    return ListTile(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 10,
      onTap: onTap,
      leading: AppImage.circleNetwork(
        Singletons.I.environment.config.imageUrl + (guestData.image ?? ""),
        fit: BoxFit.cover,
        size: 40,
      ),
      title: Text(
        guestData.fullName ?? "",
        style: context.textTheme.labelMedium?.copyWith(
          fontSize: 14,
          letterSpacing: 0.5,
        ),
      ),
      subtitle: Text(
        "@ ${guestData.userName ?? guestData.fullName}",
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.surfaceVariant,
        ),
      ),
      //status(1=invited,2=interested,3=accepted,4=decline)
      trailing: guestData.status != 0
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if(!guestData.rejectReason.isNullOrEmpty && ((Singletons.I.pref.userData?.id== context.read<GuestListProvider>().guestDataArguments.userId) ||(Singletons.I.pref.userData?.id==guestData.invitedUserId)))
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                        onTap: (){
                          context.read<GuestListProvider>().openRejectReason(guestData.rejectReason ?? "");
                        },
                        child: Tooltip(message:guestData.rejectReason,child: Icon(Icons.info_outline,color: context.colorScheme.primary))),
                  ),
                Text(
                  context.read<GuestListProvider>().guestStatus(guestData.status ?? 0),
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.read<GuestListProvider>().guestStatusColor(guestData.status ?? 0), fontWeight: FontWeight.w600),
                ),

              ],
            )
          : Container(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 14,
              ),
              decoration: BoxDecoration(
                color: AppColor.lightCard,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                S.of(context).invited,
                style: context.textTheme.headlineLarge?.copyWith(
                  fontSize: 14,
                  color: context.colorScheme.primary,
                ),
              ),
            ),
    );
  }
}
