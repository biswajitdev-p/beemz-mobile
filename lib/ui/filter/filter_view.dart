import 'package:beemz/common/customCheckBoxListTile.dart';
import 'package:beemz/common/customSwitchListTile.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/profile/trust_setting/trust_setting_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'filter_provider.dart';

class FilterView extends StatefulWidget {
  const FilterView({Key? key}) : super(key: key);

  static const String routeName = "filter_view";

  static Widget builder(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

  //  Log.debug("FilterData: $args");

    return ChangeNotifierProvider(
      create: (context) => FilterProvider(
        context,
        distance: args['distance'],
        ratingList: args['ratingList'],
        isCustomDistance: args['isCustomDistance'],
        isFromFeed: args['isFromFeed'] ?? false,
        publicPost: args['publicPost'] ?? false,
        withoutLocation: args['withoutLocation'] ?? false,
        withLocation: args['withLocation'] ?? false,
        privatePost: args['privatePost'] ?? 0,
      ),
      child: const FilterView(),
    );
  }

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: Text(S.of(context).titleFilter)),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      S.of(context).titleTrustLevel,
                      style: context.textTheme.headlineLarge,
                    ),
                  ),
                  /*Text(
                    "${context.watch<FilterProvider>().rating} Star",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),*/
                ],
              ),
              const Gap(24),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (BuildContext context, int index) {
                    var trustRating =
                        context.read<FilterProvider>().ratingList[index];
                    return InkWell(
                      onTap: () {
                        context.read<FilterProvider>().ratingSelect(index);
                      },
                      child: AppImage.asset(
                        trustRating.isSelected
                            ? AppImages.fullRating
                            : AppImages.emptyRating,
                        height: 42,
                        width: 42,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => const Gap(8),
                  itemCount: context.watch<FilterProvider>().ratingList.length,
                ),
              ),
              /*RatingBar(
                initialRating: context.watch<FilterProvider>().rating,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: false,
                itemSize: 42,
                itemCount: 5,
                ratingWidget: RatingWidget(
                  full: const AppImage.asset(AppImages.fullRating),
                  half: const AppImage.asset(AppImages.halfRating),
                  empty: const AppImage.asset(AppImages.emptyRating),
                ),
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                onRatingUpdate: (rating) {
                  context.read<FilterProvider>().setRating(rating);
                  Log.debug("SelectedRating: $rating");
                },
              ),*/
              const Gap(20),
              Text(
                S.of(context).trustDefination,
                style: context.textTheme.headlineLarge?.copyWith(
                    color: context.colorScheme.onSecondary, fontSize: 16),
              ),
              const Gap(20),
              ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    var trustDefinition = context
                        .read<FilterProvider>()
                        .trustDefinitionList[index];
                    return Row(
                      children: [
                        Expanded(
                          child: RatingBarIndicator(
                            itemBuilder: (context, index) =>
                                const AppImage.asset(
                              AppImages.fullRating,
                              height: 15,
                              width: 15,
                            ),
                            itemSize: 15,
                            itemCount: 5,
                            rating: trustDefinition.trustLevel.toDouble(),
                            unratedColor: AppColor.grey,
                            itemPadding: const EdgeInsets.all(2),
                          ),
                        ),
                        Text(
                          trustDefinition.trustName,
                          style: context.textTheme.labelLarge,
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) {
                    return index ==
                            context
                                    .read<FilterProvider>()
                                    .trustDefinitionList
                                    .length -
                                1
                        ? const Gap(0)
                        : const Gap(10);
                  },
                  itemCount: context
                      .read<FilterProvider>()
                      .trustDefinitionList
                      .length),
              const Gap(24),
              Text(
                S.of(context).titleDistance,
                style: context.textTheme.headlineLarge,
              ),
              const Gap(12),
              DropdownButtonFormField<String>(
                style: const TextStyle(color: AppColor.primary, fontSize: 14),
                icon: AppImage.squareAsset(
                  AppImages.iconsDownArrow,
                  color: context.colorScheme.surfaceVariant,
                  size: 16,
                ),
                items: [
                  '1 km',
                  '3 km',
                  '5 km',
                  '10 km',
                  '20 km',
                  '30 km',
                  '6500 km',
                  "custom distance"
                ].map(
                  (map) {
                  //  Log.debug("FilterDistance: $map");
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
                  context.read<FilterProvider>().setPaymentTimeLimit(val ?? "");
                },
                value: context.watch<FilterProvider>().selectedPaymentTimeLimit,
              ),
              const Gap(15),
              if (context.read<FilterProvider>().selectedPaymentTimeLimit ==
                  "custom distance") ...[
                Text(
                  S.of(context).titleDistanceRange,
                  style: context.textTheme.headlineLarge,
                ),
                const Gap(12),
                TextFormField(
                  controller:
                      context.read<FilterProvider>().customDistanceController,
                  textInputAction: TextInputAction.done,
                  /*inputFormatters: [
                    //FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],*/
                  keyboardType: const TextInputType.numberWithOptions(
                      signed: true, decimal: false),
                  decoration: InputDecoration(
                      hintText: "0.5",
                      suffixIcon: Padding(
                        padding: const EdgeInsetsDirectional.all(14),
                        child: InkWell(
                          onTap: () {},
                          child: Text(
                            S.of(context).km,
                            style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: context.colorScheme.surfaceVariant),
                          ),
                        ),
                      )),
                ),
              ],
              if(context.read<FilterProvider>().isFromFeed)...[
                CustomSwitchListTile(
                  label: S.of(context).checkBoxPublicly,
                  onChanged: (bool value) {
                    context
                        .read<FilterProvider>()
                        .onChangeSwitch("public", value);
                  },
                  value: context.watch<FilterProvider>().publicSwitch,
                ),
                const Gap(15),
                const Divider(
                  height: 1,
                  color: AppColor.lightGrey,
                ),
                const Gap(15),
                CustomSwitchListTile(
                  label: S.of(context).privateLabel,
                  onChanged: (bool value) {
                    context
                        .read<FilterProvider>()
                        .onChangeSwitch("private", value);
                  },
                  value: context.watch<FilterProvider>().privateSwitch,
                ),
                if (context.watch<FilterProvider>().privateSwitch) ...[
                  const Gap(15),
                  CustomCheckBoxListTile(
                    label: S.of(context).linkList,
                    onChanged: (bool? value) {
                      context
                          .read<FilterProvider>()
                          .onChangeCheckBox("linkList", value!);
                    },
                    value: context.watch<FilterProvider>().linkListCheckBox,
                  ),
                  const Gap(10),
                  CustomCheckBoxListTile(
                    label: S.of(context).followList,
                    onChanged: (bool? value) {
                      context
                          .read<FilterProvider>()
                          .onChangeCheckBox("followList", value!);
                    },
                    value: context.watch<FilterProvider>().followListCheckBox,
                  ),
                ],
                const Gap(15),
                const Divider(
                  height: 1,
                  color: AppColor.lightGrey,
                ),
                const Gap(15),
                Text(
                  "location",
                  style: context.textTheme.headlineLarge?.copyWith(
                      color: context.colorScheme.onSecondary, fontSize: 16),
                ),
                const Gap(15),
                CustomCheckBoxListTile(
                  label: "with location",
                  onChanged: (bool? value) {
                    context
                        .read<FilterProvider>()
                        .onChangeCheckBox("withLocation", value!);
                  },
                  value: context.watch<FilterProvider>().withLocation,
                ),
                const Gap(10),
                CustomCheckBoxListTile(
                  label: "without location",
                  onChanged: (bool? value) {
                    context
                        .read<FilterProvider>()
                        .onChangeCheckBox("withoutLocation", value!);
                  },
                  value: context.watch<FilterProvider>().withoutLocation,
                ),
              ],
            ],
          ),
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
                        backgroundColor: context.colorScheme.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {
                      context.read<FilterProvider>().applyFilter();
                    },
                    child: Text(
                      S.of(context).btnApply,
                      style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: context.colorScheme.background),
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
                      context.read<FilterProvider>().resetFilter();
                    },
                    child: Text(
                      S.of(context).btnReset,
                      style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: context.colorScheme.primary),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
