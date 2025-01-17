import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for UserRewardControllerApi
void main() {
  final instance = Openapi().getUserRewardControllerApi();

  group(UserRewardControllerApi, () {
    // Claim user reward
    //
    // Update existing user reward to set their status to 'CLAIMED'
    //
    //Future userRewardCollectPatch(RewardSingleUserRewardRequest body) async
    test('test userRewardCollectPatch', () async {
      // TODO
    });

    // Delete user reward
    //
    // Delete user reward from the database
    //
    //Future userRewardDelete({ String objectId }) async
    test('test userRewardDelete', () async {
      // TODO
    });

    // Redeem user reward
    //
    // Validate points, deduct or add from user's account, and store user reward mapping In current use case, user can earn points through rating and participating in activities User can deduct points through redeeming rewards, in such case will need to send in rewardId
    //
    //Future<ModelsUserReward> userRewardRedeemPost(RewardRedeemRewardRequest userReward) async
    test('test userRewardRedeemPost', () async {
      // TODO
    });

    // Search user reward
    //
    // Search user rewards based on dynamic filtering
    //
    //Future<BuiltList<ModelsUserReward>> userRewardSearchPost(RewardUserRewardQueryRequest query) async
    test('test userRewardSearchPost', () async {
      // TODO
    });

  });
}
