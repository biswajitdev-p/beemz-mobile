import 'dart:collection';
import 'dart:convert';

import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:helpers/helpers.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'request_model.dart';

part 'user_service.g.dart';

class UserService {
  ApiRequest<User> getProfile() {
    return ApiRequest<User>(RequestType.get, "profile")
      ..responseParser = (value) => User.fromJson(value);
  }

  ApiRequest<dynamic> userUpdate(UserUpdateReq userUpdateReq) {
    return ApiRequest<dynamic>(RequestType.patch, "profileUpdate")
      ..data = (userUpdateReq.toJson());
  }

  ApiRequest<dynamic> imageUpload(MultipartFile file) {
    return ApiRequest<dynamic>(RequestType.post, 'uploadImage')
      ..data = (FormData.fromMap({'image': file}))
      ..responseParser = (value) => value["image"] as String;
  }

  ApiRequest<dynamic> locationUpdate(LocationUpdateReq locationUpdateReq) {
    return ApiRequest<dynamic>(RequestType.patch, "updateLocation")
      ..data = (locationUpdateReq.toJson());
  }

  ApiRequest<List<MyActivity>> getMyActivity() {
    return ApiRequest<List<MyActivity>>(RequestType.get, "user/activities")
      ..responseParser = (value) =>
          (value as List).map((e) => MyActivity.fromJson(e)).toList();
  }

  ApiRequest<List<MyActivity>> getUserActivity(String? id) {
    return ApiRequest<List<MyActivity>>(RequestType.get, "user/activities/$id")
      ..responseParser = (value) =>
          (value as List).map((e) => MyActivity.fromJson(e)).toList();
  }

  ApiRequest<dynamic> trackUser(String? id) {
    return ApiRequest<dynamic>(RequestType.post, "user/trace/$id")
      ..responseParser = (value) => value;
  }

  //user/activities/6304692ba57357172fb34c34
  ApiRequest<List<TrackUser>> trackHistory() {
    return ApiRequest<List<TrackUser>>(RequestType.get, "user/trace/history")
      ..responseParser =
          (value) => (value as List).map((e) => TrackUser.fromJson(e)).toList();
  }

  ApiRequest<List<TrackUser>> trackRequest() {
    return ApiRequest<List<TrackUser>>(RequestType.get, "user/trace/request")
      ..responseParser =
          (value) => (value as List).map((e) => TrackUser.fromJson(e)).toList();
  }

  ApiRequest<dynamic> trackUserApprove(
      String id, AcceptRejectReq acceptRejectReq) {
   // Log.debug(id);
    return ApiRequest<dynamic>(RequestType.put, "user/trace/approve/$id")
      ..data = (acceptRejectReq.toJson())
      ..responseParser = (value) => AcceptRejectReq.fromJson(value);
  }

  ApiRequest<dynamic> trackUserRequest(
      String id, TraceUserRequest traceUserRequest) {
    return ApiRequest(RequestType.post, "user/trace/request/$id")
      ..data = (traceUserRequest.toJson())
      ..responseParser = (value) => TraceUserRequest.fromJson(value);
  }

  ApiRequest<List<SearchUser>> searchUser(
      {required String search, String? skipIds}) {
    return ApiRequest<List<SearchUser>>(RequestType.get, "user/search")
      ..queryParams = {
        "search": search,
        "skipIds": skipIds,
      }
      ..responseParser = (value) =>
          (value as List).map((e) => SearchUser.fromJson(e)).toList();
  }

  ApiRequest<dynamic> employeeAvailable(
      {required ActivityRequest activityRequest,
      required String id,
      required String businessId,
      int type = 0}) {
    var map = HashMap<String, dynamic>();
    map["businessid"] = businessId;
    if (type != 0) {
      map["type"] = type;
    }
    return ApiRequest<dynamic>(RequestType.put, "employee/available/$id")
      ..headers = (map)
      ..data = (activityRequest.toJson())
      ..responseParser = (value) => value;
  }
  ApiRequest<List<GlobalUser>> searchGlobalUser(
    {String? name,
    String? skipId,
    required double lat,
    required double long}) {
  return ApiRequest<List<GlobalUser>>(RequestType.get, "user/listOfUser")
    ..queryParams = {
      "search": name,
      "skipId": skipId,
      "lat": lat,
      "long": long
    }
    ..responseParser = (value) {
      print(value); // Print the value here
      print("user/listOfUseruser/listOfUseruser/listOfUseruser/listOfUseruser/listOfUseruser/listOfUseruser/listOfUseruser/listOfUseruser/listOfUser"); // Print the value here
      return (value as List).map((e) => GlobalUser.fromJson(e)).toList();
    };
}


  // ApiRequest<List<GlobalUser>> searchGlobalUser(
  //     {String? name,
  //     String? skipId,
  //     required double lat,
  //     required double long}) {
  //   return ApiRequest<List<GlobalUser>>(RequestType.get, "user/listOfUser")
  //     ..queryParams = {
  //       "search": name,
  //       "skipId": skipId,
  //       "lat": lat,
  //       "long": long
  //     }
  //     ..responseParser = (value) =>
  //         (value as List).map((e) => GlobalUser.fromJson(e)).toList();
  // }

  ApiRequest<dynamic> deleteTraceUser({String? id}) {
    return ApiRequest<dynamic>(RequestType.delete, "user/trace/delete/$id")
      ..responseParser = (value) => value;
  }

