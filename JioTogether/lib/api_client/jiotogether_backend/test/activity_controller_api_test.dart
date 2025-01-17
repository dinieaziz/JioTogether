import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for ActivityControllerApi
void main() {
  final instance = Openapi().getActivityControllerApi();

  group(ActivityControllerApi, () {
    // Update an activity
    //
    // Update an activity for fields that are required
    //
    //Future<ActivityUpdateActivityResponse> activityEditPut(ActivityUpdateActivityRequest activity) async
    test('test activityEditPut', () async {
      // TODO
    });

    // Delete an activity
    //
    // Delete an activity
    //
    //Future<ModelsActivity> activityRemoveDelete({ String objectId }) async
    test('test activityRemoveDelete', () async {
      // TODO
    });

    // Search for 1 or more activity
    //
    // Find activities and filter dynamically To get all activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly
    //
    //Future<ActivityQueryActivityResponse> activitySearchPost(ActivityQueryActivityRequest query) async
    test('test activitySearchPost', () async {
      // TODO
    });

    // Create an activity
    //
    // Post an activity Currently only verified organisations are able to post activities
    //
    //Future<ActivityCreateActivityResponse> activityUploadPost(ModelsActivity activity) async
    test('test activityUploadPost', () async {
      // TODO
    });

  });
}
