//
//  Generated code. Do not modify.
//  source: reward/user_reward.proto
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

import 'user_reward.pb.dart' as $2;

export 'user_reward.pb.dart';

@$pb.GrpcServiceName('userReward.userRewardService')
class userRewardServiceClient extends $grpc.Client {
  static final _$redeemReward = $grpc.ClientMethod<$2.RedeemRequest, $2.RedeemRespond>(
      '/userReward.userRewardService/RedeemReward',
      ($2.RedeemRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.RedeemRespond.fromBuffer(value));
  static final _$getUserRewards = $grpc.ClientMethod<$2.UserRewardsRequest, $2.UserRewards>(
      '/userReward.userRewardService/GetUserRewards',
      ($2.UserRewardsRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.UserRewards.fromBuffer(value));
  static final _$collectReward = $grpc.ClientMethod<$2.CollectRewardRequest, $2.RedeemRespond>(
      '/userReward.userRewardService/CollectReward',
      ($2.CollectRewardRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.RedeemRespond.fromBuffer(value));

  userRewardServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$2.RedeemRespond> redeemReward($2.RedeemRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$redeemReward, request, options: options);
  }

  $grpc.ResponseFuture<$2.UserRewards> getUserRewards($2.UserRewardsRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getUserRewards, request, options: options);
  }

  $grpc.ResponseFuture<$2.RedeemRespond> collectReward($2.CollectRewardRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$collectReward, request, options: options);
  }
}

@$pb.GrpcServiceName('userReward.userRewardService')
abstract class userRewardServiceBase extends $grpc.Service {
  $core.String get $name => 'userReward.userRewardService';

  userRewardServiceBase() {
    $addMethod($grpc.ServiceMethod<$2.RedeemRequest, $2.RedeemRespond>(
        'RedeemReward',
        redeemReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.RedeemRequest.fromBuffer(value),
        ($2.RedeemRespond value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.UserRewardsRequest, $2.UserRewards>(
        'GetUserRewards',
        getUserRewards_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.UserRewardsRequest.fromBuffer(value),
        ($2.UserRewards value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.CollectRewardRequest, $2.RedeemRespond>(
        'CollectReward',
        collectReward_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.CollectRewardRequest.fromBuffer(value),
        ($2.RedeemRespond value) => value.writeToBuffer()));
  }

  $async.Future<$2.RedeemRespond> redeemReward_Pre($grpc.ServiceCall call, $async.Future<$2.RedeemRequest> request) async {
    return redeemReward(call, await request);
  }

  $async.Future<$2.UserRewards> getUserRewards_Pre($grpc.ServiceCall call, $async.Future<$2.UserRewardsRequest> request) async {
    return getUserRewards(call, await request);
  }

  $async.Future<$2.RedeemRespond> collectReward_Pre($grpc.ServiceCall call, $async.Future<$2.CollectRewardRequest> request) async {
    return collectReward(call, await request);
  }

  $async.Future<$2.RedeemRespond> redeemReward($grpc.ServiceCall call, $2.RedeemRequest request);
  $async.Future<$2.UserRewards> getUserRewards($grpc.ServiceCall call, $2.UserRewardsRequest request);
  $async.Future<$2.RedeemRespond> collectReward($grpc.ServiceCall call, $2.CollectRewardRequest request);
}
