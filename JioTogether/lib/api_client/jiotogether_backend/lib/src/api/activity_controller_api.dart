//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'dart:typed_data';
import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/api_util.dart';
import 'package:jiotogether_backend/src/model/activity_create_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_query_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_query_activity_response.dart';
import 'package:jiotogether_backend/src/model/activity_update_activity_request.dart';
import 'package:jiotogether_backend/src/model/activity_update_activity_response.dart';
import 'package:jiotogether_backend/src/model/httputil_http_error.dart';
import 'package:jiotogether_backend/src/model/models_activity.dart';

class ActivityControllerApi {

  final Dio _dio;

  final Serializers _serializers;

  const ActivityControllerApi(this._dio, this._serializers);

  /// Update an activity
  /// Update an activity for fields that are required
  ///
  /// Parameters:
  /// * [activity] - Activity data to update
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
  /// Returns a [Future] containing a [Response] with a [ActivityUpdateActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityUpdateActivityResponse>> activityEditPut({ 
    required ActivityUpdateActivityRequest activity,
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
    final _path = r'/activity/edit';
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
      const _type = FullType(ActivityUpdateActivityRequest);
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

    ActivityUpdateActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityUpdateActivityResponse),
      ) as ActivityUpdateActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityUpdateActivityResponse>(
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

  /// Delete an activity
  /// Delete an activity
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
  /// Returns a [Future] containing a [Response] with a [ModelsActivity] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ModelsActivity>> activityRemoveDelete({ 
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
    final _path = r'/activity/remove';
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

    ModelsActivity? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ModelsActivity),
      ) as ModelsActivity;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ModelsActivity>(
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

  /// Search for 1 or more activity
  /// Find activities and filter dynamically To get all activities, send an empty JSON object {} To filter dynamically, either send an objectId or filterParams accordingly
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
  /// Returns a [Future] containing a [Response] with a [ActivityQueryActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityQueryActivityResponse>> activitySearchPost({ 
    required ActivityQueryActivityRequest query,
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
    final _path = r'/activity/search';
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
      const _type = FullType(ActivityQueryActivityRequest);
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

    ActivityQueryActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityQueryActivityResponse),
      ) as ActivityQueryActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityQueryActivityResponse>(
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

  /// Create an activity
  /// Post an activity Currently only verified organisations are able to post activities
  ///
  /// Parameters:
  /// * [data] - Activity JSON data (stringified JSON)
  /// * [jtAccessToken] - Access Token
  /// * [jtUserId] - User Object ID
  /// * [jtUserRoles] - ADMIN, USER
  /// * [jtAgencyId] - Agency Object ID (unimplemented)
  /// * [jtTokenBypass] - Set to true to bypass access token verification
  /// * [media] - Activity media files (can upload multiple files)
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ActivityCreateActivityResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ActivityCreateActivityResponse>> activityUploadPost({ 
    required String data,
    String? jtAccessToken,
    String? jtUserId,
    String? jtUserRoles = 'ADMIN',
    String? jtAgencyId,
    String? jtTokenBypass = 'true',
    BuiltList<MultipartFile>? media,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/activity/upload';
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
      contentType: 'multipart/form-data',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = FormData.fromMap(<String, dynamic>{
        r'data': encodeFormParameter(_serializers, data, const FullType(String)),
        if (media != null) r'media': media.toList(),
      });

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

    ActivityCreateActivityResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ActivityCreateActivityResponse),
      ) as ActivityCreateActivityResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ActivityCreateActivityResponse>(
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

  /// Get media file
  /// Get media file from query param
  ///
  /// Parameters:
  /// * [mediaFile] - mediaFile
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
  /// Returns a [Future] containing a [Response] with a [Uint8List] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Uint8List>> getMedia({ 
    required String mediaFile,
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
    final _path = r'/activity//media/{mediaFile}'.replaceAll('{' r'mediaFile' '}', encodeQueryParameter(_serializers, mediaFile, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      responseType: ResponseType.bytes,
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Uint8List? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : rawResponse as Uint8List;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Uint8List>(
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
