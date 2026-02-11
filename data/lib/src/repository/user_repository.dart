import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart' as mime;
import 'package:network/network.dart';

@lazySingleton
class UserRepository extends BaseRepository {
  final UserService _service = UserService();

  UserRepository({required Dio dio}) : super(dio: dio);

  // UserRepository({required super.dio});

  Stream<DataEvent<User>> getProfile() async* {
    yield* processApi(_service.getProfile());
  }

  Stream<DataEvent<dynamic>> userUpdate({
    required String firstname,
    required String image,
    String? imagePath,
  }) async* {
    String? profilePic;
    if (imagePath != null) {
      var mimeType = mime.lookupMimeType(imagePath);
      var imageFile = await MultipartFile.fromFile(
        imagePath,
        filename: imagePath
            .split("/")
            .last,
        contentType: mimeType == null ? null : MediaType.parse(mimeType),
      );
      await for (var event in processApi(_service.imageUpload(imageFile))) {
        if (event is SuccessEvent<dynamic>) {
          profilePic = event.data as String;
          break;
        } else if (event is FailureEvent<dynamic>) {
          yield event;
          return;
        } else {
          yield event;
        }
      }
    }
    final data = UserUpdateReq(firstName: firstname, image: profilePic ?? image);
    yield* processApi(_service.userUpdate(data));
  }

  Stream<DataEvent<dynamic>> locationUpdate({
    required String country,
  }) async* {
    final data = LocationUpdateReq(country: country);
    yield* processApi(_service.locationUpdate(data));
  }

  Stream<DataEvent<List<MyActivity>>> getMyActivity() async* {
    yield* processApi(_service.getMyActivity());
  }

  Stream<DataEvent<List<MyActivity>>> getUserActivity(String? id) async* {
    yield* processApi(_service.getUserActivity(id));
  }

  Stream<DataEvent<dynamic>> trackUser(String? id) async* {
    yield* processApi(_service.trackUser(id));
  }

  Stream<DataEvent<List<TrackUser>>> trackRequest() async* {
    yield* processApi(_service.trackRequest());
  }

  Stream<DataEvent<List<TrackUser>>> trackHistory() async* {
    yield* processApi(_service.trackHistory());
  }

  Stream<DataEvent<dynamic>> acceptReject({required String id, required int status}) async* {
    final data = AcceptRejectReq(status: status);
    yield* processApi(_service.trackUserApprove(id, data));
  }

  Stream<DataEvent<dynamic>> traceUserRequest({required String id, required int status}) async* {
    final data = TraceUserRequest(status: status);
    yield* processApi(_service.trackUserRequest(id, data));
  }

  Stream<DataEvent<List<SearchUser>>> searchUser({required String search, String? skipIds}) async* {
    yield* processApi(_service.searchUser(search: search, skipIds: skipIds));
  }

  Stream<DataEvent<dynamic>> employeeAvailable({
    required int available,
    required String reason,
    required String startDate,
    required String endDate,
    required String id,
    required String businessId,
    required String designation,
    required String businessBranch,
    required int authorizedSwitch,
    required String startTime,
    required String endTime,
    required List<String> days,
    int type = 0,
  }) async* {
    final data = ActivityRequest(
        available: available,
        reason: reason,
        startDate: startDate,
        endDate: endDate,
        businessBranch: businessBranch,
        designation: designation,
        authorized: authorizedSwitch,
        workHours: WorkHour(startTime: startTime, endTime: endTime),
        days: days);
    yield* processApi(_service.employeeAvailable(activityRequest: data, id: id, businessId: businessId, type: type));
  }

  Stream<DataEvent<List<GlobalUser>>> searchGlobalUser({String? name, required String skipId, required double lat, required double long}) async* {
    
    yield* processApi(_service.searchGlobalUser(name: name, skipId: skipId, lat: lat, long: long));
  }

  /*Stream<DataEvent<dynamic>> eventDetails({required String id}) async* {
    yield* processApi(_service.getEventDetails(id: id));
  }*/

  Stream<DataEvent<dynamic>> deleteTraceUser({required String id}) async* {
    yield* processApi(_service.deleteTraceUser(id: id));
  }

  Stream<DataEvent<List<GroupMembers>>> getGroup({required LocationDataReq locationDataReq}) async* {
    yield* processApi(_service.getGroup(locationDataReq: locationDataReq));
  }

