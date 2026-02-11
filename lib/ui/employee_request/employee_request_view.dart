import 'dart:convert';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/employee_availability/employee_unavailability_new_view.dart';
import 'package:beemz/ui/employee_availability/employee_availability_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'employee_request_provider.dart';

class EmployeeRequestView extends StatefulWidget {
  const EmployeeRequestView({Key? key}) : super(key: key);

  static const String routeName = "employee_request_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EmployeeRequestProvider(context),
      child: const EmployeeRequestView(),
    );
  }

  @override
  State<EmployeeRequestView> createState() => _EmployeeRequestViewState();
}

class _EmployeeRequestViewState extends State<EmployeeRequestView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, [NotificationType.EMPLOYEE_REQUEST.value, NotificationType.EMPLOYEE_AVAILABILITY_REQUEST.value].join(","));
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(S.of(context).titleEmployeeRequest),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              child: TextFormField(
                controller: context.read<EmployeeRequestProvider>().searchController,
                textInputAction: TextInputAction.search,
                keyboardType: TextInputType.text,
                onChanged: context.read<EmployeeRequestProvider>().searchEmployee,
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
            Expanded(
              child: context.watch<EmployeeRequestProvider>().searchEmployeeRequestList.isNotEmpty
                  ? ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => const Gap(8),
                      padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 20),
                      itemCount: context.watch<EmployeeRequestProvider>().searchEmployeeRequestList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var employeeRequestData = context.watch<EmployeeRequestProvider>().searchEmployeeRequestList[index];
                        return InkWell(
                          onTap: () {
                            context.read<EmployeeRequestProvider>().openEmployeeAvailability(employeeRequestData, true);
                          },
                          child: employeeRequestView(
                              employeeRequest: employeeRequestData,
                              acceptTap: () {
                                context.read<EmployeeRequestProvider>().employeeRequestAccept(employeeRequestData.id);
                              },
                              rejectTap: () {
                                context.read<EmployeeRequestProvider>().showRejectDialog(employeeRequestData);
                              },
                              onEditTap: () {
                                if (employeeRequestData.status == 2) {
                                  context.read<EmployeeRequestProvider>().openEmployeeAvailability(employeeRequestData, false);
                                }
                              }),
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
          ],
        ),
      ),
    );
  }

  Widget employeeRequestView({EmployeeRequest? employeeRequest, VoidCallback? acceptTap, VoidCallback? rejectTap, VoidCallback? onEditTap}) {
    return Container(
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
              InkWell(
                onTap: () {
                  context.read<EmployeeRequestProvider>().openProfileImage(employeeRequest?.image ?? "");
                },
                child: AppImage.circleNetwork(
                  Singletons.I.environment.config.imageUrl + (employeeRequest?.image ?? ""),
                  size: 45,
                  fit: BoxFit.cover,
                ),
              ),
              const Gap(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            employeeRequest?.businessName ?? "",
                            style: context.textTheme.titleMedium?.copyWith(
                              color: context.colorScheme.primary,
                            ),
                          ),
                        ),
                        /*if ((employeeRequest?.unavailableRequest?.requestStatus ?? 3) < 3 && employeeRequest?.available != 0) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                            decoration: BoxDecoration(
                              color: context
                                  .read<EmployeeRequestProvider>()
                                  .getUnavailableRequestColor((employeeRequest?.unavailableRequest?.requestStatus ?? 3)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                AppImage.asset(
                                  AppImages.unavailableRequest,
                                  color: context.colorScheme.surface,
                                  height: 14,
                                  fit: BoxFit.cover,
                                ),
                                const Gap(4),
                                Text(
                                  context
                                      .read<EmployeeRequestProvider>()
                                      .getUnavailableRequestStatus((employeeRequest?.unavailableRequest?.requestStatus ?? 3)),
                                  style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, color: context.colorScheme.background),
                                ),
                              ],
                            ),
                          )
                        ],*/
                      ],
                    ),
                    const Gap(10),
                    Text(
                      "@ ${employeeRequest?.fullName}",
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.surfaceVariant,
                      ),
                    ),
                    const Gap(10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const AppImage.asset(AppImages.designation),
                        const Gap(4),
                        Expanded(
                            child: Text(employeeRequest?.designation ?? "",
                                maxLines: 2, overflow: TextOverflow.ellipsis, style: context.textTheme.titleMedium?.copyWith(fontSize: 14))),
                      ],
                    ),
                    if (!((employeeRequest?.workHours?.startTime ?? "").isNullOrEmpty) && !((employeeRequest?.workHours?.endTime ?? "").isNullOrEmpty) ||
                        employeeRequest?.workHours?.startTime != null ||
                        employeeRequest?.workHours?.endTime != null) ...[
                      const Gap(10),
                      Text(
                        "${context.read<EmployeeRequestProvider>().getDate(employeeRequest?.workHours?.startTime ?? "")} to "
                        "${context.read<EmployeeRequestProvider>().getDate(employeeRequest?.workHours?.endTime ?? "")}",
                        style: context.textTheme.labelMedium?.copyWith(
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ],
                    /*if(employeeRequest?.available == 0)...[
                      const Gap(10),
                      Text(
                        "unavailable : ${employeeRequest?.unavailableRequest?.reason}",
                        softWrap: true,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge?.copyWith(fontSize: 12, color: AppColor.error),
                      ),
                    ],*/
                    const Gap(10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AppImage.asset(AppImages.locationIconLarge),
                        const Gap(4),
                        Expanded(
                          child: Text(
                            "${employeeRequest?.businessName} - ${employeeRequest?.businessLocationName}",
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                          ),
                        ),
                        /*if (employeeRequest?.status == 2 &&
                            employeeRequest?.available !=
                                0 &&
                            ((employeeRequest?.unavailableRequest?.requestStatus ?? 3) != 1)
                        ) */
                        if ((employeeRequest?.status ?? 0) == 2) ...[
                          InkWell(
                            onTap: onEditTap,
                            child: Container(
                              height: 22,
                              width: 22,
                              padding: const EdgeInsetsDirectional.all(5),
                              decoration: BoxDecoration(color: context.colorScheme.primary.withOpacity(0.5), borderRadius: BorderRadius.circular(5)),
                              child: AppImage.squareAsset(
                                AppImages.unavailableRequest,
                                color: context.colorScheme.surface,
                                size: 17,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                        ],
                      ],
                    ),
                    if ((employeeRequest?.status ?? 0) <= 1) ...[
                      const Gap(10),
                      Row(
                        children: [
                          InkWell(
                            onTap: (employeeRequest?.isSelected ?? false) ? null : acceptTap,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                              decoration: BoxDecoration(
                                  color: (employeeRequest?.isSelected ?? false) ? AppColor.grey : context.colorScheme.primary,
                                  border: Border.all(color: (employeeRequest?.isSelected ?? false) ? AppColor.grey : context.colorScheme.primary),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                S.of(context).btnAccept,
                                style: context.textTheme.displayMedium?.copyWith(color: context.colorScheme.background),
                              ),
                            ),
                          ),

                          /*InkWell(
                            onTap: acceptTap,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 14),
                              decoration: BoxDecoration(
                                  color: context.colorScheme.primary,
                                  border: Border.all(
                                      color: context.colorScheme.primary),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                S.of(context).btnAccept,
                                style: context.textTheme.displayMedium
                                    ?.copyWith(
                                        color: context.colorScheme.background),
                              ),
                            ),
                          ),*/
                          const Gap(8),
                          InkWell(
                            onTap: rejectTap,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                              decoration: BoxDecoration(
                                  color: context.colorScheme.primary.withOpacity(0.1),
                                  border: Border.all(color: context.colorScheme.primary),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                S.of(context).btnReject,
                                style: context.textTheme.displayMedium?.copyWith(
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ] else if ((employeeRequest?.status ?? 0) == 3) ...[
                      const Gap(10),
                      Row(
                        children: [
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
                        ],
                      )
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
