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

// Define the Activity schema
const ActivitySchema = new mongoose.Schema({
  ActivityID: {
    type: String, // UID for the activity
    required: true,
    unique: true,
  },
  OrganiserID: {
    type: String,
    required: true,
  },
  Name: {
    type: String,
    required: true,
  },
  Description: {
    type: String,
    required: true,
  },
  RegisterCode: {
    type: Number,
    required: true,
  },
  NoParticipants: {
    type: Number,
    required: true,
  },
  NoVolunteers: {
    type: Number,
    required: true,
  },
  DateInfo: {
    type: Date,
    required: true,
  },
  Location: {
    type: {
        latitude: Number,
        longitude: Number,
    },
    required: true,
  },
  Media: {
    type: [String],  // Array of strings (e.g., URLs or file paths)
    required: false,
  },
  Tags: {
    type: [String],  // Array of tags
    required: false,
  },
}, {
  timestamps: false,  
  collection: 'Activity',  
});

// Define the UserActivity schema
const UserActivitySchema = new mongoose.Schema({
  UserActivityID: {
    type: String, // UID for the UserActivity
    required: true,
    unique: true,
  },
  UserID: {
    type: String, // Reference to the User
    required: true,
  },
  ActivityID: {
    type: String, // Reference to the Activity
    required: true,
  },
  Datetime: {
    type: Date,
    required: true,
  },
  Status: {
    type: Number,
    required: true,
  },
  Rating: {
    type: Number,
    required: false,
  }
}, {
  timestamps: false,  
  collection: 'UserActivity',  
});


// Create the Activity model
export const Activity = mongoose.model('Activity', ActivitySchema);

// Create the UserActivity model
export const UserActivity = mongoose.model('UserActivity', UserActivitySchema);
