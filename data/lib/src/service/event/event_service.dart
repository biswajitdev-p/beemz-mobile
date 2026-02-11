import 'dart:collection';

import 'package:data/src/model/model.dart';
import 'package:data/src/service/auth/auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'event_service.g.dart';

part 'request_model.dart';

class EventService {
  ApiRequest<List<EventModel>> getMyEventList({required String id}) {
    return ApiRequest<List<EventModel>>(RequestType.get, "user/event/$id")
      ..responseParser = (value) => (value as List).map((e) => EventModel.fromJson(e)).toList();
  }

  ApiRequest<List<EventModel>> getUpcomingAndPostedEventList({required String status}) {
    print("i am in the event get upcoming---------------------------------------------8888888888888888888888888888888888888888888888888-");
    print(status);
    return ApiRequest<List<EventModel>>(RequestType.get, "user/event/status/list")
      ..headers = {"env": "test"}
      ..queryParams = {"status": status}
      ..responseParser = (value) => (value as List).map((e) => EventModel.fromJson(e)).toList();
  }

  ApiRequest<EventModel> createEventRequest({required CreateEventRequest createEventRequest}) {
    return ApiRequest<EventModel>(RequestType.post, "user/event")
      ..data = (createEventRequest.toJson())
      ..responseParser = (value) => EventModel.fromJson(value);
  }

  ApiRequest<List<AllEventData>> getEventList(
      {double? latitude, double? longitude, double range = 50, String startDate = "", String endDate = "", String search = "", String lastId = "",bool isMap=false}) {
    var map = HashMap<String, dynamic>();
    map["lat"] = latitude;
    map["long"] = longitude;
    map["range"] = range;
    map["lastId"] = lastId;
    if(isMap) map["isMap"] = 1;
    if (search.isNotEmpty) {
      map["search"] = search;
    }
    if (startDate.isNotEmpty) {
      map["startDate"] = startDate;
      map["endDate"] = endDate;
    }
    return ApiRequest<List<AllEventData>>(RequestType.get, "user/allEvent")
      ..queryParams = map
      ..responseParser = (value) => (value as List).map((e) => AllEventData.fromJson(e)).toList();
  }

  ApiRequest<List<AllEventData>> getRandomEventAllList(
      {double? latitude, double? longitude, double range = 50, int pageNumber = 0, String startDate = "", String endDate = "", String search = "", String lastId = "",bool isMap=false}) {
    var map = HashMap<String, dynamic>();
    map["lat"] = latitude;
    map["long"] = longitude;
    map["range"] = range;
    map["pageNumber"] = pageNumber;
    if(isMap) map["isMap"] = 1;
    if (search.isNotEmpty) {
      map["search"] = search;
    }
    if (startDate.isNotEmpty) {
      map["startDate"] = startDate;
      map["endDate"] = endDate;
    }
    return ApiRequest<List<AllEventData>>(RequestType.get, "user/event/random/list")
      ..queryParams = map
      ..responseParser = (value) => (value as List).map((e) => AllEventData.fromJson(e)).toList();
  }

