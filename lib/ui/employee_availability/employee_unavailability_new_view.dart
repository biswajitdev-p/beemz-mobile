// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:beemz/common/validator.dart';
import 'package:beemz/constant/enums.dart';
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

part 'employee_unavailability_new_provider.dart';

class EmployeeUnavailabilityNewView extends StatefulWidget {
  AvailableEmployeeNew argument;

  EmployeeUnavailabilityNewView({Key? key, required this.argument}) : super(key: key);

  static const String routeName = "employee_unavailability_new_view";

  static Widget builder(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as AvailableEmployeeNew;

    return ChangeNotifierProvider(
      create: (context) => EmployeeUnavailabilityNewProvider(context, argument),
      child: EmployeeUnavailabilityNewView(
        argument: argument,
      ),
    );
  }

  @override
  State<EmployeeUnavailabilityNewView> createState() => _EmployeeUnavailabilityNewViewState();
}

class _EmployeeUnavailabilityNewViewState extends State<EmployeeUnavailabilityNewView> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).leaveRequest),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Form(
                key: context.read<EmployeeUnavailabilityNewProvider>().key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(24),
                    TextFormField(
                      controller: context.read<EmployeeUnavailabilityNewProvider>().reasonController,
                      /* onChanged: context
                          .read<EmployeeUnavailabilityNewProvider>()
                          .changeReason,*/
                      validator: validateReason,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: S.of(context).reasonForUnavailable,
                        hintStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: context.colorScheme.surfaceVariant),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const Gap(20),
                    TextFormField(
                      controller: context.read<EmployeeUnavailabilityNewProvider>().dateController,
                      textInputAction: TextInputAction.done,
                      readOnly: true,
                      validator: (value) => validateEmptyField(value, "please select date"),
                      onTap: () {
                        Provider.of<EmployeeUnavailabilityNewProvider>(context, listen: false).onTapSelectDate();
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
                        .read<EmployeeUnavailabilityNewProvider>()
                        .startedDate
                        .isNullOrEmpty /* &&
                          !context.read<EmployeeAvailabilityNewProvider>().endDate.isNullOrEmpty*/
                    ) ...[
                      Text(
                        "${context.watch<EmployeeUnavailabilityNewProvider>().startedDate} - ${context.watch<EmployeeUnavailabilityNewProvider>().endDate ?? context.watch<EmployeeUnavailabilityNewProvider>().startedDate}",
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14, letterSpacing: 0.5, color: context.colorScheme.primary),
                      ),
                    ],
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.only(left: 15, right: 15, bottom: context.bottomInset + 8),
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                context.read<EmployeeUnavailabilityNewProvider>().onTapSaveInformation();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colorScheme.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              ),
              child: Text(S.of(context).leaveRequest,
                  style: context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
            ),
          ),
        ),
      ),
    );
  }
}
