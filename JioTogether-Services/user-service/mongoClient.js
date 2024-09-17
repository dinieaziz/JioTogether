import mongoose from 'mongoose';

// Establish a MongoDB connection using Mongoose
const MONGOURI = 'mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net';
const DBNAME = 'tanzu';
const USER_COLLECTION = 'User';

// Mongooose connection
export const connectDB = async () => {
  try {
    await mongoose.connect(`${MONGOURI}/${DBNAME}`);
    console.log("Connected to MongoDB");
  } catch (err) {
    console.error("Error connecting to MongoDB", err);
  }
};

// Define the User schema
const UserSchema = new mongoose.Schema({
  id: {
    type: String, // UID for the user
    required: false,
    unique: true,
  },
  username: {
    type: String,
    required: true,
  },
  firstname: {
    type: String,
    required: true,
  },
  lastname: {
    type: String,
    required: true,
  },
  dob: {
    type: String,
    required: true,
  },
  email: {
    type: String,
    required: true,
  },
  contact: {
    type: Number,
    required: true,
  },
  password: {
    type: String,
    required: true,
  },
  role: {
    type: Number,
    required: true,
  },
  points: {
    type: Number,
    required: false,
  },
  referralid: {
    type: String, //same as username
    required: false,
  },
  interests: {
    type: [String],
    required: false,
  },
  qrhash: {
    type: String,
    required: false,
  },
  qrfile: {
    type: String,
    required: false,
  },
  description: {
    type: String,
    required: false,
  },
}, {
  timestamps: false,  
  collection: USER_COLLECTION,  
  versionKey: false,
});

// Create the User model
export const User = mongoose.model(USER_COLLECTION, UserSchema);
