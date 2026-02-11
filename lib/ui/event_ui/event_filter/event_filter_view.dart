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

  static const String routeName = "event_filter_view";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EventFilterProvider(context),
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
        title: Text(S.of(context).titleFilter),
      ),
      body: Container(
        padding: const EdgeInsetsDirectional.only(
            top: 24, end: 24, bottom: 24, start: 24),
        child: Consumer<EventFilterProvider>(
          builder: (context, value, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).area,
                  style: context.textTheme.titleMedium,
                ),
                const Gap(10),
                DropdownButtonFormField<String>(
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  items: [
                    'Adajan - Surat',
                    'Pal - Surat',
                    'Pipload - Surat',
                    'Vesu - Surat',
                    'Parvat Patiya - Surat'
                  ].map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return DropdownMenuItem(
                        value: map,
                        child: Text(
                          map,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onSurfaceVariant),
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (String? val) {
                    // context.read<FilterProvider>().setPaymentTimeLimit(val ?? "");
                  },
                  value: context.watch<EventFilterProvider>().areaName,
                ),
                const Gap(20),
                Text(
                  S.of(context).areaRange,
                  style: context.textTheme.titleMedium,
                ),
                const Gap(10),
                DropdownButtonFormField<String>(
                  style: const TextStyle(color: AppColor.primary, fontSize: 14),
                  icon: AppImage.squareAsset(
                    AppImages.iconsDownArrow,
                    color: context.colorScheme.surfaceVariant,
                    size: 16,
                  ),
                  items: [
                    '01 - 05 km',
                    '10 - 15 km',
                    '16 - 20 km',
                    '21 - 25 Km',
                    "custom distance"
                  ].map(
                    (map) {
                      // Log.debug("FilterDistance: $map");
                      return DropdownMenuItem(
                        value: map,
                        child: Text(
                          map,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.onSurfaceVariant),
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (String? val) {
                    // context.read<FilterProvider>().setPaymentTimeLimit(val ?? "");
                  },
                  value: context.watch<EventFilterProvider>().areaRange,
                ),
                const Gap(20),
                Text(
                  S.of(context).dateRange,
                  style: context.textTheme.titleMedium,
                ),
                const Gap(10),
                TextFormField(
                  controller:
                      context.read<EventFilterProvider>().dateController,
                  readOnly: true,
                  onTap: () {
                    context.read<EventFilterProvider>().onTapSelectDate();
                  },
                  decoration: InputDecoration(
                    hintText: S.of(context).startDateEndDate,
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
                const Gap(20),
                Text(
                  S.of(context).eventType,
                  style: context.textTheme.titleMedium,
                ),
                const Gap(10),
                Row(
                  children: [
                    // CustomRadio(value: , groupValue: groupValue, onChanged: (value){})
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Radio<SelectionEvent>(
                        value: SelectionEvent.public,
                        groupValue: value.event,
                        onChanged: (value) {
                          context
                              .read<EventFilterProvider>()
                              .onTapSelectedEvent("public", value!);
                        },
                      ),
                    ),
                    const Gap(4),
                    Text(
                      "public",
                      style: context.textTheme.titleMedium?.copyWith(
                          color: value.event.name == "public"
                              ? context.colorScheme.onSecondary
                              : context.colorScheme.surfaceVariant),
                    ),
                    const Gap(20),
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Radio<SelectionEvent>(
                        value: SelectionEvent.private,
                        groupValue: value.event,
                        onChanged: (value) {
                          context
                              .read<EventFilterProvider>()
                              .onTapSelectedEvent("private", value!);
                        },
                      ),
                    ),
                    const Gap(4),
                    Text(
                      "private",
                      style: context.textTheme.titleMedium?.copyWith(
                          color: value.event.name == "private"
                              ? context.colorScheme.onSecondary
                              : context.colorScheme.surfaceVariant),
                    )
                  ],
                )
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
              start: 30, bottom: (context.bottomInset + 8), end: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.lightCard,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                      foregroundColor: context.colorScheme.primary),
                  onPressed: () {},
                  child: Text(S.of(context).btnReset),
                ),
              ),
              const Gap(10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0)),
                  ),
                  onPressed: () {},
                  child: Text(S.of(context).btnApply),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
