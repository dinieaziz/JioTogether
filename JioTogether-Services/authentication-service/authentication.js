// Import the necessary modules
import * as grpc from "@grpc/grpc-js";
import * as protoLoader from "@grpc/proto-loader";
import { ReflectionService } from '@grpc/reflection';
import { User, connectDB } from "./mongoClient.js";
import jwt from "jsonwebtoken";
import crypto from 'crypto';
import * as fs from 'fs';

const PROTO_PATH = "proto/auth.proto";
const SERVER_IP = process.env.SERVER_IP;
const PORT = process.env.AUTHENTICATION_PORT;
const JWT_SECRET = process.env.JWT_SECRET; /* To be stored in Openshift Secrets */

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
const authProto = grpc.loadPackageDefinition(packageDefinition);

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
server.addService(authProto.auth.AuthService.service, {
  // Login user
  Login: async (call, callback) => {
    const user = call.request;
    try {
      // Hash the input password from the login request
      const hashedPassword = hashPassword(user.password);
      print("Hashed password: ", hashedPassword);

      // Find the user with the hashed password in the database
      const loginResponse = await User.findOne({ username: user.username, password: hashedPassword });
      print("Login response: ", loginResponse);
      if (loginResponse) {
        // Generate a token
        const token = jwt.sign(
          { userId: loginResponse._id },  
          JWT_SECRET,  // Secret key
          { expiresIn: '2y' }  // Token expiration time (2 years)
        );
        
        callback(null, { token });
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
  // Validate Token
  ValidateToken: async (call, callback) => {
    const { token } = call.request;
    try {
      // Verify the token with the secret key
      const decoded = jwt.verify(token, JWT_SECRET);

      // Return decoded if valid
      callback(null, decoded);
    } catch (error) {
      console.error("Error validating token:", error);
      callback({
        code: grpc.status.UNAUTHENTICATED,
        details: "Invalid token",
      });
    }
  }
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
   