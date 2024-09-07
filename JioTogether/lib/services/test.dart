import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/activity_service.dart';

void main() async {
  final userService = UserService();
  final activityService = ActivityService();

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
    qrhash: 'CODE12345',
    description: 'I am a meat lover'
  );

  final updateUser = UpdateOneUser(
    id: "66dc945d2f6cd2e185dec7ed",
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
    qrhash: 'CODE12345',
    description: 'SIIIIUUUUUUUU'
  );

  // Create a new Activity instance for testing
  final newActivity = Activity(
    organiserid: '123435676',
    name: 'Test Activity1',
    description: 'This is a test activity1',
    noparticipants: 20,
    novolunteers: 4,
    startdate: '01-01-2024',
    enddate: '05-01-2024',
    locationname: 'Test Location1',
    locationline1: 'Test Address1',
    locationline2: 'Test Address1',
    locationpostal: '123456',
    media: null,
    tags: ['tag1', 'tag2'],
  );

  try {
    /* User testing */
    // final createdUser = await userService.createUser(newUser);
    // print('Created user: $createdUser');

    // final oneUser = await userService.findOneUser("66dc945d2f6cd2e185dec7ed");
    // print('One user: \n$oneUser');

    // final updatedUser = await userService.updateUser(updateUser);
    // print('Updated user: \n$updatedUser');

    // final oneUser2 = await userService.findOneUser("66dc945d2f6cd2e185dec7ed");
    // print('One user: \n$oneUser2');

    // final allUsers = await userService.findAllUsers();
    // print('$allUsers');
    
    // await userService.deleteUser("66dc945d2f6cd2e185dec7ed");


    /* Activity testing */
    final createdActivity = await activityService.createActivity(newActivity);
    print('Created user: $createdActivity');

    // final oneActivity = await activityService.findOneActivity("66dcae2985a3091e6e4f0d6a");
    // print('One user: \n$oneActivity');
    
  } catch (e) {
    print('Error creating user: $e');
  }
}
