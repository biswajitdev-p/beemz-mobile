import 'package:beemz/common/open_image.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/common_app_bar.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

import '../../widgets/login_dialog.dart';
import '../chat/normal/chat_view.dart';
import '../other_profile/other_profile_step_2/other_profile_step_2.dart';

part 'business_employee_list_provider.dart';

class BusinessEmployeeListView extends StatefulWidget {
  const BusinessEmployeeListView({Key? key}) : super(key: key);

  static const String routeName = "business_employee_list_view";

  static Widget builder(BuildContext context) {
    var args = context.args as BusinessEmployeeArguments;

    return ChangeNotifierProvider(
      create: (context) => BusinessEmployeeListProvider(context, businessEmployeeArguments: args),
      child: const BusinessEmployeeListView(),
    );
  }

  @override
  State<BusinessEmployeeListView> createState() => _BusinessEmployeeListViewState();
}

class _BusinessEmployeeListViewState extends State<BusinessEmployeeListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          "Employee of ${context.read<BusinessEmployeeListProvider>().businessEmployeeArguments.businessName}",
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(16),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: TextFormField(
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
              // onChanged: context.read<BusinessEmployeeListProvider>().searchData,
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
            child: context.read<BusinessEmployeeListProvider>().employeeHomeDataSearchList.isNotEmpty
                ? ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var employeeHomeData = context.read<BusinessEmployeeListProvider>().employeeHomeDataSearchList[index];
                      return ListTile(
                        onTap: () {
                          context.read<BusinessEmployeeListProvider>().openOtherUserProfile(employeeHomeData);
                        },
                        horizontalTitleGap: 12,
                        leading: InkWell(
                          onTap: () {
                            if (employeeHomeData.permission?.visibility.picture ?? false) {
                              context.read<BusinessEmployeeListProvider>().openProfileImage(employeeHomeData.image ?? "");
                            }
                          },
                          child: AppImage.circleNetwork(
                            employeeHomeData.permission?.visibility.picture ?? false
                                ? Singletons.I.environment.config.imageUrl + (employeeHomeData.image ?? "")
                                : "",
                            size: 40,
                            placeHolder: AppImages.userProfilePlaceHolder,
                          ),
                        ),
                        title: employeeHomeData.creator == 1
                            ? Text(
                                "${employeeHomeData.fullName ?? employeeHomeData.userName ?? ""} (Admin)",
                                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                              )
                            : Text(
                                (employeeHomeData.fullName ?? employeeHomeData.userName ?? ""),
                                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                              ),
                        subtitle: Row(
                          children: [
                            employeeHomeData.creator == 1
                                ? Text(
                                    context.watch<BusinessEmployeeListProvider>().businessEmployeeArguments.businessName,
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                : Text(
                                    employeeHomeData.userName ?? employeeHomeData.fullName ?? "",
                                    style: context.textTheme.bodyMedium?.copyWith(
                                      color: context.colorScheme.surfaceVariant,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                            const Gap(2),
                          ],
                        ),
                        trailing: GestureDetector(
                          onTap: () {
                            context.read<BusinessEmployeeListProvider>().onChatTap(employeeHomeData.userId);
                          },
                          child: Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                              color: context.colorScheme.primary.withOpacity(0.18),
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                            ),
                            child: const Center(
                              child: AppImage.asset(AppImages.chat),
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Gap(0),
                    itemCount: context.read<BusinessEmployeeListProvider>().employeeHomeDataSearchList.length,
                  )
                : Center(
                    child: Text(
                      S.of(context).noEmployeeFound,
                      style: context.textTheme.displayLarge?.copyWith(color: context.colorScheme.primary),
                    ),
                  ),
          )
        ],
      ),
    );
  }
}
