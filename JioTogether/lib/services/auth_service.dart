import 'package:grpc/grpc.dart';
import 'grpc/auth/auth.pbgrpc.dart';

class AuthService {
  final ClientChannel channel;
  final AuthServiceClient client;

  // Constructor accepts the initialized channel
  AuthService(this.channel) : client = AuthServiceClient(channel);

  /* Auth functions */
  // Login
  Future<AuthToken> login(String? username, String? password) async {
    print(username);
    print(password);
    final request = LoginRequest()
      ..username = username ?? ''
      ..password = password ?? '';
    try {
      return await client.login(request);
    } catch (e) {
      throw GrpcError.internal('Failed to login: $e');
    }
  }

  // Validate token
  Future<AuthToken> validateToken(String token) async {
    try {
      // Make the gRPC call with the request object
      return await client.validateToken(AuthToken()..token = token);
    } catch (e) {
      throw const GrpcError.internal('Failed to find all activities');
    }
  }
}
