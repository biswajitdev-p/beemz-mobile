import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/business_signup/business_permission/business_permission_provider.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class BusinessPermissionView extends StatefulWidget {
  const BusinessPermissionView({Key? key}) : super(key: key);

  static const String routeName = "/businessPermission";

  static Widget builder(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as BusinessData?;
    return ChangeNotifierProvider(
      create: (context) => BusinessPermissionProvider(context, args),
      child: const BusinessPermissionView(),
    );
  }

  @override
  State<BusinessPermissionView> createState() => _BusinessPermissionViewState();
}

class _BusinessPermissionViewState extends State<BusinessPermissionView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: context.colorScheme.background,
          image: const DecorationImage(
              image: AssetImage(
                AppImages.bottomBg,
              ),
              alignment: Alignment.bottomRight)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: CommonAppBar(
          title: Text(S.of(context).businessPermissions),
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsetsDirectional.only(top: 24),
                  child: Text(
                    S.of(context).businessLocationsArePubliclyVisible,
                    style: context.textTheme.labelLarge
                        ?.copyWith(fontSize: 18, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                  ),
                ),
                const Gap(20),
                permissionItemNew(context.watch<BusinessPermissionProvider>().acceptMessagesFromAdvertisements,
                    title: S.of(context).acceptAllMarketingAnd3rdPartyAdvertisements,
                    onChangeYes: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("messageFromThirdParty", p0),
                    onChangeNo: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("messageFromThirdParty", p0)),
                const Gap(20),
                Text(
                  "business chat",
                  style: context.textTheme.labelLarge
                      ?.copyWith(fontSize: 18, color: context.colorScheme.primary, fontWeight: FontWeight.w600),
                ),
                const Gap(8),
                permissionItemNew(context.watch<BusinessPermissionProvider>().editMessage,
                    title: "allow editing of messages?",
                    onChangeYes: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("editMessage", p0),
                    onChangeNo: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("editMessage", p0)),
                const Gap(8),
                permissionItemNew(context.watch<BusinessPermissionProvider>().deleteMessage,
                    title: "allow deleting of messages?",
                    onChangeYes: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("deleteMessage", p0),
                    onChangeNo: (p0) =>
                        context.read<BusinessPermissionProvider>().onChange("deleteMessage", p0)),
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
                    context.read<BusinessPermissionProvider>().saveSettings();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                  child: Text(S.of(context).btnSaveChanges,
                      style:
                          context.textTheme.headlineLarge?.copyWith(fontSize: 16, color: context.colorScheme.surface)),
                ),
              )),
        ),
      ),
    );
  }

  permissionItemNew(
    SelectionChoice character, {
    required String title,
    bool isCheckBox = false,
    Function(SelectionChoice?)? onChangeYes,
    Function(SelectionChoice?)? onChangeNo,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.textTheme.titleMedium,
        ),
        const Gap(12),
        if (isCheckBox) ...[
          Row(
            children: [
              Expanded(
                child: Selector<BusinessPermissionProvider, bool>(
                  selector: (context, provider) => provider.isPublicly,
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                              value: value,
                              onChanged: (value) {
                                context.read<BusinessPermissionProvider>().onChangeCheckBox(value!, 1);
                              }),
                        ),
                        const Gap(4),
                        Text(
                          S.of(context).checkBoxPublicly,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: value ? context.colorScheme.onSurfaceVariant : context.colorScheme.surfaceVariant),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Expanded(
                child: Selector<BusinessPermissionProvider, bool>(
                  selector: (context, provider) => provider.isLinkedUser,
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                              value: value,
                              onChanged: (value) {
                                context.read<BusinessPermissionProvider>().onChangeCheckBox(value!, 2);
                              }),
                        ),
                        const Gap(4),
                        Text(
                          S.of(context).checkBoxLinkedUsers,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: value ? context.colorScheme.onSurfaceVariant : context.colorScheme.surfaceVariant),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              Expanded(
                child: Selector<BusinessPermissionProvider, bool>(
                  selector: (context, provider) => provider.isWithBeemz,
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                              value: value,
                              onChanged: (value) {
                                context.read<BusinessPermissionProvider>().onChangeCheckBox(value!, 3);
                              }),
                        ),
                        const Gap(4),
                        Text(
                          S.of(context).checkBoxWithBeemz,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: value ? context.colorScheme.onSurfaceVariant : context.colorScheme.surfaceVariant),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Expanded(
                child: Selector<BusinessPermissionProvider, bool>(
                  selector: (context, provider) => provider.isNotShare,
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                              value: value,
                              onChanged: (value) {
                                context.read<BusinessPermissionProvider>().onChangeCheckBox(value!, 4);
                              }),
                        ),
                        const Gap(4),
                        Text(
                          S.of(context).checkBoxNotShared,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: value ? context.colorScheme.onSurfaceVariant : context.colorScheme.surfaceVariant),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ] else ...[
          Row(mainAxisSize: MainAxisSize.min, children: [
            Row(
              children: [
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Radio<SelectionChoice>(
                    value: SelectionChoice.Yes,
                    groupValue: character,
                    onChanged: onChangeYes,
                  ),
                ),
                const Gap(4),
                Text(
                  S.of(context).yes,
                  style: context.textTheme.titleMedium?.copyWith(
                      color: character.name == "Yes"
                          ? context.colorScheme.onSecondary
                          : context.colorScheme.surfaceVariant),
                )
              ],
            ),
            const Gap(20),
            Row(
              children: [
                SizedBox(
                  height: 24,
                  width: 24,
                  child: Radio<SelectionChoice>(
                    value: SelectionChoice.No,
                    groupValue: character,
                    onChanged: onChangeNo,
                  ),
                ),
                const Gap(4),
                Text(
                  S.of(context).no,
                  style: context.textTheme.titleMedium?.copyWith(
                      color: character.name == "No"
                          ? context.colorScheme.onSecondary
                          : context.colorScheme.surfaceVariant),
                )
              ],
            ),
          ]),
        ]
      ],
    );
  }
}
