import mongoose from 'mongoose';

// Establish a MongoDB connection using Mongoose
export const connectDB = async () => {
  try {
    await mongoose.connect(`mongodb+srv://root:abangbongba@tanzu.z33re.mongodb.net/tanzu`, {
      user: "root",
      pass: "abangbongba",
    });
    console.log("Connected to MongoDB");
  } catch (err) {
    console.error("Error connecting to MongoDB", err);
  }
};

// Define the Activity schema
const ActivitySchema = new mongoose.Schema({
  // _id: {
  //   type: String, // UID for the activity
  //   required: false,
  //   unique: true,
  // },
  organiserid: {
    type: String,
    required: true,
  },
  name: {
    type: String,
    required: true,
  },
  description: {
    type: String,
    required: true,
  },
  noparticipants: {
    type: Number,
    required: true,
  },
  novolunteers: {
    type: Number,
    required: true,
  },
  startdate: {
    type: String,
    required: true,
  },
  enddate: {
    type: String,
    required: true,
  },
  starttime: {
    type: String,
    required: true,
  },
  endtime: {
    type: String,
    required: true,
  },
  duration: {
    type: String,
    required: true,
  },
  locationname: {
    type: String,
    required: true,
  },
  locationline1: {
    type: String,
    required: true,
  },
  locationline2: {
    type: String,
    required: true,
  },
  locationpostal: {
    type: String,
    required: true,
  },
  media: {
    type: [String],  // Array of strings (e.g., URLs or file paths)
    required: false,
  },
  tags: {
    type: [String],  // Array of tags
    required: false,
  },
}, {
  timestamps: false,  
  collection: 'Activity',
  versionKey: false,
});

// Define the UserActivity schema
const UserActivitySchema = new mongoose.Schema({
  // _id: {
  //   type: String, // UID for the UserActivity
  //   required: true,
  //   unique: true,
  // },
  userid: {
    type: String, // Reference to the User
    required: true,
  },
  activityid: {
    type: String, // Reference to the Activity
    required: true,
  },
  datetime: {
    type: Date,
    required: true,
  },
  status: {
    type: Number,
    required: true,
  },
  rating: {
    type: Number,
    required: false,
  }
}, {
  timestamps: false,  
  collection: 'UserActivity',
  versionKey: false,
});


// Create the Activity model
export const Activity = mongoose.model('Activity', ActivitySchema);

// Create the UserActivity model
export const UserActivity = mongoose.model('UserActivity', UserActivitySchema);
