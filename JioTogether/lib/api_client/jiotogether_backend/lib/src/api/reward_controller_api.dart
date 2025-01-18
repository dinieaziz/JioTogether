//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:jiotogether_backend/src/api_util.dart';
import 'package:jiotogether_backend/src/model/httputil_http_error.dart';
import 'package:jiotogether_backend/src/model/models_reward.dart';
import 'package:jiotogether_backend/src/model/reward_reward_query_request.dart';
import 'package:jiotogether_backend/src/model/reward_reward_query_response.dart';
import 'package:jiotogether_backend/src/model/reward_update_reward_request.dart';
import 'package:jiotogether_backend/src/model/reward_update_reward_response.dart';

class RewardControllerApi {

  final Dio _dio;

  final Serializers _serializers;

  const RewardControllerApi(this._dio, this._serializers);

  /// Delete reward
  /// Delete reward from the database
  ///
  /// Parameters:
  /// * [objectid] - objectid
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
  /// Returns a [Future] containing a [Response] with a [ModelsReward] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ModelsReward>> rewardDelete({ 
    String? objectid,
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
    final _path = r'/reward';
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
      if (objectid != null) r'objectid': encodeQueryParameter(_serializers, objectid, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ModelsReward? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ModelsReward),
      ) as ModelsReward;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ModelsReward>(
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

  /// Add reward
  /// Add reward to the database
  ///
  /// Parameters:
  /// * [reward] - Reward to upload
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
  /// Returns a [Future] containing a [Response] with a [ModelsReward] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ModelsReward>> rewardPost({ 
    required ModelsReward reward,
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
    final _path = r'/reward';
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
      const _type = FullType(ModelsReward);
      _bodyData = _serializers.serialize(reward, specifiedType: _type);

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

    ModelsReward? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ModelsReward),
      ) as ModelsReward;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ModelsReward>(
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

  /// Update reward
  /// Update reward in the database
  ///
  /// Parameters:
  /// * [reward] - Reward data to update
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
  /// Returns a [Future] containing a [Response] with a [RewardUpdateRewardResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RewardUpdateRewardResponse>> rewardPut({ 
    required RewardUpdateRewardRequest reward,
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
    final _path = r'/reward';
    final _options = Options(
      method: r'PUT',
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
      const _type = FullType(RewardUpdateRewardRequest);
      _bodyData = _serializers.serialize(reward, specifiedType: _type);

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

    RewardUpdateRewardResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RewardUpdateRewardResponse),
      ) as RewardUpdateRewardResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RewardUpdateRewardResponse>(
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

  /// Get reward/rewards
  /// Get rewards based on dynamic filtering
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
  /// Returns a [Future] containing a [Response] with a [RewardRewardQueryResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<RewardRewardQueryResponse>> rewardSearchPost({ 
    required RewardRewardQueryRequest query,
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
    final _path = r'/reward/search';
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
      const _type = FullType(RewardRewardQueryRequest);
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

    RewardRewardQueryResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(RewardRewardQueryResponse),
      ) as RewardRewardQueryResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<RewardRewardQueryResponse>(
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
