import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:network/network.dart';

class SocialsService {
  ApiRequest<dynamic> createPost({required Map<String, dynamic> data}) {
    print("${data} fileeeeeeeee------------");
    return ApiRequest<dynamic>(RequestType.post, "socials/post")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> updatePost(
      {required Map<String, dynamic> data, required String postId}) {
    return ApiRequest<dynamic>(RequestType.put, "socials/post/$postId")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deletePost({required String postId}) {
    return ApiRequest<dynamic>(RequestType.put, "socials/post/delete/$postId");
  }

  ApiRequest<List<SocialsData>> postList({required Map<String, dynamic> data}) {
    // debugPrint("Data received:--------->>>>>>>> $data"); // Printing the data
    // print("in postlist servicesssssssssssssssssssssssssssssssssssssssssssssssssssssss");
    return ApiRequest<List<SocialsData>>(RequestType.get, "socials/post")
      ..queryParams = data
      ..responseParser = (value) =>
          (value as List).map((e) => SocialsData.fromJson(e)).toList();
  }

  ApiRequest<List<SocialsData>> randomPostList(
      {required Map<String, dynamic> data}) {
    return ApiRequest<List<SocialsData>>(RequestType.get, "socials/post/random")
      ..queryParams = data
      ..responseParser = (value) =>
          (value as List).map((e) => SocialsData.fromJson(e)).toList();
  }

  ApiRequest<SocialsData> getPostDetail({String postId = ""}) {
    return ApiRequest<SocialsData>(RequestType.get, "socials/post/$postId")
      ..responseParser = (value) => SocialsData.fromJson(value);
  }

  ApiRequest<List<SocialsData>> userPost({required String postId}) {
    return ApiRequest<List<SocialsData>>(
        RequestType.get, "socials/post/$postId")
      ..queryParams = {"": ""}
      ..responseParser = (value) =>
          (value as List).map((e) => SocialsData.fromJson(e)).toList();
  }

  ApiRequest<dynamic> likePost({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/post/like")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> viewPost({required Map<String, dynamic> data}) {
    print("i am in socials/view/post api ");
    return ApiRequest<dynamic>(RequestType.post, "socials/view/post")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> postComment({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/post/comment")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<List<CommentData>> getCommentList(
      {required String postId, required Map<String, dynamic> data}) {
    return ApiRequest<List<CommentData>>(
        RequestType.get, "socials/post/$postId/comment")
      ..queryParams = data
      ..responseParser = (value) =>
          (value as List).map((e) => CommentData.fromJson(e)).toList();
  }

  ApiRequest<dynamic> postReport({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/post/report")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<MultipleImageVideoResponse> uploadMultipleImageVideo(
      {required List<MultipartFile> image,
      required List<MultipartFile> video}) {
    return ApiRequest<MultipleImageVideoResponse>(
        RequestType.post, "socials/multiple/video/upload")
      ..data = (FormData.fromMap({
        "videos": video,
        "images": image,
      }))
      ..responseParser = (value) => MultipleImageVideoResponse.fromJson(value);
  }

  ApiRequest<dynamic> repostPost({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/post")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> commentLikeDislike({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/post/comment/like")
      ..data = data
      ..responseParser = (value) => value;
  }

  ApiRequest<dynamic> deleteComment({required String id}) {
    return ApiRequest<dynamic>(RequestType.delete, "socials/post/comment/$id")
      ..data = {"": ""};
  }

  ApiRequest<dynamic> deleteCommentReply({required String id}) {
    return ApiRequest<dynamic>(
        RequestType.delete, "socials/post/comment/reply/$id")
      ..data = {"": ""};
  }

  ApiRequest<List<LikeUserData>> getPostLikeList({required String postId}) {
    return ApiRequest<List<LikeUserData>>(
        RequestType.get, "socials/post/like/$postId")
      ..responseParser = (value) =>
          (value as List).map((e) => LikeUserData.fromJson(e)).toList();
  }

  ApiRequest<List<FollowData>> getFollowersList({required String userId}) {
    return ApiRequest<List<FollowData>>(
        RequestType.get, "socials/user/followers/$userId")
      ..responseParser = (value) =>
          (value as List).map((e) => FollowData.fromJson(e)).toList();
  }

  ApiRequest<List<FollowData>> getFollowingList({required String userId}) {
    return ApiRequest<List<FollowData>>(
        RequestType.get, "socials/user/following/$userId")
      ..responseParser = (value) =>
          (value as List).map((e) => FollowData.fromJson(e)).toList();
  }

  ApiRequest<List<FollowData>> getBusinessFollowersList(
      {required String userId}) {
    return ApiRequest<List<FollowData>>(
        RequestType.get, "socials/business/follower/$userId")
      ..responseParser = (value) =>
          (value as List).map((e) => FollowData.fromJson(e)).toList();
  }

  ApiRequest<dynamic> followUnFollowUser({required Map<String, dynamic> data}) {
    return ApiRequest<dynamic>(RequestType.post, "socials/user/follow")
      ..data = data
      ..responseParser = (value) => value;
  }
}
