import 'dart:collection';
import 'dart:developer';

import 'package:data/data.dart';
import 'package:data/src/database/database.dart';
import 'package:data/src/model/model.dart';
import 'package:dio/dio.dart';
import 'package:helpers/helpers.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'auth_service.g.dart';

part 'request_model.dart';

class AuthService {
  ApiRequest<LoginResponse> userLogin(LoginRequest loginRequest) {
    return ApiRequest<LoginResponse>(RequestType.post, "user/login")
      ..data = loginRequest.toJson()
      ..responseParser = (value) => LoginResponse.fromJson(value);
  }

  ApiRequest<dynamic> guestLogin(GuestLoginRequest guestLoginRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/login/guest")
      ..data = guestLoginRequest.toJson()
      ..responseParser = (value) => value;
  }

  ApiRequest<LoginResponse> userRegister(RegisterRequest registerRequest) {
    return ApiRequest<LoginResponse>(RequestType.post, "user/register")..data = registerRequest.toJson()
    ..responseParser = (value) => LoginResponse.fromJson(value);
  }

  ApiRequest<VerifyOtpResponse> verifyOtp(VerifyOtpReq verifyOtpReq) {
    return ApiRequest<VerifyOtpResponse>(RequestType.post, "user/otp/verify")
      ..data = verifyOtpReq.toJson()
      ..responseParser = (value) => VerifyOtpResponse.fromJson(value);
  }

  ApiRequest<LoginResponse> signupVerifyOTP(VerifyOtpReq verifyOtpReq) {
    return ApiRequest<LoginResponse>(RequestType.post, "user/otp/verify/signup")
      ..data = verifyOtpReq.toJson()
      ..responseParser = (value) => LoginResponse.fromJson(value);
  }

  ApiRequest<dynamic> getOtp(GetOtpReq getOtpReq) {
    return ApiRequest<dynamic>(RequestType.post, "user/otp/get")..data = getOtpReq.toJson();
  }

  ApiRequest<dynamic> resendOtp(GetOtpReq getOtpReq) {
    return ApiRequest<dynamic>(RequestType.post, "user/otp/resend")..data = getOtpReq.toJson();
  }

  ApiRequest<dynamic> forgotPassword(ForgotPasswordRequest forgotPasswordRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/password/forgot")..data = forgotPasswordRequest.toJson();
  }

  ApiRequest<dynamic> changePassword(ChangePasswordReq changePasswordReq) {
    return ApiRequest<dynamic>(RequestType.post, "user/password/change")..data = changePasswordReq.toJson();
  }

  ApiRequest<UserData> getUserProfile() {
    return ApiRequest<UserData>(RequestType.get, "user/profile")..responseParser = (value) => UserData.fromJson(value);
  }

  ApiRequest<UploadFileResponse> uploadImage(MultipartFile file, int type) {
    return ApiRequest<UploadFileResponse>(RequestType.post, "user/upload/image")
      ..data = FormData.fromMap({"image": file, "type": type})
      ..responseParser = (value) => UploadFileResponse.fromJson(value);
  }

  ApiRequest<List<String>> uploadMultipleImage(List<MultipartFile> file) {
    return ApiRequest<List<String>>(RequestType.post, "user/multiple/image/upload")
      ..data = FormData.fromMap({"images": file})
      ..responseParser = (value) => (value as List).cast<String>();
  }

  ApiRequest<PhotosVideoData> uploadCoverImage(MultipartFile file, int type, {int photosPermission = -2, int isImage = 0}) {

  //  Log.debug("GetUploadImageRequest: ${{"image": file, "type": type, "photosPermission": photosPermission, "isImage" : isImage}}");

    return ApiRequest<PhotosVideoData>(RequestType.post, "user/upload/photos")
      ..data = photosPermission != -2
          ? FormData.fromMap({"image": file, "type": type, "photosPermission": photosPermission, "isImage" : isImage})
          : FormData.fromMap({"image": file, "type": type})
      ..responseParser = (value) => PhotosVideoData.fromJson(value);
  }

