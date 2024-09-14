import 'package:grpc/grpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/user/user.pbgrpc.dart';

class UserService {
  final ClientChannel channel;
  final UserServiceClient client;

  // Constructor accepts the initialized channel
  UserService(this.channel) : client = UserServiceClient(channel);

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

  // Find one user by ID or QR hash
  Future<ProtoUser> findOneUser({String? id, String? qrhash}) async {
    try {
      // Create a request object and set the optional parameters if provided
      final request = FindUserRequest();

      // Set the activity ID if provided
      if (id != null) {
        request.userid = id;
      }

      // Set the user ID if provided
      if (qrhash != null) {
        request.qrhash = qrhash;
      }

      print("Request:");
      print(request);
      
      // Make the gRPC call with the request object
      final ProtoUser response = await client.findOneUser(request);
      
      print("Respons:");
      print(response);

      return await client.findOneUser(request);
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
