import 'dart:io';

import 'package:data/data.dart';
import 'package:data/src/service/chat/chat_service.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart' as mime;
import 'package:network/network.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

@lazySingleton
class ChatRepository extends BaseRepository {
  final ChatService _service = ChatService();

  ChatRepository({required Dio dio}) : super(dio: dio);

  // ChatRepository({required super.dio});

  String get _deviceType {
    if (Platform.isAndroid) {
      return "1";
    } else if (Platform.isIOS) {
      return "2";
    } else {
      throw UnsupportedError("Unsupported Platform");
    }
  }

  Stream<DataEvent<List<BlockUser>>> getBlockUser() async* {
    yield* processApi(_service.getBlockedUsers());
  }

  Stream<DataEvent<dynamic>> blockUnBlockUser(
      {required String userId, required int status}) async* {
    yield* processApi(_service
        .blockUnBlockUser(map: {"receiverId": userId, "status": status}));
  }

  Stream<DataEvent<dynamic>> postImage(
      {required String imagePath, required int type}) async* {
    var mimeType = mime.lookupMimeType(imagePath);
    var part = await MultipartFile.fromFile(
      imagePath,
      filename: imagePath.replaceAll(" ", "_").split("/").last,
      contentType: mimeType == null ? null : MediaType.parse(mimeType),
    );
    yield* processApi(_service.postImage(part, type));
  }

//* Move file to document directory location and delete the picked one
  Future<String> moveFileToDocumentDirectory(String filePath) async {
    print('===>File path for move to temporary directory  $filePath');
    try {
      // Get the temporary directory
      Directory tempDir = await getApplicationDocumentsDirectory();
      if(filePath.contains(tempDir.path)){
        return filePath;
      }
      String tempPath = tempDir.path;

      // Get the original file
      File originalFile = File(filePath);

      // Create a new file path in the temporary directory
      String fileName = basename(originalFile.path);
      String newFilePath = '$tempPath/$fileName';

      // Copy the file to the new location
      File copiedFile = await originalFile.copy(newFilePath);

      // Optionally delete the original file after copying
      await originalFile.delete();

      print('File moved to: ${copiedFile.path}');
      return copiedFile.path;
    } catch (e) {
      print('Error moving file: $e');
      return '';
    }
  }

  Stream<DataEvent<List<VideoResponse>>> uploadMultipleVideos(
      {required List<String> videoPaths}) async* {
    // List<MultipartFile> parts = [];
    List<String> tempDirectoryFileNames = [];
    for (var videoPath in videoPaths) {
      //* For background upload no need to convert in multipart files
      // var mimeType = mime.lookupMimeType(videoPath);
      // var part = await MultipartFile.fromFile(
      //   videoPath,
      //   filename: basename(videoPath),
      //   contentType: mimeType == null ? null : MediaType.parse(mimeType),
      // );
      // parts.add(part);

      tempDirectoryFileNames.add(basename(videoPath));
    }
    //* If Background request is true then this service api call will only take end point from it, Need to pass formdata filefired and temporary directory filenames
    yield* processApi(
        _service.uploadMultipleVideos(
            // parts
            ),
        isBackgroundRequest: true,
        tempDirectoryFileNames: tempDirectoryFileNames,
        fileFiled: 'videos');
  }

  Stream<DataEvent<dynamic>> uploadMultipleImage(
      {required List<String> imagePaths}) async* {
    // List<MultipartFile> parts = [];
    List<String> tempDirectoryFileNames = [];
    for (var imagePath in imagePaths) {
      // var mimeType = mime.lookupMimeType(imagePath);
      // var part = await MultipartFile.fromFile(
      //   imagePath,
      //   filename: basename(imagePath),
      //   contentType: mimeType == null ? null : MediaType.parse(mimeType),
      // );
      // parts.add(part);
      tempDirectoryFileNames.add(basename(imagePath));
    }
    //* If Background request is true then this service api call will only take end point from it, Need to pass formdata filefired and temporary directory filenames
    yield* processApi(
        _service.uploadMultipleImages(
            // parts
            ),
        isBackgroundRequest: true,
        tempDirectoryFileNames: tempDirectoryFileNames,
        fileFiled: 'images');
  }

