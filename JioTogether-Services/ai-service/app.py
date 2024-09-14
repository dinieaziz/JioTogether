from utils import *
from flask import Flask, request, jsonify
from openai import OpenAI
from flask_cors import CORS
from bson import ObjectId
import pymongo
import pandas as pd

app = Flask(__name__)
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
CORS(app)

# Connect to MongoDB
client = pymongo.MongoClient(CONN_URL)
db = client[DATABASE]
# user_collection = db['User']
# activity_collection = db['Activity']
# reward_collection = db['Reward']
# user_activity_collection = db['UserActivity']
# user_reward_collection = db['UserReward']

@app.route('/')
def index():
  return "HELLO LIONEL SIM! This is the AI service for JioTogether."

@app.route('/parse-activity', methods=['POST'])
def parse_activity():
  # Initialise response
  response = {
    'status': False,
    'data': None,
    'message': "Erroneous response"
  }
  
  # Ensure file is provided
  if('image' not in request.files):
      response['message'] = "No image provided"
      # Return response
      return jsonify(response)
  else:
    file = request.files['image']
    if file:
      # Save file
      file_ext = re.match(r'.+(\..+)', file.filename).group(1)
      
      # Only accept JPEG images
      if file_ext not in ['.jpg', '.jpeg']:
        response['message'] = "Invalid file format"
        return jsonify(response)
      
      filename = get_hash(file.filename)
      file_path = os.path.join(app.config['UPLOAD_FOLDER'], filename + file_ext)
      file.save(file_path)

      # Upload image to NVCF API
      asset_id = upload_asset(open(file_path, "rb"), "Input Image")
      
      # Invoke OCR model
      inputs = {"image": f"{asset_id}", "render_label": False}
      asset_list = f"{asset_id}"
      headers = {
          "Content-Type": "application/json",
          "NVCF-INPUT-ASSET-REFERENCES": asset_list,
          "NVCF-FUNCTION-ASSET-IDS": asset_list,
          "Authorization": f"Bearer {NVAPI}",
      }
      
      # Parse response from OCR model
      model_response = requests.post(OCR_URL, headers=headers, json=inputs)
      with open(f"{UPLOAD_FOLDER}/{filename}.zip", "wb") as out:
          out.write(model_response.content)
      with zipfile.ZipFile(f"{UPLOAD_FOLDER}/{filename}.zip", "r") as z:
          z.extractall(f"{UPLOAD_FOLDER}/{filename}")
    
      # Extract data from response
      list_files = os.listdir(f"{UPLOAD_FOLDER}/{filename}")
      for file in list_files:
        if file.endswith('.response'):
            response_file = file
      with open(f"{UPLOAD_FOLDER}/{filename}/{response_file}") as file:
          data = json.load(file)

      # Get extracted text
      extracted_text = ""
      for i in data['metadata']:
        extracted_text += " " + i['label']
      extracted_text = extracted_text.strip()
      
      # Retrieve information from extracted text
      prompt = f"Given the following event invitation text, extract and format the relevant information into the specified fields. Ensure that any non-relevant information is ignored and that missing fields are left blank. The input is : \"{extracted_text}\"" 
      prompt += """
                  The required fields are:
                  - name: The name of the event.
                  - description: A brief description of the event.
                  - startdate: The start date of the event (in DD-MM-YYYY format).
                  - enddate: The end date of the event (in DD-MM-YYYY format), if applicable.
                  - starttime: The start time of the event (in HH:MM format, 24-hour clock).
                  - endtime: The end time of the event (in HH:MM format, 24-hour clock), if applicable.
                  - duration: The duration of the event (in hours or days).
                  - locationname: The name of the venue where the event will take place.
                  - locationline1: The first line of the venue’s address.
                  - locationline2: The second line of the venue’s address, if applicable.
                  - locationpostal: The postal code of the venue.
                  - Additionally, automatically add the top five most relevant tags to categorise the event.
              
                  Your output should be just a json object. Do not give any other output or explanations other than the information in the json format: {"name": "", "description": "", "startdate": "", "enddate": "", "starttime": "", "endtime": "", "duration": "", "locationname": "", "locationline1": "", "locationline2": "", "locationpostal": "", "tags": ["", ""]}
              
                  Examples of expected input-output pairs are:
                  Input: "You are invited to the Annual Charity Gala at The Grand Ballroom on October 5, 2024, from 6 PM to 11 PM. Address: 123 Main St, Suite 200, New York, NY, 10001."
                  Expected Output: { "name": "Annual Charity Gala", "description": "", "startdate": "05-10-2024", "enddate": "05-10-2024", "starttime": "18:00", "endtime": "23:00", "duration": "5 hours", "locationname": "The Grand Ballroom", "locationline1": "123 Main St", "locationline2": "Suite 200, New York, NY", "locationpostal": "10001", "tags": ["Charity", "Gala", "Fundraising", "Social", "Philanthropy"] }
              
                  Input: JOIN US! LION BEFRIENDERS SINGAPORE Connecting Seniors, Enriching Lives UNDERSTANDING AGEING PROCESS THROUGH EXPERIENTIAL LEARNING GERT Suit Workshop 17 July 2024, 10am - 1pm 20 July 2024, 10am - 1pm www.lionsbefrienders.org.sg/workshops-and-trainings
                  Expected Output: {"name": "GERT Suit Workshop", "description": "Understanding Ageing Process through Experiential Learning", "startdate": "17-07-2024", "enddate": "20-07-2024", "starttime": "10:00", "endtime": "13:00", "duration": "3 hours (per session), 2 sessions", "locationname": "Lion Befrienders", "locationline1": "", "locationline2": "", "locationpostal": "", "tags": ["Ageing", "Experiential Learning", "Seniors", "Workshop", "Elderly Care"] }
              """
      client = OpenAI(base_url = LLM_URL, api_key = NVAPI)
      completion = client.chat.completions.create(
        model="meta/llama-3.1-405b-instruct",
        messages=[{"role":"user","content": prompt}],
        temperature=0.2,
        top_p=0.7,
        max_tokens=1024,
        stream=False
      )

      # Use a regular expression to find the JSON block
      json_match = re.search(r'```(.*?)```', completion.choices[0].message.content, re.DOTALL)
      if json_match:
          json_string = json_match.group(1).strip()  # Extract the content within the backticks
      else:
          json_string ={
            "name": "",
            "description": "",
            "startdate": "",
            "enddate": "",
            "starttime": "",
            "endtime": "",
            "duration": "",
            "locationname": "",
            "locationline1": "",
            "locationline2": "",
            "locationpostal": "",
            "tags": []
          }
      
      # Update response
      response['status'] = True
      response['data'] = json_string
      response['message'] = "Successfully parsed activity"
      
      # Return response
      print(json.dumps(response, indent=4))
      return jsonify(response)

