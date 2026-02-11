part of 'business_contact_view.dart';

class BusinessContactProvider extends BaseProvider {
  BusinessContactProvider(super.context);

  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  @override
  void onCreate() {
    // TODO: implement onCreate
    super.onCreate();
    getEmployeeLinkLimit();
  }

  void openBusinessLinkList() {
    /*Navigator.of(context).pushNamed(LinkedContactView.routeName,
        arguments: LinkData(
          userId: pref.businessData?.id ?? "",
          type: 2,
          businessOwnerId: pref.userData?.id ?? "",
        ));*/
    Navigator.of(context).pushNamed(FollowerAndFollowingView.routeName,
        arguments: FollowersData(
          userId: pref.userData?.businessId ?? pref.businessData?.id ?? "",
          type: "businessFollower",
          isFromBusinessContacts: true,
        ));
  }

  void openBeemzContact() {
    Navigator.of(context).pushNamed(EmployeeContactView.routeName, arguments: pref.businessData);
  }

  void openBusinessRequestList() {
    Navigator.of(context).pushNamed(RequestView.routeName);
  }

  void getEmployeeLinkLimit() {
    processData<Map<String, dynamic>>(
      _authRepository.getEmployeeLinkLimit(businessId: pref.userData?.businessId ?? ""),
      onSuccess: (data) {
        pref.businessData = pref.businessData?.copyWith(addEmpUsed: data['used']);
        pref.businessData = pref.businessData?.copyWith(addEmpLimit: data['limit']);
      },
    );
  }
}
