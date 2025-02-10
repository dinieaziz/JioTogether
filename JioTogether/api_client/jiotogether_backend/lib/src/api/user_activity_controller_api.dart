//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:jiotogether_backend/src/api_util.dart';
import 'package:jiotogether_backend/src/model/activity_create_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_query_user_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_query_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_update_user_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_update_user_activity_response.dart';
import 'package:jiotogether_backend/src/model/httputil_http_error.dart';
import 'package:jiotogether_backend/src/model/models_user_activity.dart';

class UserActivityControllerApi {

  final Dio _dio;

  final Serializers _serializers;

  const UserActivityControllerApi(this._dio, this._serializers);

  /// Delete user activity
  /// Delete user activity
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
  /// Returns a [Future] containing a [Response] with a [ModelsUserActivity] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ModelsUserActivity>> userActivityCancelDelete({ 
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
    final _path = r'/user-activity/cancel';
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

    ModelsUserActivity? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ModelsUserActivity),
      ) as ModelsUserActivity;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ModelsUserActivity>(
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

  /// Update a user activity
  /// Update a user activity for fields that are required
  ///
  /// Parameters:
  /// * [userActivity] - User activity data to update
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
  /// Returns a [Future] containing a [Response] with a [ActivityUpdateUserActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityUpdateUserActivityResponse>> userActivityPut({ 
    required ActivityUpdateUserActivityRequest userActivity,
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
    final _path = r'/user-activity';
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
      const _type = FullType(ActivityUpdateUserActivityRequest);
      _bodyData = _serializers.serialize(userActivity, specifiedType: _type);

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

    ActivityUpdateUserActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityUpdateUserActivityResponse),
      ) as ActivityUpdateUserActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityUpdateUserActivityResponse>(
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

  /// Get a user activity/activities
  /// Find user activities and filter dynamically To get all user activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly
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
  /// Returns a [Future] containing a [Response] with a [ActivityQueryUserActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityQueryUserActivityResponse>> userActivitySearchPost({ 
    required ActivityQueryUserActivityRequest query,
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
    final _path = r'/user-activity/search';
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
      const _type = FullType(ActivityQueryUserActivityRequest);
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

    ActivityQueryUserActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityQueryUserActivityResponse),
      ) as ActivityQueryUserActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityQueryUserActivityResponse>(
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

  /// Create a user activity
  /// Sign up a user to an activity based on the option they selected Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered Only activities that are posted can be signed up
  ///
  /// Parameters:
  /// * [activity] - User activity to upload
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
  /// Returns a [Future] containing a [Response] with a [ActivityCreateUserActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityCreateUserActivityResponse>> userActivitySignUpPost({ 
    required ModelsUserActivity activity,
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
    final _path = r'/user-activity/sign-up';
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
      const _type = FullType(ModelsUserActivity);
      _bodyData = _serializers.serialize(activity, specifiedType: _type);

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

    ActivityCreateUserActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityCreateUserActivityResponse),
      ) as ActivityCreateUserActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityCreateUserActivityResponse>(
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
