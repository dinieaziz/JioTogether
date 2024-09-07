import 'package:grpc/grpc.dart';
import 'grpc/protobuf/empty.pb.dart';
import 'grpc/activity/activity.pbgrpc.dart';

class ActivityService {
  final ClientChannel channel;
  final ActivityServiceClient client;
  
  ActivityService(): channel = ClientChannel(
        '127.0.0.1',
        port: 5002,
        options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
      ),
      client = ActivityServiceClient(ClientChannel(
        '127.0.0.1',
        port: 5002,
        options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
  ));

  // Create Activity
  Future<ProtoActivity> createActivity(Activity request) async {
    try {  
      return await client.createActivity(request);
    } catch (e) {
      throw const GrpcError.internal('Failed to create activity');
    }
  }

  // Find all activities
  Future<Activities> findAllActivities() async{
   try {
      return await client.findAllActivities(Empty());
    } catch (e) {
      throw const GrpcError.internal('Failed to find all activities');
    }
  }

  // Find one activity by ID
  Future<ProtoActivity> findOneActivity(String id) async{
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
  Future<Empty> deleteActivity(String id) async{
    try {  
      return await client.deleteActivity(OneActivity()..id = id);
    } catch (e) {
      throw const GrpcError.internal('Failed to delete activity');
    }
  }
}