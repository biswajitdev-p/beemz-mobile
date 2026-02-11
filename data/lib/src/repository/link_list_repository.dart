import 'package:data/data.dart';
import 'package:dio/src/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:network/network.dart';

@lazySingleton
class LinkListRepository extends BaseRepository {


  final LinkListService _service = LinkListService();

  LinkListRepository({required Dio dio}) : super(dio: dio);

  Stream<DataEvent<dynamic>> linkedUser({required String userId}) async* {
    yield* processApi(_service.linkedUser(userId));
  }

  Stream<DataEvent<dynamic>> unLinkedUser({required String userId}) async* {
    yield* processApi(_service.unLinkedUser(userId));
  }

  Stream<DataEvent<dynamic>> unLinkedListUsers({required List<UnLinkUserData> unlinkList}) async* {
    yield* processApi(_service.unLinkedListUsers(unlinkList));
  }

  Stream<DataEvent<dynamic>> unLinkedListBusinessUsers({required List<UnLinkUserData> unlinkList}) async* {
    yield* processApi(_service.unLinkedListBusinessUsers(unlinkList));
  }

  Stream<DataEvent<dynamic>> businessUserUnLinkedUser({required String userId,required String businessId}) async* {
    yield* processApi(_service.businessUserUnLinked(userId:userId,businessId: businessId));
  }

  Stream<DataEvent<dynamic>> linkedBusiness({required String businessId}) async* {
    yield* processApi(_service.linkedBusiness(businessId));
  }

  Stream<DataEvent<List<SyncContactDataResponse>>> syncContacts(
      {required List<PostContact> contactList,List<PostContact>? emailList, String? businessId}) async* {
    var data = SyncContactRequest(contacts: contactList, businessId: businessId,emails: emailList ?? []);
    yield* processApi(_service.syncContacts(data));
  }

  Stream<DataEvent<dynamic>> getFriendsList() async* {
    yield* processApi(_service.getFriendsList());
  }

  Stream<DataEvent<List<RequestDataResponse>>> getRequestList() async* {
    yield* processApi(_service.getRequestList());
  }

  Stream<DataEvent<List<RequestDataResponse>>> getBusinessRequestList({required String id}) async* {
    yield* processApi(_service.getBusinessRequestList(id: id));
  }

  Stream<DataEvent<dynamic>> acceptRequest({required String userId}) async* {
    yield* processApi(_service.acceptRequest(userId));
  }

  Stream<DataEvent<dynamic>> deleteRequest({required String userId}) async* {
    yield* processApi(_service.deleteRequest(userId));
  }

  Stream<DataEvent<List<LinkedListResponse>>> getLinkedList(String userId) async* {
    yield* processApi(_service.getLinkedList(userId));
  }

  Stream<DataEvent<List<LinkedListResponse>>> getBusinessLinkedList(String userId) async* {
    yield* processApi(_service.getBusinessLinkedList(userId));
  }
}
