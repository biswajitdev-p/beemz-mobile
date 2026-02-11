import 'package:beemz/di/dependency.dart';
import 'package:beemz/ui/employee_contact/employee_contact_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../generated/l10n.dart';

part 'employee_availability_provider.dart';

class EmployeeAvailabilityView extends StatefulWidget {
  AvailableEmployee argument;

  EmployeeAvailabilityView({Key? key, required this.argument})
      : super(key: key);

  static const String routeName = "employee_availability_view";

  static Widget builder(BuildContext context) {
    var argument =
        ModalRoute.of(context)?.settings.arguments as AvailableEmployee;
    return ChangeNotifierProvider(
      create: (context) => EmployeeAvailabilityProvider(context, argument),
      child: EmployeeAvailabilityView(argument: argument),
    );
  }

  @override
  State<EmployeeAvailabilityView> createState() =>
      _EmployeeAvailabilityViewState();
}

class _EmployeeAvailabilityViewState extends State<EmployeeAvailabilityView> {
  @override
  void initState() {
    super.initState();
    context.read<EmployeeAvailabilityProvider>().authorizedSwitch =
        widget.argument.employee.authorized == 0 ? false : true;

    context.read<EmployeeAvailabilityProvider>().availableSwitch =
        widget.argument.employee.available == 0 ? false : true;

    context.read<EmployeeAvailabilityProvider>().businessId =
        widget.argument.businessId!;
    context.read<EmployeeAvailabilityProvider>().designationController.text =
        widget.argument.employee.designation ?? "";
  }

