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
      RewardUpdateRewardRequest req) async {
    final response = await rewardsApi.rewardPut(reward: req);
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

  Future<List<RewardUserRewardQueryResponse>> searchUserReward(
      RewardUserRewardQueryRequest query) async {
    try {
      final response = await userRewardsApi.userRewardSearchPost(query: query);
      if (response.data == null) {
        return [];
      }
      return response.data!.toList();
    } catch (e) {
      return [];
    }
  }
}
