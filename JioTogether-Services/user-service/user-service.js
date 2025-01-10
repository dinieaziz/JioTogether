// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { User, connectDB } from "./mongoClient.js";
import { ReflectionService } from "@grpc/reflection";
import { generate_qr } from "./utils/qr-service.js";
import {bucket_uploadImage,bucket_downloadImageToBuffer} from "./utils/gridFS-service.js";
import * as fs from "fs";
import crypto from 'crypto';

const PROTO_PATH = "proto/user.proto";
const SERVER_IP = process.env.SERVER_IP;
const PORT = process.env.USER_PORT;

const privateKey = fs.readFileSync("/opt/app-root/src/tls/tls.key");
const certificate = fs.readFileSync("/opt/app-root/src/tls/tls.crt");
const ca = fs.readFileSync("/opt/app-root/src/tls/ca.crt");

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
const userProto = grpc.loadPackageDefinition(packageDefinition);

// MongoDB connection
connectDB().then(() => {
    console.log("MongoDB connection successful");
  }).catch((err) => {
    console.error("MongoDB connection failed", err);
  });

// Implement your gRPC service
const server = new grpc.Server();

// Helper function to hash the password using SHA-256
const hashPassword = (password) => {
  return crypto.createHash('sha256').update(password).digest('hex');
};

// Add service to the server
server.addService(userProto.user.UserService.service, {
  // Create user
  CreateUser: async (call, callback) => {
    try {
      let newUser = call.request;

      // Check if referalid is provided
      if (newUser.referralid && newUser.referralid.trim() !== "") {
        const referalUser = await User.findOne({ username: newUser.referralid });
        if (!referalUser) {
          callback({
            code: grpc.status.NOT_FOUND,
            details: "Referal user not found",
          });
          return;
        }else{
          // Add points to the referal user
          await User.updateOne(
            { _id: referalUser._id },
            { $inc: { points: 50 } }
          );
          // Add points to the new user
          newUser.points = 50;
          // Remove referralid from the new user
          delete newUser.referralid;
        }
      }
      
      // Hash the password before saving the user
      newUser.password = hashPassword(newUser.password);

      // Create the user in MongoDB
      const createResponse = await User.create(newUser);
      const createdUser = createResponse.toObject();

      // Generate QR Code
      const { file_name, temp_file, hash } = await generate_qr(
        createdUser._id,
        createdUser.username
      );

      // Upload QR Code image to GridFS
      await bucket_uploadImage(temp_file, file_name);

      // Update the created user
      await User.updateOne(
        { _id: createdUser._id },
        { $set: { qrhash: hash, qrfile: file_name } }
      );

      // Send back the updated user
      const updatedUser = await User.findOne({ _id: createdUser._id });

      console.log("User created successfully:", updatedUser);

      callback(null, updatedUser.toObject());
    } catch (error) {
      console.error("Error creating user: ", error);
      callback({
        code: grpc.status.INTERNAL,
        details: `Internal server error: ${error}`,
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

  // Find one user by ID or QR Hash
  FindOneUser: async (call, callback) => {
    try {
      // Extract the optional parameters from the request
      const { userid, qrhash } = call.request;

      // Create a query object
      let query = {};

      // Filters to the query by userid or qrhash
      if (userid) {
        query._id = userid;
      }
      if (qrhash) {
        query.qrhash = qrhash;
      }

      // Find user based on the query
      const user = await User.findOne(query);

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

      // If the password is being updated, hash the new password with SHA-256
      if (userUpdates.password) {
        userUpdates.password = hashPassword(userUpdates.password);
      }

      // Find and update the user
      const updatedUser = await User.findOneAndUpdate(
        { _id: userUpdates._id },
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
      const _id = call.request._id;
      const result = await User.deleteOne({ _id: _id });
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

  // Get QR Code by file name
  GetQRCode: async (call, callback) => {
    try {
      const file_name = call.request.qrfile;

      // Call the download function to get file as Buffer
      const fileBuffer = await bucket_downloadImageToBuffer(file_name);

      callback(null, { file: fileBuffer });
    } catch (error) {
      console.error("Error finding QR Code: ", error);
      callback({
        code: grpc.status.INTERNAL,
        details: `Error finding QR Code: ${error.message}`,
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
    console.log(`Server running at https://${SERVER_IP}:${PORT}`);
  }
);
