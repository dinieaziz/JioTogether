// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { User, connectDB } from "./mongoClient.js";
import { ReflectionService } from '@grpc/reflection';
// import crypto from 'crypto';
// import axios from 'axios';
import { generate_qr } from './utils/qr-service.js';
import { bucket_uploadImage } from './utils/gridFS-service.js';
import * as fs from 'fs';

const PROTO_PATH = "proto/user.proto";
const SERVER_IP = "0.0.0.0";
const PORT = 5001;
const privateKey = fs.readFileSync('/opt/app-root/src/tls/tls.key');
const certificate = fs.readFileSync('/opt/app-root/src/tls/tls.crt');
const ca = fs.readFileSync('/opt/app-root/src/tls/ca.crt');

const credentials = grpc.ServerCredentials.createSsl(
  ca,
  [{ cert_chain: certificate, private_key: privateKey }],
  false
);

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

      // Create the user in MongoDB
      const createResponse = await User.create(newUser);
      const createdUser = createResponse.toObject();
      
      /*
      // Generate QR Code by calling the Express API
      const qrResponse = await axios.post(
        'http://localhost:5003/generate-qr',
        {
          id: createdUser._id,
          username: createdUser.username,
        },
        {
          headers: {
            'Content-Type': 'application/json'
          }
        }
      );

      if (qrResponse.status !== 200) {
        throw new Error('Failed to generate QR code');
      }

      // Parse the response to get qrfile
      const qrData = qrResponse.data;
      const qrFile = qrData.filename;
      
      // Generate qrhash based on the user's id and username (same logic as in Express)
      const qrHash = crypto.createHash('sha256').update(createdUser._id + createdUser.username).digest('hex');

      // Update the user with qrhash and qrfile
      await User.updateOne(
        { _id: createdUser._id },
        { $set: { qrhash: qrHash, qrfile: qrFile } }
      );
      */
      
      // Generate QR Code
      const { file_name, temp_file, qrHash } = await generate_qr(createdUser._id, createdUser.username);

      // Upload QR Code image to GridFS
      await bucket_uploadImage(temp_file, file_name);

      // Update the created user
      await User.updateOne(
        { _id: createdUser._id },
        { $set: { qrhash: qrHash, qrfile: file_name } }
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

  // Find one user by ID
  FindOneUser: async (call, callback) => {
    try {
      const user = await User.findOne({ _id: call.request._id });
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
});

// Start server
const reflection = new ReflectionService(packageDefinition);
reflection.addToServer(server);

server.bindAsync(
  `${SERVER_IP}:${PORT}`,
  credentials,
  () => {
    console.log(`Server running at https://${SERVER_IP}:${PORT}`);
  }
);
 