  ApiRequest<List<GroupMembers>> getGroup(
      {required LocationDataReq locationDataReq}) {
    return ApiRequest<List<GroupMembers>>(
        RequestType.get, "user/location/group")
      ..queryParams = locationDataReq.toJson()
      ..responseParser = (value) =>
          (value as List).map((e) => GroupMembers.fromJson(e)).toList();
  }

  ApiRequest<Notifications> notificationList(Map<String, dynamic> data) {
    return ApiRequest<Notifications>(RequestType.get, "/notification")
      ..queryParams = data
      ..responseParser = (value) => (Notifications.fromJson(value));
  }

  ApiRequest<dynamic> readNotification({required String id}) {
    return ApiRequest<dynamic>(RequestType.put, "/notification/read/$id");
  }

  ApiRequest<dynamic> readAllNotification() {
    return ApiRequest<dynamic>(RequestType.put, "/notification/read/all");
  }

  ApiRequest<dynamic> readAllNotificationByType(
      {required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.put, "/notification/read/all")
      ..queryParams = data;
  }

  ApiRequest<List<NotificationCountData>> typeWiseCount() {
    return ApiRequest<List<NotificationCountData>>(
        RequestType.get, "/notification/count")
      ..responseParser = (value) => (value as List)
          .map((e) => NotificationCountData.fromJson(e))
          .toList();
  }

  ApiRequest<dynamic> reportAndIssue({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "report")..data = data;
  }

  ApiRequest<List<ReportSubjectData>> reportAndIssueSubjectType(
      {required String type}) {
    return ApiRequest<List<ReportSubjectData>>(
        RequestType.get, "report/subject/$type")
      ..responseParser = (value) =>
          (value as List).map((e) => ReportSubjectData.fromJson(e)).toList();
  }

  ApiRequest<GetTrustData> getTrustList() {
    return ApiRequest<GetTrustData>(RequestType.get, "user/trust/list")
      ..responseParser = (value) => GetTrustData.fromJson(value);
  }

  ApiRequest<dynamic> sendSelfieVerificationStatus({required int status}) {
    var map = HashMap<String, dynamic>();
    map["status"] = status;
    return ApiRequest<dynamic>(RequestType.post, "user/verification")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getTempAddress() {
    var map = HashMap<String, dynamic>();
    return ApiRequest<dynamic>(RequestType.post, "user/verificationAddressGet")
      ..data = {"": ""}
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> employeeUnavailability(
      {required Map<String, dynamic> data, required int type}) {
    return ApiRequest<dynamic>(RequestType.post, "employee/unavailable")
      ..headers = {'type': type}
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> employeeLeaveCancel(
      {required Map<String, dynamic> data, required String id}) {
    return ApiRequest<dynamic>(RequestType.post, "employee/cancle/request/$id")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<List<EmployeeLeavesList>> getEmployeeLeaveList() {
    return ApiRequest<List<EmployeeLeavesList>>(
        RequestType.get, "employee/unavailable/list")
      ..responseParser = (value) =>
          (value as List).map((e) => EmployeeLeavesList.fromJson(e)).toList();
  }

  ApiRequest<List<EmployeeLeavesList>> getBusinessEmployeeLeaveList(
      String businessId,
      {String employeeId = ""}) {
    return ApiRequest<List<EmployeeLeavesList>>(
        RequestType.get, "employee/unavailiable/request")
      ..queryParams = {"businessId": businessId, "employeeId": employeeId}
      ..responseParser = (value) =>
          (value as List).map((e) => EmployeeLeavesList.fromJson(e)).toList();
  }

  ApiRequest<dynamic> employeeAcceptRejectLeave(
      {required String id,
      required String employeeId,
      required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(
        RequestType.post, "employee/request/approve/$id/$employeeId")
      ..data = jsonEncode(data)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> clearNotification() {
    return ApiRequest<dynamic>(RequestType.put, "user/clear/notification")..data= {"":""}
      ..responseParser = (value) => value;
  }

/*ApiRequest<dynamic> uploadMultipleImage({required List<MultipartFile> file}) {
    return ApiRequest<dynamic>(RequestType.post, "user/multiple/image/upload")
      ..data = (FormData.fromMap({
        "images": file,
      }))
      ..responseParser = (value) => value;
  }*/

  ApiRequest<dynamic> setBannerAndProfile({required SetBannerAndProfileRequest setBannerAndProfileRequest}) {
    return ApiRequest<dynamic>(RequestType.put, "user/banner/profile")..data = (setBannerAndProfileRequest.toJson());
  }

  ApiRequest<List<EventModel>> getEventList({required String id}) {
    return ApiRequest<List<EventModel>>(RequestType.get, "user/event/$id")..responseParser = (value) => (value as List).map((e) => EventModel.fromJson(e)).toList();
  }

  ApiRequest<List<EventModel>> getUserBusinessEventList({String? userId, String? businessId}) {
    var map = HashMap<String,dynamic>();
    if((userId ?? "").isNotEmpty){
      map["userId"] = userId;
    }

    if((businessId ?? "").isNotEmpty){
      map["businessId"] = businessId;
    }
    return ApiRequest<List<EventModel>>(RequestType.get, "user/event")
      ..queryParams = map
      ..responseParser = (value) => (value as List).map((e) => EventModel.fromJson(e)).toList();
  }

}
