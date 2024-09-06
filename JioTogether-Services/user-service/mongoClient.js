import mongoose from 'mongoose';

// Establish a MongoDB connection using Mongoose
export const connectDB = async () => {
  try {
    await mongoose.connect(`mongodb+srv://root:abangbongba@tanzu.z33re.mongodb.net/tanzu`, {
      useNewUrlParser: true,
      useUnifiedTopology: true,
      user: root,
      pass: abangbongba,
    });
    console.log("Connected to MongoDB");
  } catch (err) {
    console.error("Error connecting to MongoDB", err);
  }
};

// Define the User schema
const UserSchema = new mongoose.Schema({
  UserID: {
    type: String, // UID for the activity
    required: true,
    unique: true,
  },
  Username: {
    type: String,
    required: true,
  },
  Firstname: {
    type: String,
    required: true,
  },
  DOB: {
    type: Date,
    required: true,
  },
  Email: {
    type: String,
    required: true,
  },
  Contact: {
    type: Number,
    required: true,
  },
  Password: {
    type: String,
    required: true,
  },
  Role: {
    type: Number,
    required: true,
  },
  Points: {
    type: Number,
    required: false,
  },
  RerferralID: {
    type: String, //same as username
    required: false,
  },
  Interests: {
    type: [String],
    required: false,
  },
  Qrhash: {
    type: String,
    required: true,
  },
  Qrfile: {
    type: String,
    required: true,
  },
}, {
  timestamps: false,  
  collection: 'User',  
});

// Create the Activity model
export const User = mongoose.model('User', UserSchema);
