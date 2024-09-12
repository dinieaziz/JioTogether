import 'package:grpc/grpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/reward/reward.pbgrpc.dart';

class RewardService {
  final ClientChannel channel;
  final RewardServiceClient client;

  // Constructor accepts the initialized channel
  RewardService(this.channel) : client = RewardServiceClient(channel);

  /* Reward functions */
  // Create Reward
  Future<ProtoReward> createReward(Reward request) async {
    try {
      return await client.createReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create reward');
    }
  }

  // Find all activities with optional parameters
  Future<Rewards> findAllRewards() async {
    try {
      // Make the gRPC call with the request object
      return await client.findAllRewards(Empty());
    } catch (e) {
      print(e);
      throw const GrpcError.internal('Failed to find all rewards');
    }
  }

  // Find one reward by ID
  Future<ProtoReward> findOneReward(String id) async {
    try {
      return await client.findOneReward(OneReward()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to find one reward');
    }
  }

  // Update reward by ID
  Future<ProtoReward> updateReward(UpdateOneReward payload) async {
    try {
      return await client.updateReward(payload);
    } catch (e) {
      throw const GrpcError.internal('Failed to update reward');
    }
  }

  // Delete reward by ID
  Future<Empty> deleteReward(String id) async {
    try {
      return await client.deleteReward(OneReward()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to delete reward');
    }
  }

  /* UserReward functions */
  // Redeem a reward
  Future<RedeemRespond> redeemReward(RedeemRequest request) async {
    try {
      return await client.redeemReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to redeem user reward');
    }
  }

  // Find one user activity by ID
  Future<UserRewards> getUserRewards(UserRewardsRequest request) async {
    try {
      return await client.getUserRewards(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to find one user activity');
    }
  }

  // Update user activity by ID
  Future<RedeemRespond> collectReward(CollectRewardRequest request) async {
    try {
      return await client.collectReward(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to update user activity');
    }
  }
}
