import 'dart:ui';

import 'package:beemz/constant/enums.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'leave_request_filter_provider.dart';

class LeaveRequestFilterView extends StatefulWidget {
  const LeaveRequestFilterView({Key? key}) : super(key: key);

  static const String routeName = "/leave_request_filter_view";

  static Widget builder(BuildContext context) {
    var args = context.args as LeaveFilterData?;
    // Log.debug("GetFilterDataFromView: ${args?.assignEmployee.length}");
    return ChangeNotifierProvider(
      create: (context) => LeaveRequestFilterProvider(context, filterData: args),
      child: const LeaveRequestFilterView(),
    );
  }

  @override
  State<LeaveRequestFilterView> createState() => _LeaveRequestFilterViewState();
}

class _LeaveRequestFilterViewState extends State<LeaveRequestFilterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: const Text("leave request filter"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "select date",
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const Gap(8),
              OutlinedButton(
                onPressed: () {
                  context.read<LeaveRequestFilterProvider>().openDatePicker();
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: context.colorScheme.background,
                  foregroundColor: context.colorScheme.surfaceVariant,
                  side: BorderSide(color: context.colorScheme.surfaceVariant, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        context.read<LeaveRequestFilterProvider>().selectedLeaveDate.isEmpty
                            ? "select date"
                            : context.read<LeaveRequestFilterProvider>().selectedLeaveDate,
                        style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                      ),
                    ),
                    const Gap(8),
                    AppImage.asset(
                      AppImages.calendar,
                      fit: BoxFit.cover,
                      height: 20,
                      width: 20,
                      color: context.colorScheme.surfaceVariant,
                    ),
                  ],
                ),
              ),
              const Gap(16),
              Text(
                "select leave status",
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const Gap(8),
              DropdownButtonFormField<LeaveStatus>(
                isDense: true,
                isExpanded: true,
                style: const TextStyle(color: AppColor.primary, fontSize: 14),
                icon: AppImage.squareAsset(
                  AppImages.iconsDownArrow,
                  color: context.colorScheme.surfaceVariant,
                  size: 16,
                ),
                selectedItemBuilder: (context) => context.read<LeaveRequestFilterProvider>().leaveStatus.map(
                  (map) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          map.statusName,
                          maxLines: 1,
                          style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    );
                  },
                ).toList(),
                items: context.read<LeaveRequestFilterProvider>().leaveStatus.map(
                  (map) {
                    return DropdownMenuItem(
                      value: map,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            map.statusName,
                            style:
                                context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const Gap(5),
                        ],
                      ),
                    );
                  },
                ).toList(),
                onChanged: (LeaveStatus? val) {
                  context.read<LeaveRequestFilterProvider>().setSelectedStatus(val);
                },
                value: context.watch<LeaveRequestFilterProvider>().selectedLeaveStatus,
              ),
              if ((context.read<LeaveRequestFilterProvider>().leaveFilterData?.isFromBusiness ?? false) &&
                  (context.read<LeaveRequestFilterProvider>().leaveFilterData?.assignEmployee ?? []).isNotEmpty) ...[
                const Gap(16),
                Text(
                  "select employee",
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(8),
                DropdownButtonFormField<AddEmployeeResponse>(
                  isDense: true,
                  isExpanded: true,
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  selectedItemBuilder: (context) => (context.read<LeaveRequestFilterProvider>().leaveFilterData?.assignEmployee ?? []).map(
                    (map) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            map.fullName ?? map.userName ?? "",
                            maxLines: 1,
                            style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                  items: context.read<LeaveRequestFilterProvider>().leaveFilterData?.assignEmployee.map(
                    (map) {
                      return DropdownMenuItem(
                        value: map,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              map.fullName ?? map.userName ?? "",
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const Gap(5),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (AddEmployeeResponse? val) {
                    context.read<LeaveRequestFilterProvider>().setSelectedEmployee(val);
                  },
                  value: context.watch<LeaveRequestFilterProvider>().selectedEmployee,
                ),
              ],
              if ((context.read<LeaveRequestFilterProvider>().leaveFilterData?.isFromBusiness ?? false) &&
                  (context.read<LeaveRequestFilterProvider>().leaveFilterData?.addressList ?? []).isNotEmpty) ...[
                const Gap(16),
                Text(
                  "select business location",
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(8),
                DropdownButtonFormField<BusinessAddress>(
                  isDense: true,
                  isExpanded: true,
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  selectedItemBuilder: (context) => (context.read<LeaveRequestFilterProvider>().leaveFilterData?.addressList ?? []).map(
                    (map) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            map.id == "-1" ? "${map.businessLocationName}":"${map.businessName} - ${map.businessLocationName}",
                            maxLines: 1,
                            style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                  items: context.read<LeaveRequestFilterProvider>().leaveFilterData?.addressList.map(
                    (map) {
                      return DropdownMenuItem(
                        value: map,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              map.id == "-1" ? "${map.businessLocationName}":"${map.businessName} - ${map.businessLocationName}",
                              style: context.textTheme.labelLarge
                                  ?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const Gap(5),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (BusinessAddress? val) {
                    context.read<LeaveRequestFilterProvider>().setSelectedBusinessAddress(val);
                  },
                  value: context.watch<LeaveRequestFilterProvider>().selectedBusinessAddress,
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: EdgeInsets.only(bottom: context.bottomPadding + 12, left: 16, right: 16),
            child: // ElevatedButton(onPressed: () {}, child: Text(S.of(context).btnApply)),
                Row(
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: context.colorScheme.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      context.read<LeaveRequestFilterProvider>().applyFilter();
                    },
                    child: Text(
                      S.of(context).btnApply,
                      style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 16, color: context.colorScheme.background),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: context.colorScheme.primary),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      context.read<LeaveRequestFilterProvider>().resetFilter();
                    },
                    child: Text(
                      S.of(context).btnReset,
                      style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 16, color: context.colorScheme.primary),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
