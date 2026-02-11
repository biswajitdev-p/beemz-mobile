import 'package:data/data.dart';
import 'package:dio/src/dio.dart';
import 'package:helpers/helpers.dart';
import 'package:injectable/injectable.dart';
import 'package:network/network.dart';

@lazySingleton
class EventListRepository extends BaseRepository {
  // EventListRepository({
  //   required super.dio,
  // });

  final EventService _service = EventService();

  EventListRepository({required Dio dio}) : super(dio: dio);

  Stream<DataEvent<EventModel>> updateEvent({required String id, required CreateEventRequest createEventRequest}) async* {
    yield* processApi(_service.updateEvent(createEventRequest: createEventRequest, id: id));
  }

  Stream<DataEvent<dynamic>> peopleInviteEvent({required InvitationRequest invitationRequest}) async* {
    yield* processApi(_service.peopleInviteEvent(invitationRequest: invitationRequest));
  }

  Stream<DataEvent<EventModel>> eventDetails({required String id}) async* {
   // Log.debug("");
    yield* processApi(_service.getEventDetails(id: id));
  }

  Stream<DataEvent<List<EventModel>>> getUpcomingAndPostedEventList({required String status}) async* {
    yield* processApi(_service.getUpcomingAndPostedEventList(status: status));
  }

  Stream<DataEvent<List<AllEventData>>> getEventList({
    required double latitude,
    required double longitude,
    required double range,
    String startDate = "",
    String endDate = "",
    String search = "",
    String lastId = "",
    bool isMap=false,
  }) async* {
    yield* processApi(_service.getEventList(
      latitude: latitude,
      longitude: longitude,
      range: range,
      startDate: startDate,
      endDate: endDate,
      search: search,
      lastId: lastId,
        isMap:isMap
    ));
  }

  Stream<DataEvent<List<AllEventData>>> getRandomEventAllList({
    required double latitude,
    required double longitude,
    required double range,
    required int pageNumber,
    String startDate = "",
    String endDate = "",
    String search = "",
    bool isMap=false,
  }) async* {
    yield* processApi(_service.getRandomEventAllList(
      latitude: latitude,
      longitude: longitude,
      range: range,
      startDate: startDate,
      endDate: endDate,
      search: search,
        pageNumber: pageNumber,
        isMap:isMap
    ));
  }

  Stream<DataEvent<List<EventModel>>> getMyEventList({required String id}) async* {
    yield* processApi(_service.getMyEventList(id: id));
  }

  Stream<DataEvent<EventModel>> createEventPost({required CreateEventRequest createEventRequest}) async* {
    yield* processApi(_service.createEventRequest(createEventRequest: createEventRequest));
  }

  Stream<DataEvent<dynamic>> cancelEvent({required String id, required CancelReasonRequest cancelReasonRequest}) async* {
    yield* processApi(_service.cancelEvent(id: id, cancelReasonRequest: cancelReasonRequest));
  }

  Stream<DataEvent<List<EventLinkAndFollowData>>> getEventLinkList({required String eventId}) async* {
    yield* processApi(_service.getEventLinkList(eventId: eventId), fromCache: false);
  }

  Stream<DataEvent<List<EventLinkAndFollowData>>> getEventFollowingList({required String eventId}) async* {
    yield* processApi(_service.getEventFollowingList(eventId: eventId), fromCache: false);
  }

  Stream<DataEvent<List<EventLinkAndFollowData>>> getBusinessEventFollowingList({required String eventId,required String businessId}) async* {
    yield* processApi(_service.getBusinessEventFollowingList(eventId: eventId,businessId:businessId), fromCache: false);
  }

  Stream<DataEvent<dynamic>> inviteAndInvitedList({
    required String eventId,
    required String invitedUserId,
    String? businessId,
  }) async* {
    // yield* processApi(_service.inviteAndInvitedList(invitationRequest: InvitationRequest(eventId: eventId, invitedUserId: invitedUserId,businessId: businessId)));
    yield* processApi(_service.inviteAndInvitedList(eventId: eventId, invitedUserId: invitedUserId, businessId: businessId));
  }

  Stream<DataEvent<dynamic>> inviteAndInvitedAllList({
    required String eventId,
    String? businessId,
    required List<String> invitedUserId,
  }) async* {
    yield* processApi(_service.inviteAndInvitedAllList(eventId: eventId, invitedUserId: invitedUserId, businessId: businessId));
  }

  Stream<DataEvent<dynamic>> eventJoin({required Map<String, dynamic> data}) async* {
    yield* processApi(_service.eventJoin(data: data), fromCache: false);
  }

  Stream<DataEvent<dynamic>> interestedToRsvp({required Map<String, dynamic> data}) async* {
    yield* processApi(_service.interestedToRsvp(data: data), fromCache: false);
  }

  Stream<DataEvent<List<EventMemberList>>> eventMemberList({required String eventId}) async* {
    yield* processApi(_service.eventMemberList(eventId: eventId), fromCache: false);
  }

  Stream<DataEvent<EventInviteDetail>> eventInviteDetail({required String eventId}) async* {
    yield* processApi(_service.eventInviteDetail(eventId: eventId), fromCache: false);
  }

  Stream<DataEvent<dynamic>> eventCheckIn({required Map<String, dynamic> data}) async* {
    yield* processApi(_service.eventCheckIn(data: data), fromCache: false);
  }

  Stream<DataEvent<List<EventInvitedUser>>> getEventInvitedList({required String eventId}) async* {
    yield* processApi(
      _service.getEventInvitedList(eventId: eventId),
    );
  }

  Stream<DataEvent<MessageResponse>> acceptAndRejectEventRequest({required String id, required AcceptAndRejectRequest acceptAndRejectRequest}) async* {
    yield* processApi(
      _service.acceptAndRejectEventRequest(id: id, acceptAndRejectRequest: acceptAndRejectRequest),
    );
  }

  Stream<DataEvent<List<EventInvitedUser>>> getEventRequestList() async* {
    yield* processApi(
      _service.getEventRequestList(),
    );
  }
}
