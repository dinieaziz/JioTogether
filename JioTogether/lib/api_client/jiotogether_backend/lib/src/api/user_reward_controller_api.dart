//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/api_util.dart';
import 'package:jiotogether_backend/src/model/httputil_http_error.dart';
import 'package:jiotogether_backend/src/model/reward_redeem_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_redeem_reward_response.dart';
import 'package:jiotogether_backend/src/model/reward_single_user_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_user_reward_query_request.dart';
import 'package:jiotogether_backend/src/model/reward_user_reward_query_response.dart';

class UserRewardControllerApi {

  final Dio _dio;

  final Serializers _serializers;

  const UserRewardControllerApi(this._dio, this._serializers);

  /// Claim user reward
  /// Update existing user reward to set their status to &#39;CLAIMED&#39;
  ///
  /// Parameters:
  /// * [body] - User reward to update
  /// * [jtAccessToken] - Access Token
  /// * [jtUserId] - User Object ID
  /// * [jtUserRoles] - ADMIN, USER
  /// * [jtAgencyId] - Agency Object ID (unimplemented)
  /// * [jtTokenBypass] - Set to true to bypass access token verification
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> userRewardCollectPatch({ 
    required RewardSingleUserRewardRequest body,
    String? jtAccessToken,
    String? jtUserId,
    String? jtUserRoles = 'ADMIN',
    String? jtAgencyId,
    String? jtTokenBypass = 'true',
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/user-reward/collect';
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        if (jtAccessToken != null) r'jt-access-token': jtAccessToken,
        if (jtUserId != null) r'jt-user-id': jtUserId,
        if (jtUserRoles != null) r'jt-user-roles': jtUserRoles,
        if (jtAgencyId != null) r'jt-agency-id': jtAgencyId,
        if (jtTokenBypass != null) r'jt-token-bypass': jtTokenBypass,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(RewardSingleUserRewardRequest);
      _bodyData = _serializers.serialize(body, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Delete user reward
  /// Delete user reward from the database
  ///
  /// Parameters:
  /// * [objectId] - objectId
  /// * [jtAccessToken] - Access Token
  /// * [jtUserId] - User Object ID
  /// * [jtUserRoles] - ADMIN, USER
  /// * [jtAgencyId] - Agency Object ID (unimplemented)
  /// * [jtTokenBypass] - Set to true to bypass access token verification
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> userRewardDelete({ 
    String? objectId,
    String? jtAccessToken,
    String? jtUserId,
    String? jtUserRoles = 'ADMIN',
    String? jtAgencyId,
    String? jtTokenBypass = 'true',
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/user-reward';
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        if (jtAccessToken != null) r'jt-access-token': jtAccessToken,
        if (jtUserId != null) r'jt-user-id': jtUserId,
        if (jtUserRoles != null) r'jt-user-roles': jtUserRoles,
        if (jtAgencyId != null) r'jt-agency-id': jtAgencyId,
        if (jtTokenBypass != null) r'jt-token-bypass': jtTokenBypass,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (objectId != null) r'objectId': encodeQueryParameter(_serializers, objectId, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Redeem user reward
  /// Validate points, deduct or add from user&#39;s account, and store user reward mapping In current use case, user can earn points through rating and participating in activities User can deduct points through redeeming rewards, in such case will need to send in rewardId
  ///
  /// Parameters:
  /// * [userReward] - User reward request
  /// * [jtAccessToken] - Access Token
  /// * [jtUserId] - User Object ID
  /// * [jtUserRoles] - ADMIN, USER
  /// * [jtAgencyId] - Agency Object ID (unimplemented)
  /// * [jtTokenBypass] - Set to true to bypass access token verification
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [RewardRedeemRewardResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RewardRedeemRewardResponse>> userRewardRedeemPost({ 
    required RewardRedeemRewardRequest userReward,
    String? jtAccessToken,
    String? jtUserId,
    String? jtUserRoles = 'ADMIN',
    String? jtAgencyId,
    String? jtTokenBypass = 'true',
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/user-reward/redeem';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (jtAccessToken != null) r'jt-access-token': jtAccessToken,
        if (jtUserId != null) r'jt-user-id': jtUserId,
        if (jtUserRoles != null) r'jt-user-roles': jtUserRoles,
        if (jtAgencyId != null) r'jt-agency-id': jtAgencyId,
        if (jtTokenBypass != null) r'jt-token-bypass': jtTokenBypass,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(RewardRedeemRewardRequest);
      _bodyData = _serializers.serialize(userReward, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    RewardRedeemRewardResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RewardRedeemRewardResponse),
      ) as RewardRedeemRewardResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RewardRedeemRewardResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Search user reward
  /// Search user rewards based on dynamic filtering
  ///
  /// Parameters:
  /// * [query] - Query parameters
  /// * [jtAccessToken] - Access Token
  /// * [jtUserId] - User Object ID
  /// * [jtUserRoles] - ADMIN, USER
  /// * [jtAgencyId] - Agency Object ID (unimplemented)
  /// * [jtTokenBypass] - Set to true to bypass access token verification
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<RewardUserRewardQueryResponse>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<RewardUserRewardQueryResponse>>> userRewardSearchPost({ 
    required RewardUserRewardQueryRequest query,
    String? jtAccessToken,
    String? jtUserId,
    String? jtUserRoles = 'ADMIN',
    String? jtAgencyId,
    String? jtTokenBypass = 'true',
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/user-reward/search';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (jtAccessToken != null) r'jt-access-token': jtAccessToken,
        if (jtUserId != null) r'jt-user-id': jtUserId,
        if (jtUserRoles != null) r'jt-user-roles': jtUserRoles,
        if (jtAgencyId != null) r'jt-agency-id': jtAgencyId,
        if (jtTokenBypass != null) r'jt-token-bypass': jtTokenBypass,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(RewardUserRewardQueryRequest);
      _bodyData = _serializers.serialize(query, specifiedType: _type);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<RewardUserRewardQueryResponse>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(RewardUserRewardQueryResponse)]),
      ) as BuiltList<RewardUserRewardQueryResponse>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<RewardUserRewardQueryResponse>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
