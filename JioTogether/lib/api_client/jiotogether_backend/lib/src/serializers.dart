//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:jiotogether_backend/src/date_serializer.dart';
import 'package:jiotogether_backend/src/model/date.dart';

import 'package:jiotogether_backend/src/model/activity_create_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_create_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_query_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_query_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_query_user_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_query_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_update_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_update_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_update_user_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_update_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/common_block.dart';
import 'package:jiotogether_backend/src/model/httputil_http_error.dart';
import 'package:jiotogether_backend/src/model/models_activity.dart';
import 'package:jiotogether_backend/src/model/models_reward.dart';
import 'package:jiotogether_backend/src/model/models_update_activity.dart';
import 'package:jiotogether_backend/src/model/models_update_user_activity.dart';
import 'package:jiotogether_backend/src/model/models_user.dart';
import 'package:jiotogether_backend/src/model/models_user_activity.dart';
import 'package:jiotogether_backend/src/model/models_user_reward.dart';
import 'package:jiotogether_backend/src/model/reward_create_reward_response.dart';
import 'package:jiotogether_backend/src/model/reward_redeem_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_redeem_reward_response.dart';
import 'package:jiotogether_backend/src/model/reward_reward_query_request.dart';
import 'package:jiotogether_backend/src/model/reward_reward_query_response.dart';
import 'package:jiotogether_backend/src/model/reward_single_user_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_update_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_update_reward_response.dart';
import 'package:jiotogether_backend/src/model/reward_user_reward_query_request.dart';
import 'package:jiotogether_backend/src/model/reward_user_reward_query_response.dart';
import 'package:jiotogether_backend/src/model/user_create_user_response.dart';
import 'package:jiotogether_backend/src/model/user_login_request.dart';

part 'serializers.g.dart';

@SerializersFor([
  ActivityCreateActivityResponse,
  ActivityCreateUserActivityResponse,
  ActivityQueryActivityRequest,
  ActivityQueryActivityResponse,
  ActivityQueryUserActivityRequest,
  ActivityQueryUserActivityResponse,
  ActivityUpdateActivityRequest,
  ActivityUpdateActivityResponse,
  ActivityUpdateUserActivityRequest,
  ActivityUpdateUserActivityResponse,
  CommonBlock,
  HttputilHTTPError,
  ModelsActivity,
  ModelsReward,
  ModelsUpdateActivity,
  ModelsUpdateUserActivity,
  ModelsUser,
  ModelsUserActivity,
  ModelsUserReward,
  RewardCreateRewardResponse,
  RewardRedeemRewardRequest,
  RewardRedeemRewardResponse,
  RewardRewardQueryRequest,
  RewardRewardQueryResponse,
  RewardSingleUserRewardRequest,
  RewardUpdateRewardRequest,
  RewardUpdateRewardResponse,
  RewardUserRewardQueryRequest,
  RewardUserRewardQueryResponse,
  UserCreateUserResponse,
  UserLoginRequest,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RewardUserRewardQueryResponse)]),
        () => ListBuilder<RewardUserRewardQueryResponse>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