  Stream<DataEvent<Notifications>> notificationList({required Map<String, dynamic> data}) async* {
    yield* processApi(_service.notificationList(data), fromCache: false);
  }

  Stream<DataEvent<dynamic>> readNotification({required String id}) async* {
    yield* processApi(_service.readNotification(id: id), fromCache: false);
  }

  Stream<DataEvent<dynamic>> readAllNotification() async* {
    yield* processApi(_service.readAllNotification(), fromCache: false);
  }

  Stream<DataEvent<dynamic>> readAllNotificationByType(String types) async* {
    yield* processApi(_service.readAllNotificationByType(data: {"type": types}), fromCache: false);
  }

  Stream<DataEvent<List<NotificationCountData>>> typeWiseCount() async* {
    yield* processApi(_service.typeWiseCount(), fromCache: false);
  }

  Stream<DataEvent<dynamic>> reportAndIssue({required Map<String, dynamic> data}) async* {
    yield* processApi(_service.reportAndIssue(data: data), fromCache: false);
  }

  Stream<DataEvent<List<ReportSubjectData>>> reportAndIssueSubjectType({required String type}) async* {
    yield* processApi(_service.reportAndIssueSubjectType(type: type), fromCache: false);
  }

/*  Stream<DataEvent<List<ReportSubjectData>>> reportAndIssueSubjectType({required String type}) async* {
    yield* processApi(_service.reportAndIssueSubjectType(type: type), fromCache: false);
  }*/

  Stream<DataEvent<GetTrustData>> getTrustList() async* {
    yield* processApi(_service.getTrustList());
  }

  Stream<DataEvent<dynamic>> sendSelfieVerificationStatus({required int status}) async* {
    yield* processApi(_service.sendSelfieVerificationStatus(status: status));
  }

  Stream<DataEvent<dynamic>> getTempAddress() async* {
    yield* processApi(_service.getTempAddress());
  }

  Stream<DataEvent<dynamic>> setBannerAndProfile({required SetBannerAndProfileRequest setBannerAndProfileRequest}) async* {
    yield* processApi(_service.setBannerAndProfile(setBannerAndProfileRequest: setBannerAndProfileRequest));
  }

  Stream<DataEvent<List<EventModel>>> getEventList({required String id}) async* {
    yield* processApi(_service.getEventList(id: id));
  }

  Stream<DataEvent<List<EventModel>>> getUserBusinessEventList({String? userId, String? businessId}) async* {
    yield* processApi(_service.getUserBusinessEventList(userId: userId,businessId: businessId));
  }

  Stream<DataEvent<dynamic>> clearNotification() async* {
    yield* processApi(_service.clearNotification());
  }

  Stream<DataEvent<dynamic>> employeeUnavailability({required Map<String,
      dynamic> data, required int type}) async* {
    yield* processApi(
        _service.employeeUnavailability(
            data: data, type: type));
  }

  Stream<DataEvent<dynamic>> employeeLeaveCancel({required Map<String,
      dynamic> data, required String id}) async* {
    yield* processApi(
        _service.employeeLeaveCancel(
            data: data, id: id));
  }

  Stream<DataEvent<List<EmployeeLeavesList>>> getEmployeeLeaveList() async* {
    yield* processApi(_service.getEmployeeLeaveList());
  }

  Stream<DataEvent<List<EmployeeLeavesList>>> getBusinessEmployeeLeaveList(
      String businessId,{String employeeId = ""}) async* {
    yield* processApi(_service.getBusinessEmployeeLeaveList(businessId,employeeId: employeeId));
  }

  Stream<DataEvent<dynamic>> employeeAcceptRejectLeave(
      {required String id, required String employeeId, required Map<String, dynamic> data}) async* {
    yield* processApi(
        _service.employeeAcceptRejectLeave(id: id, employeeId: employeeId,data: data));
  }



/*  Stream<DataEvent<dynamic>> uploadMultipleImage({required List<String> listImagePath}) async* {

    List<MultipartFile> listPart = [];

    for (var path in listImagePath)  {

      var mimeType = mime.lookupMimeType(path);
      var part = await MultipartFile.fromFile(
        path,
        filename: path.replaceAll(" ", "_").split("/").last,
        contentType: mimeType == null ? null : MediaType.parse(mimeType),
      );

      listPart.add(part);
    }
    yield* processApi(_service.uploadMultipleImage(file: listPart));
  }*/
}
