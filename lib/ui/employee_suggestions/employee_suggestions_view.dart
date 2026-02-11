import 'dart:async';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/l10n/l10n.dart';
import 'package:beemz/ui/employee_availability/employee_availability_view.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'employee_suggestions_provider.dart';

class EmployeeSuggestionsView extends StatefulWidget {
  const EmployeeSuggestionsView({Key? key}) : super(key: key);

  static const String routeName = "employee_suggestion_view";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
   // print("data is $args");
    return ChangeNotifierProvider(
      create: (context) => EmployeeSuggestionProvider(context, args),
      child: const EmployeeSuggestionsView(),
    );
  }

  @override
  State<EmployeeSuggestionsView> createState() => _EmployeeSuggestionsViewState();
}

class _EmployeeSuggestionsViewState extends State<EmployeeSuggestionsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleEmployees),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 22, end: 22, top: 16, bottom: 4),
            child: TextField(
              textInputAction: TextInputAction.search,
              onChanged: context.read<EmployeeSuggestionProvider>().onSearch,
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
          const Gap(12),
          Expanded(
            child: context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList.isNotEmpty
                ? ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var contactUserData = context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index];
                      return ListTile(
                        onTap: () {
                          context.read<EmployeeSuggestionProvider>().openOtherUserProfile(contactUserData.id ?? "");
                        },
                        horizontalTitleGap: 12,
                        leading: AppImage.circleNetwork(
                          contactUserData.permissions?.visibility.picture ?? true
                              ? "${Singletons.I.environment.config.imageUrl}${contactUserData.profilePic ?? ""}"
                              : "",
                          size: 46,
                          placeHolder: AppImages.placeholderSquare,
                        ),
                        title: Text(
                          contactUserData.fullName ?? contactUserData.name ?? "",
                          style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14, overflow: TextOverflow.ellipsis),
                        ),
                        subtitle: Text(
                          (contactUserData.name ?? "").isNotEmpty ? "@${contactUserData.name}" : "@${contactUserData.fullName}",
                          style: context.textTheme.bodyMedium?.copyWith(
                              fontSize: 12, fontWeight: FontWeight.w400, color: context.colorScheme.surfaceVariant, overflow: TextOverflow.ellipsis),
                        ),
                        trailing: InkWell(
                            onTap: contactUserData.employeeStatus == 0
                                ? () {
                                    context.read<EmployeeSuggestionProvider>().startTimeController.clear();
                                    context.read<EmployeeSuggestionProvider>().endTimeController.clear();
                                    showDialog(
                                      context: context,
                                      builder: (_) {
                                        return ChangeNotifierProvider<EmployeeSuggestionProvider>.value(
                                          value: context.read<EmployeeSuggestionProvider>(),
                                          child: Dialog(
                                            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                                            child: AddEmployeeDialog(index: index),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                : null,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (contactUserData.employeeStatus == 3) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.error.withOpacity(0.1),
                                        border: Border.all(color: context.colorScheme.error),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).txtRejected,
                                      style: context.textTheme.displayMedium?.copyWith(
                                        color: context.colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ] else if (contactUserData.employeeStatus == 2) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary,
                                        border: Border.all(color: context.colorScheme.primary),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).btnAdded,
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                    ),
                                  )
                                ] else if (contactUserData.employeeStatus == 1) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary.withOpacity(0.1),
                                        border: Border.all(color: context.colorScheme.primary),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).requested,
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.primary),
                                    ),
                                  ),
                                ] else ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                                    decoration: BoxDecoration(
                                        color: context.colorScheme.primary,
                                        border: Border.all(color: context.colorScheme.primary),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      S.of(context).btnAdd,
                                      style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                                    ),
                                  )
                                ],
                              ],
                            )),
                      );
                    },
                    separatorBuilder: (context, index) => const Gap(0),
                    itemCount: context.read<EmployeeSuggestionProvider>().employeeSuggestionSearchList.length,
                  )
                : Center(
                    child: Text(
                      "no business employees found",
                      style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class AddEmployeeDialog extends StatefulWidget {
  final int index;

  const AddEmployeeDialog({Key? key, required this.index}) : super(key: key);

  @override
  State<AddEmployeeDialog> createState() => _AddEmployeeDialogState();
}

class _AddEmployeeDialogState extends State<AddEmployeeDialog> {
  @override
  Widget build(BuildContext context) {
    var index = widget.index;

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).titleAssignAsEmployee,
                  style: context.textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const Gap(30),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        context
                            .read<EmployeeSuggestionProvider>()
                            .openProfileImage(context.read<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].profilePic ?? "");
                      },
                      child: AppImage.circleNetwork(
                        context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].profilePic ?? "",
                        size: 40,
                        placeHolder: AppImages.placeholderSquare,
                      ),
                    ),
                    const Gap(12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].fullName ??
                              context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].name ??
                              "",
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const Gap(4),
                        Text(
                          context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].name ??
                              context.watch<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index].fullName ??
                              "",
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceVariant,
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
          const Divider(
            color: AppColor.lightGray,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).titleDesignation,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                TextFormField(
                  controller: context.watch<EmployeeSuggestionProvider>().marketingController,
                  decoration: InputDecoration(
                    label: Text(
                      S.of(context).titleDesignation,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                  ),
                ),
                const Gap(26),
                Text(
                  S.of(context).workingDays,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var day = context.read<EmployeeSuggestionProvider>().days[index];
                        return InkWell(
                          onTap: () {
                            context.read<EmployeeSuggestionProvider>().onTapDaySelect(index);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: ShapeDecoration(
                              color: day.isSelect ? context.colorScheme.primary : context.colorScheme.surface,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25), side: BorderSide(color: context.colorScheme.primary)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  context.read<EmployeeSuggestionProvider>().days[index].name,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(fontSize: 16, color: day.isSelect ? context.colorScheme.surface : context.colorScheme.primary),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const Gap(9);
                      },
                      itemCount: context.watch<EmployeeSuggestionProvider>().days.length),
                ),
                const Gap(26),
                Text(
                  S.of(context).titleWorkHour,
                  style: context.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: TextFormField(
                        controller: context.read<EmployeeSuggestionProvider>().startTimeController,
                        readOnly: true,
                        onTap: () {
                          context.read<EmployeeSuggestionProvider>().selectTime(type: 'first');
                        },
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decStartTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                    const Gap(10),
                    Flexible(
                      child: TextFormField(
                        controller: context.read<EmployeeSuggestionProvider>().endTimeController,
                        readOnly: true,
                        onTap: () {
                          context.read<EmployeeSuggestionProvider>().selectTime(type: 'second');
                        },
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decEndTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    )
                  ],
                ),
                const Gap(26),
                DropdownButtonFormField<BusinessAddress>(
                  isDense: true,
                  isExpanded: true,
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  selectedItemBuilder: (context) => context.read<EmployeeSuggestionProvider>().addressList.map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${map.businessName ?? ""} - ${map.businessLocationName ?? ""}",
                            maxLines: 1,
                            style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                  items: context.read<EmployeeSuggestionProvider>().addressList.map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return DropdownMenuItem(
                        value: map,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              map.businessName ?? "",
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const Gap(5),
                            Text(
                              map.businessLocationName ?? "",
                              style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            ),
                            const Gap(5),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (BusinessAddress? val) {
                    context.read<EmployeeSuggestionProvider>().selectedBranch = val?.id ?? "";
                  },
                  value: context.watch<EmployeeSuggestionProvider>().businessAddress,
                ),
                const Gap(26),
                ElevatedButton(
                  onPressed: () {
                    context
                        .read<EmployeeSuggestionProvider>()
                        .onTapConfirm(context.read<EmployeeSuggestionProvider>().employeeSuggestionSearchList[index]);
                  },
                  child: Text(S.of(context).btnConfirm),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
