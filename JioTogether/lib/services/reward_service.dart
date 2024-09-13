import 'package:grpc/grpc.dart';
import 'package:jio_together/services/grpc/reward/user_reward.pbgrpc.dart';
import 'package:jio_together/services/grpc/reward/reward.pbgrpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/reward/reward.pbgrpc.dart';
import 'grpc/reward/user_reward.pbgrpc.dart';

class RewardService {
  final ClientChannel channel;
  final RewardServiceClient rewardClient;
  final userRewardServiceClient _userRewardClient;

  RewardService(this.channel)
      : rewardClient = RewardServiceClient(channel),
        _userRewardClient = userRewardServiceClient(channel);

  /* Reward functions */
  // Create Reward
  Future<ProtoReward> createReward(Reward request) async {
    try {
      return await rewardClient.createReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create reward');
    }
  }

  // Find all activities with optional parameters
  Future<Rewards> findAllRewards() async {
    try {
      // Make the gRPC call with the request object
      return await rewardClient.findAllRewards(Empty());
    } catch (e) {
      print(e);
      throw const GrpcError.internal('Failed to find all rewards');
    }
  }

  // Find one reward by ID
  Future<ProtoReward> findOneReward(String id) async {
    try {
      return await rewardClient.findOneReward(OneReward()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to find one reward');
    }
  }

  // Update reward by ID
  Future<ProtoReward> updateReward(UpdateOneReward payload) async {
    try {
      return await rewardClient.updateReward(payload);
    } catch (e) {
      throw const GrpcError.internal('Failed to update reward');
    }
  }

  /* UserReward functions */
  // Redeem a reward
  Future<RedeemRespond> redeemReward(RedeemRequest request) async {
    try {
      return await _userRewardClient.redeemReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to redeem user reward');
    }
  }

  // Find one user activity by ID
  Future<UserRewards> getUserRewards(UserRewardsRequest request) async {
    try {
      print("request");
      UserRewards result = await _userRewardClient.getUserRewards(request);

      print(result);
      return result;
    } catch (e) {
      print(e);
      throw const GrpcError.internal('Failed to find one user activity');
    }
  }

  // Update user activity by ID
  Future<RedeemRespond> collectReward(CollectRewardRequest request) async {
    try {
      print(request);
      return await _userRewardClient.collectReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to update user activity');
    }
  }
}
