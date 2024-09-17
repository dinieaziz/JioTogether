from faker import Faker
import random
import hashlib
import datetime
from pymongo import MongoClient

# Initialize Faker and MongoDB connection
fake = Faker()
client = MongoClient('mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net')
db = client['testing']

# Utility to create a SHA256 hash for the QR code
def generate_qrhash(user_id, username):
    hash_input = f"{user_id}{username}"
    return hashlib.sha256(hash_input.encode()).hexdigest()

# Generate fake data for the User collection
def generate_fake_users(n=100):
    users = []
    for i in range(n):
        firstname = fake.first_name()
        lastname = fake.last_name()
        username = f"{firstname.lower()}{random.randint(1, 1000)}"
        # user_id = fake.uuid4()
        dob = fake.date_of_birth(minimum_age=18, maximum_age=90).strftime('%d-%m-%Y')  # Convert to string
        role = random.choice([1, 2]) if i < n - 1 else 2 
        points = random.randint(0, 5000)
        qrhash = generate_qrhash("random", username)
        interests = [fake.word() for _ in range(random.randint(1, 5))]  # Random topics of interest
        description = fake.text() if role == 2 else ""
        user = {
            # "_id": user_id,
            "username": username,
            "firstname": firstname, 
            "lastname": lastname,
            "dob": dob,
            "email": fake.email(),
            "contact": fake.phone_number(),
            "password": hashlib.sha256("password".encode()).hexdigest(),
            "role": role,
            "points": points,
            "referralid": username,
            "interests": interests,
            "qrhash": qrhash,
            "qrfile": fake.file_name(),
            "description": description,
        }
        users.append(user)
    db.User.insert_many(users)

# Generate fake data for the Activity collection
def generate_fake_activities(n=50, organiser_ids=[]):
    activities = []
    for _ in range(n):
        organiserid = str(random.choice(organiser_ids))
        start_date_obj = fake.date_this_year(before_today=True, after_today=False)
        start_date = start_date_obj.strftime('%d-%m-%Y')  # Convert to string for storing
        end_date_obj = start_date_obj + datetime.timedelta(days=random.randint(0, 10))
        end_date = end_date_obj.strftime('%d-%m-%Y')  # Convert to string for storing
        activity = {
            # "_id": fake.uuid4(),
            "organiserid": organiserid,
            "name": fake.sentence(nb_words=5),
            "description": fake.text(),
            "noparticipants": random.randint(5, 100),
            "novolunteers": random.randint(0, 10),
            "startdate": start_date,
            "enddate": end_date,
            "starttime": datetime.datetime.strptime(fake.time(), "%H:%M:%S").strftime("%H:%M"),
            "endtime": datetime.datetime.strptime(fake.time(), "%H:%M:%S").strftime("%H:%M"),
            "duration": f"{random.randint(0, 12)}h {random.randint(0, 59)}m",
            "locationname": fake.company(),
            "locationline1": fake.street_address(),
            "locationline2": fake.secondary_address(),
            "locationpostal": fake.postcode(),
            "media": [fake.file_name() for _ in range(random.randint(1, 3))],
            "tags": [fake.word() for _ in range(random.randint(1, 5))]
        }
        activities.append(activity)
    db.Activity.insert_many(activities)

# Generate fake data for the Reward collection
def generate_fake_rewards(n=20):
    rewards = []
    for _ in range(n):
        reward = {
            # "_id": fake.uuid4(),
            "name": fake.word(),
            "description": fake.text(),
            "quantity": random.randint(10, 100),
            "availableQuantity": random.randint(0, 100),
            "points": random.randint(50, 1000),
        }
        rewards.append(reward)
    db.Reward.insert_many(rewards)

# Generate fake data for User-Activity (history)
def generate_fake_user_activity(n=200, user_ids=[], activity_ids=[]):
    user_activities = []
    for _ in range(n):
        status = random.choice([1, 2, 3])
        user_activity = {
            # "_id": fake.uuid4(),
            "userid": str(random.choice(user_ids)),
            "activityid": str(random.choice(activity_ids)),
            "datetime": fake.date_time_this_year().strftime('%d-%m-%Y %H:%M:%S'),
            "status": status,
            "rating": random.randint(1, 5) if status == 3 else None,  # Only rate completed activities
        }
        user_activities.append(user_activity)
    db.UserActivity.insert_many(user_activities)

# Generate fake data for User-Reward (point history)
def generate_fake_user_rewards(n=100, user_ids=[], reward_ids=[]):
    user_rewards = []
    for _ in range(n):
        reward_id = str(random.choice(reward_ids))
        status = random.choice(['PENDING', 'CLAIMED', 'EXPIRED'])
        points = random.randint(-500, 500)
        user_reward = {
            # "_id": fake.uuid4(),
            "userid": str(random.choice(user_ids)),
            "rewardid": reward_id,
            "datetime": fake.date_time_this_year().strftime('%d-%m-%Y %H:%M:%S'),
            "points": points,
            "status": status,
            "remarks": fake.sentence(),
        }
        user_rewards.append(user_reward)
    db.UserReward.insert_many(user_rewards)

# Generate fake data and insert into MongoDB
def generate_fake_data():
    # Generate users first
    generate_fake_users(200)
    users = db.User.find()
    user_ids = [user['_id'] for user in users]
    
    # Generate activities with some users as organisers
    organisers = [user['_id'] for user in db.User.find({"role": 2})]
    generate_fake_activities(50, organiser_ids=organisers)
    activities = db.Activity.find()
    activity_ids = [activity['_id'] for activity in activities]
    
    # Generate rewards
    generate_fake_rewards(50)
    rewards = db.Reward.find()
    reward_ids = [reward['_id'] for reward in rewards]
    
    # Generate user-activity history
    generate_fake_user_activity(700, user_ids=user_ids, activity_ids=activity_ids)
    
    # Generate user-reward history
    generate_fake_user_rewards(200, user_ids=user_ids, reward_ids=reward_ids)

# Run the fake data generation
generate_fake_data()