  @override
  Widget build(BuildContext context) {
    context.read<EmployeeAvailabilityProvider>().authorized =
        widget.argument.employee.authorized;
    context.read<EmployeeAvailabilityProvider>().response =
        widget.argument.employee;
    return WillPopScope(
      onWillPop: () async {
        if (context.read<EmployeeAvailabilityProvider>().response.authorized !=
            widget.argument.employee.authorized) {
          Navigator.of(context).pop(true);
        }
        return true;
      },
      child: Scaffold(
        appBar: CommonAppBar(
          title: Text(widget.argument.employee.isFromEmployee
              ? S.of(context).employeeDetails
              : S.of(context).titleEditEmployee),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.only(top: 25, bottom: 22),
                  horizontalTitleGap: 10,
                  leading: widget.argument.employee.isFromEmployee
                      ? AppImage.circleNetwork(
                          Singletons.I.environment.config.imageUrl +
                              (widget.argument.employee.image ?? ""),
                          size: 60)
                      : AppImage.circleNetwork(
                          widget.argument.employee.permissions?.visibility
                                      .picture ??
                                  true
                              ? Singletons.I.environment.config.imageUrl +
                                  (widget.argument.employee.image ?? "")
                              : "",
                          size: 60),
                  title: Text(
                    widget.argument.employee.fullName ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(fontSize: 14, letterSpacing: 0.5),
                  ),
                  subtitle: Text(
                    "@${widget.argument.employee.userName ?? widget.argument.employee.fullName}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: context.colorScheme.surfaceVariant),
                  ),
                ),
                Divider(
                  thickness: 1,
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                ),
                const Gap(20),
                Text(
                  S.of(context).titleDesignation,
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(fontSize: 16),
                ),
                const Gap(12),
                TextFormField(
                  controller: context
                      .read<EmployeeAvailabilityProvider>()
                      .designationController,
                  readOnly: widget.argument.employee.isFromEmployee,
                  decoration: InputDecoration(
                    hintText: S.of(context).titleDesignation,
                  ),
                ),
                /*Row(
                  children: [
                    const AppImage.asset(AppImages.designation),
                    const Gap(4),
                    Text(
                      widget.argument.employee.designation ?? "",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14),
                    ),
                  ],
                ),*/
                const Gap(20),
                Divider(
                  thickness: 1,
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                ),
                const Gap(20),
                Text(
                  S.of(context).workingDays,
                  style: context.textTheme.displayLarge
                      ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var day = context
                            .read<EmployeeAvailabilityProvider>()
                            .days[index];
                        return InkWell(
                          onTap: () {
                            if (context
                                    .read<EmployeeAvailabilityProvider>()
                                    .employeeBusinessData
                                    .employee
                                    .isFromEmployee ==
                                false) {
                              // Log.success(
                              //     "Is Employee ::- ${context.read<EmployeeAvailabilityProvider>().employeeBusinessData.employee.isFromEmployee}");
                              context
                                  .read<EmployeeAvailabilityProvider>()
                                  .onTapDaySelect(index);
                            }
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: ShapeDecoration(
                              color: day.isSelect
                                  ? context.colorScheme.primary
                                  : context.colorScheme.surface,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                  side: BorderSide(
                                      color: context.colorScheme.primary)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  context
                                      .read<EmployeeAvailabilityProvider>()
                                      .days[index]
                                      .name,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(
                                          fontSize: 16,
                                          color: day.isSelect
                                              ? context.colorScheme.surface
                                              : context.colorScheme.primary),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const Gap(5);
                      },
                      itemCount: context
                          .watch<EmployeeAvailabilityProvider>()
                          .days
                          .length),
                ),
                const Gap(20),
                Divider(
                  thickness: 1,
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                ),
                const Gap(20),
                Text(
                  S.of(context).titleWorkHour,
                  style: context.textTheme.displayLarge
                      ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Gap(12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: TextFormField(
                        controller: context
                            .read<EmployeeAvailabilityProvider>()
                            .startTimeController,
                        readOnly: true,
                        onTap: () {
                          if (context
                                  .read<EmployeeAvailabilityProvider>()
                                  .employeeBusinessData
                                  .employee
                                  .isFromEmployee ==
                              false) {
                        //    Log.success(context
                              //  .read<EmployeeAvailabilityProvider>()
                             //   .employeeBusinessData
                            //    .employee
                              //  .isFromEmployee);
                            context
                                .read<EmployeeAvailabilityProvider>()
                                .selectTime(type: 'first');
                          } else {
                            // Log.error(context
                            //     .read<EmployeeAvailabilityProvider>()
                            //     .employeeBusinessData
                            //     .employee
                            //     .isFromEmployee);
                          }
                        },
                        style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decStartTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                    const Gap(10),
                    /*Flexible(
                      child: InkWell(
                        onTap: () {
                          context.read<EmployeeAvailabilityProvider>().selectTime(type: 'second');
                        },
                        child: Container(
                          padding: const EdgeInsetsDirectional.only(top: 16, bottom: 16, end: 40, start: 40),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColor.grey)),
                          child: Center(
                            child: context.watch<EmployeeAvailabilityProvider>().endTime == TimeOfDay.now()
                                ? Text(
                                    S.of(context).decEndTime,
                                    style: context.textTheme.labelLarge?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                    ),
                                  )
                                : Text(context.watch<EmployeeAvailabilityProvider>().endTimeText),
                          ),
                        ),
                      ),
                    ),*/
                    Flexible(
                      child: TextFormField(
                        controller: context
                            .read<EmployeeAvailabilityProvider>()
                            .endTimeController,
                        readOnly: true,
                        onTap: () {
                          if (context
                                  .read<EmployeeAvailabilityProvider>()
                                  .employeeBusinessData
                                  .employee
                                  .isFromEmployee ==
                              false) {
                            // Log.success(context.read<EmployeeAvailabilityProvider>().employeeBusinessData.employee.isFromEmployee);
                            context
                                .read<EmployeeAvailabilityProvider>()
                                .selectTime(type: 'second');
                          } else {
                            // Log.error(context
                            //     .read<EmployeeAvailabilityProvider>()
                            //     .employeeBusinessData
                            //     .employee
                            //     .isFromEmployee);
                          }
                        },
                        style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontSize: 12),
                        decoration: InputDecoration(
                          hintText: S.of(context).decEndTime,
                          hintStyle: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onSurfaceVariant),
                          prefixIcon: const SizedBox.shrink(),
                        ),
                      ),
                    )
                  ],
                ),
                const Gap(20),
                Divider(
                  thickness: 1,
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                ),
                const Gap(20),
                Text(
                  S.of(context).branch,
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(fontSize: 16),
                ),
                const Gap(12),
                if (widget.argument.employee.isFromEmployee) ...[
                  Text(
                    "${widget.argument.employee.businessName} - ${widget.argument.employee.businessLocationName}",
                    style: context.textTheme.titleLarge?.copyWith(
                        fontSize: 12,
                        color: context.colorScheme.surfaceVariant),
                  ),
                ] else ...[
                  DropdownButtonFormField<BusinessAddress>(
                    isDense: true,
                    isExpanded: true,
                    style:
                        const TextStyle(color: AppColor.primary, fontSize: 14),
                    icon: AppImage.squareAsset(
                      AppImages.iconsDownArrow,
                      color: context.colorScheme.surfaceVariant,
                      size: 16,
                    ),
                    selectedItemBuilder: (context) => context
                        .read<EmployeeAvailabilityProvider>()
                        .addressList
                        .map(
                      (map) {
                        // Log.debug("FilterDistance: $map");
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${map.businessName ?? ""} - ${map.businessLocationName ?? ""}",
                              maxLines: 1,
                              style: context.textTheme.labelLarge?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        );
                      },
                    ).toList(),
                    items: context
                        .read<EmployeeAvailabilityProvider>()
                        .addressList
                        .map(
                      (map) {
                        // Log.debug("FilterDistance: $map");
                        return DropdownMenuItem(
                          value: map,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                map.businessName ?? "",
                                style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              ),
                              const Gap(5),
                              Text(
                                map.businessLocationName ?? "",
                                style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.surfaceVariant),
                              ),
                              const Gap(5),
                            ],
                          ),
                        );
                      },
                    ).toList(),
                    onChanged: (BusinessAddress? val) {
                      context
                          .read<EmployeeAvailabilityProvider>()
                          .selectedBranch = val?.id ?? "";
                    },
                    value: context
                        .watch<EmployeeAvailabilityProvider>()
                        .businessAddress,
                  ),
                ],
                /* Row(
                  children: [
                    RatingBarIndicator(
                      itemCount: 5,
                      rating: widget.argument.employee.trustLevel ?? 0,
                      itemSize: 15,
                      direction: Axis.horizontal,
                      itemPadding: const EdgeInsets.all(0),
                      itemBuilder: (context, int) {
                        return const AppImage.asset(
                          AppImages.star1,
                          height: 15,
                          width: 15,
                        );
                      },
                      unratedColor: AppColor.grey,
                    )
                  ],
                ),*/
                if (!widget.argument.employee.isFromEmployee) ...[
                  const Gap(20),
                  Divider(
                    thickness: 1,
                    color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                  ),
                  const Gap(20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).authorized,
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(fontSize: 16),
                        ),
                      ),
                      context
                                  .read<EmployeeAvailabilityProvider>()
                                  .response
                                  .status ==
                              1
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 12),
                              decoration: BoxDecoration(
                                color: context
                                            .read<
                                                EmployeeAvailabilityProvider>()
                                            .response
                                            .status ==
                                        1
                                    ? AppColor.lightYellow
                                    : null,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                S.of(context).txtPending,
                                style: context.textTheme.headlineLarge
                                    ?.copyWith(
                                        fontSize: 12,
                                        color: context.colorScheme.background),
                              ),
                            )
                          : CustomSwitch(
                              onChanged: (bool value) {
                                context
                                    .read<EmployeeAvailabilityProvider>()
                                    .authorizedSwitchManage(value);
                              },
                              value: context
                                  .watch<EmployeeAvailabilityProvider>()
                                  .authorizedSwitch,
                              disabledThumbColor: context.colorScheme.primary,
                              disabledTrackColor: AppColor.lightCard)
                    ],
                  ),
                  const Gap(3),
                  Text(S.of(context).authoriseEmployeesToRespond,
                      style: context.textTheme.labelLarge
                          ?.copyWith(color: context.colorScheme.primary))
                ],
                /*    const Gap(20),
                Divider(
                  thickness: 1,
                  color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                ),
                const Gap(20),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        S.of(context).available,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 16),
                      ),
                    ),
                    context.read<EmployeeAvailabilityProvider>().response.status == 1
                        ? Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              color: context.read<EmployeeAvailabilityProvider>().response.status == 1 ? AppColor.lightYellow : null,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              S.of(context).txtPending,
                              style: context.textTheme.headlineLarge?.copyWith(fontSize: 12, color: context.colorScheme.background),
                            ),
                          )
                        : CustomSwitch(
                            onChanged: (bool value) {
                              context.read<EmployeeAvailabilityProvider>().availableSwitchManage(value);
                            },
                            value: context.watch<EmployeeAvailabilityProvider>().availableSwitch,
                            disabledThumbColor: context.colorScheme.primary,
                            disabledTrackColor: AppColor.lightCard,
                          )
                  ],
                ),
                if (!context.watch<EmployeeAvailabilityProvider>().availableSwitch) ...[
                  Form(
                    key: context.read<EmployeeAvailabilityProvider>().key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(24),
                        TextFormField(
                          controller: context.read<EmployeeAvailabilityProvider>().reasonController,
                          onChanged: context.read<EmployeeAvailabilityProvider>().changeReason,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            hintText: S.of(context).reasonForUnavailable,
                            hintStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                        const Gap(20),
                        TextFormField(
                          controller: context.read<EmployeeAvailabilityProvider>().dateController,
                          textInputAction: TextInputAction.done,
                          readOnly: true,
                          onTap: () {
                            Provider.of<EmployeeAvailabilityProvider>(context, listen: false).onTapSelectDate();
                          },
                          decoration: InputDecoration(
                            hintText: S.of(context).selectDates,
                            hintStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                            contentPadding: const EdgeInsets.all(16),
                            suffixIcon: const Padding(
                              padding: EdgeInsets.only(right: 16, left: 10),
                              child: AppImage.squareAsset(
                                AppImages.calendar,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const Gap(12),
                        if (!context
                            .read<EmployeeAvailabilityProvider>()
                            .startedDate
                            .isNullOrEmpty */ /* &&
                            !context.read<EmployeeAvailabilityProvider>().endDate.isNullOrEmpty*/ /*
                        ) ...[
                          Text(
                            "${context.watch<EmployeeAvailabilityProvider>().startedDate} - ${context.watch<EmployeeAvailabilityProvider>().endDate ?? context.watch<EmployeeAvailabilityProvider>().startedDate}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(fontSize: 14, letterSpacing: 0.5, color: context.colorScheme.primary),
                          ),
                        ],
                      ],
                    ),
                  )
                ],
                if (context.watch<EmployeeAvailabilityProvider>().availableSwitch) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Divider(
                      thickness: 1,
                      color: context.colorScheme.surfaceVariant.withOpacity(0.5),
                    ),
                  )
                ],*/
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child:
              ((context.read<EmployeeAvailabilityProvider>().response.status !=
                              1 &&
                          !widget.argument.employee.isFromEmployee) ||
                      (widget.argument.employee.isFromEmployee &&
                          context
                              .read<EmployeeAvailabilityProvider>()
                              .reasonController
                              .text
                              .trim()
                              .isNotEmpty &&
                          (context
                                      .read<EmployeeAvailabilityProvider>()
                                      .startedDate ??
                                  "")
                              .isNotEmpty))
                  ? Padding(
                      padding: EdgeInsets.only(
                          left: 15, right: 15, bottom: context.bottomInset + 8),
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            context
                                .read<EmployeeAvailabilityProvider>()
                                .onTapSaveInformation(
                                    widget.argument.employee.isFromEmployee);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0)),
                          ),
                          child: Text(
                              widget.argument.employee.isFromEmployee
                                  ? S.of(context).titleUunavailableRequest
                                  : S.of(context).btnSaveChanges,
                              style: context.textTheme.headlineLarge?.copyWith(
                                  fontSize: 16,
                                  color: context.colorScheme.surface)),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
