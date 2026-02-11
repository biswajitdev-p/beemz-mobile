import 'dart:async';
import 'dart:convert';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/app_constant.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/contact/request/request_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/other/other_view.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:beemz/widgets/app_dialog.dart';
import 'package:beemz/widgets/widgets.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

import '../../other_profile/other_profile_step_2/other_profile_step_2.dart';

class LinkedContactProvider extends BaseProvider {
  TextEditingController searchController = TextEditingController();
  final LinkListRepository _linkListRepository = Singletons.I<LinkListRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
    final AuthRepository _authRepository = Singletons.I<AuthRepository>();
  String userId;
  LinkData linkData;
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];
  List<SubjectListData> filterSubjectListData = [];
  List<BusinessSubjectCategoryData> businesssubjectcategoryListData = [];

  // List<String> unlinkUserIdList = [];
  List<UnLinkUserData> unlinkUserIdList = [];
  final List<StreamSubscription> listStreamSubscription = [];
  bool isUnkLink = false;
  String selectedMessageSubject = "";

  LinkedContactProvider(
    super.context, {
    required this.userId,
    required this.linkData,
  }) {
    getBusinesssubjectcategorylist();
    getLinkedList();
    notificationRead();
    listStreamSubscription.addAll([
      eventBus.listen(_onBusEvent),
    ]);
  }

  void getBusinesssubjectcategorylist() {
   
    processData<List<BusinessSubjectCategoryData>>(
        _authRepository.getBusinesssubjectcategorylist(),
        showLoading: false, onSuccess: (onSuccess) {
   
      businesssubjectcategoryListData =
          List<BusinessSubjectCategoryData>.from(onSuccess);

      notifyListeners();
    });
  }
  Future<void> _onBusEvent(BusEvent event) async {
    switch (event.tag) {
      case AppConstants.requestAccept:
        // Log.debug("requestAccept: ${event.data}");
        getLinkedList();
        break;
      case AppConstants.friendStatusChanged:
        // Log.debug("requestAccept: ${event.data}");
        onFriendStatusChange(event.data);
        break;
    }
  }

  onFriendStatusChange(data) {
    // Log.debug("FriendStatusChangedFromLinkedView: $data");
    var userIndex = linkedListData.indexWhere((element) => element.id == data);
    if (userIndex != -1) {
      linkedListData[userIndex].friendStatus = 1;
      notifyListeners();
    }
  }

  void onNext() {
    Navigator.of(context).pushNamed(OtherView.routeName);
  }

  Future<void> clicked(index) async {
    /*linkedList[index].isLinked = true;
    notifyListeners();*/
  }

  void getLinkedList() {
    // var id = userId;
    var id = linkData.type == 0 ? "" : "/${linkData.userId}/${linkData.type}";
    processData<List<LinkedListResponse>>(
      _linkListRepository.getLinkedList(id),
      onSuccess: (data) {
        if (linkData.isLoginUser) {
          ///Linked user list with requested status
          linkedListData = List<LinkedListResponse>.from(data.where((element) => !(element.friendStatus == 0 || element.friendStatus == 4)).toList());
          // linkedListData = List<LinkedListResponse>.from(data.where((element) => element.friendStatus != 1 && element.friendStatus != 2).toList());
        } else {
          ///All (pending,link and linked) user list
          linkedListData = List<LinkedListResponse>.from(data);
        }
        if (linkData.type == 2) {
          // linkedListData.removeWhere((element) => element.id == linkData.businessOwnerId);
        } else {
          // linkedListData.removeWhere((element) => element.id == pref.userData?.id);
        }
        linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
        notifyListeners();
        if (linkData.type == 1) {
          getBusinessListFromUserLinkedList();
        }
      },
    );
  }

  getBusinessListFromUserLinkedList() {
    var id = linkData.type == 0 ? "" : "/${linkData.userId}/${linkData.type}";
    processData<List<LinkedListResponse>>(_linkListRepository.getBusinessLinkedList(id), onSuccess: (data) {
      var userList = List<LinkedListResponse>.from(linkedListData);
      var businessList = List<LinkedListResponse>.from(data);
      // Log.debug("GetLinkListData: ${linkedListData.length}");
      linkedListData = List<LinkedListResponse>.from(businessList)..addAll(userList);
      linkedListData.shuffle();
      linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
      // Log.debug("GetLinkListData: ${linkedListData.length}");
      notifyListeners();
    });
  }

  void userLink(int index) {
    var linkData = linkedListSearchData[index];
    processData(_linkListRepository.linkedUser(userId: linkData.id), onSuccess: (onSuccess) {
      linkedListSearchData[index].friendStatus = 1;
      notifyListeners();
    });
  }

  void userUnLink(int index) {
    if (linkedListSearchData[index].isUnLink) {
      linkedListSearchData[index].isUnLink = false;
      removeUnLinkFromList(index);
    } else {
      linkedListSearchData[index].isUnLink = true;
      addUnLinkInList(index);
    }
  }

  void addUnLinkInList(int index) {
    var userId = linkedListSearchData[index].id;
    var businessId = linkedListSearchData[index].businessId ?? "";
    // Log.debug("SelectedUserId: $userId");
    // Log.debug("SelectedBusinessId: $businessId");
    UnLinkUserData unLinkUserData = UnLinkUserData(userId: userId, businessId: businessId.isEmpty ? null : businessId);
    unlinkUserIdList.add(unLinkUserData);
    notifyListeners();
  }

  void removeUnLinkFromList(int index) {
    var userId = linkedListSearchData[index].id;
    var removeIndex = unlinkUserIdList.indexWhere((element) => element.userId == userId);
    unlinkUserIdList.removeAt(removeIndex);
    notifyListeners();
  }

  void searchData(String value) {
    if (value.isNullOrEmpty) {
      linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
    } else {
      linkedListSearchData.clear();
      var list = linkedListData
          .where((e) => (e.name ?? "").toLowerCase().contains(value.toLowerCase()) || (e.userName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      linkedListSearchData = list;
    }
    notifyListeners();
  }

  void openOtherUserProfile(LinkedListResponse data) {
    if (((data.businessName ?? "").isNotEmpty /*&& !Singletons.I.pref.isBusinessSelect*/ && linkData.type != 2)) {
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
          arguments: OtherDataArguments(userId: data.businessId ?? "", isBusiness: true, businessAddressId: data.businessAddressId ?? ""));
    } else {
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName, arguments: OtherDataArguments(userId: data.id));
    }
  }

  Future<void> onTapOpenChat(LinkedListResponse liked) async {
   // Log.success("Chat Id ::- ${liked.id}");

    if (liked.businessId!.isNotEmpty) {
      showBusinessSubjectDialog(liked);
    } else {
      var hasConversation = await database.getConversation(pref.userData?.id, liked.id, 1).getSingleOrNull();

      if (hasConversation == null) {
        socket.emitWithAck("createConversation", data: {"to": liked.id, "from": pref.userData?.id, "type": 1}, handler: (data) async {
        //  print("MainProvider.createConversation: $data");
          data["user"] = ChatUser.fromJson(data["user"]);

          if (data["createdDate"] == 0) {
            data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
          }

          if (data["updatedDate"] == 0) {
            data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
          }

          data["employee"] = null;
          data["members"] = null;
          data["admins"] = null;

          Conversation conversation = Conversation.fromJson(data);
          await database.insertConversation(conversation);
          socket.join([conversation.receiverId ?? ""]);

          var inbox = await database.getInboxData(pref.userData!.id!, liked.id ?? "");

          Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
        });
      } else {
        var inbox = await database.getInboxData(pref.userData!.id!, liked.id ?? "");

        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      }
    }
  }

  void openRequest() {
    Navigator.of(context).pushNamed(RequestView.routeName).then((value) {
      if (value == true) {
        linkedListData.clear();
        linkedListSearchData.clear();
        getLinkedList();
      }
    });
  }

  void onTapRideShare() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).thisFeaturesIsNotAvailable),
      ),
    );
  }

  void selectUnLinkUser(UnLink unLink) {
    searchData("");

    if (unLink == UnLink.selectAll) {
      unlinkUserIdList.clear();

      unlinkUserIdList.addAll(linkedListData
          .where((element) => element.friendStatus == 3)
          .toList()
          .map((e) => UnLinkUserData(
                userId: e.id,
                businessId: e.businessId,
              ))
          .toList());

      linkedListData = linkedListData.map((e) {
        return e.copyWith(isUnLink: true);
      }).toList();

      linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
    } else if (unLink == UnLink.unlinkStart) {
      removeSelection();
      unlinkUserIdList.clear();
      isUnkLink = true;
    } else if (unLink == UnLink.done) {
      if (unlinkUserIdList.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).pleaseSelectAtLeast1User)),
        );
      } else {
        showConfirmationDialog();
      }
    } else if (unLink == UnLink.cancel) {
      removeSelection();
      unlinkUserIdList.clear();
      isUnkLink = false;
    }

    notifyListeners();
  }

  void removeSelection() {
    linkedListData = linkedListData.map((e) {
      return e.copyWith(isUnLink: false);
    }).toList();
    linkedListSearchData = List<LinkedListResponse>.from(linkedListData);
  }

  void showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).unlinkUser,
        subTitle: S.of(context).areYouSureYouWantToUnlinkSelectedUserAnd,
        positiveButton: AppDialogButton(
            label: S.of(context).btnCancel,
            onPressed: () {
              Navigator.pop(context);
            }),
        negativeButton: AppDialogButton(
            label: S.of(context).btnUnlink,
            onPressed: () {
              isUnkLink = false;
              var json = jsonEncode(unlinkUserIdList.map((e) => e.toJson()).toList());
              var jsonList = unlinkUserIdList.map((e) => e.toJson()).toList();
              // Log.debug("UnLinkUserJson: $json");
              // Log.debug("UnLinkUserJsonList: $jsonList");
              unLinkUsersAndBusiness();
              Navigator.pop(context);
              notifyListeners();
            }),
      ),
    );
  }

  void unLinkUsersAndBusiness() {
    if (linkData.type == 2) {
      processData(_linkListRepository.unLinkedListBusinessUsers(unlinkList: unlinkUserIdList), onSuccess: (onSuccess) {
        getLinkedList();
        notifyListeners();
      });
    } else {
      // if (linkData.type == 0 || linkData.type == 1 || linkData.type == 3) {
      processData(_linkListRepository.unLinkedListUsers(unlinkList: unlinkUserIdList), onSuccess: (onSuccess) {
        getLinkedList();
        notifyListeners();
      });
    }
  }

  getTitleName() {
    switch (linkData.type) {
      case 1:
        return S.of(context).linkedList;
      case 2:
        return S.of(context).titleBusinessLinkedList;
      case 3:
        return S.of(context).linkedList;
      default:
        return S.of(context).linkedList;
    }
  }

  String getNoDataFoundMsg() {
    switch (linkData.type) {
      case 1:
        return "no ${S.of(context).btnUsers} found";
      case 2:
        return "no ${S.of(context).businessUsers} found";
      case 3:
        return "no ${S.of(context).btnUsers} found";
      default:
        return "no ${S.of(context).btnUsers} found";
    }
  }

  void openNavigateView({required double lat, required double long}) {
    if (!(pref.userData?.permissions?.location.notShared ?? false)) {
      Navigator.of(context).pushNamed(
        MapRouteView.routeName,
        arguments: MapRouteArgument(
          source: LatLng(pref.currentLocation?.latitude ?? 0, pref.currentLocation?.longitude ?? 0),
          destination: LatLng(lat, long),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).yourLocationPermissionIsDisabled)),
      );
    }
  }

  void openProfileImage(String image) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void notificationRead() {
    processData<dynamic>(_userRepository.readAllNotificationByType(NotificationType.SINGLE_REQUEST.value), onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(data.map((model) => CountObject.fromJson(model)));
      for (var element in notificationCountList) {
        if (element.type == NotificationType.SINGLE_REQUEST.value) {
          element.count = 0;
          notificationCountList.remove(element);
          break;
        }
      }
      pref.menuNotificationCount = jsonEncode(notificationCountList);
    });
  }

  void showBusinessSubjectDialog(LinkedListResponse listResponse) {
    manageSubjectFilterList(linkData.businessOwnerId ?? "");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.3,
          maxChildSize: 0.3,
          minChildSize: 0.25,
          expand: false,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).selectMessageSubject,
                          textAlign: TextAlign.center,
                          style: context.textTheme.headlineLarge?.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Gap(14),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: filterSubjectListData.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                            // onTapOpenChat(liked);
                            selectedMessageSubject = filterSubjectListData[index].name;
                            // onChatTap(userId, ConvType.business.index + 1, 1, employeeId);
                            onChatTap(listResponse.businessId ?? "", ConvType.business.index + 1,1,"",filterSubjectListData[index].name.toString(),filterSubjectListData[index]
                                        .subjectId.toString()  );
                            // onTapBusinessChat(listResponse);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(top: 12, right: 12, bottom: index == (filterSubjectListData.length - 1) ? 0 : 12),
                            child: Text(
                              filterSubjectListData[index].name.toString(),
                              style: context.textTheme.headlineLarge?.copyWith(fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Gap(12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void manageSubjectFilterList(String categoryId) {
    var isSubjectSelect = false;
    var subjectListData = pref.subjectData?.subjectCategoryList ?? [];
    for (var element in subjectListData) {
      if (!isSubjectSelect) {
        if (element.categoryId == categoryId) {
          filterSubjectListData.clear();
          filterSubjectListData.addAll(element.child);
          isSubjectSelect = true;
        }
      }
    }

    // Log.debug("SubjectListLength: ${subjectListData.length}");

    if (filterSubjectListData.isEmpty) {
      filterSubjectListData.clear();
      if (subjectListData.isNotEmpty) {
        filterSubjectListData.addAll(List<SubjectListData>.from(subjectListData[0].child));
      }
    }
    notifyListeners();
  }

  onChatTap(
    String userId, [
    int convType = 1,
    int employee = 0,
    String employeeId = "",
    String selectedMessageSubject = "",
    String selectedMessageSubjectId = "",
  ]) async {
    // Log.debug("CheckLoginStatus: ${pref.isLogin}");

    var hasConversation = employee == 1
        ? await database.getEmployeeBusinessConversation(pref.userData?.id, userId, convType, employeeId,'').getSingleOrNull()
        : await database.getBusinessConversation(pref.userData?.id, userId, convType).getSingleOrNull();

    if (hasConversation == null) {
      createBusinessChat(userId: userId, convType: convType, employee: employee, employeeId: employeeId);
    } else {
      var inbox = await database.getBusinessInboxData(pref.userData!.id!, userId,selectedMessageSubject);
      inbox = inbox?.copyWith(message: selectedMessageSubject);
     // Log.success("INBOX DETAILS____ ${inbox?.toJson()}");
      if (!(inbox?.active ?? false)) {
        createBusinessChat(userId: userId, convType: convType, employee: employee, employeeId: employeeId);
      } else {
        Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);
      }
    }
  }

  void createBusinessChat({
    required String userId,
    required int convType,
    required int employee,
    required String employeeId,
  }) {
    socket.emitWithAck("createBusinessConversation", data: {
      "to": userId,
      "from": pref.userData?.id,
      "type": convType,
      "employee": employee,
      "employeeId": employeeId,
      "chatCategory": selectedMessageSubject,
    }, handler: (data) async {
      // Log.debug("MainProvider.createConversation: $data");

      data["senderId"] = pref.userData?.id;
      data["business"] = Business.fromJson(data["business"]);
      data["user"] = ChatUser.fromJson(data["user"]);
      if (data["employee"] != null) {
        // data["employee"] = (data["employee"] as List).map((e) => ChatUser.fromJson(e)).toList();
        data["employee"] = (data["employeeData"] as List).map((e) => ChatUser.fromJson(e)).toList();
      }

      if (data["createdDate"] == 0) {
        data["createdDate"] = DateTime.now().millisecondsSinceEpoch;
      }

      if (data["updatedDate"] == 0) {
        data["updatedDate"] = DateTime.now().millisecondsSinceEpoch;
      }
      Conversation conversation = Conversation.fromJson(data);
      await database.insertConversation(conversation);
      socket.join([conversation.receiverId ?? ""]);

      var inbox = await database.getBusinessInboxData(pref.userData!.id!, userId,data["chatCategory"]);
      inbox = inbox?.copyWith(message: selectedMessageSubject);

      Navigator.of(context).pushNamed(BusinessChatView.routeName, arguments: inbox);
    });
  }
}

enum UnLink {
  unlinkStart,
  done,
  selectAll,
  cancel,
}

class LinkData {
  final String userId;
  final String businessOwnerId;
  final int type;
  final bool isLoginUser;

  const LinkData({
    required this.userId,
    this.businessOwnerId = "",
    required this.type,
    this.isLoginUser = false,
  });
}

class LinkedModel {
  String profileImage;
  String userName;
  String subtitle;
  String distance;
  bool isLinked;

  LinkedModel({
    required this.profileImage,
    required this.userName,
    required this.subtitle,
    required this.distance,
    this.isLinked = false,
  });
}
