// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { Reward, UserReward, connectDB } from "./mongoClient.js";

const PROTO_PATH = "proto/reward.proto";
const SERVER_IP = "0.0.0.0";
const PORT = 5003;

// Load the .proto file
const packageDefinition = protoLoader.loadSync(PROTO_PATH, {
  keepCase: true,
  longs: String,
  enums: String,
  defaults: true,
  oneofs: true,
});

// Obtain the package
const rewardProto = grpc.loadPackageDefinition(packageDefinition);

// MongoDB connection
connectDB().then(() => {
   console.log("MongoDB connection successful");
 }).catch((err) => {
   console.error("MongoDB connection failed", err);
 });

// Implement your gRPC service
const server = new grpc.Server();

// Add service to the server
server.addService(rewardProto.reward.RewardService.service, {
  // Create reward
  CreateReward: async (call, callback) => {
    try {
      let newReward = call.request;
      const createResponse = await Reward.create(newReward);

      callback(null, createResponse.toObject());
    } catch (error) {
      console.error("Error creating reward:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error. Reward not created.",
      });
    }
  },

  // Get all rewards
  FindAllRewards: async (call, callback) => {
    try {
      const rewards = await Reward.find();

      callback(null, { rewards });
    } catch (error) {
      console.error("Error finding all rewards:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error. Cannot find all rewards.",
      });
    }
  },
  
  // Find one reward by ID
  FindOneReward: async (call, callback) => {
    try {
        const reward = await Reward.findOne({ _id: call.request._id });
        
        if (reward) {
            callback(null, reward.toObject());
        } else {
            callback({
                code: grpc.status.NOT_FOUND,
                details: "Requested reward not found",
            });
        }
    } catch (error) {
        console.error("Error finding one reward:", error);
        callback({
            code: grpc.status.INTERNAL,
            details: "Internal server error. Requested reward not found.",
        });
    }
  },

  // Update reward
  UpdateReward: async (call, callback) => {
    try {
        const rewardUpdates = call.request;

        // Remove empty keys
        Object.keys(rewardUpdates).forEach((key) => {
          if (rewardUpdates[key] === "") {
            delete rewardUpdates[key];
          }
        });

        // Find and update the reward
        const updatedReward = await Reward.findOneAndUpdate(
            { _id: rewardUpdates._id },
            rewardUpdates,
            { new: true } // Return the updated document
        );

        if (updatedReward) {
            callback(null, updatedReward.toObject());
        } else {
            callback({
              code: grpc.status.NOT_FOUND,
              details: "Reward not found",
            });
        }
    }catch (error) {
        console.error("Error updating reward:", error);
        callback({
          code: grpc.status.INTERNAL,
          details: "Internal server error. Error updating reward.",
        });
    }
  },
  
  // Delete reward
  DeleteReward: async (call, callback) => {
    try {
        const _id = call.request._id;
        const result = await Reward.deleteOne({ _id: _id });

        if (result.deletedCount > 0) {
           callback(null, null);
        } else {
           callback({
             code: grpc.status.NOT_FOUND,
             details: "Reward not deleted and not found.",
           });
        } 
    } catch (error) {
        console.error("Error deleting reward:", error);
        callback({
          code: grpc.status.INTERNAL,
          details: "Internal server error. Unable to delete reward.",
        });
    }
  },

  /* Reward Activity */
});

// Start server
server.bindAsync(
  `${SERVER_IP}:${PORT}`,
  grpc.ServerCredentials.createInsecure(),
  () => {
    console.log(`Server running at http://${SERVER_IP}:${PORT}`);
  }
);
 