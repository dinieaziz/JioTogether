import 'package:grpc/grpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/user/user.pbgrpc.dart';

class UserService {
  final ClientChannel channel;
  final UserServiceClient client;

  UserService()
      : channel = ClientChannel(
          '192.168.1.199',
          port: 5001,
          options:
              const ChannelOptions(credentials: ChannelCredentials.insecure()),
        ),
        client = UserServiceClient(ClientChannel(
          '192.168.1.199',
          port: 5001,
          options:
              const ChannelOptions(credentials: ChannelCredentials.insecure()),
        ));

  // Create User
  Future<ProtoUser> createUser(User request) async {
    try {
      return await client.createUser(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create user');
    }
  }

  // Find all users
  Future<Users> findAllUsers() async {
    try {
      return await client.findAllUsers(Empty());
    } catch (e) {
      throw const GrpcError.internal('Failed to find all users');
    }
  }

  // Find one user by ID
  Future<ProtoUser> findOneUser(String id) async {
    try {
      return await client.findOneUser(OneUser()..id = id);
    } catch (e) {
      throw GrpcError.internal('Failed to find one user: $e');
    }
  }

  // Update user
  Future<ProtoUser> updateUser(UpdateOneUser payload) async {
    try {
      UpdateOneUser request = UpdateOneUser()
        ..id = payload.id
        ..username = payload.username
        ..firstname = payload.firstname
        ..lastname = payload.lastname
        ..dob = payload.dob
        ..email = payload.email
        ..contact = payload.contact
        ..password = payload.password
        ..role = payload.role
        ..points = payload.points
        ..referralid = payload.referralid
        ..interests.addAll(payload.interests)
        ..qrhash = payload.qrhash
        ..qrfile = payload.qrfile
        ..description = payload.description;

      return await client.updateUser(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to update user');
    }
  }

  // Delete user by ID
  Future<Empty> deleteUser(String id) async {
    try {
      return await client.deleteUser(OneUser()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to delete user');
    }
  }

  // // Login user
  // Future<LoginResponse> login(ServiceCall call, LoginRequest request) {
  //    try {
  //     return client.login(request);
  //   } catch (e) {
  //     throw const GrpcError.internal('Failed to delete user');
  //   }
  // }
}
