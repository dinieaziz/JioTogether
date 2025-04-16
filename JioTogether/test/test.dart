// import 'package:grpc/grpc.dart';
// import 'package:jio_together/services-old/grpc/protobuf/timestamp.pb.dart';
// import 'package:jio_together/services-old/grpc/user/user.pb.dart';
// import 'package:jio_together/services-old/user_service.dart';
// import 'package:jio_together/services-old/grpc/activity/activity.pb.dart';
// import 'package:jio_together/services-old/activity_service.dart';
// import 'package:jio_together/utils/helper.dart';

// void main() async {
//   ClientChannel userChannel = await createLocalUserChannel();
//   ClientChannel activityChannel = await createLocalActivityChannel();
//   final userService = UserService(userChannel);
//   final activityService = ActivityService(activityChannel);

//   // Create a new User instance for testing
//   final newUser = User(
//       username: 'iShowMeat1',
//       firstname: 'Darren1',
//       lastname: 'Watkins1',
//       dob: '01-01-2000',
//       email: 'ishow@meat.com',
//       contact: '98765432',
//       password: 'Testest1',
//       role: 1,
//       points: 100,
//       referralid: 'REF12345',
//       interests: null,
//       qrfile: 'HASH12345',
//       qrhash: 'CODE12345',
//       description: 'I am a meat lover');

//   final updateUser = UpdateOneUser(
//       id: "66dc945d2f6cd2e185dec7ed",
//       username: 'iShowMeat',
//       firstname: 'Darren',
//       lastname: 'Watkins',
//       dob: '01-01-2000',
//       email: 'ishow@meat.com',
//       contact: '98765432',
//       password: 'Testest1',
//       role: 1,
//       points: 20,
//       referralid: 'REF12345',
//       interests: ['streaming', 'barking'],
//       qrfile: 'HASH12345',
//       qrhash: 'CODE12345',
//       description: 'SIIIIUUUUUUUU');

//   // Create a new Activity instance for testing
//   final newActivity = Activity(
//     organiserid: '123435676',
//     name: 'Test Activity2',
//     description: 'This is a test activity2',
//     noparticipants: 50,
//     novolunteers: 8,
//     startdate: '01-01-2024',
//     enddate: '05-01-2024',
//     starttime: '12:00',
//     endtime: '17:00',
//     duration: '5 hours',
//     locationname: 'Test Location2',
//     locationline1: 'Test Address2',
//     locationline2: 'Test Address2',
//     locationpostal: '654321',
//     media: null,
//     tags: ['tag1', 'tag2'],
//   );

//   final updateActivity = UpdateOneActivity(
//     id: '66dd2c1f219c9418d873a147',
//     organiserid: '123435676',
//     name: 'Test Activity',
//     description: 'This is a test activity',
//     noparticipants: 50,
//     novolunteers: 8,
//     startdate: '01-01-2024',
//     enddate: '05-01-2024',
//     locationname: 'Test Location',
//     locationline1: 'Test Address',
//     locationline2: 'Test Address',
//     locationpostal: '123456',
//     media: null,
//     tags: ['tag1', 'tag2'],
//   );

//   // Create a new Activity instance for testing
//   final newUserActivity = UserActivity(
//     userid: 'test1',
//     activityid: 'test2',
//     datetime: Timestamp.fromDateTime(DateTime.now()),
//     status: 1,
//     rating: 2,
//   );

//   final updateUserActivity = UpdateOneUserActivity(
//     id: '66dd40211420c515dc2dbbf1',
//     userid: '66dc4997d63ef44b17f0689a',
//     activityid: '66dd2c1f219c9418d873a147',
//     datetime: Timestamp.fromDateTime(DateTime.now()),
//     status: 1,
//     rating: 10,
//   );

//   try {
//     /* User testing */
//     final createdUser = await userService.createUser(newUser);
//     print('Created user: $createdUser');

//     // final oneUser = await userService.findOneUser(qrhash: "CODE12345");
//     // print('One user: \n$oneUser');

//     // final updatedUser = await userService.updateUser(updateUser);
//     // print('Updated user: \n$updatedUser');

//     // final oneUser2 = await userService.findOneUser("66dc945d2f6cd2e185dec7ed");
//     // print('One user: \n$oneUser2');

//     // final allUsers = await userService.findAllUsers();
//     // print('$allUsers');

//     // await userService.deleteUser("66dc945d2f6cd2e185dec7ed");

//     /* Activity testing */
//     // final createdActivity = await activityService.createActivity(newActivity);
//     // print('Created activity: $createdActivity');

//     // final activity = await activityService.findAllActivities(organiserid: "123435676");
//     // print('Activity by organiser, 123435676: \n$activity');

//     // final activities = await activityService.findAllActivities();
//     // print('All activities: \n$activities ');

//     // final updatedActivity = await activityService.updateActivity(updateActivity);
//     // print('Updated activity: \n$updatedActivity');

//     // final allActivities = await activityService.findAllActivities();
//     // print('$allActivities');

//     // await activityService.deleteActivity("66dd2bbe219c9418d873a144");

//     /* UserActivity testing */
//     // final createdUserActivity = await activityService.createUserActivity(newUserActivity);
//     // print('Created activity: $createdUserActivity');

//     // final userActivity = await activityService.findAllUserActivities(userid: "66dc4997d63ef44b17f0689a");
//     // print('Activity by user, 66dc4997d63ef44b17f0689a: \n$userActivity');

//     // final userActivities = await activityService.findAllUserActivities();
//     // print('All activities: \n$userActivities');

//     // final updatedUserActivity = await activityService.updateUserActivity(updateUserActivity);
//     // print('Updated activity: \n$updatedUserActivity');

//     // final oneUserActivity2 = await activityService.findOneUserActivity("66dd40211420c515dc2dbbf1");
//     // print('One activity: \n$oneUserActivity2');

//     // final deleteUserActivity = await activityService.deleteUserActivity(activityid: "66e2b56d32c9269c87a33a8c", userid: "66dc499775c951f18419ddae");
//     // print('Deleted activity: \n$deleteUserActivity');
//   } catch (e) {
//     print('Error creating user: $e');
//   }
// }
