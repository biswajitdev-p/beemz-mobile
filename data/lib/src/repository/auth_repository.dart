import 'dart:io';

import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart' as mime;
import 'package:network/network.dart';

@lazySingleton
class AuthRepository extends BaseRepository {
  final AuthService _service = AuthService();

  AuthRepository({required Dio dio}) : super(dio: dio);

  // AuthRepository({required super.dio});

  int get _deviceType {
    if (Platform.isAndroid) {
      return 1;
    } else if (Platform.isIOS) {
      return 2;
    } else {
      throw UnsupportedError("Unsupported Platform");
    }
  }

  Stream<DataEvent<LoginResponse>> userLogin(LoginRequest loginRequest) async* {
    yield* processApi(_service.userLogin(loginRequest));
  }

  Stream<DataEvent<dynamic>> guestLogin(
      GuestLoginRequest guestLoginRequest) async* {
    yield* processApi(_service.guestLogin(guestLoginRequest));
  }

  Stream<DataEvent<dynamic>> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async* {
    yield* processApi(_service.forgotPassword(forgotPasswordRequest));
  }

  Stream<DataEvent<LoginResponse>> userRegister(
      RegisterRequest registerRequest) async* {
    yield* processApi(_service.userRegister(registerRequest));
  }

  Stream<DataEvent<VerifyOtpResponse>> verifyOtp(
      VerifyOtpReq verifyOtpReq) async* {
    yield* processApi(_service.verifyOtp(verifyOtpReq));
  }

  Stream<DataEvent<LoginResponse>> signupVerifyOTP(
      VerifyOtpReq verifyOtpReq) async* {
    yield* processApi(_service.signupVerifyOTP(verifyOtpReq));
  }

  Stream<DataEvent<dynamic>> getOtp(GetOtpReq getOtpReq) async* {
    yield* processApi(_service.getOtp(getOtpReq));
  }

  Stream<DataEvent<dynamic>> resendOtp(GetOtpReq getOtpReq) async* {
    yield* processApi(_service.resendOtp(getOtpReq));
  }

  Stream<DataEvent<dynamic>> changePassword(
      ChangePasswordReq changePasswordReq) async* {
    yield* processApi(_service.changePassword(changePasswordReq));
  }

  Stream<DataEvent<UserData>> getUserProfile() async* {
    yield* processApi(_service.getUserProfile());
  }

  Stream<DataEvent<dynamic>> saveOrCreateBusiness(
      SaveOrCreateBusiness saveOrCreateBusiness) async* {
    yield* processApi(_service.saveOrCreateBusiness(saveOrCreateBusiness));
  }

  Stream<DataEvent<UploadFileResponse>> imageUpload(
      {required String imagePath, required int type}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
   // print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadImage(file, type));
  }

