import mongoose from 'mongoose';

// Establish a MongoDB connection using Mongoose
const MONGOURI =  process.env.DB_URL;
const DBNAME = process.env.DATABASE;
const USER_COLLECTION = process.env.USER_COLLECTION;
const REWARD_COLLECTION = process.env.REWARD_COLLECTION;
const USERREWARD_COLLECTION = process.env.USERREWARD_COLLECTION;

export const connectDB = async () => {
  try {
    // await mongoose.connect(`mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net/tanzu`, {
    //   useNewUrlParser: true,
    //   useUnifiedTopology: true,
    //   user: root,
    //   pass: abangbongba,
    // });
    // console.log("Connected to MongoDB");

    await mongoose.connect(`${MONGOURI}/${DBNAME}`);
    console.log("Connected to MongoDB");
  } catch (err) {
    console.error("Error connecting to MongoDB", err);
  }
};

// Define the Reward schema
const RewardSchema = new mongoose.Schema({
  id: {
    type: String, // UID for the reward
    required: false,
    unique: true,
  },
  name: {
    type: String,
    required: true,
  },
  description: {
    type: String,
    required: true,
  },
  quantity: {
    type: Number,
    required: true,
  },
  availableQuantity: {
    type: Number, // Available quantity of reward after user redemptions
    required: true,
  },
  points: {
    type: String, // Points required to redeem the reward`
    required: true,
  }
}, {
  timestamps: true,  
  collection: REWARD_COLLECTION,
  versionKey: false,
});

// Define the UserReward schema
const UserRewardSchema = new mongoose.Schema({
  userid: {
    type: String, // Reference to the User
    required: true,
  },
  rewardid: {
    type: String, // Reference to the Reward
    required: false,
  },
  datetime: {
    type: String,
    required: true,
  },
  points: {
    type: String, 
    required: true,
  },
  status: {
    type: String,
    required: true,
  },
  remarks: {
    type: String, 
    required: false,
  }
}, {
  timestamps: true,  
  collection: USERREWARD_COLLECTION,
  versionKey: false,
});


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

// Create the Reward model
export const Reward = mongoose.model(REWARD_COLLECTION, RewardSchema);

// Create the Reward model
export const UserReward = mongoose.model(USERREWARD_COLLECTION, UserRewardSchema);

// Create the User model
export const User = mongoose.model(USER_COLLECTION, UserSchema);