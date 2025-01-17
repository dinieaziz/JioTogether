import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for UserActivityControllerApi
void main() {
  final instance = Openapi().getUserActivityControllerApi();

  group(UserActivityControllerApi, () {
    // Delete user activity
    //
    // Delete user activity
    //
    //Future<ModelsUserActivity> userActivityCancelDelete({ String objectId }) async
    test('test userActivityCancelDelete', () async {
      // TODO
    });

    // Update a user activity
    //
    // Update a user activity for fields that are required
    //
    //Future<ActivityUpdateUserActivityResponse> userActivityPut(ActivityUpdateUserActivityRequest userActivity) async
    test('test userActivityPut', () async {
      // TODO
    });

    // Get a user activity/activities
    //
    // Find user activities and filter dynamically To get all user activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly
    //
    //Future<ActivityQueryUserActivityResponse> userActivitySearchPost(ActivityQueryUserActivityRequest query) async
    test('test userActivitySearchPost', () async {
      // TODO
    });

    // Create a user activity
    //
    // Sign up a user to an activity based on the option they selected Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered Only activities that are posted can be signed up
    //
    //Future<ActivityCreateUserActivityResponse> userActivitySignUpPost(ModelsUserActivity activity) async
    test('test userActivitySignUpPost', () async {
      // TODO
    });

  });
}
