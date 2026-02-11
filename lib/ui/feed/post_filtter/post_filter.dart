import 'package:beemz/generated/l10n.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

part 'post_filter_provider.dart';

class PostFilter extends StatefulWidget {
  const PostFilter({Key? key}) : super(key: key);
  static const String routeName = "/postFilter";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PostFilterProvider(context),
      child: const PostFilter(),
    );
  }

  @override
  State<PostFilter> createState() => _FeedFilterViewState();
}

class _FeedFilterViewState extends State<PostFilter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          S.of(context).filter,
          style: context.textTheme.headlineLarge?.copyWith(fontSize: 20, color: context.colorScheme.surface),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(S.of(context).titleDistance, style:context.textTheme.headlineLarge),
            const Gap(12),
            Selector<PostFilterProvider, List<String>>(
              selector: (p0, p1) => p1.filterRange,
              builder: (context, value, child) => DropdownButtonFormField<String>(
                style: const TextStyle(color: AppColor.primary, fontSize: 14),
                icon: AppImage.squareAsset(
                  AppImages.downArrow,
                  color: context.colorScheme.surfaceVariant,
                  size: 16,
                ),
                items: value.map(
                  (map) {
                    return DropdownMenuItem<String>(
                      value: map,
                      child: Text(
                        map,
                        style: context.textTheme.bodyLarge?.copyWith(fontSize: 16),
                      ),
                    );
                  },
                ).toList(),
                onChanged: (String? val) {
                  context.read<PostFilterProvider>().setPaymentTimeLimit(val ?? "1");
                },
                value: context.watch<PostFilterProvider>().selectedKm,
              ),
            ),
            const Gap(18),
            if (context.watch<PostFilterProvider>().selectedKm == "custom distance") ...[
              Text(
                S.of(context).titleDistanceRange,
                style: context.textTheme.headlineLarge,
              ),
              const Gap(12),
              TextFormField(
                controller: context.read<PostFilterProvider>().customDistanceController,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: false),
                decoration: InputDecoration(
                    hintText: "1",
                    suffixIcon: Padding(
                      padding: const EdgeInsetsDirectional.all(14),
                      child: InkWell(
                        onTap: () {},
                        child: Text(
                          "km",
                          style: context.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14, color: context.colorScheme.surfaceVariant),
                        ),
                      ),
                    )),
              ),
              const Gap(18),
            ],
            Row(
              children: [
                // CustomRadio(value: , groupValue: groupValue, onChanged: (value){})
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Radio<SelectionEvent>(
                    value: SelectionEvent.public,
                    groupValue: context.read<PostFilterProvider>().event,
                    onChanged: (value) {
                      context.read<PostFilterProvider>().onTapSelectedEvent("public", value!);
                    },
                  ),
                ),
                const Gap(4),
                Text(
                  "public",
                  style: context.textTheme.titleMedium?.copyWith(
                      color: context.read<PostFilterProvider>().event.name == "public"
                          ? context.colorScheme.onSecondary
                          : context.colorScheme.surfaceVariant),
                ),
                const Gap(20),
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Radio<SelectionEvent>(
                    value: SelectionEvent.private,
                    groupValue: context.read<PostFilterProvider>().event,
                    onChanged: (value) {
                      context.read<PostFilterProvider>().onTapSelectedEvent("private", value!);
                    },
                  ),
                ),
                const Gap(4),
                Text(
                  "private",
                  style: context.textTheme.titleMedium?.copyWith(
                      color: context.read<PostFilterProvider>().event.name == "private"
                          ? context.colorScheme.onSecondary
                          : context.colorScheme.surfaceVariant),
                )
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 24, end: 24, top: 30),
          child: ElevatedButton(
            onPressed: () {
              context.read<PostFilterProvider>().applyFilter();
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
            ),
            child: Text(S.of(context).apply, style: context.textTheme.labelLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
          ),
        ),
      ),
    );
  }
}
