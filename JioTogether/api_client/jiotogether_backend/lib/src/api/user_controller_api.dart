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
import 'package:jiotogether_backend/src/model/models_user.dart';
import 'package:jiotogether_backend/src/model/user_create_user_response.dart';
import 'package:jiotogether_backend/src/model/user_login_request.dart';

class UserControllerApi {

  final Dio _dio;

  final Serializers _serializers;

  const UserControllerApi(this._dio, this._serializers);

  /// Get QR code
  /// Get QR code buffer from query
  ///
  /// Parameters:
  /// * [qrFile] - QR File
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
  Future<Response<Uint8List>> getQr({ 
    required String qrFile,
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
    final _path = r'/user/qr/{qrFile}'.replaceAll('{' r'qrFile' '}', encodeQueryParameter(_serializers, qrFile, const FullType(String)).toString());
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

  /// User login
  /// Authenticates a user and returns a JWE token upon successful login.
  ///
  /// Parameters:
  /// * [loginRequest] - Login request payload
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltMap<String, String>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltMap<String, String>>> loginPost({ 
    required UserLoginRequest loginRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/login';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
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
      const _type = FullType(UserLoginRequest);
      _bodyData = _serializers.serialize(loginRequest, specifiedType: _type);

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

    BuiltMap<String, String>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
      ) as BuiltMap<String, String>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltMap<String, String>>(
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

  /// Create a new user
  /// Creates a new user
  ///
  /// Parameters:
  /// * [user] - User object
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
  /// Returns a [Future] containing a [Response] with a [UserCreateUserResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<UserCreateUserResponse>> userPost({ 
    required ModelsUser user,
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
    final _path = r'/user';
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
      const _type = FullType(ModelsUser);
      _bodyData = _serializers.serialize(user, specifiedType: _type);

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

    UserCreateUserResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(UserCreateUserResponse),
      ) as UserCreateUserResponse;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<UserCreateUserResponse>(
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

  /// Find a user
  /// Search for a user based on userId and QR
  ///
  /// Parameters:
  /// * [id] - User id
  /// * [qrHash] - QR hash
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
  /// Returns a [Future] containing a [Response] with a [ModelsUser] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ModelsUser>> userSearchGet({ 
    String? id,
    String? qrHash,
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
    final _path = r'/user/search';
    final _options = Options(
      method: r'GET',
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
      if (id != null) r'_id': encodeQueryParameter(_serializers, id, const FullType(String)),
      if (qrHash != null) r'qrHash': encodeQueryParameter(_serializers, qrHash, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ModelsUser? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(ModelsUser),
      ) as ModelsUser;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ModelsUser>(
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
