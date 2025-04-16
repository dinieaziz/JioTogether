
import 'dart:typed_data';

import 'package:jio_together/utils/api_service.dart';
import 'package:jiotogether_backend/jiotogether_backend.dart';

class UserService {
  final userApi = ApiService().userApi;

  Future<String?> login(UserLoginRequest req) async {
    final res = await userApi.loginPost(loginRequest: req);
    if (res.data?["authToken"] != null) {
      return res.data!["authToken"];
    }
    return null;
  }

  Future<UserCreateUserResponse> register(ModelsUser user) async {
    final response = await userApi.userPost(user: user);
    return response.data!;
  }

  Future<ModelsUser> findOne({String? userId, String? qrHash}) async {
    final response = await userApi.userSearchGet(id: userId, qrHash: qrHash);

    return response.data!;
  }

  Future<Uint8List?> getQr({required String qrHash}) async {
    final response = await userApi.getQr(qrFile: qrHash);

    return response.data;
  }
}