  ApiRequest<dynamic> updateUserPhotos({required String image, required int photosPermission, required int isImage}) {
    var map = HashMap();
    map["imageName"]= image;
    map["permission"]= photosPermission;
    map["isImage"]= isImage;
    return ApiRequest<dynamic>(RequestType.post, "user/photos/permission")
      ..data = map
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> updateBusinessPhotos({required String image, required int photosPermission, required int isImage}) {
    var map = HashMap();
    map["imageName"]= image;
    map["permission"]= photosPermission;
    map["isImage"]= isImage;
    return ApiRequest<dynamic>(RequestType.post, "business/photos/permission")
      ..data = map
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deletePostImage(DeleteMultiPleImage deleteMultiPleImage) {
   // Log.debug("GetDeleteImageData: ${deleteMultiPleImage.toJson()}");
    return ApiRequest<dynamic>(RequestType.post, "user/photos")
      ..data = deleteMultiPleImage
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> removeBusinessPhotos(DeleteMultiPleImage deleteMultiPleImage) {
   // Log.debug("RemoveBusinessPhotosRequest: ${deleteMultiPleImage.toJson()}");
    return ApiRequest<dynamic>(RequestType.post, "business/photos")
      ..data = deleteMultiPleImage
      ..responseParser = (value) => value;
  }

  ApiRequest<List<LocationUserData>> getUserListFromLocation(LocationDataReq locationData) {
    return ApiRequest<List<LocationUserData>>(RequestType.get, "user/location")
      ..queryParams = locationData.toJson()
      ..responseParser = (value) => (value as List).map((e) => LocationUserData.fromJson(e)).toList();
  }

  ApiRequest<List<SubjectCategoryData>> getSubjectList() {
    return ApiRequest<List<SubjectCategoryData>>(RequestType.get, "user/chat/category/list")
      ..responseParser = (value) => (value as List).map((e) => SubjectCategoryData.fromJson(e)).toList();
  } 
  

 ApiRequest<List<BusinessSubjectCategoryData>> getBusinesssubjectcategorylist() {
  print("getBusinesssubjectcategorylist-----------------------------------------------------------------");
  var apiRequest = ApiRequest<List<BusinessSubjectCategoryData>>(RequestType.get, "user/businesschatcategory");
  apiRequest.responseParser = (value) {
    var dataList = (value as List).map((e) => BusinessSubjectCategoryData.fromJson(e)).toList();
    print("API Data Received:----------------------------------");
    //inspect(dataList);
    return dataList;
  };
  return apiRequest;
}


  ApiRequest<List<LocationBusinessData>> getBusinessListFromLocation(LocationDataReq locationData) {
    return ApiRequest<List<LocationBusinessData>>(RequestType.get, "business/cluster")
      ..queryParams = locationData.toJson()
      ..responseParser = (value) => (value as List).map((e) => LocationBusinessData.fromJson(e)).toList();
  }

  ApiRequest<FileResponse> fileUpload(MultipartFile file) {
    return ApiRequest<FileResponse>(RequestType.post, "user/upload/file")
      ..data = (FormData.fromMap({"file": file}))
      ..responseParser = (value) => FileResponse.fromJson(value);
  }

  ApiRequest<VerifySelfieResponse> uploadSelfie(MultipartFile file) {
    return ApiRequest<VerifySelfieResponse>(RequestType.post, "user/verification/selfie")
      ..data = (FormData.fromMap({"image": file}))
      ..responseParser = (value) => VerifySelfieResponse.fromJson(value);
  }

  ApiRequest<dynamic> uploadSelfieV2(String file, int status) {
    var map = HashMap<String, dynamic>();
    if (file.isNotEmpty) {
      map["image"] = file;
    }
    map["status"] = status;
    return ApiRequest<dynamic>(RequestType.post, "user/verification/v2")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> profileSetting(Permissions profileSettingRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/profile/setting")..data = (profileSettingRequest.toJson());
  }

  ApiRequest<MessageResponse> profileReference(List<ReferenceRequest> profileSettingRequest) {
    return ApiRequest<MessageResponse>(RequestType.post, "user/profile/reference")
      ..data = (profileSettingRequest)
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<MessageResponse> profileDocument(Document documentRequest) {
    return ApiRequest<MessageResponse>(RequestType.post, "user/profile/document")
      ..data = (documentRequest.toJson())
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<dynamic> sendParentIdData(ParentIdDataRequest parentIdDataRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/profile/document/minor")
      ..data = (parentIdDataRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getOtpForIdVerification(GetIdOtpRequest getIdOtpRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/profile/document/otp")
      ..data = (getIdOtpRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> verifyOtpForIdVerification(String otp, Map<dynamic, dynamic> userName, int choice) {
    var map = HashMap<String, dynamic>();
    map["otp"] = otp;
    map["userName"] = userName;
    map["choice"] = choice;
    return ApiRequest<dynamic>(RequestType.post, "user/profile/document/verify")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> completeProfile(CompleteProfileRequest completeProfileRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/profile")..data = (completeProfileRequest.toJson());
  }

  ApiRequest<dynamic> saveOrCreateBusiness(SaveOrCreateBusiness saveOrCreateBusiness) {
    return ApiRequest<dynamic>(RequestType.post, "business")..data = (saveOrCreateBusiness.toJson());
  }

  ApiRequest<dynamic> businessDocument(Document documentRequest, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/verify/document")
      ..data = (documentRequest.toJson())
      ..headers = {"businessid": id};
  }

  ApiRequest<ImageResponse> uploadImageForBusiness(MultipartFile file) {
    return ApiRequest<ImageResponse>(RequestType.post, "business/upload/image")
      ..data = (FormData.fromMap({"image": file}))
      ..responseParser = (value) => ImageResponse.fromJson(value);
  }

  ApiRequest<PhotosVideoData> uploadProfileOrPhotosForBusiness(
      {required MultipartFile file, required int type, int photosPermission = -2, int isImage = 0, required String businessId}) {
    return ApiRequest<PhotosVideoData>(RequestType.post, "business/upload/logo/photos")
      ..data = photosPermission == -2
          ? (FormData.fromMap({
              "image": file,
              "type": type,
              "businessId": businessId,
            }))
          : (FormData.fromMap({
              "image": file,
              "type": type,
              "businessId": businessId,
              "photosPermission": photosPermission,
              "isImage": isImage,
            }))
      ..responseParser = (value) => PhotosVideoData.fromJson(value);
  }

  ApiRequest<dynamic> setBannerAndProfileForBusiness({required SetBannerAndProfileRequest setBannerAndProfileRequest}) {
    return ApiRequest<dynamic>(RequestType.put, "business/banner/profile")..data = (setBannerAndProfileRequest.toJson());
  }

  ApiRequest<VideoResponse> uploadVideoForBusiness(MultipartFile file) {
    return ApiRequest<VideoResponse>(RequestType.post, "business/upload/video")
      ..data = (FormData.fromMap({"video": file}))
      ..responseParser = (value) => VideoResponse.fromJson(value);
  }

  ApiRequest<AudioResponse> uploadAudioForBusiness(MultipartFile file) {
    return ApiRequest<AudioResponse>(RequestType.post, "business/upload/audio")
      ..data = (FormData.fromMap({"audio": file}))
      ..responseParser = (value) => AudioResponse.fromJson(value);
  }

  ApiRequest<dynamic> businessPermission(Permissions permissions, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/setting")
      ..data = (permissions.toJson())
      ..headers = {"businessid": id};
  }

  ApiRequest<dynamic> businessPermissionV2(Permissions permissions, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/setting/v2")
      ..data = (permissions.toJson())
      ..headers = {"businessid": id};
  }

  ApiRequest<dynamic> businessReference(List<ReferenceRequest> list, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/references")
      ..data = (list)
      ..headers = {"businessid": id};
  }

  ApiRequest<List<BusinessListModel>> getListBusiness() {
    return ApiRequest<List<BusinessListModel>>(RequestType.get, "business")
      ..responseParser = (value) => (value as List).map((e) => BusinessListModel.fromJson(e)).toList();
  }

  ApiRequest<BusinessData> getBusinessProfile(String id) {
    return ApiRequest<BusinessData>(RequestType.get, "business/profile")
      ..headers = ({"businessId": id})
      ..responseParser = (value) => BusinessData.fromJson(value);
  }

  ApiRequest<dynamic> postAdvertisement(Advertisement advertisement, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/advertisement")
      ..headers = ({"businessid": id})
      ..data = (advertisement.toJson());
  }

  ApiRequest<dynamic> updateBusiness(SaveOrCreateBusiness saveOrCreateBusiness, String id) {
    return ApiRequest<dynamic>(RequestType.put, "business")
      ..headers = ({"businessid": id})
      ..data = (saveOrCreateBusiness.toJson());
  }

  ApiRequest<BusinessAddress> addBusinessAddress(AddBusinessAddress addBusinessAddress, String id) {
    return ApiRequest<BusinessAddress>(RequestType.post, "business/address")
      ..headers = ({"businessid": id})
      ..data = (addBusinessAddress.toJson())
      ..responseParser = (value) => BusinessAddress.fromJson(value);
  }

  ApiRequest<BusinessAddress> addBusinessAddressV2(AddBusinessAddress addBusinessAddress, String id) {
    return ApiRequest<BusinessAddress>(RequestType.post, "business/address/v2")
      ..headers = ({"businessid": id})
      ..data = (addBusinessAddress.toJson())
      ..responseParser = (value) => BusinessAddress.fromJson(value);
  }

  ApiRequest<List<BusinessAddress>> getAllBusinessAddresses({required String id, SearchParam? searchParam}) {
    return ApiRequest<List<BusinessAddress>>(RequestType.get, "business/address")
      ..headers = ({"businessid": id})
      ..queryParams = (searchParam?.toJson() ?? {})
      ..responseParser = (value) => (value as List).map((e) => BusinessAddress.fromJson(e)).toList();
  }

  ApiRequest<dynamic> changePrimaryAddress({required String businessId,required String addressId}) {
    return ApiRequest<dynamic>(RequestType.post, "business/change/primary/address")
      ..data = ({"businessId": businessId,"addressId":addressId})
      ..responseParser = (value) => value;
  }

  ApiRequest<MessageResponse> deleteBusinessAddress(String id, String addressId) {
    return ApiRequest<MessageResponse>(RequestType.delete, "business/address/${addressId}")
      ..headers = ({"businessid": id})
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<List<UserReferenceRequest>> getUserReferenceList() {
    return ApiRequest<List<UserReferenceRequest>>(RequestType.get, "user/references")
      ..responseParser = (value) => (value as List).map((e) => UserReferenceRequest.fromJson(e)).toList();
  }

  ApiRequest<List<ParentGuardianData>> getParentGuardianRequestList() {
    return ApiRequest<List<ParentGuardianData>>(RequestType.get, "user/profile/document/minor")
      ..responseParser = (value) => (value as List).map((e) => ParentGuardianData.fromJson(e)).toList();
  }

  ApiRequest<dynamic> acceptRejectParentGuardianRequest({required String userId, required int status}) {
    return ApiRequest<dynamic>(RequestType.put, "user/profile/document/minor/verify/$userId/$status")..responseParser = (value) => (value);
  }

  ApiRequest<MessageResponse> acceptUserReferenceRequest(String id) {
    return ApiRequest<MessageResponse>(RequestType.put, "user/references/${id}")..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<MessageResponse> rejectUserReferenceRequest(String id) {
    return ApiRequest<MessageResponse>(RequestType.delete, "user/references/$id")..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<List<MainCategory>> getAllCategoryList() {
    return ApiRequest<List<MainCategory>>(RequestType.get, "business/category")
      ..responseParser = (value) => (value as List).map((e) => MainCategory.fromJson(e)).toList();
  } 
 

  ApiRequest<OtherUserDataResponse> getOtherUserProfile(String userId) {
    return ApiRequest<OtherUserDataResponse>(RequestType.get, "user/profile/$userId")..responseParser = (value) => OtherUserDataResponse.fromJson(value);
  }

  ApiRequest<List<UserSuggestionModel>> getBusinessUserSuggestionList(String id) {
    return ApiRequest<List<UserSuggestionModel>>(RequestType.get, "employee/users")
      ..headers = ({"businessid": id})
      ..responseParser = (value) => (value as List).map((e) => UserSuggestionModel.fromJson(e)).toList();
  }

  ApiRequest<dynamic> addEmployee(AddEmployeeRequest addEmployeeRequest, String id) {
    return ApiRequest<dynamic>(RequestType.post, "employee")
      ..headers = ({"businessid": id})
      ..data = (addEmployeeRequest.toJson());
  }

  ApiRequest<List<AddEmployeeResponse>> employeeList({required String id, required String addressId}) {
    var map = HashMap<String, dynamic>();
    map["addressId"] = addressId;
    return ApiRequest<List<AddEmployeeResponse>>(RequestType.get, "employee")
      ..headers = ({"businessid": id})
      ..queryParams = map
      ..responseParser = (value) => (value as List).map((e) => AddEmployeeResponse.fromJson(e)).toList();
  }

  ApiRequest<dynamic> deleteEmployee({required String employeeId, required String businessId}) {
    return ApiRequest<dynamic>(RequestType.delete, "employee/$employeeId")
      ..headers = ({"businessid": businessId})
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> authorisedEmployee({required String employeeId, required String businessId}) {
    return ApiRequest<dynamic>(RequestType.put, "employee/$employeeId")
      ..headers = ({"businessid": businessId})
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> locationInterval(LocationIntervalRequest locationIntervalRequest) {
    /*var map = HashMap<String, dynamic>();
    map["latitude"] = address.latitude;
    map["longitude"] = address.longitude;
*/
    /*return ApiRequest<dynamic>(RequestType.post, "user/location/interval")
      ..data = (locationIntervalRequest.toJson())
      ..responseParser = (value) => value;*/

    return ApiRequest<dynamic>(RequestType.post, "user/location/interval/ProximityAlert")
      ..data = (locationIntervalRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> liveLocationInterval(LocationIntervalRequest locationIntervalRequest) {
    /*var map = HashMap<String, dynamic>();
    map["latitude"] = address.latitude;
    map["longitude"] = address.longitude;
*/
    return ApiRequest<dynamic>(RequestType.post, "user/update/live/location")
      ..data = (locationIntervalRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<List<EmployeeHomeData>> businessEmployee(String businessId) {
    return ApiRequest<List<EmployeeHomeData>>(RequestType.get, "employee/home")
      ..headers = ({"businessid": businessId})
      ..responseParser = (value) => (value as List).map((e) => EmployeeHomeData.fromJson(e)).toList();
  }

  ApiRequest<List<SocialsData>> getFeedBackList(String userId) {
    return ApiRequest<List<SocialsData>>(RequestType.get, "socials/post")
      ..queryParams = ({"userId": userId})
      ..responseParser = (value) => (value as List).map((e) => SocialsData.fromJson(e)).toList();
  }

  ApiRequest<List<SocialsData>> userBusinessPost({String? userId, String? businessId}) {
    var map = HashMap<String, dynamic>();
    if ((userId ?? "").isNotEmpty) {
      map["userId"] = userId;
    }

    if ((businessId ?? "").isNotEmpty) {
      map["businessId"] = businessId;
    }
    return ApiRequest<List<SocialsData>>(RequestType.get, "socials/post/list")
      ..queryParams = map
      ..responseParser = (value) => (value as List).map((e) => SocialsData.fromJson(e)).toList();
  }

ApiRequest<OtherBusinessDataResponse> getOtherBusinessProfile(String businessId, String addressId) {
  var map = HashMap<String, dynamic>();
  map["addressId"] = addressId;
  var apiRequest = ApiRequest<OtherBusinessDataResponse>(RequestType.get, "business/profile/$businessId");
  apiRequest.queryParams = map;
  apiRequest.responseParser = (value) {
    var parsedValue = OtherBusinessDataResponse.fromJson(value);
    // print(parsedValue); // Print the parsed value
    // print("parsedValue-------------------------------------------------------------------------------------"); // Print the parsed value
    return parsedValue;
  };
  return apiRequest;
}

  // ApiRequest<OtherBusinessDataResponse> getOtherBusinessProfile(String businessId, String addressId) {
  //   var map = HashMap<String, dynamic>();
  //   map["addressId"] = addressId;
  //   return ApiRequest<OtherBusinessDataResponse>(RequestType.get, "business/profile/$businessId")
  //     ..queryParams = map
  //     ..responseParser = (value) => OtherBusinessDataResponse.fromJson(value);
  // }

  ApiRequest<LimitationData> getConfigurable() {
    return ApiRequest<LimitationData>(RequestType.get, "user/configurable/field")..responseParser = (value) => LimitationData.fromJson(value);
  }

  ApiRequest<dynamic> userLogOut() {
    return ApiRequest<dynamic>(RequestType.patch, "user/logout");
  }

  ApiRequest<dynamic> businessLogOut() {
    return ApiRequest<dynamic>(RequestType.patch, "business/logout");
  }

  ApiRequest<dynamic> inactiveAccount(InactiveRequest inactiveRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/inactive")..data = (inactiveRequest.toJson());
  }

  ApiRequest<List<UserReferenceRequest>> getAllReferenceList() {
    return ApiRequest<List<UserReferenceRequest>>(RequestType.get, "user/references/all")
      ..responseParser = (value) => (value as List).map((e) => UserReferenceRequest.fromJson(e)).toList();
  }

  ApiRequest<dynamic> sendReferenceRequest(String userId) {
    var map = HashMap<String, dynamic>();
    map["referenceId"] = userId;
    return ApiRequest<dynamic>(RequestType.post, "user/profile/reference")
      ..data = (map)
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<dynamic> updatePushToken(String pushToken) {
    var map = HashMap<String, dynamic>();
    map["pushToken"] = pushToken;
    return ApiRequest<dynamic>(RequestType.put, "user/pushToken/update")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deleteReference(String userId) {
    var map = HashMap<String, dynamic>();
    map["id"] = userId;
    return ApiRequest<dynamic>(RequestType.post, "user/reference/delete")
      ..data = (map)
      ..responseParser = (value) => MessageResponse.fromJson(value);
  }

  ApiRequest<Map<String, dynamic>> getCountryDataList() {
    return ApiRequest<Map<String, dynamic>>(RequestType.get, "user/profile/ids")..responseParser = (value) => value;
  }

  ApiRequest<HomeAddressResponse> submitHomeAddress(HomeAddressRequest homeAddressRequest) {
    return ApiRequest<HomeAddressResponse>(RequestType.post, "user/home/address")
      ..data = (homeAddressRequest.toJson())
      ..responseParser = (value) => HomeAddressResponse.fromJson(value);
  }

  ApiRequest<UploadFileResponse> verifySelfie(SelfieVerifyRequest verifySelfie) {
    return ApiRequest<UploadFileResponse>(RequestType.post, "user/verify/selfie")
      // ..data = FormData.fromMap(map)
      ..data = (verifySelfie.toJson())
      ..responseParser = (value) => UploadFileResponse.fromJson(value);
  }

  ApiRequest<List<EmployeeRequest>> getEmployeeRequestList() {
    return ApiRequest<List<EmployeeRequest>>(RequestType.get, "employee/business")
      ..responseParser = (value) => (value as List).map((e) => EmployeeRequest.fromJson(e)).toList();
  }

  ApiRequest<dynamic> employeeRequestAccept({required String id, required int status, String? rejectReason}) {
    var map = HashMap<String, dynamic>();
    map["status"] = status;
    map["rejectReason"] = rejectReason;
    return ApiRequest<dynamic>(RequestType.put, "employee/accept/$id")
      ..data = (map)
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> employeeUnavailableRequestAcceptReject({required String requestId, required String employeeId, required int status}) {
    return ApiRequest<dynamic>(RequestType.post, "employee/approve/$requestId/$employeeId/$status")..responseParser = (value) => value;
  }

  ApiRequest<dynamic> updateBusinessAddress({required UpdateBusinessAddress updateBusinessAddress, required String id}) {
    return ApiRequest<dynamic>(RequestType.put, "business/address")
      ..data = (updateBusinessAddress.toJson())
      ..headers = {"businessId": id}
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> updateBusinessAddressV2({required UpdateBusinessAddress updateBusinessAddress, required String id}) {
    return ApiRequest<dynamic>(RequestType.put, "business/address/v2")
      ..data = (updateBusinessAddress.toJson())
      ..headers = {"businessId": id}
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> changeEmailMobile(ChangeMobileEmailRequest changeMobileEmailRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/change")
      ..data = (changeMobileEmailRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> verifyChangeEmailMobile(ChangeMobileEmailRequest changeMobileEmailRequest) {
    return ApiRequest<dynamic>(RequestType.patch, "user/change")
      ..data = (changeMobileEmailRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> changeFullName(ChangeMobileEmailRequest changeMobileEmailRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/change/name")
      ..data = (changeMobileEmailRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> verifyFullName(ChangeMobileEmailRequest changeMobileEmailRequest) {
    return ApiRequest<dynamic>(RequestType.patch, "user/change/name")
      ..data = (changeMobileEmailRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> verifyBusiness(VerifyBusinessRequest verifyBusinessRequest) {
    return ApiRequest<dynamic>(RequestType.patch, "user/verify/business")
      ..data = (verifyBusinessRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getBusinessOtp(VerifyBusinessRequest verifyBusinessRequest) {
    return ApiRequest<dynamic>(RequestType.patch, "user/verify/business/otp")
      ..data = (verifyBusinessRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getOptionalMobileOtp(OptionalMobileRequest optionalMobileRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/verify/optional")
      ..data = (optionalMobileRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> verifyOptionalMobileOtp(OptionalMobileRequest optionalMobileRequest) {
    return ApiRequest<dynamic>(RequestType.patch, "user/verify/optional/otp")
      ..data = (optionalMobileRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> addBulkAddress(BulkAddressRequest bulkAddressRequest, String id) {
    return ApiRequest<dynamic>(RequestType.post, "business/mul/address")
      ..headers = {"businessId": id}
      ..data = (bulkAddressRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> getBulkFile() {
    return ApiRequest<dynamic>(RequestType.get, "business/demoFile")
      // ..headers = {"env": "test"}
      ..responseParser = (value) => value;
  }

/*  ApiRequest<List<String>> uploadMultipleImage(List<MultipartFile> file) {
    return ApiRequest<List<String>>(RequestType.post, "user/multiple/image/upload")
      ..data = FormData.fromMap({"images": file})
      ..responseParser = (value) => (value as List).cast<String>();
  }*/

  ApiRequest<List<String>> uploadMultipleFile(List<MultipartFile> file) {
    return ApiRequest<List<String>>(RequestType.post, "user/multiple/file/upload")
      ..data = FormData.fromMap({"files": file})
      ..responseParser = (value) => (value as List).cast<String>();
  }

  ApiRequest<dynamic> sendDeleteRequest(DeleteAccountRequest deleteAccountRequest) {
    return ApiRequest<dynamic>(RequestType.post, "user/delete/request")
      ..data = (deleteAccountRequest.toJson())
      ..responseParser = (value) => value;
  }

  ApiRequest<FirebaseOTPResponse> verifyFirebaseOtp(FirebaseOTPRequest firebaseOTPRequest) {
    return ApiRequest<FirebaseOTPResponse>(RequestType.post, "user/veriyFirebaseMobileOtp")
      ..data = (firebaseOTPRequest.toJson())
      ..responseParser = (value) => FirebaseOTPResponse.fromJson(value);
  }

  ApiRequest<FirebaseOTPResponse> checkMobileExistOrNot(Map<dynamic, dynamic> userName, int isAvailable, isBusiness) {
    var map = HashMap<String, dynamic>();
    map["userName"] = userName;
    map["isAvailable"] = isAvailable;
    map["isBusiness"] = isBusiness;

    return ApiRequest<FirebaseOTPResponse>(RequestType.post, "user/exist/mobile")
      ..data = (map)
      ..responseParser = (value) => FirebaseOTPResponse.fromJson(value);
  }

  ApiRequest<dynamic> contactUs(ContactUsData contactUsData) {
    return ApiRequest<dynamic>(RequestType.post, "user/contactUs")
      ..data = (contactUsData.toJson())
      ..responseParser = (value) => (value);
  }

  ApiRequest<List<EmployeeBusinessData>> getAllBusinessList() {
    return ApiRequest<List<EmployeeBusinessData>>(RequestType.get, "employee/businesses")
      ..responseParser = (value) => (value as List).map((e) => EmployeeBusinessData.fromJson(e)).toList();
  }

  ApiRequest<Map<String, dynamic>> getEmployeeLinkLimit(String businessId) {
    return ApiRequest<Map<String, dynamic>>(RequestType.get, "employee/limit/$businessId")..responseParser = (value) => (value);
  }

  ApiRequest<Map<String, dynamic>> reqEmployeeLinkLimit(String businessId, Map<String, dynamic> data) {
    return ApiRequest<Map<String, dynamic>>(RequestType.post, "employee/request/$businessId")
      ..data = data
      ..responseParser = (value) => (value);
  }
}