  // Stream<DataEvent<dynamic>> uploadAudio({required String audioPath}) async* {
  //   var mimeType = mime.lookupMimeType(audioPath);
  //   print(mimeType);
  //   var part = await MultipartFile.fromFile(
  //     audioPath,
  //     filename: audioPath.replaceAll(" ", "_").split("/").last,
  //     contentType: mimeType == null ? null : MediaType.parse(mimeType),
  //   );
  //   // inspect(part);
  //   print(
  //       "iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
  //   yield* processApi(_service.uploadAudio(part));
  // }
  Stream<DataEvent<dynamic>> uploadMultipleAudios(
      {required List<String> audioPaths}) async* {
    List<MultipartFile> parts = [];
    print('=========----=+++++----==++_=> Processing audio files for upload');

    try {
      for (var audio in audioPaths) {
        var mimeType = mime.lookupMimeType(audio);
        var part = await MultipartFile.fromFile(
          audio,
          filename: basename(audio),
          contentType: mimeType == null ? null : MediaType.parse(mimeType),
        );
        parts.add(part);
      }
    } catch (e) {
      print('=========----=+++++----==++_=> Error: $e');
    }

    print('=========----=+++++----==++_=> Done processing audio files');
    yield* processApi(
      _service.uploaMultipledAudio(),
      isBackgroundRequest: true,
      tempDirectoryFileNames: audioPaths,
      fileFiled: 'audios',
    );
  }

  // Stream<DataEvent<dynamic>> uploadFile({required String filePath}) async* {
  //   var mimeType = mime.lookupMimeType(filePath);
  //   var part = await MultipartFile.fromFile(
  //     filePath,
  //     filename: filePath.replaceAll(" ", "_").split("/").last,
  //     contentType: mimeType == null ? null : MediaType.parse(mimeType),
  //   );
  //   yield* processApi(_service.uploadFile(part));
  // }
  Stream<DataEvent<dynamic>> uploadMultipleFiles(
      {required List<String> filePaths}) async* {
    List<MultipartFile> parts = [];

    for (var file in filePaths) {
      var mimeType = mime.lookupMimeType(file);
      var part = await MultipartFile.fromFile(
        file,
        filename: basename(file),
        contentType: mimeType == null ? null : MediaType.parse(mimeType),
      );
      parts.add(part);
    }

    yield* processApi(
      _service.uploadMultipleFiles(),
      isBackgroundRequest: true,
      tempDirectoryFileNames: filePaths,
      fileFiled: 'files',
    );
  }

  Stream<DataEvent<dynamic>> createGroup(
      {required Map<String, dynamic> map}) async* {
    yield* processApi(_service.createGroup(map: map));
  }

  Stream<DataEvent<GroupMember>> getGroup({required String id}) async* {
    yield* processApi(_service.getGroupMember(id));
  }

  Stream<DataEvent<dynamic>> exitGroup({required String id}) async* {
    yield* processApi(_service.exitGroup(id));
  }

  Stream<DataEvent<dynamic>> deleteGroup({required String id}) async* {
    yield* processApi(_service.deleteGroup(id));
  }

  Stream<DataEvent<dynamic>> addGroupMember(
      {required String groupId, required String userId}) async* {
    yield* processApi(_service.addGroupMember(groupId, userId));
  }

  Stream<DataEvent<dynamic>> removeGroupMember(
      {required String groupId, required String userId}) async* {
    yield* processApi(_service.deleteGroupMember(groupId, userId));
  }

  Stream<DataEvent<dynamic>> makeAdmin(
      {required String groupId, required String userId}) async* {
    yield* processApi(_service.makeAdmin(groupId, userId));
  }

  Stream<DataEvent<dynamic>> removeAdmin(
      {required String groupId, required String userId}) async* {
    yield* processApi(_service.removeAdmin(groupId, userId));
  }

  Stream<DataEvent<dynamic>> editGroup(
      {required String grouId,
      required AddEditGroupData addEditGroupData}) async* {
    yield* processApi(_service.editGroup(
        groupId: grouId, addEditGroupData: addEditGroupData));
  }
}

enum SelectTypeOfImage {
  userImage,
  profilePic,
  chatUser,
}
