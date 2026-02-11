import 'package:beemz/common/validator.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'event_filter_provider.dart';

class EventFilterView extends StatefulWidget {
  const EventFilterView({Key? key}) : super(key: key);

  static const String routeName = "/event_filter_view";

  static Widget builder(BuildContext context) {
    var args = context.args as List<String>;
    return ChangeNotifierProvider(
      create: (context) => EventFilterProvider(context,selectedDate: args),
      child: const EventFilterView(),
    );
  }

  @override
  State<EventFilterView> createState() => _EventFilterViewState();
}

class _EventFilterViewState extends State<EventFilterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).eventFilter),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: context.read<EventFilterProvider>().dateController,
              textInputAction: TextInputAction.done,
              readOnly: true,
              validator: (value) => validateEmptyField(value, "please select date"),
              onTap: () {
                Provider.of<EventFilterProvider>(context, listen: false).onTapSelectDate();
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
            if (!context.watch<EventFilterProvider>().startedDate.isNullOrEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${context.watch<EventFilterProvider>().startedDate} - ${context.watch<EventFilterProvider>().endDate ?? context.watch<EventFilterProvider>().startedDate}",
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14, letterSpacing: 0.5, color: context.colorScheme.primary),
                  ),
                  const Gap(12),
                  InkWell(
                    onTap: () {
                      context.read<EventFilterProvider>().clearDates();
                    },
                    child: Text(
                      "clear date",
                      textAlign: TextAlign.center,
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 14, color: AppColor.error),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
            padding: const EdgeInsets.only(left: 36, right: 36, bottom: 12),
            child: // ElevatedButton(onPressed: () {}, child: Text(S.of(context).btnApply)),
                Row(
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: context.colorScheme.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      context.read<EventFilterProvider>().applyFilter();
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
                      context.read<EventFilterProvider>().resetFilter();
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
