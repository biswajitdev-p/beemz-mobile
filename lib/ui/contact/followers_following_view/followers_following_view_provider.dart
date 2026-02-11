import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:beemz/common/open_image.dart';
import 'package:beemz/common/status_name.dart';
import 'package:beemz/constant/enums.dart';
import 'package:beemz/di/dependency.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/chat/business/business_chat_view.dart';
import 'package:beemz/ui/chat/normal/chat_view.dart';
import 'package:beemz/ui/map_route/map_route_argument.dart';
import 'package:beemz/ui/map_route/map_route_view.dart';
import 'package:beemz/ui/other_profile/other_profile_step_2/other_profile_step_2.dart';
import 'package:beemz/ui/other_profile/other_profile_view.dart';
import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

class FollowerAndFollowingViewProvider extends BaseProvider {
  TextEditingController searchController = TextEditingController();
  final LinkListRepository _linkListRepository =
      Singletons.I<LinkListRepository>();
  final SocialsRepository _socialsRepository =
      Singletons.I<SocialsRepository>();
  final UserRepository _userRepository = Singletons.I<UserRepository>();
  String userId;
  FollowersData followersData;
  List<LinkedListResponse> linkedListData = [];
  List<LinkedListResponse> linkedListSearchData = [];
  List<SubjectListData> filterSubjectListData = [];

  // List<String> unlinkUserIdList = [];
  List<UnLinkUserData> unlinkUserIdList = [];
  final List<StreamSubscription> listStreamSubscription = [];
  bool isUnkLink = false;
  String selectedMessageSubject = "";
  List<FollowData> followingList = [];
  List<FollowData> followingSearchData = [];

  FollowerAndFollowingViewProvider(
    super.context, {
    required this.userId,
    required this.followersData,
  }) {
    debugPrint('followersData.type-------------->>>>> ${followersData.type}');
    if (followersData.type == "businessFollower") {
      getBusinessFollowers();
    } else if (followersData.type == "follower") {
      getFollowers();
    } else {
      getFollowing();
    }

    notificationRead();
  }

