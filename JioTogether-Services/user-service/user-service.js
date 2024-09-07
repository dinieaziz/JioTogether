// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { User, connectDB } from "./mongoClient.js";

const PROTO_PATH = "proto/user.proto";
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
const userProto = grpc.loadPackageDefinition(packageDefinition);

// MongoDB connection
connectDB().then(() => {
   console.log("MongoDB connection successful");
 }).catch((err) => {
   console.error("MongoDB connection failed", err);
 });

// Implement your gRPC service
const server = new grpc.Server();

// Add service to the server
server.addService(userProto.user.UserService.service, {
  // Create user
  CreateUser: async (call, callback) => {
    try {
      let newUser = call.request;
      console.log("New user:", newUser);
      const createResponse = await User.create(newUser); // newUser.save();
      console.log("Response:", createResponse);
      callback(null, createResponse.toObject());
    } catch (error) {
      console.error("Error creating user:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find all users
  FindAllUsers: async (call, callback) => {
    try {
      const users = await User.find();
      callback(null, { users });
    } catch (error) {
      console.error("Error finding all users:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Find one user by ID
  FindOneUser: async (call, callback) => {
    try {
      const user = await User.findOne({ userid: call.request.userid });
      if (user) {
        callback(null, user.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User not found",
        });
      }
    } catch (error) {
      console.error("Error finding one user:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Update user
  UpdateUser: async (call, callback) => {
    try {
      const userUpdates = call.request;

      // Remove empty keys
      Object.keys(userUpdates).forEach((key) => {
        if (userUpdates[key] === "") {
          delete userUpdates[key];
        }
      });

      // Find and update the user
      const updatedUser = await User.findOneAndUpdate(
        { userid: userUpdates.userid },
        userUpdates,
        { new: true } // Return the updated document
      );

      if (updatedUser) {
        callback(null, updatedUser.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User not found",
        });
      }
    } catch (error) {
      console.error("Error updating user:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
    }
  },

  // Delete user by ID
  DeleteUser: async (call, callback) => {
    try {
      const userid = call.request.userid;
      const result = await User.deleteOne({ userid: userid });
      if (result.deletedCount > 0) {
         callback(null, null);
      } else {
         callback({
           code: grpc.status.NOT_FOUND,
           details: "User not found",
         });
      }
   } catch (error) {
      console.error("Error deleting user:", error);
      callback({
        code: grpc.status.INTERNAL,
        details: "Internal server error",
      });
   }
  },

  // Login user
  Login: async (call, callback) => {
    const user = call.request;
    try {
      const loginResponse = await User.findOne({ Uusername: user.username, password: user.password });
      if (loginResponse) {
        callback(null, loginResponse.toObject());
      } else {
        callback({
          code: grpc.status.NOT_FOUND,
          details: "User not found or invalid credentials",
        });
      }
    } catch (error) {
      console.error("Error during login:", error);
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
 