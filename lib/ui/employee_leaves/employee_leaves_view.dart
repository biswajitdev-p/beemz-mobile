import 'dart:convert';

import 'package:beemz/common/status_name.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/employee_availability/employee_unavailability_new_view.dart';
import 'package:beemz/ui/employee_leaves/leave_request_filter/leave_request_filter_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:storage_inspector/storage_inspector.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../generated/l10n.dart';

part 'employee_leaves_provider.dart';

class EmployeeLeaveView extends StatefulWidget {
  EmployeeLeaveView({Key? key}) : super(key: key);

  static const String routeName = "/employee_leave_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EmployeeLeaveProvider(context),
      child: EmployeeLeaveView(),
    );
  }

  @override
  State<EmployeeLeaveView> createState() => _EmployeeLeaveViewState();
}

class _EmployeeLeaveViewState extends State<EmployeeLeaveView> {
  @override
  Widget build(BuildContext context) {
    var initState = Provider.of<EmployeeLeaveProvider>(context).employeeLeavesFilterList;

    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).leaveRequest),
        actions: [
          Row(
            children: [
              if (context.read<EmployeeLeaveProvider>().employeeRequestList.isNotEmpty) ...[
                InkWell(
                  onTap: () {
                    context.read<EmployeeLeaveProvider>().leaveRequest();
                  },
                  child: AppImage.asset(
                    AppImages.unavailableRequest,
                    color: context.colorScheme.background,
                  ),
                ),
                const Gap(8),
              ],
              if(context.read<EmployeeLeaveProvider>().employeeLeavesList.isNotEmpty)...[
                InkWell(
                  onTap: () {
                    context.read<EmployeeLeaveProvider>().filterLeaveRequest();
                  },
                  child: Stack(
                    children: [
                      AppImage.asset(
                        AppImages.filter,
                        color: context.colorScheme.background,
                      ),
                      if(context.read<EmployeeLeaveProvider>().filterData != null)...[
                        Positioned(
                          top: 0,
                          right: 0,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              padding: const EdgeInsetsDirectional.all(4),
                              color: context.colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Gap(8),
              ],
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
        child: initState.isNullOrNotEmpty
            ? ListView.builder(
                itemCount: initState.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0, left: 2, right: 2, top: 2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colorScheme.onPrimary,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                            blurRadius: 3,
                          ),
                        ],
                      ),
                      padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (!initState[index].businessImage.isNullOrEmpty) ...[
                                InkWell(
                                  onTap: () {
                                    // context.read<EmployeeRequestProvider>().openProfileImage(employeeRequest?.image ?? "");
                                  },
                                  child: AppImage.circleNetwork(
                                    "${Singletons.I.environment.config.imageUrl}${initState[index].businessImage}",
                                    size: 45,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ] else ...[
                                const AppImage.asset(
                                  AppImages.profilePlaceholder,
                                  height: 45,
                                  width: 45,
                                  fit: BoxFit.cover,
                                ),
                              ],
                              const Gap(14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            initState[index].employeeName ?? "",
                                            style: context.textTheme.titleMedium,
                                          ),
                                        ),
                                        const Gap(2),
                                        Container(
                                          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 14),
                                          decoration: BoxDecoration(
                                            color: getLeaveStatusColor(initState[index].requestStatus!),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: getLeaveStatusColor(initState[index].requestStatus!),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  getLeaveStatusTitle(initState[index].requestStatus!),
                                                  style: context.textTheme.displayMedium?.copyWith(
                                                    color: context.colorScheme.background,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Text(
                                      "@${initState[index].businessName} - ${initState[index].businessBranchName}",
                                      style: context.textTheme.bodyMedium?.copyWith(
                                        color: context.colorScheme.surfaceVariant,
                                      ),
                                    ),
                                    const Gap(8),
                                    Row(
                                      children: [
                                        const AppImage.asset(
                                          AppImages.designation,
                                          height: 16,
                                        ),
                                        const Gap(4),
                                        Text(
                                          // "applied by ${initState[index].createdBy == Singletons.I.pref.userData?.id ? "you" : initState[index].businessName}",
                                          "${initState[index].designation}",
                                          style: context.textTheme.bodyMedium?.copyWith(
                                            color: AppColor.primaryDark,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Gap(8),
                                    Text(
                                      "applied by ${initState[index].createdBy == Singletons.I.pref.userData?.id ? "you" : initState[index].businessName}",
                                      style: context.textTheme.bodyMedium?.copyWith(
                                        color: AppColor.primaryDark,
                                      ),
                                    ),
                                    if (initState[index].requestStatus == 3) ...[
                                      const Gap(8),
                                      Text(
                                        "cancelled by ${initState[index].cancelBy == Singletons.I.pref.userData?.id ? "you" : initState[index].businessName}",
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: AppColor.primaryDark,
                                        ),
                                      ),
                                    ],
                                    const Gap(8),
                                    Text(
                                      "leave reason : ${initState[index].reason}",
                                      style: context.textTheme.titleLarge?.copyWith(
                                        color: AppColor.colorGrey,
                                        fontSize: 14,
                                      ),
                                    ),
                                    if ((initState[index].cancleReason ?? "").isNotEmpty) ...[
                                      const Gap(8),
                                      Text(
                                        "${initState[index].requestStatus == 3 ? "cancel" : "reject"} reason : ${initState[index].cancleReason}",
                                        style: context.textTheme.titleLarge?.copyWith(
                                          color: AppColor.colorGrey,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                    if (initState[index].requestStatus != 0) const Gap(8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: isSameLeaveDate(initState[index].startDate, initState[index].endDate)
                                              ? Text(
                                                  getLeaveDate(initState[index].startDate),
                                                  style: context.textTheme.bodyMedium?.copyWith(
                                                    color: context.colorScheme.primary,
                                                  ),
                                                )
                                              : Text(
                                                  // "${DateTime.parse(initState[index].startDate).toLocalString("dd-MM-yyyy")} to ${DateTime.parse(initState[index].endDate).toLocalString("dd-MM-yyyy")}",
                                                  "${getLeaveDate(initState[index].startDate)} to ${getLeaveDate(initState[index].endDate)}",
                                                  style: context.textTheme.bodyMedium?.copyWith(
                                                    color: context.colorScheme.primary,
                                                  ),
                                                ),
                                        ),
                                        if (initState[index].requestStatus == 0) ...[
                                          InkWell(
                                            onTap: () => context.read<EmployeeLeaveProvider>().deleteDialog(index),
                                            child: Container(
                                              padding: const EdgeInsets.all(5),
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
                                          ),
                                        ]
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              )
            : Center(
                child: Text(
                  S.of(context).noEmployeeRequestListFound,
                  style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                ),
              ),
      ),
    );
  }
}
