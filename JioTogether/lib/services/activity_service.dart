import 'dart:convert';
import 'dart:typed_data';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:jiotogether_backend/jiotogether_backend.dart';
import 'package:uuid/uuid.dart';

// TODO: Add headers
class ActivityService {
  final activityApi = JiotogetherBackend().getActivityControllerApi();
  final userActivityApi = JiotogetherBackend().getUserActivityControllerApi();

  Future<ActivityUpdateActivityResponse> editActivity(
      ActivityUpdateActivityRequest req) async {
    final response = await activityApi.activityEditPut(activity: req);
    return response.data!;
  }

  Future<ModelsActivity> deleteActivity(String objectId) async {
    final response = await activityApi.activityRemoveDelete(objectId: objectId);
    return response.data!;
  }

  Future<ActivityQueryActivityResponse> searchActivity(
      ActivityQueryActivityRequest query) async {
    final response = await activityApi.activitySearchPost(query: query);
    return response.data!;
  }

  Future<ActivityCreateActivityResponse> createActivity(
      ModelsActivity activity, List<List<int>> mediaBytes) async {
    var uuid = const Uuid();
    final mediaId = uuid.v4();
    List<MultipartFile> multipartFiles = [];

    for (int i = 0; i < mediaBytes.length; i++) {
      String fileName = '${mediaId}_${i + 1}';
      String mimeType = 'image/*';

      MultipartFile multipartFile = MultipartFile.fromBytes(
        mediaBytes[i],
        filename: fileName,
        contentType: MediaType.parse(mimeType),
      );

      multipartFiles.add(multipartFile);
    }

    final response =
        await activityApi.activityUploadPost(
        data: jsonEncode(activity),
        media: BuiltList<MultipartFile>(multipartFiles));
    return response.data!;
  }

  Future<ActivityQueryUserActivityResponse> searchUserActivity(
      ActivityQueryUserActivityRequest query) async {
    final response = await userActivityApi.userActivitySearchPost(query: query);
    return response.data!;
  }

  Future<ActivityCreateUserActivityResponse> createUserActivity(
      ModelsUserActivity userActivity) async {
    final response =
        await userActivityApi.userActivitySignUpPost(activity: userActivity);
    return response.data!;
  }

  Future<ModelsUserActivity> deleteUserActivity(String objectId) async {
    final response =
        await userActivityApi.userActivityCancelDelete(objectId: objectId);
    return response.data!;
  }

  Future<ActivityUpdateUserActivityResponse> updateUserActivity(
      ActivityUpdateUserActivityRequest req) async {
    final response = await userActivityApi.userActivityPut(userActivity: req);
    return response.data!;
  }

  Future<Uint8List?> getMedia({required String mediaFile}) async {
    final response = await activityApi.getMedia(mediaFile: mediaFile);

    return response.data;
  }
}
