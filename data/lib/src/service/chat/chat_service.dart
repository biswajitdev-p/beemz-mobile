import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:network/network.dart';

class ChatService {
  ApiRequest<List<BlockUser>> getBlockedUsers() {
    return ApiRequest<List<BlockUser>>(RequestType.get, "chat/block")
      ..responseParser =
          (value) => (value as List).map((e) => BlockUser.fromJson(e)).toList();
  }

  ApiRequest<dynamic> blockUnBlockUser({required Map<String, dynamic> map}) {
    return ApiRequest<dynamic>(RequestType.post, "chat/block")..data = (map);
  }

  ApiRequest<dynamic> createGroup({required Map<String, dynamic> map}) {
    return ApiRequest<dynamic>(RequestType.post, "chat/group")..data = (map);
  }

  ApiRequest<dynamic> postImage(MultipartFile file, int type) {
    return ApiRequest<dynamic>(RequestType.post, "chat/upload/image")
      ..data = (FormData.fromMap({"image": file, 'type': type}))
      ..responseParser = (value) => value;
  }

  // ApiRequest<dynamic> uploadImage(MultipartFile file) {
  //   return ApiRequest<dynamic>(RequestType.post, "chat/upload/image")
  //     ..data = (FormData.fromMap({
  //       "image": file,
  //     }))
  //     ..responseParser = (value) => value;
  // }
  ApiRequest<dynamic> uploadMultipleImages(
      // List<MultipartFile> files
      ) {
    // List<Map<String, dynamic>> mapData = [];
    // for (int i = 0; i < files.length; i++) {
    //   mapData.add({"images": files[i]});
    // }
    return ApiRequest<dynamic>(RequestType.post, "chat/upload/image")
      // ..data = (FormData.fromMap({
      //   'images': files,
      // }))
      ..responseParser = (value) => value;
  }

  // ApiRequest<VideoResponse> uploadVideo(MultipartFile file) {
  //   return ApiRequest<VideoResponse>(RequestType.post, "chat/upload/video")
  //     ..data = (FormData.fromMap({
  //       "video": file,
  //     }))
  //     ..responseParser = (value) => VideoResponse.fromJson(value);
  // }

  ApiRequest<List<VideoResponse>> uploadMultipleVideos(
      // List<MultipartFile> files
      ) {
    return ApiRequest<List<VideoResponse>>(RequestType.post,
        "chat/upload/video" // Ensure the endpoint matches your API specification
        )
      // ..data = (FormData.fromMap({
      //   'videos': files,
      // }))
      ..responseParser = (value) {
        List<Map<String, dynamic>> jsonList =
            List<Map<String, dynamic>>.from(value["videos"]);
        return jsonList.map((json) => VideoResponse.fromJson(json)).toList();
      };
  }

  // ApiRequest<dynamic> uploadAudio(MultipartFile file) {
  //   return ApiRequest<dynamic>(RequestType.post, 'chat/upload/audio')
  //     ..data = (FormData.fromMap({'audio': file}))
  //     ..responseParser = (value) => value;
  // }

  ApiRequest<dynamic> uploaMultipledAudio(
      // List<MultipartFile> files
      ) {
    return ApiRequest<dynamic>(RequestType.post, 'chat/upload/audio')
      // ..data = (FormData.fromMap({
      //   'audios': files,
      // }))
      ..responseParser = (value) => value;
  }

  // ApiRequest<dynamic> uploadFile(MultipartFile file) {
  //   return ApiRequest<dynamic>(RequestType.post, 'chat/upload/file')
  //     ..data = (FormData.fromMap({'file': file}))
  //     ..responseParser = (value) => value;
  // }

  ApiRequest<dynamic> uploadMultipleFiles(
      // List<MultipartFile> files
      ) {
    return ApiRequest<dynamic>(RequestType.post, 'chat/upload/file')
      // ..data = (FormData.fromMap({
      //   'files': files,
      // }))
      ..responseParser = (value) => value;
  }

  ApiRequest<GroupMember> getGroupMember(String groupId) {
    return ApiRequest<GroupMember>(
        RequestType.get, "chat/group/$groupId/members")
      ..responseParser = (value) {
        print('==============>> > > > > $value');
        return GroupMember.fromJson(value);
      };
  }

  ApiRequest<dynamic> exitGroup(String groupId) {
    return ApiRequest<dynamic>(
        RequestType.delete, "chat/group/$groupId/members")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deleteGroup(String groupId) {
    return ApiRequest<dynamic>(RequestType.delete, "chat/group/$groupId")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> addGroupMember(String groupId, String userId) {
    return ApiRequest<dynamic>(
        RequestType.put, "chat/group/$groupId/members/$userId")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deleteGroupMember(String groupId, String userId) {
    return ApiRequest<dynamic>(
        RequestType.delete, "chat/group/$groupId/members/$userId")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> makeAdmin(String groupId, String userId) {
    return ApiRequest<dynamic>(
        RequestType.put, "chat/group/$groupId/admin/$userId")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> removeAdmin(String groupId, String userId) {
    return ApiRequest<dynamic>(
        RequestType.delete, "chat/group/$groupId/admin/$userId")
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> editGroup(
      {required String groupId, required AddEditGroupData addEditGroupData}) {
    return ApiRequest<dynamic>(RequestType.put, "chat/group/$groupId")
      ..data = (addEditGroupData.toJson())
      ..responseParser = (value) => value;
  }
}
