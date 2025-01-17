import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for UserControllerApi
void main() {
  final instance = Openapi().getUserControllerApi();

  group(UserControllerApi, () {
    // User login
    //
    // Authenticates a user and returns a JWE token upon successful login.
    //
    //Future<BuiltMap<String, String>> loginPost(UserLoginRequest loginRequest) async
    test('test loginPost', () async {
      // TODO
    });

    // Create a new user
    //
    // Creates a new user
    //
    //Future<BuiltMap<String, String>> userPost(String jtUserId, String jtUserRoles, String jtAgencyId, String jtTokenBypass, UserCreateUserRequest user, { String jtAccessToken }) async
    test('test userPost', () async {
      // TODO
    });

    // Find a user
    //
    // Search for a user based on userId and QR
    //
    //Future<BuiltMap<String, String>> userSearchGet(String jtUserId, String jtUserRoles, String jtAgencyId, String jtTokenBypass, { String id, String qrHash, String jtAccessToken }) async
    test('test userSearchGet', () async {
      // TODO
    });

  });
}
