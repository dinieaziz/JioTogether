import 'dart:convert';

import 'package:jiotogether_backend/jiotogether_backend.dart';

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
      ModelsActivity activity) async {
    final response =
        await activityApi.activityUploadPost(data: jsonEncode(activity));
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
}
