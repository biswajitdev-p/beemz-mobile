part of 'business_employee_list_view.dart';

class BusinessEmployeeListProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  BusinessEmployeeArguments businessEmployeeArguments;
  List<EmployeeHomeData> employeeHomeDataList = [];
  List<EmployeeHomeData> employeeHomeDataSearchList = [];

  BusinessEmployeeListProvider(super.context, {required this.businessEmployeeArguments}) {
    getBusinessEmployee();
  }

  void getBusinessEmployee() {
    processData<List<EmployeeHomeData>>(
      _authRepository.businessEmployee(businessEmployeeArguments.businessId),
      onSuccess: (data) {
        employeeHomeDataList = List<EmployeeHomeData>.from(data);
        employeeHomeDataSearchList = List<EmployeeHomeData>.from(data);
        notifyListeners();
      },
    );
  }

  void onSearch(String value) {
    if (value.isNullOrEmpty) {
      employeeHomeDataSearchList = List<EmployeeHomeData>.from(employeeHomeDataList);
    } else {
      employeeHomeDataSearchList.clear();
      var list = employeeHomeDataList
          .where((e) =>
              (e.userName ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      employeeHomeDataSearchList = List<EmployeeHomeData>.from(list);
    }
    notifyListeners();
  }

  void onChatTap(String userId) async {
    if (pref.isLogin) {
      var conversation =
          await database.getConversation(pref.userData?.id, userId, ConvType.user.index + 1).getSingleOrNull();
      if (conversation == null) {
        socket.emitWithAck("createConversation",
            data: {"to": userId, "from": pref.userData?.id, "type": ConvType.user.index + 1}, handler: (data) async {
       //   print("MainProvider._handleOnMessage: $data");
          if (data["success"]) {
            data["user"] = ChatUser.fromJson(data["user"]);

            if (data["createdDate"] == 0) {
              data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
            }

            if (data["updatedDate"] == 0) {
              data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
            }
            Conversation conversation = Conversation.fromJson(data);
            await database.insertConversation(conversation);
            socket.join([conversation.receiverId ?? ""]);

            var inbox = await database.getInboxData(pref.userData?.id ?? "", userId);

            Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
          } else {
            // TODO
            // MESSAGE LIMIT FOR CURRENT PLAN
            /*showAppDialog(
                                                context: context,
                                                title: "PLAN",
                                                content: "Today chat limit over",
                                                positiveButton: AppDialogButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    label: "OKAY"));*/
          }
        });
      } else {
        var inbox = await database.getInboxData(pref.userData?.id ?? "", userId);
        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      }
    } else {
      showDialog(
        context: context,
        builder: (ctx) => const LoginDialog(),
      );
    }
  }

  void openOtherUserProfile(EmployeeHomeData employeeHomeData) {
    Navigator.of(context)
        .pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: employeeHomeData.userId));
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }
}

class BusinessEmployeeArguments {
  final String businessId;
  final String businessName;

  const BusinessEmployeeArguments({
    required this.businessId,
    required this.businessName,
  });
}
