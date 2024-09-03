import 'package:age_together/services/grpc/protobuf/struct.pb.dart';
import 'package:age_together/services/grpc/protobuf/timestamp.pb.dart';
import 'package:age_together/services/grpc/user/user.pb.dart';
import 'package:age_together/services/user_service.dart';
import 'package:fixnum/fixnum.dart';

void main() async {
  final userService = UserService();

  // Create a new User instance for testing
  final newUser = User(
    username: 'iShowMeat1',
    firstName: 'Darren1',
    lastName: 'Watkins1',
    dOB: Timestamp(seconds: Int64(DateTime.now().millisecondsSinceEpoch ~/ 1000)),
    email: 'ishow@meat.com',
    contact: '98765432', 
    password: 'Testest1',
    role: 'organisation', 
    points: 100, 
    referralID: 'REF12345', 
    interest: Struct() 
  );

  final updateUser = UpdateOneUser
  (
    userID: 9,
    username: 'iShowMeat',
    firstName: 'Darren',
    lastName: 'Watkins',
    dOB: Timestamp(seconds: Int64(DateTime.now().millisecondsSinceEpoch ~/ 1000)),
    email: 'ishow@meat.com',
    contact: '98765432', 
    password: 'Testest1',
    role: 'user', 
    points: 20, 
    referralID: 'REF12345', 
    interest: Struct() 
  );

  try {
    final createdUser = await userService.createUser(newUser);
    print('Created user: \n$createdUser');

    final allUsers = await userService.findAllUsers();
    print('$allUsers');

    // final updatedUser = await userService.updateUser(updateUser);
    // print('Updated user: \n$updatedUser');

    // await userService.deleteUser(7);

    // final oneUser = await userService.findOneUser(1);
    // print('One user: \n$oneUser');  
  } catch (e) {
    print('Error creating user: $e');
  }
}