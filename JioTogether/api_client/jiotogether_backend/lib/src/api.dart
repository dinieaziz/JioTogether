//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:jiotogether_backend/src/serializers.dart';
import 'package:jiotogether_backend/src/auth/api_key_auth.dart';
import 'package:jiotogether_backend/src/auth/basic_auth.dart';
import 'package:jiotogether_backend/src/auth/bearer_auth.dart';
import 'package:jiotogether_backend/src/auth/oauth.dart';
import 'package:jiotogether_backend/src/api/activity_controller_api.dart';
import 'package:jiotogether_backend/src/api/reward_controller_api.dart';
import 'package:jiotogether_backend/src/api/user_activity_controller_api.dart';
import 'package:jiotogether_backend/src/api/user_controller_api.dart';
import 'package:jiotogether_backend/src/api/user_reward_controller_api.dart';

class JiotogetherBackend {
  static const String basePath = r'/api/v1';

  final Dio dio;
  final Serializers serializers;

  JiotogetherBackend({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get ActivityControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ActivityControllerApi getActivityControllerApi() {
    return ActivityControllerApi(dio, serializers);
  }

  /// Get RewardControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RewardControllerApi getRewardControllerApi() {
    return RewardControllerApi(dio, serializers);
  }

  /// Get UserActivityControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserActivityControllerApi getUserActivityControllerApi() {
    return UserActivityControllerApi(dio, serializers);
  }

  /// Get UserControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserControllerApi getUserControllerApi() {
    return UserControllerApi(dio, serializers);
  }

  /// Get UserRewardControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserRewardControllerApi getUserRewardControllerApi() {
    return UserRewardControllerApi(dio, serializers);
  }
}
