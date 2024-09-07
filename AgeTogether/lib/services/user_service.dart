import 'package:grpc/grpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/user/user.pbgrpc.dart';

class UserService {
  final ClientChannel channel;
  final UserServiceClient client;
  
  UserService(): channel = ClientChannel(
        '127.0.0.1',
        port: 5002,
        options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
      ),
      client = UserServiceClient(ClientChannel(
        '127.0.0.1',
        port: 5002,
        options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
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
  Future<Users> findAllUsers() {
    try {
      return client.findAllUsers(Empty());
    } catch (e) {
      throw const GrpcError.internal('Failed to find all users');
    }
  }

  // Find one user by ID
  Future<ProtoUser> findOneUser(String id) {
    try {
      OneUser request = OneUser()..id = id;
      
      return client.findOneUser(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to find one user');
    }
  }
  
  // Update user
Future<ProtoUser> updateUser(UpdateOneUser payload) {
  try {
    UpdateOneUser request = UpdateOneUser()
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
      ..qrfile = payload.qrfile;

    return client.updateUser(request);
  } catch (e) {
    throw const GrpcError.internal('Failed to update user');
  }
}

  // Delete user by ID
  Future<Empty> deleteUser(String id) {
    try {  
      OneUser request = OneUser()..id = id;

      return client.deleteUser(request);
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