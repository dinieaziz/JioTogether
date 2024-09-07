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

// Define the Reward schema
const RewardSchema = new mongoose.Schema({
  RewardID: {
    type: String, // UID for the reward
    required: true,
    unique: true,
  },
  Name: {
    type: String,
    required: true,
  },
  Description: {
    type: String,
    required: true,
  },
  Quantity: {
    type: Number,
    required: true,
  },
  AvailableQuantity: {
    type: Number, // Available quantity of reward after user redemptions
    required: true,
  },
  Points: {
    type: Number, // Points required to redeem the reward`
    required: true,
  }
}, {
  timestamps: true,  
  collection: 'Reward',  
});

// Define the UserReward schema
const UserRewardSchema = new mongoose.Schema({
  UserRewardID: {
    type: String, // UID for the UserReward
    required: true,
    unique: true,
  },
  UserID: {
    type: String, // Reference to the User
    required: true,
  },
  RewardID: {
    type: String, // Reference to the Reward
    required: true,
  },
  Datetime: {
    type: Date,
    required: true,
  },
  Points: {
    type: Number, 
    required: true,
  },
  Remarks: {
    type: String, 
    required: false,
  }
}, {
  timestamps: true,  
  collection: 'UserReward',  
});

// Create the Reward model
export const Reward = mongoose.model('Reward', RewardSchema);

// Create the Reward model
export const UserReward = mongoose.model('UserReward', UserRewardSchema);