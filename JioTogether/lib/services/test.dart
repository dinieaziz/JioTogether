import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';

void main() async {
  final userService = UserService();

  // Create a new User instance for testing
  final newUser = User(
      username: 'iShowMeat1',
      firstname: 'Darren1',
      lastname: 'Watkins1',
      dob: '01-01-2000',
      email: 'ishow@meat.com',
      contact: '98765432',
      password: 'Testest1',
      role: 1,
      points: 100,
      referralid: 'REF12345',
      interests: null,
      qrfile: 'HASH12345',
      qrhash: 'CODE12345');

  final updateUser = UpdateOneUser(
      id: "66dc2b826039156456582933",
      username: 'iShowMeat',
      firstname: 'Darren',
      lastname: 'Watkins',
      dob: '01-01-2000',
      email: 'ishow@meat.com',
      contact: '98765432',
      password: 'Testest1',
      role: 1,
      points: 20,
      referralid: 'REF12345',
      interests: ['streaming', 'barking'],
      qrfile: 'HASH12345',
      qrhash: 'CODE12345');

  try {
    // final createdUser = await userService.createUser(newUser);
    // print('Created user: $createdUser');

    // final allUsers = await userService.findAllUsers();
    // print('$allUsers');

    // final updatedUser = await userService.updateUser(updateUser);
    // print('Updated user: \n$updatedUser');

    // await userService.deleteUser("66dc2b826039156456582933");

    // final oneUser = await userService.findOneUser("66dc2b826039156456582933");
    // print('One user: \n$oneUser');
  } catch (e) {
    print('Error creating user: $e');
  }
}