  void getFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getFollowersList(userId: userId),
      onSuccess: (data) {
        print(
            "i am in the getfolowers list apiiiiiiiiiiiiiiiiiiiiiiiiiiifunction");
        // followingList = data;
        for (var element in data) {
          if (element.fromUser == pref.userData?.id) {
            element.isLoginUser = true;
          }
        }
        followingList = List<FollowData>.from(data);
        followingSearchData = List<FollowData>.from(followingList);
        notifyListeners();
      },
    );
  }

  void getBusinessFollowers() {
    processData<List<FollowData>>(
      _socialsRepository.getBusinessFollowersList(userId: userId),
      onSuccess: (data) {
        // followingList = data;
        for (var element in data) {
          if (element.fromUser == pref.userData?.id) {
            element.isLoginUser = true;
          }
        }
        followingList = List<FollowData>.from(data);
        followingSearchData = List<FollowData>.from(followingList);
        notifyListeners();
      },
    );
  }

  void getFollowing() {
    print(
        "lllllllllllllllyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllll");

    processData<List<FollowData>>(
      _socialsRepository.getFollowingList(userId: userId),
      onSuccess: (data) {
        print(
            "lllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllll");
        inspect(data);

        // followingList = data;
        for (var element in data) {
          if (element.toUser == pref.userData?.id) {
            element.isLoginUser = true;
          }
        }
        followingList = List<FollowData>.from(data);
        followingSearchData = List<FollowData>.from(followingList);
        notifyListeners();
      },
    );
  }

  void searchData(String value) {
    // Log.debug("businessFollowersList :: ${value}");
    if (value.isNullOrEmpty) {
      followingSearchData = List<FollowData>.from(followingList);
    } else {
      followingSearchData.clear();
      var list = followingList
          .where((e) =>
              (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()) ||
              (e.fullName ?? "").toLowerCase().contains(value.toLowerCase()))
          .toList();
      followingSearchData = list;
      // Log.debug("businessFollowersList :: ${followingSearchData}");
    }
    notifyListeners();
  }

  getTitleName() {
    switch (followersData.type) {
      case "follower":
        return S.of(context).followerList;
      case "following":
        return S.of(context).followingList;
      case "businessFollower":
        return S.of(context).businessFollowerList;
      default:
        return S.of(context).followerList;
    }
  }

  String getNoDataFoundMsg() {
    switch (followersData.type) {
      case "follower":
        return "no ${S.of(context).btnUsers} found";
      case "following":
        return "no ${S.of(context).btnUsers} found";
      case "businessFollower":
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
          source: LatLng(pref.currentLocation?.latitude ?? 0,
              pref.currentLocation?.longitude ?? 0),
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
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => OpenImage(userImage: image)));
  }

  void notificationRead() {
    processData<dynamic>(
        _userRepository
            .readAllNotificationByType(NotificationType.SINGLE_REQUEST.value),
        onSuccess: (response) async {
      eventBus.fire("notificationCountUpdating");
      List<dynamic> data = jsonDecode(pref.menuNotificationCount);
      List<CountObject> notificationCountList = List<CountObject>.from(
          data.map((model) => CountObject.fromJson(model)));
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
    manageSubjectFilterList(followersData.businessOwnerId ?? "");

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
                          style: context.textTheme.headlineLarge
                              ?.copyWith(fontSize: 16),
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
                            selectedMessageSubject =
                                filterSubjectListData[index].name;
                            // onChatTap(userId, ConvType.business.index + 1, 1, employeeId);
                            onChatTap(
                              listResponse.businessId ?? "",
                              ConvType.business.index + 1,
                            );
                            // onTapBusinessChat(listResponse);
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 12,
                                right: 12,
                                bottom:
                                    index == (filterSubjectListData.length - 1)
                                        ? 0
                                        : 12),
                            child: Text(
                              filterSubjectListData[index].name,
                              style: context.textTheme.headlineLarge
                                  ?.copyWith(fontSize: 14),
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
        filterSubjectListData
            .addAll(List<SubjectListData>.from(subjectListData[0].child));
      }
    }
    notifyListeners();
  }

  onChatTap(
    String userId, [
    int convType = 1,
    int employee = 0,
    String employeeId = "",
  ]) async {
    // Log.debug("CheckLoginStatus: ${pref.isLogin}");

    var hasConversation = employee == 1
        ? await database
            .getEmployeeBusinessConversation(
                pref.userData?.id, userId, convType, employeeId, '')
            .getSingleOrNull()
        : await database
            .getBusinessConversation(pref.userData?.id, userId, convType)
            .getSingleOrNull();

    if (hasConversation == null) {
      createBusinessChat(
          userId: userId,
          convType: convType,
          employee: employee,
          employeeId: employeeId);
    } else {
      var inbox =
          await database.getBusinessInboxData(pref.userData!.id!, userId, '');
      inbox = inbox?.copyWith(message: selectedMessageSubject);
      // Log.success("INBOX DETAILS____ ${inbox?.toJson()}");
      if (!(inbox?.active ?? false)) {
        createBusinessChat(
            userId: userId,
            convType: convType,
            employee: employee,
            employeeId: employeeId);
      } else {
        Navigator.of(context)
            .pushNamed(BusinessChatView.routeName, arguments: inbox);
      }
    }
  }

  commonSnackBar(text) {
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: context.theme.primaryColorDark,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  void followUnfollow(int index, FollowData data) {
    //  Log.error("data ::::${data.status}");
    if (data.isLoginUser) {
      return;
    }
    Map<String, dynamic> map = {};
    /*map['toUserfollow'] = followingSearchData[index].toUser;
    map['isBusiness'] = (followersData.type == "businessFollower" ? 1 : 0);*/
    //  map['toUserfollow'] = followingSearchData[index].toUser;
    //  map['isBusiness'] =  0;
    //  map['isBusiness'] = followingSearchData[index].type == "bussiness" ? 1 : 0;
    if (followingSearchData[index].type == "bussiness") {
      map['toUserfollow'] = followingSearchData[index].toUser;
      map['isBusiness'] = 1;
    } else {
      map['toUserfollow'] = followingSearchData[index].toUser;
      map['isBusiness'] = 0;
    }

    processData(
      _socialsRepository.followUnFollowUser(data: map),
      onSuccess: (_) {
        followingSearchData[index] = followingSearchData[index]
            .copyWith(status: followingSearchData[index].status == 0 ? 1 : 0);
        inspect(followingSearchData[index]);
        print("{},ppppppppppppppppppppppppppppppppppppppppppppppppppppppppppp");
        notifyListeners();
        commonSnackBar(
            "${followingSearchData[index].status == 1 ? "you are now following" : "you are not following"} ${data.userName ?? data.fullName}");
      },
    );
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
        data["employee"] = (data["employeeData"] as List)
            .map((e) => ChatUser.fromJson(e))
            .toList();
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

      var inbox = await database.getBusinessInboxData(
          pref.userData!.id!, userId, data["chatCategory"]);
      inbox = inbox?.copyWith(message: selectedMessageSubject);

      Navigator.of(context)
          .pushNamed(BusinessChatView.routeName, arguments: inbox);
    });
  }

  void openProfile(FollowData data) {
    print("folerrrrrrrrrrrrrrrrrrrr------------------------------------------------------------------------");
    inspect(data);
    debugPrint('data--------------->>> ${data}');
    debugPrint('data--------------->>> ${data.toUser}');
    if (data.type == "bussiness") {
      debugPrint('data-------1111-------->>> ${data.toUser}');

      // Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
      //     arguments: OtherDataArguments(
      //       userId:  data.toUser ?? "",
      //         // userId: followersData.type == "follower" ||
      //         //     followersData.type == "businessFollower"
      //         //     ? data.fromUser ?? ""
      //         //     : data.toUser ?? "",
      //         // isBusiness: true,
      //         // isGoogle: isGoogle,
      //         // isEmployee: isEmployee,
      //         // isValidTime: isValidTime,
      //         // locationBusinessData: businessData,
      //         // businessAddressId: data.toUser.toString()));
      //     ));
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
          arguments:  OtherDataArguments(
            userId: data.toUser.toString(),
              isBusiness: true,
              businessAddressId: ''));
    } else {
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
          arguments: OtherDataArguments(
              userId: followersData.type == "follower" ||
                      followersData.type == "businessFollower"
                  ? data.fromUser ?? ""
                  : data.toUser ?? ""));
    }
  }

  String getFollowStatus(FollowData data) {
    /*if (followersData.type == "follower" || followersData.type == "businessFollower"){
      if(data.fromUser == Singletons.I.pref.userData?.id){
        return S.of(context).you;
      } else {
        return getStatusForName(data.status!);
      }
    } else {
      if(data.toUser == Singletons.I.pref.userData?.id){
        return S.of(context).you;
      } else {
        return getStatusForName(data.status!);
      }
    }*/
    if (data.isLoginUser) {
      return S.of(context).you;
    } else {
      return getStatusForName(data.status!);
    }
  }

  Future<void> onTapOpenChat(FollowData followData) async {
    var hasConversation = await database
        .getConversation(pref.userData?.id, followData.fromUser, 1)
        .getSingleOrNull();

    if (hasConversation == null) {
      socket.emitWithAck("createConversation", data: {
        "to": followData.fromUser,
        "from": pref.userData?.id,
        "type": 1
      }, handler: (data) async {
        // print("MainProvider.createConversation: $data");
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

        var inbox = await database.getInboxData(
            pref.userData!.id!, followData.fromUser ?? "");

        Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
      });
    } else {
      var inbox = await database.getInboxData(
          pref.userData!.id!, followData.fromUser ?? "");

      Navigator.of(context).pushNamed(ChatView.routeName, arguments: inbox);
    }
  }

  void onTapRideShare() {
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).thisFeaturesIsNotAvailable),
      ),
    );
  }
}

class FollowersData {
  final String userId;
  final String businessOwnerId;
  final String type;
  final bool isLoginUser;
  final bool isFromBusinessContacts;

  const FollowersData({
    required this.userId,
    this.businessOwnerId = "",
    required this.type,
    this.isLoginUser = false,
    this.isFromBusinessContacts = false,
  });
}
