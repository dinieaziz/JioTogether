// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { User, connectDB } from "./mongoClient.js";

const PROTO_PATH = "proto/user.proto";
const SERVER_IP = "0.0.0.0";
const PORT = 5000;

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
    // Login user
    Login: async (call, callback) => {
        const user = call.request;
        try {
        const loginResponse = await User.findOne({ username: user.username, password: user.password });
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
    }
});

// Start server
server.bindAsync(
    `${SERVER_IP}:${PORT}`,
    grpc.ServerCredentials.createInsecure(),
    () => {
      console.log(`Server running at http://${SERVER_IP}:${PORT}`);
    }
);
   