  Stream<DataEvent<PhotosVideoData>> uploadCoverImage(
      {required String imagePath,
      required int type,
      int photosPermission = -2,
      int isImage = 0}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
    //print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadCoverImage(file, type,
        photosPermission: photosPermission, isImage: isImage));
  }

  Stream<DataEvent<dynamic>> deletePostImage(
      {String? imageName, required int isImage}) async* {
    yield* processApi(_service.deletePostImage(
        DeleteMultiPleImage(imageName: imageName ?? "", isImage: isImage)));
  }

  Stream<DataEvent<dynamic>> updateUserPhotos(
      {required String imagePath,
      required int photosPermission,
      required int isImage}) async* {
    yield* processApi(_service.updateUserPhotos(
        isImage: isImage,
        photosPermission: photosPermission,
        image: imagePath));
  }

  Stream<DataEvent<dynamic>> updateBusinessPhotos(
      {required String imagePath,
      required int photosPermission,
      required int isImage}) async* {
    yield* processApi(_service.updateBusinessPhotos(
        isImage: isImage,
        photosPermission: photosPermission,
        image: imagePath));
  }

  Stream<DataEvent<dynamic>> removeBusinessPhotos(
      {String? imageName, required int isImage}) async* {
    yield* processApi(_service.removeBusinessPhotos(
        DeleteMultiPleImage(imageName: imageName ?? "", isImage: isImage)));
  }

  Stream<DataEvent<ImageResponse>> uploadImageForBusiness(
      {required String imagePath}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
   // print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadImageForBusiness(file));
  }

  Stream<DataEvent<PhotosVideoData>> uploadProfileOrPhotosForBusiness(
      {required String imagePath,
      required int type,
      required String businessId,
      int photosPermission = -2,
      int isImage = 0}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
   // print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadProfileOrPhotosForBusiness(
        file: file,
        type: type,
        businessId: businessId,
        photosPermission: photosPermission,
        isImage: isImage));
  }

  Stream<DataEvent<dynamic>> setBannerAndProfileForBusiness(
      {required SetBannerAndProfileRequest setBannerAndProfileRequest}) async* {
    yield* processApi(_service.setBannerAndProfileForBusiness(
        setBannerAndProfileRequest: setBannerAndProfileRequest));
  }

  Stream<DataEvent<FileResponse>> fileUpload(
      {required String imagePath}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.fileUpload(file));
  }

  Stream<DataEvent<VerifySelfieResponse>> uploadSelfie(
      {required String imagePath, required Uint8List bytes}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
    //print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      imagePath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    /* var file = MultipartFile.fromBytes(
      bytes,
        contentType: MediaType(
          'application',
          'octet-stream',
        ),
    );*/
    yield* processApi(_service.uploadSelfie(file));
  }

  Stream<DataEvent<dynamic>> uploadSelfieV2(
      {required String imagePath, required int status}) async* {
    yield* processApi(_service.uploadSelfieV2(imagePath, status));
  }

  Stream<DataEvent<dynamic>> profileSetting(
      {required Permissions profileSettingRequest}) async* {
    yield* processApi(_service.profileSetting(profileSettingRequest));
  }

  Stream<DataEvent<MessageResponse>> profileReference(
      {required List<ReferenceRequest> profileSettingRequest}) async* {
    yield* processApi(_service.profileReference(profileSettingRequest));
  }

  Stream<DataEvent<MessageResponse>> profileDocument(
      {required Document documentRequest}) async* {
    yield* processApi(_service.profileDocument(documentRequest));
  }

  Stream<DataEvent<dynamic>> sendParentIdData(
      {required ParentIdDataRequest parentIdDataRequest}) async* {
    yield* processApi(_service.sendParentIdData(parentIdDataRequest));
  }

  Stream<DataEvent<dynamic>> getOtpForIdVerification(
      {required GetIdOtpRequest getIdOtpRequest}) async* {
    yield* processApi(_service.getOtpForIdVerification(getIdOtpRequest));
  }

  Stream<DataEvent<dynamic>> verifyOtpForIdVerification(
      {required String otp,
      required Map<dynamic, dynamic> userName,
      required int choice}) async* {
    yield* processApi(
        _service.verifyOtpForIdVerification(otp, userName, choice));
  }

  Stream<DataEvent<dynamic>> businessDocument(
      {required Document documentRequest, required String id}) async* {
    yield* processApi(_service.businessDocument(documentRequest, id));
  }

  Stream<DataEvent<dynamic>> completeProfile(
      {required CompleteProfileRequest profileRequest}) async* {
    yield* processApi(_service.completeProfile(profileRequest));
  }

  Stream<DataEvent<dynamic>> businessPermission(
      {required Permissions permissions, required String id}) async* {
    yield* processApi(_service.businessPermission(permissions, id));
  }

  Stream<DataEvent<dynamic>> businessPermissionV2(
      {required Permissions permissions, required String id}) async* {
    yield* processApi(_service.businessPermissionV2(permissions, id));
  }

  Stream<DataEvent<dynamic>> businessReference(
      {required List<ReferenceRequest> list, required String id}) async* {
    yield* processApi(_service.businessReference(list, id));
  }

  Stream<DataEvent<List<BusinessListModel>>> getListBusiness() async* {
    yield* processApi(_service.getListBusiness());
  }

  Stream<DataEvent<BusinessData>> getBusinessProfile(
      {required String id}) async* {
    yield* processApi(_service.getBusinessProfile(id));
  }

  Stream<DataEvent<dynamic>> postAdvertisement(
      {required Advertisement advertisement, required String id}) async* {
    yield* processApi(_service.postAdvertisement(advertisement, id));
  }

  Stream<DataEvent<VideoResponse>> uploadVideoForBusiness(
      {required String videoPath}) async* {
    var mimeType = mime.lookupMimeType(videoPath);
   // print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      videoPath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadVideoForBusiness(file));
  }

  Stream<DataEvent<AudioResponse>> uploadAudioForBusiness(
      {required String audioPath}) async* {
    var mimeType = mime.lookupMimeType(audioPath);
   // print("mimeType ==>> $mimeType");
    var file = await MultipartFile.fromFile(
      audioPath,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.uploadAudioForBusiness(file));
  }

  Stream<DataEvent<dynamic>> updateBusiness(
      SaveOrCreateBusiness saveOrCreateBusiness, String id) async* {
    yield* processApi(_service.updateBusiness(saveOrCreateBusiness, id));
  }

  Stream<DataEvent<BusinessAddress>> addBusinessAddress(
      AddBusinessAddress addBusinessAddress, String id) async* {
    yield* processApi(_service.addBusinessAddress(addBusinessAddress, id));
  }

  Stream<DataEvent<BusinessAddress>> addBusinessAddressV2(
      AddBusinessAddress addBusinessAddress, String id) async* {
    yield* processApi(_service.addBusinessAddressV2(addBusinessAddress, id));
  }

  Stream<DataEvent<List<BusinessAddress>>> getAllBusinessAddresses(
      {required String id, SearchParam? searchParam}) async* {
    yield* processApi(
        _service.getAllBusinessAddresses(id: id, searchParam: searchParam));
  }

  Stream<DataEvent<dynamic>> changePrimaryAddress(
      {required String businessId, required String addressId}) async* {
    yield* processApi(_service.changePrimaryAddress(
        businessId: businessId, addressId: addressId));
  }

  Stream<DataEvent<MessageResponse>> deleteBusinessAddress(
      String id, String addressId) async* {
    yield* processApi(_service.deleteBusinessAddress(id, addressId));
  }

  Stream<DataEvent<List<UserReferenceRequest>>> getUserReferenceList() async* {
    yield* processApi(_service.getUserReferenceList());
  }

  Stream<DataEvent<List<ParentGuardianData>>>
      getParentGuardianRequestList() async* {
    yield* processApi(_service.getParentGuardianRequestList());
  }

  Stream<DataEvent<dynamic>> acceptRejectParentGuardianRequest(
      {required String userId, required int status}) async* {
    yield* processApi(_service.acceptRejectParentGuardianRequest(
        userId: userId, status: status));
  }

  Stream<DataEvent<MessageResponse>> acceptUserReferenceRequest(
      String id) async* {
    yield* processApi(_service.acceptUserReferenceRequest(id));
  }

  Stream<DataEvent<MessageResponse>> rejectUserReferenceRequest(
      String id) async* {
    yield* processApi(_service.rejectUserReferenceRequest(id));
  }

  Stream<DataEvent<List<MainCategory>>> getAllCategoryList() async* {
    print("i am in getAllCategoryListgetAllCategoryListgetAllCategoryListgetAllCategoryListgetAllCategoryListgetAllCategoryList api");
    yield* processApi(_service.getAllCategoryList());
  }

  Stream<DataEvent<OtherUserDataResponse>> getOtherUserProfile(
      String userId) async* {
    yield* processApi(_service.getOtherUserProfile(userId));
  }

  Stream<DataEvent<List<LocationUserData>>> getUserListFromLocation(
      LocationDataReq locationData) async* {
    yield* processApi(_service.getUserListFromLocation(locationData));
  }

  Stream<DataEvent<List<SubjectCategoryData>>> getSubjectList() async* {
    yield* processApi(_service.getSubjectList());
  } 
  Stream<DataEvent<List<BusinessSubjectCategoryData>>> getBusinesssubjectcategorylist() async* {
    yield* processApi(_service.getBusinesssubjectcategorylist());
  }

  Stream<DataEvent<List<LocationBusinessData>>> getBusinessListFromLocation(
      LocationDataReq locationData) async* {
    yield* processApi(_service.getBusinessListFromLocation(locationData));
  }

  Stream<DataEvent<List<UserSuggestionModel>>> getBusinessUserSuggestionList(
      String id) async* {
    yield* processApi(_service.getBusinessUserSuggestionList(id));
  }

  Stream<DataEvent<dynamic>> addEmployee(
      AddEmployeeRequest addEmployeeRequest, String id) async* {
    yield* processApi(_service.addEmployee(addEmployeeRequest, id));
  }

  Stream<DataEvent<List<AddEmployeeResponse>>> employeeList(String id,
      [String? addressId]) async* {
    yield* processApi(
        _service.employeeList(id: id, addressId: addressId ?? ""));
  }

  Stream<DataEvent<dynamic>> deleteEmployee(
      {required String employeeId, required String businessId}) async* {
    yield* processApi(_service.deleteEmployee(
        employeeId: employeeId, businessId: businessId));
  }

  Stream<DataEvent<dynamic>> authorisedEmployee(
      {required String employeeId, required String businessId}) async* {
    yield* processApi(_service.authorisedEmployee(
        employeeId: employeeId, businessId: businessId));
  }

  Stream<DataEvent<dynamic>> locationInterval(
      LocationIntervalRequest locationIntervalRequest) async* {
    yield* processApi(_service.locationInterval(locationIntervalRequest));
  }

  Stream<DataEvent<dynamic>> liveLocationInterval(
      LocationIntervalRequest locationIntervalRequest) async* {
    yield* processApi(_service.liveLocationInterval(locationIntervalRequest));
  }

  Stream<DataEvent<List<EmployeeHomeData>>> businessEmployee(
      String businessId) async* {
    yield* processApi(_service.businessEmployee(businessId));
  }

  Stream<DataEvent<List<SocialsData>>> getFeedBackList(
      {String? userId}) async* {
    yield* processApi(_service.getFeedBackList(userId ?? ""));
  }

  Stream<DataEvent<List<SocialsData>>> userBusinessPost(
      {String? userId, String? businessId}) async* {
    yield* processApi(_service.userBusinessPost(
        userId: userId ?? "", businessId: businessId));
  }

  Stream<DataEvent<OtherBusinessDataResponse>> getOtherBusinessProfile(
      String businessId, String addressId) async* {
    yield* processApi(_service.getOtherBusinessProfile(businessId, addressId));
  }

  Stream<DataEvent<LimitationData>> getConfigurable() async* {
    yield* processApi<LimitationData>(_service.getConfigurable());
  }

  Stream<DataEvent<dynamic>> userLogOut() async* {
    yield* processApi(_service.userLogOut());
  }

  Stream<DataEvent<dynamic>> businessLogOut() async* {
    yield* processApi(_service.businessLogOut());
  }

  Stream<DataEvent<dynamic>> inactiveAccount(
      InactiveRequest inactiveRequest) async* {
    yield* processApi(_service.inactiveAccount(inactiveRequest));
  }

  Stream<DataEvent<List<UserReferenceRequest>>> getAllReferenceList() async* {
    yield* processApi(_service.getAllReferenceList());
  }

  Stream<DataEvent<dynamic>> sendReferenceRequest(
      {required String userId}) async* {
    yield* processApi(_service.sendReferenceRequest(userId));
  }

  Stream<DataEvent<dynamic>> updatePushToken(
      {required String pushToken}) async* {
    yield* processApi(_service.updatePushToken(pushToken));
  }

  Stream<DataEvent<dynamic>> deleteReference({required String userId}) async* {
    yield* processApi(_service.deleteReference(userId));
  }

  Stream<DataEvent<Map<String, dynamic>>> getCountryDataList() async* {
    yield* processApi(_service.getCountryDataList());
  }

  Stream<DataEvent<HomeAddressResponse>> submitHomeAddress(
      HomeAddressRequest homeAddressRequest) async* {
    yield* processApi(_service.submitHomeAddress(homeAddressRequest));
  }

  Stream<DataEvent<UploadFileResponse>> verifySelfie(
      {required SelfieVerifyRequest verifySelfie}) async* {
    yield* processApi(_service.verifySelfie(verifySelfie));
  }

  Stream<DataEvent<List<EmployeeRequest>>> getEmployeeRequestList() async* {
    yield* processApi(_service.getEmployeeRequestList());
  }

  Stream<DataEvent<dynamic>> employeeRequestAccept(
      {required String id, required int status, String? rejectReason}) async* {
    yield* processApi(_service.employeeRequestAccept(
        id: id, status: status, rejectReason: rejectReason));
  }

  Stream<DataEvent<dynamic>> employeeUnavailableRequestAcceptReject(
      {required String requestId,
      required String employeeId,
      required int status}) async* {
    yield* processApi(_service.employeeUnavailableRequestAcceptReject(
        requestId: requestId, status: status, employeeId: employeeId));
  }

  Stream<DataEvent<dynamic>> updateBusinessAddress(
      {required UpdateBusinessAddress updateBusinessAddress,
      required String id}) async* {
    yield* processApi(_service.updateBusinessAddress(
        updateBusinessAddress: updateBusinessAddress, id: id));
  }

  Stream<DataEvent<dynamic>> updateBusinessAddressV2(
      {required UpdateBusinessAddress updateBusinessAddress,
      required String id}) async* {
    yield* processApi(_service.updateBusinessAddressV2(
        updateBusinessAddress: updateBusinessAddress, id: id));
  }

  Stream<DataEvent<dynamic>> changeEmailMobile(
      {required ChangeMobileEmailRequest changeMobileEmailRequest}) async* {
    yield* processApi(_service.changeEmailMobile(changeMobileEmailRequest));
  }

  Stream<DataEvent<dynamic>> verifyChangeEmailMobile(
      {required ChangeMobileEmailRequest changeMobileEmailRequest}) async* {
    yield* processApi(
        _service.verifyChangeEmailMobile(changeMobileEmailRequest));
  }

  Stream<DataEvent<dynamic>> changeFullName(
      {required ChangeMobileEmailRequest changeMobileEmailRequest}) async* {
    yield* processApi(_service.changeFullName(changeMobileEmailRequest));
  }

  Stream<DataEvent<dynamic>> verifyFullName(
      {required ChangeMobileEmailRequest changeMobileEmailRequest}) async* {
    yield* processApi(_service.verifyFullName(changeMobileEmailRequest));
  }

  Stream<DataEvent<dynamic>> verifyBusiness(
      {required VerifyBusinessRequest verifyBusinessRequest}) async* {
    yield* processApi(_service.verifyBusiness(verifyBusinessRequest));
  }

  Stream<DataEvent<dynamic>> getBusinessOtp(
      {required VerifyBusinessRequest verifyBusinessRequest}) async* {
    yield* processApi(_service.getBusinessOtp(verifyBusinessRequest));
  }

  Stream<DataEvent<dynamic>> getOptionalMobileOtp(
      {required OptionalMobileRequest optionalMobileRequest}) async* {
    yield* processApi(_service.getOptionalMobileOtp(optionalMobileRequest));
  }

  Stream<DataEvent<dynamic>> verifyOptionalMobileOtp(
      {required OptionalMobileRequest optionalMobileRequest}) async* {
    yield* processApi(_service.verifyOptionalMobileOtp(optionalMobileRequest));
  }

  Stream<DataEvent<dynamic>> bulkAddressRequest(
      {required BulkAddressRequest bulkAddressRequest,
      required String id}) async* {
    yield* processApi(_service.addBulkAddress(bulkAddressRequest, id));
  }

  Stream<DataEvent<dynamic>> getBulkFile() async* {
    yield* processApi(_service.getBulkFile());
  }

  Stream<DataEvent<List<String>>> uploadMultipleImage(
      {required List<MultipartFile> file}) async* {
    /*  final listFiles = await Future.wait(file.map(
      (e) {
        var mimeType = mime.lookupMimeType(e);

        return MultipartFile.fromFile(
          e,
          // filename: e.split("/").last,
          // filename: e,
          contentType: mimeType == null ? null : MediaType.parse(mimeType),
        );
      },
    ));*/
    yield* processApi(_service.uploadMultipleImage(file));
  }

  Stream<DataEvent<List<String>>> uploadMultipleFile(
      {required List<MultipartFile> file}) async* {
    yield* processApi(_service.uploadMultipleFile(file));
  }

  Stream<DataEvent<dynamic>> sendDeleteRequest(
      {required DeleteAccountRequest deleteAccountRequest}) async* {
    yield* processApi(_service.sendDeleteRequest(deleteAccountRequest));
  }

  Stream<DataEvent<FirebaseOTPResponse>> verifyFirebaseOtp(
      {required FirebaseOTPRequest firebaseOTPRequest}) async* {
    yield* processApi(_service.verifyFirebaseOtp(firebaseOTPRequest));
  }

  Stream<DataEvent<dynamic>> checkMobileExistOrNot(
      {required Map<dynamic, dynamic> userName,
      required int isAvailable,
      int isBusiness = 0}) async* {
    yield* processApi(
        _service.checkMobileExistOrNot(userName, isAvailable, isBusiness));
  }

  Stream<DataEvent<dynamic>> contactUs(
      {required ContactUsData contactUsData}) async* {
    yield* processApi(_service.contactUs(contactUsData));
  }

  Stream<DataEvent<List<EmployeeBusinessData>>> getAllBusinessList() async* {
    yield* processApi(_service.getAllBusinessList());
  }

  Stream<DataEvent<Map<String, dynamic>>> getEmployeeLinkLimit(
      {required String businessId}) async* {
    yield* processApi(_service.getEmployeeLinkLimit(businessId));
  }

  Stream<DataEvent<Map<String, dynamic>>> reqEmployeeLinkLimit(
      {required String businessId, required Map<String, dynamic> data}) async* {
    yield* processApi(_service.reqEmployeeLinkLimit(businessId, data));
  }
}
