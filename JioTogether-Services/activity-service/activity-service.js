// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { Activity, UserActivity, connectDB } from "./mongoClient.js";

const PROTO_PATH = "proto/activity.proto";
const SERVER_IP = "0.0.0.0";
const PORT = 5002;

// Load the .proto file
const packageDefinition = protoLoader.loadSync(PROTO_PATH, {
  keepCase: true,
  longs: String,
  enums: String,
  defaults: true,
  oneofs: true,
});

// Obtain the package
const activityProto = grpc.loadPackageDefinition(packageDefinition);

// MongoDB connection
connectDB().then(() => {
   console.log("MongoDB connection successful");
 }).catch((err) => {
   console.error("MongoDB connection failed", err);
 });

// Implement your gRPC service
const server = new grpc.Server();

// Add service to the server
server.addService(activityProto.activity.ActivityService.service, {
  // Create activity
  CreateActivity: async (call, callback) => {
    try {
      let newActivity = call.request;
      const createResponse = await Activity.create(newActivity);
      callback(null, createResponse.toObject());
    } catch (error) {
      console.error("Error creating activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find all activities
  FindAllActivities: async (call, callback) => {
    try {
      const activities = await Activity.find();
      callback(null, { activities });
    } catch (error) {
      console.error("Error finding all activities:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find one activity by ID
  FindOneActivity: async (call, callback) => {
    try {
      const activity = await Activity.findOne({ _id: call.request._id });
      if (activity) {
        callback(null, activity.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "Activity not found",
        });
      }
    } catch (error) {
      console.error("Error finding one activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Update activity
  UpdateActivity: async (call, callback) => {
    try {
      const activityUpdates = call.request;

      // Remove empty keys
      Object.keys(activityUpdates).forEach((key) => {
        if (activityUpdates[key] === "") {
          delete activityUpdates[key];
        }
      });

      // Find and update the activity
      const updatedActivity = await User.findOneAndUpdate(
        { activityid: activityUpdates.activityid },
        activityUpdates,
        { new: true } // Return the updated document
      );

      if (updatedActivity) {
        callback(null, updatedActivity.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "Activity not found",
        });
      }
    } catch (error) {
      console.error("Error updating activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Delete activity by ID
  DeleteActivity: async (call, callback) => {
    try {
      const _id = call.request._id;
      const result = await Activity.deleteOne({ _id: _id });
      if (result.deletedCount > 0) {
         callback(null, null);
      } else {
         callback({
           code: grpc.status.NOT_FOUND,
           details: "Activity not found",
         });
      }
   } catch (error) {
      console.error("Error deleting activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
   }
  },
});

// Start server
server.bindAsync(
  `${SERVER_IP}:${PORT}`,
  grpc.ServerCredentials.createInsecure(),
  () => {
    console.log(`Server running at http://${SERVER_IP}:${PORT}`);
  }
);
 