part of'business_employee_view.dart';

class BusinessEmployeeProvider extends BaseProvider {
  BusinessEmployeeProvider(super.context);

  List<BusinessEmployeeModel> linkedList = [
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
    BusinessEmployeeModel(
      profileImage: AppImages.girlImage,
      userName: 'Savannah Nguyen',
      id: '@ id or business',
    ),
  ];

  void assignedEmployee(index) {
    if (!linkedList[index].isEmployee) {
      linkedList[index].isEmployee = true;
      notifyListeners();
    }
    showAssignEmployeeDialog();
  }
  
  showAssignEmployeeDialog() {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 26, horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        S.of(context).titleAssignAsEmployee,
                        style: context.textTheme.displayLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      const Gap(30),
                      Row(
                        children: [
                          const AppImage.asset(
                            AppImages.girlImage1,
                            height: 40,
                            width: 40,
                          ),
                          const Gap(12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Savannah Nguyen",
                                style: context.textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              const Gap(4),
                              Text(
                                "@id or business",
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colorScheme.surfaceVariant,
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
                const Divider(
                  color: AppColor.lightGray,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 26, horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).titleDesignation,
                        style: context.textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      const Gap(12),
                      TextFormField(
                        controller: TextEditingController(),
                        decoration: InputDecoration(
                          label: Text(
                            S.of(context).labelMarketingOfficer,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colorScheme.surfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      const Gap(24),
                      Text(
                        S.of(context).titleWorkHour,
                        style: context.textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      const Gap(12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: TextEditingController(),
                              decoration: InputDecoration(
                                label: Text(
                                  S.of(context).labelStartTime,
                                  style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Gap(16),
                          Expanded(
                            child: TextFormField(
                              controller: TextEditingController(),
                              decoration: InputDecoration(
                                label: Text(
                                  S.of(context).labelEndTime,
                                  style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colorScheme.surfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(26),
                      ElevatedButton(
                          onPressed: () {}, child: Text(S.of(context).btnConfirm))
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }

}

  class BusinessEmployeeModel {
  String profileImage;
  String userName;
  String id;
  bool isEmployee;

  BusinessEmployeeModel({
  required this.profileImage,
  required this.userName,
  required this.id,
  this.isEmployee = false,
  });

  }