  ApiRequest<dynamic> cancelEvent({String? id, required CancelReasonRequest cancelReasonRequest}) {
    return ApiRequest<dynamic>(RequestType.put, "user/event/cancel/$id")
      ..data = (cancelReasonRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<EventModel> updateEvent({required CreateEventRequest createEventRequest, required String? id}) {
    return ApiRequest<EventModel>(RequestType.put, "user/event/$id")
      ..data = (createEventRequest.toJson())
      ..responseParser = (value) => EventModel.fromJson(value);
  }

  ApiRequest<dynamic> peopleInviteEvent({required InvitationRequest invitationRequest}) {
    return ApiRequest(RequestType.post, "user/event/invitation")
      ..data = (invitationRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<EventModel> getEventDetails({String? id}) {
   // Log.debug("eventId = ${id}");
    return ApiRequest<EventModel>(RequestType.get, "user/event/details/$id")
      //..headers = {"env": "test"}
      ..responseParser = (value) => EventModel.fromJson(value);
  }

  ApiRequest<List<EventLinkAndFollowData>> getEventLinkList({required String eventId}) {
    return ApiRequest<List<EventLinkAndFollowData>>(RequestType.get, "user/event/link/list")
      ..queryParams = {"eventId": eventId}
      ..responseParser = (value) => (value as List).map((e) => EventLinkAndFollowData.fromJson(e)).toList();
  }

  ApiRequest<List<EventLinkAndFollowData>> getEventFollowingList({required String eventId}) {
    return ApiRequest<List<EventLinkAndFollowData>>(RequestType.get, "user/event/followers/list")
      ..queryParams = {"eventId": eventId}
      ..responseParser = (value) => (value as List).map((e) => EventLinkAndFollowData.fromJson(e)).toList();
  }

  ApiRequest<List<EventLinkAndFollowData>> getBusinessEventFollowingList({required String eventId,required String businessId}) {
    return ApiRequest<List<EventLinkAndFollowData>>(RequestType.get, "user/business/event/followers/list")
      ..queryParams = {"eventId": eventId,"businessId":businessId}
      ..responseParser = (value) => (value as List).map((e) => EventLinkAndFollowData.fromJson(e)).toList();
  }

  // ApiRequest<dynamic> inviteAndInvitedList({required InvitationRequest invitationRequest}) {
  ApiRequest<dynamic> inviteAndInvitedList({
    required String eventId,
    required String invitedUserId,
    String? businessId,
  }) {
    var map = HashMap<String, dynamic>();
    map["eventId"] = eventId;
    map["invitedUserId"] = invitedUserId;
    if ((businessId ?? "").isNotEmpty) {
      map["businessId"] = businessId;
    }
    return ApiRequest<dynamic>(RequestType.post, "user/event/invitation")
      // ..data = (invitationRequest.toJson())
      ..data = map
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> inviteAndInvitedAllList({
    required String eventId,
    String? businessId,
    required List<String> invitedUserId,
  }) {
    var map = HashMap<String, dynamic>();
    map["eventId"] = eventId;
    map["invitedUserId"] = invitedUserId;
    if ((businessId ?? "").isNotEmpty) {
      map["businessId"] = businessId;
    }

    return ApiRequest<dynamic>(RequestType.post, "user/event/multiple/invitation")
      ..data = map
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> eventJoin({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "user/event/join")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> interestedToRsvp({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "user/event/interstedToRsvp")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<List<EventMemberList>> eventMemberList({required String eventId}) {
    return ApiRequest<List<EventMemberList>>(RequestType.get, "user/event/member/list")
      ..queryParams = {"eventId": eventId}
      ..responseParser = (value) => (value as List).map((e) => EventMemberList.fromJson(e)).toList();
  }

  ApiRequest<EventInviteDetail> eventInviteDetail({required String eventId}) {
    return ApiRequest<EventInviteDetail>(RequestType.get, "user/event/invitation/details")
      ..queryParams = {"eventId": eventId}
      ..responseParser = (value) => EventInviteDetail.fromJson(value);
  }

  ApiRequest<dynamic> eventCheckIn({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "user/event/checkIn")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<List<EventInvitedUser>> getEventInvitedList({required String eventId}) {
    return ApiRequest<List<EventInvitedUser>>(RequestType.get, "user/event/invitation/list")
      ..queryParams = ({"eventId": eventId})
      ..responseParser = (value) => (value as List).map((e) => EventInvitedUser.fromJson(e)).toList();
  }

  ApiRequest<MessageResponse> acceptAndRejectEventRequest({required String id, required AcceptAndRejectRequest acceptAndRejectRequest}) {
    return ApiRequest<MessageResponse>(RequestType.put, "user/event/accepted/$id")
      // ..headers = {"env": "test"}
      ..data = acceptAndRejectRequest.toJson()
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<List<EventInvitedUser>> getEventRequestList() {
    return ApiRequest<List<EventInvitedUser>>(RequestType.get, "user/event/invitation/request/list")
      ..responseParser = (value) => (value as List).map((e) => EventInvitedUser.fromJson(e)).toList();
  }
}
