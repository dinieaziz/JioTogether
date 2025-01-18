// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { ReflectionService } from '@grpc/reflection';
import { Activity, UserActivity, connectDB } from "./mongoClient.js";
import { bucket_uploadImage, bucket_downloadImageToBuffer } from './utils/gridFS-service.js';
import * as fs from 'fs';

const PROTO_PATH = "proto/activity.proto";
const SERVER_IP = process.env.SERVER_IP;
const PORT = process.env.ACTIVITY_PORT; 

const privateKey = fs.readFileSync('/opt/app-root/src/tls/tls.key');
const certificate = fs.readFileSync('/opt/app-root/src/tls/tls.crt');
const ca = fs.readFileSync('/opt/app-root/src/tls/ca.crt');

// const credentials = grpc.ServerCredentials.createSsl(
//   ca,
//   [{ cert_chain: certificate, private_key: privateKey }],
//   false
// ); 

const credentials = grpc.ServerCredentials.createInsecure(); 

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
connectDB()
  .then(() => {
    console.log("MongoDB connection successful");
  })
  .catch((err) => {
    console.error("MongoDB connection failed", err);
  });

// Implement your gRPC service
const server = new grpc.Server();

// Helper function to convert gRPC Timestamp to JavaScript Date
function timestampToDate(timestamp) {
  return new Date(timestamp.seconds * 1000 + timestamp.nanos / 1000000);
}

// Add service to the server
server.addService(activityProto.activity.ActivityService.service, {
  /* Activity functions */
  // Create activity
  CreateActivity: async (call, callback) => {
    try {
      let newActivity = call.request;
      // Upload media image to GridFs
      if(newActivity.media){
        try {
          const uploadedFileNames = await bucket_uploadImage(newActivity.media, newActivity.organiserid, newActivity.name);
          // Update the media field with the uploaded file names
          newActivity.media = uploadedFileNames;
          console.log(uploadedFileNames);
        } catch (err) {
          console.error('Upload error:', err);
          callback({
            code: grpc.status.INTERNAL,
            details: `Upload error: ${err.message}`,
          });
        }

      }

      const createResponse = await Activity.create(newActivity);
      
      callback(null, { _id: createResponse._id.toString() });
    } catch (error) {
      console.error("Error creating activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },
  GetActivityMedia: async (call, callback) => {
    try {
      const { media } = call.request;
      const mediaBuffers = await bucket_downloadImageToBuffer(media);
      callback(null, { mediaBuffers });
    } catch (error) {
      console.error("Error getting media:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },
  // Find all activities with optional filtering by activityid or organiserid
  FindAllActivities: async (call, callback) => {
    try {
      // Extract the optional parameters from the request
      const { activityid, organiserid } = call.request;

      // Create a query object
      let query = {};

      // Filters to the query by activityid or userid
      if (activityid) {
        query._id = activityid; 
      }
      if (organiserid) {
        query.organiserid = organiserid;
      }

      // Find the activities based on the query
      const activities = await Activity.find(query);

      // Return the found activities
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
      const updatedActivity = await Activity.findOneAndUpdate(
        { _id: activityUpdates._id },
        activityUpdates,
        { new: true }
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

  /* User activity functions */
  // Create user activity
  CreateUserActivity: async (call, callback) => {
    try {
      let newUserActivity = call.request;

      // Convert gRPC Timestamp to JavaScript Date before saving
      if (
        newUserActivity.datetime.seconds == 0 &&
        newUserActivity.datetime.nanos == 0
      ) {
        // Default to now
        newUserActivity.datetime = new Date();
      } else {
        newUserActivity.datetime = timestampToDate(newUserActivity.datetime);
      }

      const createResponse = await UserActivity.create(newUserActivity);
      callback(null, { _id: createResponse._id.toString() });
    } catch (error) {
      console.error("Error creating activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find all user activities with optional filtering by activityid or userid
  FindAllUserActivities: async (call, callback) => {
    try {
      // Extract the optional parameters from the request
      const { activityid, userid } = call.request;

      // Create a query object
      let query = {};

      // Filters to the query by activityid or userid
      if (activityid) {
        query.activityid = activityid; 
      }
      if (userid) {
        query.userid = userid;
      }

      // Find the activities based on the query
      const userActivities = await UserActivity.find(query);

      const response = { useractivities: userActivities.map(activity => activity.toObject()) };

      // Return the found user activities
      callback(null, response);
    } catch (error) {
      console.error("Error finding all user activities:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find one user activity by ID
  FindOneUserActivity: async (call, callback) => {
    try {
      const userActivity = await UserActivity.findOne({
        _id: call.request._id,
      });
      if (userActivity) {
        callback(null, userActivity.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User activity not found",
        });
      }
    } catch (error) {
      console.error("Error finding one user activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Update user activity
  UpdateUserActivity: async (call, callback) => {
    try {
      const userActivityUpdates = call.request;

      // Remove empty keys
      Object.keys(userActivityUpdates).forEach((key) => {
        if (userActivityUpdates[key] === "") {
          delete userActivityUpdates[key];
        }
      });

      // Convert gRPC Timestamp to JavaScript Date before saving
      userActivityUpdates.datetime = timestampToDate(
        userActivityUpdates.datetime
      );

      // Find and update the activity
      const updatedUserActivity = await UserActivity.findOneAndUpdate(
        { _id: userActivityUpdates._id },
        userActivityUpdates,
        { new: true }
      );

      if (updatedUserActivity) {
        callback(null, updatedUserActivity.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User activity not found",
        });
      }
    } catch (error) {
      console.error("Error updating user activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Delete user activity by ID
  DeleteUserActivity: async (call, callback) => {
    try {
      const { activityid, userid } = call.request;
  
      let query = {};
      if (activityid) {
        query.activityid = activityid;
      }
      if (userid) {
        query.userid = userid;
      }
  
      if (Object.keys(query).length === 0) {
        return callback({
          code: grpc.status.INVALID_ARGUMENT,
          details: "Either activityID or userID must be provided",
        });
      }
  
      const result = await UserActivity.deleteOne(query);
  
      if (result.deletedCount > 0) {
        callback(null, {}); // Return success
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User activity not found",
        });
      }
    } catch (error) {
      console.error("Error deleting user activity:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },
});

// Start server
const reflection = new ReflectionService(packageDefinition);
reflection.addToServer(server);

server.bindAsync(
  `${SERVER_IP}:${PORT}`,
  // grpc.ServerCredentials.createInsecure(),
  credentials,
  () => {
    console.log(`Server running at http://${SERVER_IP}:${PORT}`);
  }
);
