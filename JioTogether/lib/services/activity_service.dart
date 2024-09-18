import 'package:grpc/grpc.dart';
import 'package:jio_together/services/grpc/protobuf/timestamp.pb.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/activity/activity.pbgrpc.dart';

class ActivityService {
  final ClientChannel channel;
  final ActivityServiceClient client;

  // Constructor accepts the initialized channel
  ActivityService(this.channel) : client = ActivityServiceClient(channel);

  /* Activity functions */
  // Create Activity
  Future<ProtoActivity> createActivity(Activity request) async {
    try {
      return await client.createActivity(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create activity');
    }
  }

  // Find all activities with optional parameters
  Future<Activities> findAllActivities(
      {String? activityid, String? organiserid}) async {
    try {
      // Create a request object and set the optional parameters if provided
      final request = FindActivitiesRequest();

      // Set the activity ID if provided
      if (activityid != null) {
        request.activityid = activityid;
      }

      // Set the user ID if provided
      if (organiserid != null) {
        request.organiserid = organiserid;
      }

      // Make the gRPC call with the request object
      return await client.findAllActivities(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to find all activities');
    }
  }

  // Find one activity by ID
  Future<ProtoActivity> findOneActivity(String id) async {
    try {
      return await client.findOneActivity(OneActivity()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to find one activity');
    }
  }

  // Update activity by ID
  Future<ProtoActivity> updateActivity(UpdateOneActivity payload) async {
    try {
      return await client.updateActivity(payload);
    } catch (e) {
      throw const GrpcError.internal('Failed to update activity');
    }
  }

  // Delete activity by ID
  Future<Empty> deleteActivity(String id) async {
    try {
      return await client.deleteActivity(OneActivity()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to delete activity');
    }
  }

  /* UserActivity functions */
  // Create UserActivity
  Future<ProtoUserActivity> createUserActivity(UserActivity request) async {
    try {
      // Convert DateTime to Timestamp before sending the request
      request.datetime = Timestamp.fromDateTime(request.datetime.toDateTime());

      return await client.createUserActivity(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create activity');
    }
  }

  // Find all user activities with optional parameters
  Future<UserActivities> findAllUserActivities(
      {String? activityid, String? userid}) async {
    try {
      // Create a request object and set the optional parameters if provided
      final request = FindUserActivitiesRequest();

      // Set the activity ID if provided
      if (activityid != null) {
        request.activityid = activityid;
      }

      // Set the user ID if provided
      if (userid != null) {
        request.userid = userid;
      }

      // Make the gRPC call with the request object
      final UserActivities response =
          await client.findAllUserActivities(request);

      // Convert Timestamp to DateTime for each activity in the response
      for (var userActivity in response.useractivities) {
        userActivity.datetime =
            timestampFromDateTime(dateTimeFromTimestamp(userActivity.datetime));
      }

      return response;
    } catch (e) {
      throw const GrpcError.internal('Failed to find all activities');
    }
  }

  // Find one user activity by ID
  Future<ProtoUserActivity> findOneUserActivity(String id) async {
    try {
      ProtoUserActivity response =
          await client.findOneUserActivity(OneUserActivity()..id = id);

      // Convert Timestamp to DateTime after receiving the response
      response.datetime =
          timestampFromDateTime(dateTimeFromTimestamp(response.datetime));

      return response;
    } catch (e) {
      throw const GrpcError.internal('Failed to find one user activity');
    }
  }

  // Update user activity by ID
  Future<ProtoUserActivity> updateUserActivity(
      UpdateOneUserActivity payload) async {
    try {
      // Convert DateTime to Timestamp before sending the request
      payload.datetime = Timestamp.fromDateTime(payload.datetime.toDateTime());

      return await client.updateUserActivity(payload);
    } catch (e) {
      throw const GrpcError.internal('Failed to update user activity');
    }
  }

  // Delete user activity by activityID and userID
  Future<Empty> deleteUserActivity(
      {required String activityid, required String userid}) async {
    try {
      return await client.deleteUserActivity(
        DeleteUserActivityRequest()
          ..activityid = activityid
          ..userid = userid,
      );
    } catch (e) {
      throw GrpcError.internal('Failed to delete user activity: $e');
    }
  }

  Future<MediaResponse> getActivityMedia(List<String> filenames) async {
    try {
      return await client.getActivityMedia(MediaRequest(media: filenames));
    } catch (e) {
      throw const GrpcError.internal('Failed to get activity media');
    }
  }

  // Helper function to convert Dart DateTime to gRPC Timestamp
  Timestamp timestampFromDateTime(DateTime dateTime) {
    return Timestamp.fromDateTime(dateTime.toUtc());
  }

  // Helper function to convert gRPC Timestamp to Dart DateTime
  DateTime dateTimeFromTimestamp(Timestamp timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(
      timestamp.seconds.toInt() * 1000,
      isUtc: true,
    );
  }
}
