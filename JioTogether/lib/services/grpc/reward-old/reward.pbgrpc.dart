//
//  Generated code. Do not modify.
//  source: reward.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import '../protobuf/empty.pb.dart' as $1;
import 'reward.pb.dart' as $0;

export 'reward.pb.dart';

@$pb.GrpcServiceName('reward.RewardService')
class RewardServiceClient extends $grpc.Client {
  static final _$createReward = $grpc.ClientMethod<$0.Reward, $0.ProtoReward>(
      '/reward.RewardService/CreateReward',
      ($0.Reward value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ProtoReward.fromBuffer(value));
  static final _$findAllRewards = $grpc.ClientMethod<$1.Empty, $0.Rewards>(
      '/reward.RewardService/FindAllRewards',
      ($1.Empty value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.Rewards.fromBuffer(value));
  static final _$findOneReward = $grpc.ClientMethod<$0.OneReward, $0.ProtoReward>(
      '/reward.RewardService/FindOneReward',
      ($0.OneReward value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ProtoReward.fromBuffer(value));
  static final _$updateReward = $grpc.ClientMethod<$0.UpdateOneReward, $0.ProtoReward>(
      '/reward.RewardService/UpdateReward',
      ($0.UpdateOneReward value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.ProtoReward.fromBuffer(value));
  static final _$deleteReward = $grpc.ClientMethod<$0.OneReward, $1.Empty>(
      '/reward.RewardService/DeleteReward',
      ($0.OneReward value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.Empty.fromBuffer(value));
  static final _$redeemReward = $grpc.ClientMethod<$0.RedeemRequest, $0.RedeemRespond>(
      '/reward.RewardService/RedeemReward',
      ($0.RedeemRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.RedeemRespond.fromBuffer(value));
  static final _$getUserRewards = $grpc.ClientMethod<$0.UserRewardsRequest, $0.UserRewards>(
      '/reward.RewardService/GetUserRewards',
      ($0.UserRewardsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.UserRewards.fromBuffer(value));
  static final _$collectReward = $grpc.ClientMethod<$0.CollectRewardRequest, $0.RedeemRespond>(
      '/reward.RewardService/CollectReward',
      ($0.CollectRewardRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $0.RedeemRespond.fromBuffer(value));

  RewardServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$0.ProtoReward> createReward($0.Reward request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createReward, request, options: options);
  }

  $grpc.ResponseFuture<$0.Rewards> findAllRewards($1.Empty request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findAllRewards, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoReward> findOneReward($0.OneReward request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findOneReward, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoReward> updateReward($0.UpdateOneReward request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateReward, request, options: options);
  }

  $grpc.ResponseFuture<$1.Empty> deleteReward($0.OneReward request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteReward, request, options: options);
  }

  $grpc.ResponseFuture<$0.RedeemRespond> redeemReward($0.RedeemRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$redeemReward, request, options: options);
  }

  $grpc.ResponseFuture<$0.UserRewards> getUserRewards($0.UserRewardsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getUserRewards, request, options: options);
  }

  $grpc.ResponseFuture<$0.RedeemRespond> collectReward($0.CollectRewardRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$collectReward, request, options: options);
  }
}

@$pb.GrpcServiceName('reward.RewardService')
abstract class RewardServiceBase extends $grpc.Service {
  $core.String get $name => 'reward.RewardService';

  RewardServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.Reward, $0.ProtoReward>(
        'CreateReward',
        createReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Reward.fromBuffer(value),
        ($0.ProtoReward value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.Empty, $0.Rewards>(
        'FindAllRewards',
        findAllRewards_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.Empty.fromBuffer(value),
        ($0.Rewards value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneReward, $0.ProtoReward>(
        'FindOneReward',
        findOneReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneReward.fromBuffer(value),
        ($0.ProtoReward value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateOneReward, $0.ProtoReward>(
        'UpdateReward',
        updateReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateOneReward.fromBuffer(value),
        ($0.ProtoReward value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneReward, $1.Empty>(
        'DeleteReward',
        deleteReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneReward.fromBuffer(value),
        ($1.Empty value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RedeemRequest, $0.RedeemRespond>(
        'RedeemReward',
        redeemReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.RedeemRequest.fromBuffer(value),
        ($0.RedeemRespond value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UserRewardsRequest, $0.UserRewards>(
        'GetUserRewards',
        getUserRewards_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UserRewardsRequest.fromBuffer(value),
        ($0.UserRewards value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CollectRewardRequest, $0.RedeemRespond>(
        'CollectReward',
        collectReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CollectRewardRequest.fromBuffer(value),
        ($0.RedeemRespond value) => value.writeToBuffer()));
  }

  $async.Future<$0.ProtoReward> createReward_Pre($grpc.ServiceCall call, $async.Future<$0.Reward> request) async {
    return createReward(call, await request);
  }

  $async.Future<$0.Rewards> findAllRewards_Pre($grpc.ServiceCall call, $async.Future<$1.Empty> request) async {
    return findAllRewards(call, await request);
  }

  $async.Future<$0.ProtoReward> findOneReward_Pre($grpc.ServiceCall call, $async.Future<$0.OneReward> request) async {
    return findOneReward(call, await request);
  }

  $async.Future<$0.ProtoReward> updateReward_Pre($grpc.ServiceCall call, $async.Future<$0.UpdateOneReward> request) async {
    return updateReward(call, await request);
  }

  $async.Future<$1.Empty> deleteReward_Pre($grpc.ServiceCall call, $async.Future<$0.OneReward> request) async {
    return deleteReward(call, await request);
  }

  $async.Future<$0.RedeemRespond> redeemReward_Pre($grpc.ServiceCall call, $async.Future<$0.RedeemRequest> request) async {
    return redeemReward(call, await request);
  }

  $async.Future<$0.UserRewards> getUserRewards_Pre($grpc.ServiceCall call, $async.Future<$0.UserRewardsRequest> request) async {
    return getUserRewards(call, await request);
  }

  $async.Future<$0.RedeemRespond> collectReward_Pre($grpc.ServiceCall call, $async.Future<$0.CollectRewardRequest> request) async {
    return collectReward(call, await request);
  }

  $async.Future<$0.ProtoReward> createReward($grpc.ServiceCall call, $0.Reward request);
  $async.Future<$0.Rewards> findAllRewards($grpc.ServiceCall call, $1.Empty request);
  $async.Future<$0.ProtoReward> findOneReward($grpc.ServiceCall call, $0.OneReward request);
  $async.Future<$0.ProtoReward> updateReward($grpc.ServiceCall call, $0.UpdateOneReward request);
  $async.Future<$1.Empty> deleteReward($grpc.ServiceCall call, $0.OneReward request);
  $async.Future<$0.RedeemRespond> redeemReward($grpc.ServiceCall call, $0.RedeemRequest request);
  $async.Future<$0.UserRewards> getUserRewards($grpc.ServiceCall call, $0.UserRewardsRequest request);
  $async.Future<$0.RedeemRespond> collectReward($grpc.ServiceCall call, $0.CollectRewardRequest request);
}
