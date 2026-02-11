import 'dart:collection';

import 'package:data/data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'link_list_request_model.dart';
part 'link_list_service.g.dart';

class LinkListService {
  ApiRequest<dynamic> linkedUser(String userId) {
    return ApiRequest<dynamic>(RequestType.post, "user/friends/$userId")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> unLinkedUser(String userId) {
    return ApiRequest<dynamic>(RequestType.delete, "user/friends/unlink/$userId")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> unLinkedListUsers(List<UnLinkUserData> unlinkList) {
    var map = HashMap<String, dynamic>();
    map["unlinks"] = unlinkList;
    return ApiRequest<dynamic>(RequestType.post, "user/unlink")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> unLinkedListBusinessUsers(List<UnLinkUserData> unlinkList) {
    var map = HashMap<String, dynamic>();
    map["unlinks"] = unlinkList;
    return ApiRequest<dynamic>(RequestType.post, "business/unlink")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> businessUserUnLinked({required String userId, required String businessId}) {
    return ApiRequest<dynamic>(RequestType.delete, "business/friends/unlink/$userId/$businessId")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> linkedBusiness(String businessId) {
    return ApiRequest<dynamic>(RequestType.post, "business/friends/$businessId")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getFriendsList() {
    return ApiRequest<dynamic>(RequestType.get, "user/friends")..responseParser = (value) => value;
  }

  ApiRequest<List<SyncContactDataResponse>> syncContacts(SyncContactRequest syncContactRequest) {
    return ApiRequest<List<SyncContactDataResponse>>(RequestType.post, "user/friends/contacts")
      ..data = (syncContactRequest.toJson())
      ..responseParser = (value) => (value as List).map((e) => SyncContactDataResponse.fromJson(e)).toList();
  }

  ApiRequest<List<RequestDataResponse>> getRequestList() {
    return ApiRequest<List<RequestDataResponse>>(RequestType.get, "user/friends/action")
      ..responseParser = (value) => (value as List).map((e) => RequestDataResponse.fromJson(e)).toList();
  }

  ApiRequest<List<RequestDataResponse>> getBusinessRequestList({required String id}) {
    return ApiRequest<List<RequestDataResponse>>(RequestType.get, "business/friends/action")
      ..headers = {"businessId": id}
      ..responseParser = (value) => (value as List).map((e) => RequestDataResponse.fromJson(e)).toList();
  }

  ApiRequest<dynamic> acceptRequest(String userId) {
    return ApiRequest<dynamic>(RequestType.put, "user/friends/$userId")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deleteRequest(String userId) {
    return ApiRequest<dynamic>(RequestType.delete, "user/friends/$userId")..responseParser = (value) => value;
  }

  ApiRequest<List<LinkedListResponse>> getLinkedList(String userId) {
    return ApiRequest<List<LinkedListResponse>>(RequestType.get, "user/links$userId")
      ..responseParser = (value) => (value as List).map((e) => LinkedListResponse.fromJson(e)).toList();
  }

  ApiRequest<List<LinkedListResponse>> getBusinessLinkedList(String userId) {
    return ApiRequest<List<LinkedListResponse>>(RequestType.get, "user/links/business/$userId")
      ..responseParser = (value) => (value as List).map((e) => LinkedListResponse.fromJson(e)).toList();
  }
}
