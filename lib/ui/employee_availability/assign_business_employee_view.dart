import 'package:beemz/common/open_image.dart';
import 'package:beemz/ui/employee_availability/employee_availability_view.dart';
import 'package:beemz/ui/employee_availability/employee_unavailability_new_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../di/dependency.dart';
import '../../generated/l10n.dart';

part 'assign_business_employee_provider.dart';

class AssignBusinessEmployeeView extends StatefulWidget {
  const AssignBusinessEmployeeView({Key? key}) : super(key: key);

  static const String routeName = "assign_business_employee_view";

  static Widget builder(BuildContext context) {
    var args = context.args as String?;

    return ChangeNotifierProvider(
      create: (context) => AssignBusinessEmployeeProvider(context, businessId: args),
      child: const AssignBusinessEmployeeView(),
    );
  }

  @override
  State<AssignBusinessEmployeeView> createState() => _AssignBusinessEmployeeViewState();
}

class _AssignBusinessEmployeeViewState extends State<AssignBusinessEmployeeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).titleEmployees),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 20,
        ),
        child: ListView.separated(
                itemBuilder: (context, index) {
                  return employeeAvailability(context.watch<AssignBusinessEmployeeProvider>().assignEmployee[index], index);
                },
                separatorBuilder: (context, index) => const Gap(10),
                itemCount: context.watch<AssignBusinessEmployeeProvider>().assignEmployee.length,
              )
        ,
      ),
    );
  }

  employeeAvailability(AddEmployeeResponse addEmployeeResponse, int index) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.surfaceVariant.withOpacity(0.5),
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              context.read<AssignBusinessEmployeeProvider>().openProfileImage(addEmployeeResponse.image ?? "");
            },
            child: AppImage.circleNetwork(
              Singletons.I.environment.config.imageUrl + (addEmployeeResponse.image ?? ""),
              size: 45,
              fit: BoxFit.cover,
              placeHolder: AppImages.userProfilePlaceHolder,
            ),
          ),
          const Gap(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        addEmployeeResponse.fullName ?? addEmployeeResponse.userName ?? "",
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                    /*if (addEmployeeResponse.creator != 1 && addEmployeeResponse.status == 2) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(color: addEmployeeResponse.available == 1 ? AppColor.colorGreen : AppColor.error, shape: BoxShape.circle),
                      ),
                    ],*/
                    if (addEmployeeResponse.creator != 1) ...[
                      if (addEmployeeResponse.status != 2)
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          decoration: BoxDecoration(
                            color: context.read<AssignBusinessEmployeeProvider>().getEndorsedStatusColor(addEmployeeResponse.status),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            context.read<AssignBusinessEmployeeProvider>().getEndorsedStatus(addEmployeeResponse.status),
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, color: context.colorScheme.background),
                          ),
                        ),
                    ],
                    if (addEmployeeResponse.creator == 1) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          color: AppColor.colorGreen,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          S.of(context).primaryAccountHolder,
                          style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, color: context.colorScheme.background),
                        ),
                      ),
                    ],
                  ],
                ),
                const Gap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    /*Text(
                      "${addEmployeeResponse.trustLevel?.round() ?? 0}",
                      style: context.textTheme.displayMedium,
                    ),
                    const Gap(4),*/
                    Text(
                      S.of(context).textTrustLevel,
                      style: context.textTheme.displayMedium,
                    ),
                    const Gap(4),
                    RatingBarIndicator(
                      itemBuilder: (context, index) => const AppImage.asset(
                        AppImages.fullRating,
                        height: 15,
                        width: 15,
                      ),
                      itemSize: 15,
                      itemCount: 5,
                      rating: addEmployeeResponse.trustLevel ?? 0,
                      unratedColor: AppColor.grey,
                    ),
                  ],
                ),
                //if (addEmployeeResponse.creator != 1) ...[
                if ((addEmployeeResponse.designation ?? "").isNotEmpty) ...[
                  const Gap(8),
                  Text(
                    addEmployeeResponse.designation ?? "",
                    style: context.textTheme.titleLarge?.copyWith(color: AppColor.primaryDark, fontSize: 12),
                  ),
                ],

                ///Rejected Reason
                if (addEmployeeResponse.status == 3) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      addEmployeeResponse.rejectReason ?? "",
                      style: context.textTheme.titleLarge?.copyWith(color: context.colorScheme.surfaceVariant, fontSize: 12),
                    ),
                  )
                ],
                //if (addEmployeeResponse.creator != 1) ...[
                if ((addEmployeeResponse.businessName ?? "").isNotEmpty && (addEmployeeResponse.businessLocationName ?? "").isNotEmpty) ...[
                  const Gap(8),
                  Row(
                    children: [
                      const AppImage.asset(
                        AppImages.locationIconLarge,
                        height: 16,
                      ),
                      const Gap(4),
                      Text(
                        "${addEmployeeResponse.businessName} - ${addEmployeeResponse.businessLocationName}",
                        style: context.textTheme.titleLarge?.copyWith(fontSize: 12, color: context.colorScheme.surfaceVariant),
                      ),
                    ],
                  ),
                ],
                //if (addEmployeeResponse.creator != 1) ...[
                const Gap(6),
                Row(
                  children: [
                    if ((addEmployeeResponse.workHours?.startTime ?? "").isNotEmpty) ...[
                      Text(
                        "${context.read<AssignBusinessEmployeeProvider>().getDate(addEmployeeResponse.workHours?.startTime ?? "")} to ${context.read<AssignBusinessEmployeeProvider>().getDate(addEmployeeResponse.workHours?.endTime ?? "")}",
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colorScheme.primary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                    /*if (addEmployeeResponse.available == 0 && addEmployeeResponse.creator != 1) ...[
                      const Gap(4),
                      Expanded(
                        child: Text(
                          S.of(context).unavailable,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: context.textTheme.titleLarge?.copyWith(fontSize: 12, color: AppColor.error),
                        ),
                      ),
                      const Gap(4),
                    ],*/
                  ],
                ),
                /*if(addEmployeeResponse.available == 0 && addEmployeeResponse.creator != 1)...[
                */ /*if (addEmployeeResponse.creator != 1 &&
                    context.read<AssignBusinessEmployeeProvider>().isUnavailableTime(addEmployeeResponse) &&
                    (addEmployeeResponse.unavailableRequest?.requestStatus ?? 3) == 1) ...[*/ /*
                  const Gap(6),
                  Text(
                    "employee not available today due to ${addEmployeeResponse.unavailableRequest?.reason}",
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleLarge?.copyWith(fontSize: 12, color: AppColor.error),
                  ),
                ],*/
                const Gap(6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if ((addEmployeeResponse.unavailableRequest?.requestStatus ?? 3) == 0 &&
                        addEmployeeResponse.status == 2 &&
                        addEmployeeResponse.creator != 1) ...[
                      InkWell(
                        onTap: () {
                          if (addEmployeeResponse.creator != 1) {
                            context.read<AssignBusinessEmployeeProvider>().openUnavailableDialog(addEmployeeResponse);
                          }
                        },
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: const EdgeInsetsDirectional.all(5),
                          decoration: BoxDecoration(color: AppColor.lightYellow, borderRadius: BorderRadius.circular(5)),
                          child: AppImage.squareAsset(
                            AppImages.unavailableRequest,
                            color: context.colorScheme.surface,
                            size: 17,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const Gap(5),
                    ],
                    // if (addEmployeeResponse.status == 2 && addEmployeeResponse.creator != 1 && addEmployeeResponse.available != 0) ...[
                    if (addEmployeeResponse.status == 2 &&
                        addEmployeeResponse.creator !=
                            1 /*&&
                        (!context.read<AssignBusinessEmployeeProvider>().isUnavailableTime(addEmployeeResponse))*/
                    ) ...[
                      InkWell(
                        onTap: () {
                          context.read<AssignBusinessEmployeeProvider>().openEmployeeAvailability(addEmployeeResponse, false);
                        },
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: const EdgeInsetsDirectional.all(5),
                          decoration: BoxDecoration(color: AppColor.lightYellow, borderRadius: BorderRadius.circular(5)),
                          child: AppImage.squareAsset(
                            AppImages.unavailableRequest,
                            color: context.colorScheme.surface,
                            size: 17,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const Gap(5),
                      InkWell(
                        onTap: () {
                          if (addEmployeeResponse.creator != 1) {
                            context.read<AssignBusinessEmployeeProvider>().openEmployeeAvailability(addEmployeeResponse, true);
                          }
                        },
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: const EdgeInsetsDirectional.all(5),
                          decoration: BoxDecoration(color: context.colorScheme.primary.withOpacity(0.5), borderRadius: BorderRadius.circular(5)),
                          child: AppImage.squareAsset(
                            AppImages.editIcon,
                            color: context.colorScheme.surface,
                            size: 17,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const Gap(5),
                    ],
                    if (addEmployeeResponse.creator != 1) ...[
                      InkWell(
                        onTap: () {
                          context.read<AssignBusinessEmployeeProvider>().deleteAssignEmployee(index);
                        },
                        child: Container(
                          height: 22,
                          width: 22,
                          padding: const EdgeInsetsDirectional.all(5),
                          decoration: BoxDecoration(color: context.colorScheme.errorContainer, borderRadius: BorderRadius.circular(5)),
                          child: AppImage.squareAsset(
                            AppImages.delete,
                            color: context.colorScheme.surface,
                            size: 17,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                // ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
