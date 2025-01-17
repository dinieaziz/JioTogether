import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for RewardControllerApi
void main() {
  final instance = Openapi().getRewardControllerApi();

  group(RewardControllerApi, () {
    // Delete reward
    //
    // Delete reward from the database
    //
    //Future<ModelsReward> rewardDelete({ String objectid }) async
    test('test rewardDelete', () async {
      // TODO
    });

    // Add reward
    //
    // Add reward to the database
    //
    //Future<ModelsReward> rewardPost(ModelsReward reward) async
    test('test rewardPost', () async {
      // TODO
    });

    // Update reward
    //
    // Update reward in the database
    //
    //Future<RewardUpdateRewardResponse> rewardPut(RewardUpdateRewardRequest reward) async
    test('test rewardPut', () async {
      // TODO
    });

    // Get reward/rewards
    //
    // Get rewards based on dynamic filtering
    //
    //Future<RewardRewardQueryResponse> rewardSearchPost(RewardRewardQueryRequest query) async
    test('test rewardSearchPost', () async {
      // TODO
    });

  });
}
