import 'package:jiotogether_backend/jiotogether_backend.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late final JiotogetherBackend _backend;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    _backend = JiotogetherBackend(
        basePathOverride: "http://192.168.1.157:5002/api/v1");
  }

  ActivityControllerApi get activityApi => _backend.getActivityControllerApi();
  UserActivityControllerApi get userActivityApi =>
      _backend.getUserActivityControllerApi();

  RewardControllerApi get rewardApi => _backend.getRewardControllerApi();
  UserRewardControllerApi get userRewardApi =>
      _backend.getUserRewardControllerApi();

  UserControllerApi get userApi => _backend.getUserControllerApi();
}
