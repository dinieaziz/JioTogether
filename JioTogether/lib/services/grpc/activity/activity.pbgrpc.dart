//
//  Generated code. Do not modify.
//  source: activity.proto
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

import 'activity.pb.dart' as $0;
import '../protobuf/empty.pb.dart' as $1;

export 'activity.pb.dart';

@$pb.GrpcServiceName('activity.ActivityService')
class ActivityServiceClient extends $grpc.Client {
  static final _$createActivity =
      $grpc.ClientMethod<$0.Activity, $0.ProtoActivity>(
          '/activity.ActivityService/CreateActivity',
          ($0.Activity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.ProtoActivity.fromBuffer(value));
  static final _$getActivityMedia =
      $grpc.ClientMethod<$0.MediaRequest, $0.MediaResponse>(
          '/activity.ActivityService/GetActivityMedia',
          ($0.MediaRequest value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.MediaResponse.fromBuffer(value));
  static final _$findAllActivities =
      $grpc.ClientMethod<$0.FindActivitiesRequest, $0.Activities>(
          '/activity.ActivityService/FindAllActivities',
          ($0.FindActivitiesRequest value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.Activities.fromBuffer(value));
  static final _$findOneActivity =
      $grpc.ClientMethod<$0.OneActivity, $0.ProtoActivity>(
          '/activity.ActivityService/FindOneActivity',
          ($0.OneActivity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.ProtoActivity.fromBuffer(value));
  static final _$updateActivity =
      $grpc.ClientMethod<$0.UpdateOneActivity, $0.ProtoActivity>(
          '/activity.ActivityService/UpdateActivity',
          ($0.UpdateOneActivity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.ProtoActivity.fromBuffer(value));
  static final _$deleteActivity = $grpc.ClientMethod<$0.OneActivity, $1.Empty>(
      '/activity.ActivityService/DeleteActivity',
      ($0.OneActivity value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.Empty.fromBuffer(value));
  static final _$createUserActivity =
      $grpc.ClientMethod<$0.UserActivity, $0.ProtoUserActivity>(
          '/activity.ActivityService/CreateUserActivity',
          ($0.UserActivity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) =>
              $0.ProtoUserActivity.fromBuffer(value));
  static final _$findAllUserActivities =
      $grpc.ClientMethod<$0.FindUserActivitiesRequest, $0.UserActivities>(
          '/activity.ActivityService/FindAllUserActivities',
          ($0.FindUserActivitiesRequest value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $0.UserActivities.fromBuffer(value));
  static final _$findOneUserActivity =
      $grpc.ClientMethod<$0.OneUserActivity, $0.ProtoUserActivity>(
          '/activity.ActivityService/FindOneUserActivity',
          ($0.OneUserActivity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) =>
              $0.ProtoUserActivity.fromBuffer(value));
  static final _$updateUserActivity =
      $grpc.ClientMethod<$0.UpdateOneUserActivity, $0.ProtoUserActivity>(
          '/activity.ActivityService/UpdateUserActivity',
          ($0.UpdateOneUserActivity value) => value.writeToBuffer(),
          ($core.List<$core.int> value) =>
              $0.ProtoUserActivity.fromBuffer(value));
  static final _$deleteUserActivity =
      $grpc.ClientMethod<$0.DeleteUserActivityRequest, $1.Empty>(
          '/activity.ActivityService/DeleteUserActivity',
          ($0.DeleteUserActivityRequest value) => value.writeToBuffer(),
          ($core.List<$core.int> value) => $1.Empty.fromBuffer(value));

  ActivityServiceClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options, interceptors: interceptors);

  $grpc.ResponseFuture<$0.ProtoActivity> createActivity($0.Activity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.MediaResponse> getActivityMedia(
      $0.MediaRequest request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getActivityMedia, request, options: options);
  }

  $grpc.ResponseFuture<$0.Activities> findAllActivities(
      $0.FindActivitiesRequest request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findAllActivities, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoActivity> findOneActivity($0.OneActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findOneActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoActivity> updateActivity(
      $0.UpdateOneActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateActivity, request, options: options);
  }

  $grpc.ResponseFuture<$1.Empty> deleteActivity($0.OneActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoUserActivity> createUserActivity(
      $0.UserActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$createUserActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.UserActivities> findAllUserActivities(
      $0.FindUserActivitiesRequest request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findAllUserActivities, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoUserActivity> findOneUserActivity(
      $0.OneUserActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$findOneUserActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.ProtoUserActivity> updateUserActivity(
      $0.UpdateOneUserActivity request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$updateUserActivity, request, options: options);
  }

  $grpc.ResponseFuture<$1.Empty> deleteUserActivity(
      $0.DeleteUserActivityRequest request,
      {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$deleteUserActivity, request, options: options);
  }
}

@$pb.GrpcServiceName('activity.ActivityService')
abstract class ActivityServiceBase extends $grpc.Service {
  $core.String get $name => 'activity.ActivityService';

  ActivityServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.Activity, $0.ProtoActivity>(
        'CreateActivity',
        createActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Activity.fromBuffer(value),
        ($0.ProtoActivity value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.MediaRequest, $0.MediaResponse>(
        'GetActivityMedia',
        getActivityMedia_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.MediaRequest.fromBuffer(value),
        ($0.MediaResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.FindActivitiesRequest, $0.Activities>(
        'FindAllActivities',
        findAllActivities_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.FindActivitiesRequest.fromBuffer(value),
        ($0.Activities value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneActivity, $0.ProtoActivity>(
        'FindOneActivity',
        findOneActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneActivity.fromBuffer(value),
        ($0.ProtoActivity value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateOneActivity, $0.ProtoActivity>(
        'UpdateActivity',
        updateActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateOneActivity.fromBuffer(value),
        ($0.ProtoActivity value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneActivity, $1.Empty>(
        'DeleteActivity',
        deleteActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneActivity.fromBuffer(value),
        ($1.Empty value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UserActivity, $0.ProtoUserActivity>(
        'CreateUserActivity',
        createUserActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UserActivity.fromBuffer(value),
        ($0.ProtoUserActivity value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.FindUserActivitiesRequest, $0.UserActivities>(
            'FindAllUserActivities',
            findAllUserActivities_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.FindUserActivitiesRequest.fromBuffer(value),
            ($0.UserActivities value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.OneUserActivity, $0.ProtoUserActivity>(
        'FindOneUserActivity',
        findOneUserActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.OneUserActivity.fromBuffer(value),
        ($0.ProtoUserActivity value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.UpdateOneUserActivity, $0.ProtoUserActivity>(
            'UpdateUserActivity',
            updateUserActivity_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.UpdateOneUserActivity.fromBuffer(value),
            ($0.ProtoUserActivity value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteUserActivityRequest, $1.Empty>(
        'DeleteUserActivity',
        deleteUserActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.DeleteUserActivityRequest.fromBuffer(value),
        ($1.Empty value) => value.writeToBuffer()));
  }

  $async.Future<$0.ProtoActivity> createActivity_Pre(
      $grpc.ServiceCall call, $async.Future<$0.Activity> request) async {
    return createActivity(call, await request);
  }

  $async.Future<$0.MediaResponse> getActivityMedia_Pre(
      $grpc.ServiceCall call, $async.Future<$0.MediaRequest> request) async {
    return getActivityMedia(call, await request);
  }

  $async.Future<$0.Activities> findAllActivities_Pre($grpc.ServiceCall call,
      $async.Future<$0.FindActivitiesRequest> request) async {
    return findAllActivities(call, await request);
  }

  $async.Future<$0.ProtoActivity> findOneActivity_Pre(
      $grpc.ServiceCall call, $async.Future<$0.OneActivity> request) async {
    return findOneActivity(call, await request);
  }

  $async.Future<$0.ProtoActivity> updateActivity_Pre($grpc.ServiceCall call,
      $async.Future<$0.UpdateOneActivity> request) async {
    return updateActivity(call, await request);
  }

  $async.Future<$1.Empty> deleteActivity_Pre(
      $grpc.ServiceCall call, $async.Future<$0.OneActivity> request) async {
    return deleteActivity(call, await request);
  }

  $async.Future<$0.ProtoUserActivity> createUserActivity_Pre(
      $grpc.ServiceCall call, $async.Future<$0.UserActivity> request) async {
    return createUserActivity(call, await request);
  }

  $async.Future<$0.UserActivities> findAllUserActivities_Pre(
      $grpc.ServiceCall call,
      $async.Future<$0.FindUserActivitiesRequest> request) async {
    return findAllUserActivities(call, await request);
  }

  $async.Future<$0.ProtoUserActivity> findOneUserActivity_Pre(
      $grpc.ServiceCall call, $async.Future<$0.OneUserActivity> request) async {
    return findOneUserActivity(call, await request);
  }

  $async.Future<$0.ProtoUserActivity> updateUserActivity_Pre(
      $grpc.ServiceCall call,
      $async.Future<$0.UpdateOneUserActivity> request) async {
    return updateUserActivity(call, await request);
  }

  $async.Future<$1.Empty> deleteUserActivity_Pre($grpc.ServiceCall call,
      $async.Future<$0.DeleteUserActivityRequest> request) async {
    return deleteUserActivity(call, await request);
  }

  $async.Future<$0.ProtoActivity> createActivity(
      $grpc.ServiceCall call, $0.Activity request);
  $async.Future<$0.MediaResponse> getActivityMedia(
      $grpc.ServiceCall call, $0.MediaRequest request);
  $async.Future<$0.Activities> findAllActivities(
      $grpc.ServiceCall call, $0.FindActivitiesRequest request);
  $async.Future<$0.ProtoActivity> findOneActivity(
      $grpc.ServiceCall call, $0.OneActivity request);
  $async.Future<$0.ProtoActivity> updateActivity(
      $grpc.ServiceCall call, $0.UpdateOneActivity request);
  $async.Future<$1.Empty> deleteActivity(
      $grpc.ServiceCall call, $0.OneActivity request);
  $async.Future<$0.ProtoUserActivity> createUserActivity(
      $grpc.ServiceCall call, $0.UserActivity request);
  $async.Future<$0.UserActivities> findAllUserActivities(
      $grpc.ServiceCall call, $0.FindUserActivitiesRequest request);
  $async.Future<$0.ProtoUserActivity> findOneUserActivity(
      $grpc.ServiceCall call, $0.OneUserActivity request);
  $async.Future<$0.ProtoUserActivity> updateUserActivity(
      $grpc.ServiceCall call, $0.UpdateOneUserActivity request);
  $async.Future<$1.Empty> deleteUserActivity(
      $grpc.ServiceCall call, $0.DeleteUserActivityRequest request);
}
