// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { ReflectionService } from '@grpc/reflection';
import { Reward, UserReward, User, connectDB } from "./mongoClient.js";
import * as fs from 'fs';

const REWARD_PROTO_PATH = "proto/reward.proto";
const USERREWARD_PROTO_PATH = "proto/user_reward.proto";
const SERVER_IP = process.env.SERVER_IP;
const PORT = process.env.REWARDS_PORT;

const privateKey = fs.readFileSync('/opt/app-root/src/tls/tls.key');
const certificate = fs.readFileSync('/opt/app-root/src/tls/tls.crt');
const ca = fs.readFileSync('/opt/app-root/src/tls/ca.crt');

const credentials = grpc.ServerCredentials.createSsl(
  ca,
  [{ cert_chain: certificate, private_key: privateKey }],
  false
);

// Load the .proto file for RewardService
const rewardPackageDefinition = protoLoader.loadSync(REWARD_PROTO_PATH, {
  keepCase: true,
  longs: String,
  enums: String,
  defaults: true,
  oneofs: true,
});

// Obtain the package
const rewardProto = grpc.loadPackageDefinition(rewardPackageDefinition);

// Load the .proto file for UserRewardService
const userRewardPackageDefinition = protoLoader.loadSync(USERREWARD_PROTO_PATH, {
  keepCase: true,
  longs: String,
  enums: String,
  defaults: true,
  oneofs: true,
});
// Obtain the package
const userRewardProto = grpc.loadPackageDefinition(userRewardPackageDefinition);

// MongoDB connection
connectDB().then(() => {
   console.log("MongoDB connection successful");
 }).catch((err) => {
   console.error("MongoDB connection failed", err);
 });

// Implement your gRPC service
const server = new grpc.Server();

// Add reward service to the server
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
});

/* User Reward Activity */
// Add user reward service to the server
server.addService(userRewardProto.userReward.userRewardService.service, {
  // Validate points, deduct from user's account, and store reward in user's account
  RedeemReward: async (call, callback) => {
    const { userid, rewardid, points, status, remarks } = call.request;

    try{
      // Find the user by the id
      const user = await User.findOne({ _id: userid });
      // Convert string to number (Point)
      const transact_points = parseInt(points);

      if (!user) {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User not found",
        });
      }

      // Check if user has enough points
      console.log("User", user);
      console.log("User points before redemption: ", user.points);
      if(transact_points > 0 && user.points < transact_points){
        callback({
          code: grpc.status.FAILED_PRECONDITION,
          details: "Insufficient points to redeem this reward",
        });
      }

      // Transact points from user's account
      user.points += transact_points;
      console.log("User points after redemption: ", user.points);
      await user.save();

      // Find the reward by the id
      // Make sure the rewardid is not empty string
      if(rewardid && rewardid.trim() !== ""){
        const reward = await Reward.findOne({ _id: rewardid });

        if (!reward) {
          callback({
            code: grpc.status.NOT_FOUND,
            details: "Reward not found",
          });
        } 

        // Check if reward is available
        if(reward.availableQuantity <= 0){
          callback({
            code: grpc.status.UNAVAILABLE,
            details: "Reward is not available",
          });
        }

        // Update reward's available quantity
        reward.availableQuantity -= 1;
        await reward.save();  
      }

      // Create new UserReward object
      const userReward = new UserReward({
        userid: userid,
        rewardid: rewardid,
        datetime: new Date().toISOString(),
        points: points,
        status: status,
        remarks: remarks,
      });
      // Save the UserReward object
      await UserReward.create(userReward);

      callback(null, { success: true, message: "Reward redeemed successfully" });

    }catch (error) {
      console.error("Error during reward redemption:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error during reward redemption",
      });
    }
  },
  // Fetch all rewards redeemed by the user from the UserReward collection
  GetUserRewards: async (call, callback) => {
    try {
      const userrewards = await UserReward.find({ userid: call.request.userid });
        
      if (userrewards) {
        callback(null, { rewards: userrewards });
      } else {
        callback({
            code: grpc.status.NOT_FOUND,
            details: "User's reward not found",
        });
      }
    } catch (error) {
      console.error("Error finding all rewards:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error. Cannot find all user's rewards.",
      });
    }
  },
  /*
  // Fetch and return the list of claimed rewards
  GetClaimedRewards: async (call, callback) => {
  
  }, 
  // Fetch and return the list of unclaimed rewards
  GetUnClaimedRewards: async (call, callback) => {

  }, 
  */
  // Update the rewards to set their status to 'CLAIMED'
  CollectReward: async (call, callback) => {
    try {
      const { userrewardid } = call.request;
      const userReward = await UserReward.findOne({ _id: userrewardid });
        
      if (userReward) {
        if(userReward.status !== "CLAIMED"){
          userReward.status = "CLAIMED";
          await userReward.save();
          callback(null, { success: true, message: "Reward claimed successfully" });
        } else {
          callback({
            code: grpc.status.ALREADY_EXISTS,
            details: "Reward already claimed",
          });
        }
      } else {
        callback({
            code: grpc.status.NOT_FOUND,
            details: "Requested reward not found",
        });
      }
    } catch (error) {
      console.error("Error finding reward:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error. Cannot find requested reward.",
      });
    }
  },
});

// Start server
const reflectionService = new ReflectionService(rewardPackageDefinition);
reflectionService.addToServer(server);

server.bindAsync(
  `${SERVER_IP}:${PORT}`,
  credentials,
  () => {
    console.log(`Server running at https://${SERVER_IP}:${PORT}`);
  }
);
 