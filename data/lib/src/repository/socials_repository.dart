import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:helpers/helpers.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart' as mime;
import 'package:network/network.dart';

@lazySingleton
class SocialsRepository extends BaseRepository {
  final SocialsService _service = SocialsService();

  SocialsRepository({required Dio dio,required CacheService cacheService }) : super(dio: dio,cacheService: cacheService);

  // SocialsRepository({
  //   required super.dio,
  //   required super.cacheService,
  // });

  Stream<DataEvent<dynamic>> createPost(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.createPost(data: data));
  }

  Stream<DataEvent<dynamic>> updatePost(
      {required Map<String, dynamic> data, required String postId}) async* {
    yield* processApi(_service.updatePost(data: data, postId: postId));
  }

  Stream<DataEvent<dynamic>> deletePost({required String postId}) async* {
    yield* processApi(_service.deletePost(postId: postId));
  }

  Stream<DataEvent<List<SocialsData>>> postList(
      {required Map<String, dynamic> data}) async* {

        print("i am in post list api OKKKKKKKKKKKKK");
       // print(data);
     yield* processApi(_service.postList(data: data), fromCache: false);
     
  }

  Stream<DataEvent<List<SocialsData>>> randomPostList(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.randomPostList(data: data), fromCache: false);
  }

  Stream<DataEvent<SocialsData>> getPostDetail({String postId = ""}) async* {
    yield* processApi(_service.getPostDetail(postId: postId), fromCache: false);
  }

  Stream<DataEvent<List<SocialsData>>> userPost(
      {required String postId}) async* {
    yield* processApi(_service.userPost(postId: postId), fromCache: false);
  }

  Stream<DataEvent<dynamic>> likePost(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.likePost(data: data));
  }

  Stream<DataEvent<dynamic>> viewPost(
  
      {required Map<String, dynamic> data}) async* {
          print("i am in viewPOst api");
    yield* processApi(_service.viewPost(data: data));
  }

  Stream<DataEvent<dynamic>> postComment(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.postComment(data: data));
  }
  

  Stream<DataEvent<List<CommentData>>> getCommentList(
      {required String postId,
      required String lastId,
      String? commentId}) async* {
    Map<String, dynamic> map = {};
    map['lastId'] = lastId;
    if (!(commentId?.isNullOrEmpty ?? true)) {
      map['commentId'] = commentId;
    }
    yield* processApi(_service.getCommentList(postId: postId, data: map),
        fromCache: false);
  }

  Stream<DataEvent<dynamic>> postReport(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.postReport(data: data));
  }

  Stream<DataEvent<MultipleImageVideoResponse>> uploadMultipleImageVideo(
      {required List<String> videos, required List<String> images}) async* {
    List<MultipartFile> videoPart = [];

    if (videos.isNullOrNotEmpty) {
      for (var path in videos) {
        var mimeType = mime.lookupMimeType(path);
       // Log.debug("mimeType ::$mimeType");
       // Log.debug("mimeType ::$path");
        var part = await MultipartFile.fromFile(
          path,
          filename: path.replaceAll(" ", "_").split("/").last,
          contentType: mimeType == null ? null : MediaType.parse(mimeType),
        );

       // Log.debug("part ::${part.filename}");

        videoPart.add(part);
      }
    }

    List<MultipartFile> imagePart = [];

    if (images.isNotEmpty) {
      for (var path in images) {
        var mimeType = mime.lookupMimeType(path);
        var part = await MultipartFile.fromFile(
          path,
          filename: path.replaceAll(" ", "_").split("/").last,
          contentType: mimeType == null ? null : MediaType.parse(mimeType),
        );

        imagePart.add(part);
      }
    }

    yield* processApi(
        _service.uploadMultipleImageVideo(image: imagePart, video: videoPart));
  }

  Stream<DataEvent<dynamic>> repostPost(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.repostPost(data: data));
  }

  Stream<DataEvent<dynamic>> commentLikeDislike(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.commentLikeDislike(data: data));
  }

  Stream<DataEvent<dynamic>> deleteComment({required String id}) async* {
    yield* processApi(_service.deleteComment(id: id));
  }

  Stream<DataEvent<dynamic>> deleteCommentReply({required String id}) async* {
    yield* processApi(_service.deleteCommentReply(id: id));
  }

  Stream<DataEvent<List<FollowData>>> getFollowersList(
      {required String userId}) async* {
    yield* processApi(_service.getFollowersList(userId: userId),
        fromCache: false);
  }

  Stream<DataEvent<List<FollowData>>> getFollowingList(
      {required String userId}) async* {
    yield* processApi(_service.getFollowingList(userId: userId),
        fromCache: false);
  }

  Stream<DataEvent<List<FollowData>>> getBusinessFollowersList(
      {required String userId}) async* {
    yield* processApi(_service.getBusinessFollowersList(userId: userId),
        fromCache: false);
  }

  Stream<DataEvent<dynamic>> followUnFollowUser(
      {required Map<String, dynamic> data}) async* {
    yield* processApi(_service.followUnFollowUser(data: data));
  }

  Stream<DataEvent<List<LikeUserData>>> getPostLikeList(
      {required String postId}) async* {
    yield* processApi(_service.getPostLikeList(postId: postId),
        fromCache: false);
  }
}
