import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';
import '../../generated/l10n.dart';
import '../../widgets/common_app_bar.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:core/core.dart';

part 'business_employee_provider.dart';

class BusinessEmployeeView extends StatefulWidget {
  const BusinessEmployeeView({Key? key}) : super(key: key);

  static const String routeName = "BusinessEmployeeView";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BusinessEmployeeProvider(context),
      child: const BusinessEmployeeView(),
    );
  }

  @override
  State<BusinessEmployeeView> createState() => _BusinessEmployeeViewState();
}

class _BusinessEmployeeViewState extends State<BusinessEmployeeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(S.of(context).employee),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical:12 ),
            child: Consumer<BusinessEmployeeProvider>(
              builder: (context, value, child) => Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => const Gap(6),
                  itemCount: value.linkedList.length,
                  itemBuilder: (context, index) {
                    var data = value.linkedList[index];
                    return ListTile(
                      horizontalTitleGap: 12,
                      leading: AppImage.circleAsset(
                        data.profileImage,
                        size: 40,
                      ),
                      title: Text(
                        data.userName,
                        style: context.textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        data.id,
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: context.colorScheme.surfaceVariant,
                            overflow: TextOverflow.ellipsis),
                      ),
                      trailing: InkWell(
                        onTap: () {
                          context.read<BusinessEmployeeProvider>().assignedEmployee(index);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 14),
                          decoration: BoxDecoration(
                              color: data.isEmployee
                                  ? context.colorScheme.primary
                                  : AppColor.lightPurple,
                              border: Border.all(
                                  color: AppColor.lightPurple),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(
                            data.isEmployee ? S.of(context).employee : S.of(context).assign,
                            style: context.textTheme.displayMedium?.copyWith(
                                color: data.isEmployee
                                    ? context.colorScheme.background
                                    : context.colorScheme.primary),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
