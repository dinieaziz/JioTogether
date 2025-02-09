import 'package:jiotogether_backend/jiotogether_backend.dart';

// TODO: Add headers
class RewardService {
  final rewardsApi = JiotogetherBackend().getRewardControllerApi();
  final userRewardsApi = JiotogetherBackend().getUserRewardControllerApi();

  Future<void> deleteReward(String objectId) async {
    await rewardsApi.rewardDelete(objectid: objectId);
    return;
  }

  Future<RewardCreateRewardResponse> createReward(ModelsReward reward) async {
    final response = await rewardsApi.rewardPost(reward: reward);
    return response.data!;
  }

  Future<RewardUpdateRewardResponse> editReward(
      RewardUpdateRewardRequest req, String objectId) async {
    final response = await rewardsApi.rewardPut(
        req: RewardUpdateRewardApiRequest(
      (b) => b
        ..objectId = objectId
        ..reward = req.toBuilder(),
    ));
    return response.data!;
  }

  Future<RewardRewardQueryResponse> searchReward(
      RewardRewardQueryRequest query) async {
    final response = await rewardsApi.rewardSearchPost(query: query);
    return response.data!;
  }

  Future<void> collectUserReward(RewardSingleUserRewardRequest req) async {
    await userRewardsApi.userRewardCollectPatch(body: req);
    return;
  }

  Future<void> deleteUserReward(String objectId) async {
    await userRewardsApi.userRewardDelete(objectId: objectId);
    return;
  }

  Future<RewardRedeemRewardResponse> redeemUserReward(
      RewardRedeemRewardRequest userReward) async {
    final response =
        await userRewardsApi.userRewardRedeemPost(userReward: userReward);
    return response.data!;
  }

  Future<RewardUserRewardQueryResponse?> searchUserReward(
      RewardUserRewardQueryRequest query) async {
    try {
      final response = await userRewardsApi.userRewardSearchPost(query: query);
      
      return response.data;
    } catch (e) {
      return null;
    }
  }
}