@app.route('/get-insights', methods=['POST'])
def get_insights():
  # Initialise response
  response = {
    'status': False,
    'data': None,
    'message': "Erroneous response"
  }
    
  # Parse inputs
  org_username = request.form.get("username")
  if not org_username:
      response['message'] = "No username provided!"
      return jsonify(response)
  else:
    # Find user
    user = db.User.find_one({"username": org_username})
    if not user:
        response['message'] = "Invalid username provided!"
        return jsonify(response)
    elif user['role'] == 1:
        response['message'] = "Non-organisation user!"
        return jsonify(response)
    
    # Get organisation ID
    org_id = str(user["_id"])
    
    """ Get records from database """
    # Get all activities associated with the organisation
    list_activities = list(db.Activity.find({}))
    # list_activities = list(db.Activity.find({'organiserid': org_id})) # Filter activities by organiser ID
    list_activity_id = [str(activity["_id"]) for activity in list_activities]

    # Get all associated user_activity records
    list_normal_users = [str(user["_id"]) for user in db.User.find({"role": 1})]
    list_user_activity = list(db.UserActivity.find({'activityid': {'$in': list_activity_id}, 'userid': {'$in': list_normal_users}}))
    list_user_id = [ObjectId(user_activity["userid"]) for user_activity in list_user_activity]

    # Get all associated users
    list_users = list(db.User.find({'_id': {'$in': list_user_id}}))

    # Get rewards
    list_rewards = list(db.Reward.find({}))
    list_user_reward = list(db.UserReward.find({}))

    """ Convert into dataframes """
    df_activity = pd.DataFrame(list_activities)
    df_user = pd.DataFrame(list_users)
    df_user_activity = pd.DataFrame(list_user_activity)
    df_reward = pd.DataFrame(list_rewards)
    df_user_reward = pd.DataFrame(list_user_reward)

    # Preprocess activity
    df_activity['address'] = df_activity['locationline1'].str.strip() + ', ' + df_activity['locationline2'].str.strip() + ', ' + df_activity['locationpostal'].str.strip()
    df_activity['location'] = df_activity['locationname'].str.strip()
    df_activity['activityid'] = df_activity['_id']
    df_activity['participantcapacity'] = df_activity['noparticipants']
    df_activity['volunteercapacity'] = df_activity['novolunteers']
    df_activity = df_activity[['activityid', 'organiserid', 'name', 'description', 'duration', 'startdate', 'starttime', 'enddate', 'endtime', 'location', 'address', 'participantcapacity', 'volunteercapacity']]

    # Preprocess user
    df_user['name'] = df_user['firstname'].str.strip() + ' ' + df_user['lastname'].str.strip()
    df_user['interests'] = df_user['interests'].apply(lambda x: ', '.join(x))
    df_user['userid'] = df_user['_id']
    df_user = df_user[['userid', 'username', 'name', 'dob', 'email', 'contact', 'interests']]

    # Preprocess reward
    df_reward['rewardid'] = df_reward['_id']
    df_reward['available'] = df_reward['availableQuantity']
    df_reward = df_reward[['rewardid', 'name', 'description', 'quantity', 'available', 'points']]

    # Preprocess user-activity
    df_user_activity['status'] = df_user_activity['status'].replace({0: 'cancelled',1: 'reserved',2: 'volunteered',3: 'attended'})
    df_user_activity = df_user_activity[['userid', 'activityid', 'status', 'rating']]

    # Preprocess user-reward
    df_user_reward['status'] = df_user_reward['status'].replace({'PENDING': 'redeemed', 'CLAIMED': 'collected', 'EXPIRED': 'expired'})
    df_user_reward = df_user_reward[['userid', 'rewardid', 'status', 'datetime']]

    # ANALYTICS HERE
    pass
    
    # Update response
    response['status'] = True
    response['data'] = {}
    response['message'] = "Successfully generated insights"
    
    # Email organisation
    # send_email(SOURCE_EMAIL, org_username, "JioTogether Insights", "Please find the insights for your organisation attached below.")
    
    # Return response
    print(json.dumps(response, indent=4))
    return jsonify(response)

if __name__ == '__main__':
  # Start Flask app
  # app.run(port=FLASK_PORT, host=FLASK_HOST)
  app.run(host=FLASK_HOST, port=FLASK_PORT, threaded=FLASK_THREADED, debug=FLASK_DEBUG, ssl_context=('/opt/app-root/src/tls/tls.crt', '/opt/app-root/src/tls/tls.key'))