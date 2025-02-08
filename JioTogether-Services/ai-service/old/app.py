from utils import *
from flask import Flask, request, jsonify
from openai import OpenAI
from flask_cors import CORS
from bson import ObjectId
import base64
import pymongo
import pandas as pd

app = Flask(__name__)
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
CORS(app)

# Connect to MongoDB
client = pymongo.MongoClient(CONN_URL)
db = client[DATABASE]

# Disable matplotlib GUI
matplotlib.use('Agg')

@app.route('/')
def home():
    return "JioTogether AI Service!"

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
      try:
          model_response = requests.post(OCR_URL, headers=headers, json=inputs, timeout=10)  # Set timeout
          model_response.raise_for_status()  # Raise error if status is not 2xx
      except requests.exceptions.RequestException as e:
          print(f"Error: Failed to fetch response from OCR API - {e}")
          response['message'] = f"Error: Failed to fetch response from OCR API - {e}"
          return jsonify(response)
          
      # Ensure response contains a valid ZIP file
      if "application/zip" in model_response.headers.get("Content-Type", ""):
          zip_path = os.path.join(UPLOAD_FOLDER, f"{filename}.zip")
          # Write the response content to a ZIP file
          with open(zip_path, "wb") as out:
              out.write(model_response.content)
              
          # Extract the ZIP file
          try:
              with zipfile.ZipFile(zip_path, "r") as z:
                  z.extractall(os.path.join(UPLOAD_FOLDER, filename))
          except zipfile.BadZipFile:
              print("Error: Received file is not a valid ZIP archive.")
              response['message'] = "Error: Received file is not a valid ZIP archive."
              return jsonify(response)
      else:
          print(f"Error: API did not return a ZIP file. Response: {model_response.text[:500]}")
          response['message'] = f"Error: API did not return a ZIP file. Response: {model_response.text[:500]}"
          return jsonify(response)
    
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
    'statistics': None,
    'wordcloud': None,
    'legend': None,
    'message': "Erroneous response"
  }
    
  # Parse inputs
  org_username = request.form.get("username")
  recipient_email = request.form.get("email")
  if not org_username:
      response['message'] = "No username provided!"
      return jsonify(response)
  if not recipient_email:
      response['message'] = "No email provided!"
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
    
    """ Get database records """
    # Get Activity Records associated with the organisation
    # list_activities = list(db.Activity.find({}))
    list_activities = list(db.Activity.find({'organiserid': org_id})) # Filter activities by organiser ID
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

    # Convert into dataframes
    df_activity = pd.DataFrame(list_activities)
    df_user = pd.DataFrame(list_users)
    df_user_activity = pd.DataFrame(list_user_activity)
    df_reward = pd.DataFrame(list_rewards)
    df_user_reward = pd.DataFrame(list_user_reward)

    # Handle empty dataframes
    if df_activity.empty:
        df_activity = pd.DataFrame(columns=['_id', 'organiserid', 'name', 'description', 'noparticipants', 'novolunteers', 'startdate', 'enddate', 'starttime', 'endtime', 'duration', 'locationname', 'locationline1', 'locationline2', 'locationpostal', 'media', 'tags'])
    if df_user.empty:
        df_user = pd.DataFrame(columns=['_id', 'username', 'firstname', 'lastname', 'dob', 'email', 'contact', 'password', 'role', 'points', 'referralid', 'interests', 'qrhash', 'qrfile', 'description'])
    if df_reward.empty:
        df_reward = pd.DataFrame(columns=['_id', 'description', 'name', 'points', 'availableQuantity', 'quantity', 'updatedAt'])
    if df_user_activity.empty:
        df_user_activity = pd.DataFrame(columns=['_id', 'userid', 'activityid', 'datetime', 'status', 'rating'])
    if df_user_reward.empty:
        df_user_reward = pd.DataFrame(columns=['_id', 'userid', 'rewardid', 'points', 'status', 'datetime', 'remarks'])
        
    # Preprocess activity
    df_activity['location'] = df_activity['locationname'].str.strip()
    df_activity['activityid'] = df_activity['_id']
    df_activity['participantcapacity'] = df_activity['noparticipants']
    df_activity['volunteercapacity'] = df_activity['novolunteers']
    df_activity['participantcapacity'] = pd.to_numeric(df_activity['participantcapacity'], errors='coerce')
    df_activity['volunteercapacity'] = pd.to_numeric(df_activity['volunteercapacity'], errors='coerce')
    df_activity['tags'] = df_activity['tags'].apply(lambda x: ', '.join(x))
    df_activity['name'] = df_activity['name'].apply(lambda x: json.loads(x))
    df_activity['name'] = df_activity['name'].apply(lambda x: x.get('en') if isinstance(x, dict) else x)
    df_activity['description'] = df_activity['description'].apply(lambda x: json.loads(x))
    df_activity['description'] = df_activity['description'].apply(lambda x: x.get('en') if isinstance(x, dict) else x)
    df_activity = df_activity[['organiserid', 'activityid', 'name', 'duration', 'startdate', 'starttime', 'enddate', 'endtime', 'location', 'participantcapacity', 'volunteercapacity', 'tags']]

    # Preprocess user
    df_user['name'] = df_user['firstname'].str.strip() + ' ' + df_user['lastname'].str.strip()
    df_user['interests'] = df_user['interests'].apply(lambda x: ', '.join(x))
    df_user['userid'] = df_user['_id']
    df_user = df_user[['userid', 'username', 'name', 'dob', 'email', 'contact', 'interests']]

    # Preprocess user-activity
    df_user_activity['status'] = df_user_activity['status'].replace({1: 'reserved',2: 'volunteered',3: 'attended', 4: 'volunteer_attended'})
    df_user_activity = df_user_activity[['userid', 'activityid', 'status', 'datetime', 'rating']]

    # Preprocess reward
    df_reward['rewardid'] = df_reward['_id']
    df_reward['available'] = df_reward['availableQuantity']
    df_reward = df_reward[['rewardid', 'name', 'description', 'quantity', 'available', 'points']]

    # Preprocess user-reward
    df_user_reward['status'] = df_user_reward['status'].replace({'PENDING': 'redeemed', 'CLAIMED': 'collected', 'EXPIRED': 'expired'})
    df_user_reward = df_user_reward[['userid', 'rewardid', 'status', 'datetime']]

    """ User Engagement Analytics """
    # Get activity specific statistics
    activity_stats = df_user_activity.groupby('activityid').agg(
        reserved=('status', lambda x: (x == 'reserved').sum()),
        attended=('status', lambda x: (x == 'attended').sum()),
        volunteered=('status', lambda x: (x == 'volunteered').sum()),
        volunteer_attended=('status', lambda x: (x == 'volunteer_attended').sum()),
        rating=('rating', 'mean')  # Calculate the average rating, ignoring NaN by default
    ).reset_index()
    activity_stats['noshow'] = activity_stats['reserved'] - activity_stats['attended']
    activity_stats['noshow'] = activity_stats['noshow'].clip(lower=0)
    activity_stats['noshow_volunteer'] = activity_stats['volunteered'] - activity_stats['volunteer_attended']
    activity_stats['noshow_volunteer'] = activity_stats['noshow_volunteer'].clip(lower=0)

    # Add statistics to the activity dataframe
    df_activity['activityid'] = df_activity['activityid'].astype(str)
    activity_stats['activityid'] = activity_stats['activityid'].astype(str)
    df_activity = df_activity.merge(activity_stats, how='left', left_on='activityid', right_on='activityid')

    # Fill NaN values with 0 for the total columns, including the rating column
    df_activity.fillna({'reserved': 0, 'attended': 0, 'volunteered': 0, 'volunteer_attended': 0, 'noshow': 0, 'noshow_volunteer': 0, 'rating': 0}, inplace=True)
    columns_to_convert = ['reserved', 'attended', 'volunteered', 'volunteer_attended', 'noshow', 'noshow_volunteer']
    df_activity[columns_to_convert] = df_activity[columns_to_convert].astype(int)

    # Calculate rates
    df_activity['participation_rate'] = (df_activity['attended'] / df_activity['participantcapacity']).replace([float('inf'), -float('inf')], 0).clip(upper=1)
    df_activity['attendance_rate'] = (df_activity['attended'] / df_activity['reserved']).replace([float('inf'), -float('inf')], 0).clip(upper=1)
    df_activity['no_show_rate'] = (df_activity['noshow'] / df_activity['reserved']).replace([float('inf'), -float('inf')], 0).clip(upper=1)
    df_activity['volunteer_rate'] = (df_activity['volunteer_attended'] / df_activity['volunteercapacity']).replace([float('inf'), -float('inf')], 0).clip(upper=1)
    df_activity['volunteer_attendance_rate'] = (df_activity['volunteer_attended'] / df_activity['volunteered']).replace([float('inf'), -float('inf')], 0).clip(upper=1)
    df_activity['volunteer_no_show_rate'] = (df_activity['noshow_volunteer'] / df_activity['volunteered']).replace([float('inf'), -float('inf')], 0).clip(upper=1)

    # Convert rates to percentages (out of 100)
    df_activity['participation_rate'] = (df_activity['participation_rate'] * 100).round(2)
    df_activity['attendance_rate'] = (df_activity['attendance_rate'] * 100).round(2)
    df_activity['no_show_rate'] = (df_activity['no_show_rate'] * 100).round(2)
    df_activity['volunteer_rate'] = (df_activity['volunteer_rate'] * 100).round(2)
    df_activity['volunteer_attendance_rate'] = (df_activity['volunteer_attendance_rate'] * 100).round(2)
    df_activity['volunteer_no_show_rate'] = (df_activity['volunteer_no_show_rate'] * 100).round(2)

    # Fill any NaN values resulting from division with 0
    df_activity.fillna({'participation_rate': 0, 'attendance_rate': 0, 'no_show_rate': 0, 'volunteer_rate': 0, 'volunteer_attendance_rate': 0, 'volunteer_no_show_rate': 0 }, inplace=True)

    # Clean up column order
    df_activity = df_activity[['activityid', 'name', 'location', 'tags', 'startdate', 'starttime', 'enddate', 'endtime', 'duration', 'rating', 
                            'participantcapacity', 'reserved', 'attended', 'noshow', 'participation_rate', 'attendance_rate', 'no_show_rate', 
                            'volunteercapacity', 'volunteered', 'volunteer_attended', 'noshow_volunteer',  'volunteer_rate', 'volunteer_attendance_rate', 'volunteer_no_show_rate']]

    # Prepare final activity dataframes
    df_activity.sort_values(by='activityid', inplace=True) # Default sort by activity ID
    all_activities = df_activity.copy()
    all_activities['hours'], all_activities['minutes'] = zip(*all_activities['duration'].apply(extract_duration)) # Extract hours and minutes into new columns
    popular_activities = all_activities.sort_values(by=['participation_rate', 'rating', 'volunteer_rate', 'attendance_rate', 'volunteer_attendance_rate'], ascending=[False, False, False, False, False]).head(20)
    top_rated_activities = all_activities.sort_values(by='rating', ascending=False).head(20)

    # Compute statistics for all activities
    dict_statistics = {'all': None, 'popular': None, 'top_rated': None}
    dict_statistics['all'] = compute_statistics(all_activities)
    dict_statistics['popular'] = compute_statistics(popular_activities)
    dict_statistics['top_rated'] = compute_statistics(top_rated_activities)

    # Remove unnecessary columns
    all_activities.drop(columns=['hours', 'minutes'], inplace=True)
    popular_activities.drop(columns=['hours', 'minutes'], inplace=True)
    top_rated_activities.drop(columns=['hours', 'minutes'], inplace=True)

    # Extract individual activities
    dict_activities = {}
    for activity_id in df_user_activity['activityid'].unique():
        dict_activity = {}
        # Get user records
        user_records = df_user_activity[df_user_activity['activityid'] == activity_id].copy().sort_values(by=['status', 'datetime'], ascending=[True, False])
        # Merge with user data
        df_user['userid'] = df_user['userid'].astype(str)
        user_records['userid'] = user_records['userid'].astype(str)
        user_records = user_records.merge(df_user, how='left', left_on='userid', right_on='userid')
        user_records = user_records[['status', 'datetime', 'rating', 'username', 'name', 'dob', 'email', 'contact', 'interests']]
        dict_activity['records'] = user_records
        # Get activity data
        activity_data = df_activity[df_activity['activityid'] == activity_id].copy()[['name', 'location', 'tags', 'startdate', 'starttime', 'enddate', 'endtime', 'duration', 'rating', 'participantcapacity', 'reserved', 'attended', 'noshow', 'participation_rate', 'attendance_rate', 'no_show_rate', 'volunteercapacity', 'volunteered', 'volunteer_attended', 'noshow_volunteer',  'volunteer_rate', 'volunteer_attendance_rate', 'volunteer_no_show_rate']]
        for i in activity_data.columns:
            value = activity_data[i].values[0]
            if isinstance(value, float):
                dict_activity[i] = f"{value:.2f}"  # Format float to 2 decimal places
            else:
                dict_activity[i] = str(value)
        dict_activities[activity_id] = dict_activity

    # Add activities without any records yet
    for activity in all_activities['activityid'].unique():
        if(activity not in dict_activities.keys()):
            dict_activity = {'records': pd.DataFrame(columns=['status', 'datetime', 'rating', 'username', 'name', 'dob', 'email', 'contact', 'interests'])}
            # Get activity data
            activity_data = df_activity[df_activity['activityid'] == activity].copy()[['name', 'location', 'tags', 'startdate', 'starttime', 'enddate', 'endtime', 'duration', 'rating', 'participantcapacity', 'reserved', 'attended', 'noshow', 'participation_rate', 'attendance_rate', 'no_show_rate', 'volunteercapacity', 'volunteered', 'volunteer_attended', 'noshow_volunteer',  'volunteer_rate', 'volunteer_attendance_rate', 'volunteer_no_show_rate']]
            for i in activity_data.columns:
                value = activity_data[i].values[0]
                if isinstance(value, float):
                    dict_activity[i] = f"{value:.2f}"  # Format float to 2 decimal places
                else:
                    dict_activity[i] = str(value)
            dict_activities[activity] = dict_activity

    # Legend for activity rates
    legend = {
        'Senior Participation Rate (%)': "Rate of total attendees over total capacity",
        'Senior Attendance Rate (%)': "Rate of total attendees over total reservations",
        'Senior No-Show Rate (%)': "Rate of total no-shows over total reservations",
        'Volunteer Rate (%)': "Rate of total volunteers attendees over total volunteer capacity",
        'Volunteer Attendance Rate (%)': "Rate of total volunteer attendees over total volunteered",
        'Volunteer No-Show Rate (%)': "Rate of total volunteer no-shows over total volunteered",
    }

    """ Generate Word Cloud """
    # Set miscellaneous variables
    hash = hashlib.md5(f"{user['username']}_{datetime.datetime.now().strftime('%H %M %S')}".encode()).hexdigest()
    file_name = f"{datetime.datetime.now().strftime('%d_%b_%Y')}_{hash[:10]}"
    excel_file_name = file_name + '.xlsx'
    export_filename = f'{UPLOAD_FOLDER}/{excel_file_name}'
    user_fullname = user['firstname'].strip() + ' ' + user['lastname'].strip('')
    user_fullname = user_fullname.strip()
    subheader = f"JioTogether Insights Report for {user_fullname}, generated on {datetime.datetime.now().strftime('%a %d %b %Y %H:%M:%S')}"

    # Get list of tags
    list_popular_tags = popular_activities['tags'].str.split(',').explode().str.strip().to_list()
    list_top_tags = top_rated_activities['tags'].str.split(',').explode().str.strip().to_list()
    list_tags = list_popular_tags + list_top_tags

    # Prepare file name
    image_file_name = file_name + '.png'
    image_file_path = f'{UPLOAD_FOLDER}/{image_file_name}'

    # Generate the word cloud
    word_counts = Counter(list_tags)
    wordcloud = WordCloud(width=800, height=400, background_color='white').generate_from_frequencies(word_counts)
    plt.figure(figsize=(10, 5))
    plt.imshow(wordcloud, interpolation='bilinear')
    plt.axis('off')  # Disable axis lines
    plt.savefig(image_file_path, format='png')

    """ Export to excel report """
    # Styles
    primary_fill = PatternFill(start_color="C5D8D1", end_color="C5D8D1", fill_type="solid")
    secondary_fill = PatternFill(start_color="EFC5CD", end_color="EFC5CD", fill_type="solid")
    tertiary_fill = PatternFill(start_color="B3C2F2", end_color="B3C2F2", fill_type="solid")
    thin_border = Border(left=Side(style='thin'),
                            right=Side(style='thin'),
                            top=Side(style='thin'),
                            bottom=Side(style='thin'))

    with pd.ExcelWriter(export_filename, engine='openpyxl') as writer:      
        """ Legend """
        legend_df = pd.DataFrame(legend.items(), columns=['Field', 'Value'])
        
        # Write metadata to the sheet without headers
        legend_df.to_excel(writer, sheet_name='Legend', index=False, startrow=2, header=False)
        worksheet = writer.sheets['Legend']
        adjust_sheet_width(worksheet)
        text_cell = worksheet.cell(row=1, column=1, value="Guide to interpreting your organisation's JioTogether statistics!")
        text_cell.font = Font(bold=True, size=14)
        
        # Bold the legend keys (first column in the first few rows)
        for row in range(len(legend_df)):
            cell = worksheet.cell(row=row + 3, column=1)  # +1 to account for 1-based index
            cell.font = Font(bold=True)
            cell.fill = tertiary_fill
            cell.border = thin_border
        worksheet.sheet_view.zoomScale = 150
            
        """ Activity Records """
        all_activities.to_excel(writer, sheet_name='All Activities', index=False, startrow=16)        
        worksheet = writer.sheets['All Activities']
        # Write metadata for 'All Activities'
        metadata = {
            'Total Activities': dict_statistics['all']['count'],
            'Average Rating': dict_statistics['all']['rating'],
            'Average Duration': dict_statistics['all']['duration'],
            'Senior Participation Rate (%)': dict_statistics['all']['participation_rate'],
            'Senior Attendance Rate (%)': dict_statistics['all']['attendance_rate'],
            'Senior No-Show Rate (%)': dict_statistics['all']['no_show_rate'],
            'Volunteer Rate (%)': dict_statistics['all']['volunteer_rate'],
            'Volunteer Attendance Rate (%)': dict_statistics['all']['volunteer_attendance_rate'],
            'Volunteer No-Show Rate (%)': dict_statistics['all']['volunteer_no_show_rate']
        }
        metadata_df = pd.DataFrame(metadata.items(), columns=['Field', 'Value'])
        
        # Write metadata to the sheet without headers
        metadata_df.to_excel(writer, sheet_name='All Activities', index=False, startrow=5, header=False)
        adjust_sheet_width(worksheet)
        text_cell = worksheet.cell(row=5, column=1, value="Statistics")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=16, column=1, value="Activity Records")
        text_cell.font = Font(bold=True, size=14)
        
        text_cell = worksheet.cell(row=1, column=1, value="All Activities")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=2, column=1, value="Full record of all activities.")
        text_cell.font = Font(italic=True)
        text_cell = worksheet.cell(row=3, column=1, value=subheader)
        text_cell.font = Font(italic=True)
        
        # Apply formatting for 'All Activities'
        for cell in worksheet[17]:  # Header row
            cell.fill = secondary_fill
            cell.font = Font(bold=True)
            cell.border = thin_border
        
        # Bold the metadata keys (first column in the first few rows)
        for row in range(len(metadata_df)):
            cell = worksheet.cell(row=row + 6, column=1)  # +1 to account for 1-based index
            cell.font = Font(bold=True)
            cell.fill = primary_fill
            cell.border = thin_border
        
        """ Popular Activities """
        popular_activities.to_excel(writer, sheet_name='Popular Activities', index=False, startrow=16)
        worksheet = writer.sheets['Popular Activities']
        # Write metadata for 'Popular Records'
        metadata = {
            'Total Activities': dict_statistics['popular']['count'],
            'Average Rating': dict_statistics['popular']['rating'],
            'Average Duration': dict_statistics['popular']['duration'],
            'Senior Participation Rate (%)': dict_statistics['popular']['participation_rate'],
            'Senior Attendance Rate (%)': dict_statistics['popular']['attendance_rate'],
            'Senior No-Show Rate (%)': dict_statistics['popular']['no_show_rate'],
            'Volunteer Rate (%)': dict_statistics['popular']['volunteer_rate'],
            'Volunteer Attendance Rate (%)': dict_statistics['popular']['volunteer_attendance_rate'],
            'Volunteer No-Show Rate (%)': dict_statistics['popular']['volunteer_no_show_rate']
        }
        metadata_df = pd.DataFrame(metadata.items(), columns=['Field', 'Value'])
        
        # Write metadata to the sheet without headers
        metadata_df.to_excel(writer, sheet_name='Popular Activities', index=False, startrow=5, header=False)
        adjust_sheet_width(worksheet)
        text_cell = worksheet.cell(row=5, column=1, value="Statistics")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=16, column=1, value="Activity Records")
        text_cell.font = Font(bold=True, size=14)
        
        text_cell = worksheet.cell(row=1, column=1, value="Popular Activities")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=2, column=1, value="Top 20 activities, based on user ratings, participation, attendance, and volunteer rates.")
        text_cell.font = Font(italic=True)
        text_cell = worksheet.cell(row=3, column=1, value=subheader)
        text_cell.font = Font(italic=True)
        
        # Apply formatting for 'Popular Records'
        for cell in worksheet[17]:  # Header row
            cell.fill = secondary_fill
            cell.font = Font(bold=True)
            cell.border = thin_border
        
        # Bold the metadata keys (first column in the first few rows)
        for row in range(len(metadata_df)):
            cell = worksheet.cell(row=row + 6, column=1)  # +1 to account for 1-based index
            cell.font = Font(bold=True)
            cell.fill = primary_fill
            cell.border = thin_border
        
        """ Top Rated Activities """
        top_rated_activities.to_excel(writer, sheet_name='Top Activities', index=False, startrow=16)
        worksheet = writer.sheets['Top Activities']
        # Write metadata for 'Top Rated Records'
        metadata = {
            'Total Activities': dict_statistics['top_rated']['count'],
            'Average Rating': dict_statistics['top_rated']['rating'],
            'Average Duration': dict_statistics['top_rated']['duration'],
            'Senior Participation Rate (%)': dict_statistics['top_rated']['participation_rate'],
            'Senior Attendance Rate (%)': dict_statistics['top_rated']['attendance_rate'],
            'Senior No-Show Rate (%)': dict_statistics['top_rated']['no_show_rate'],
            'Volunteer Rate (%)': dict_statistics['top_rated']['volunteer_rate'],
            'Volunteer Attendance Rate (%)': dict_statistics['top_rated']['volunteer_attendance_rate'],
            'Volunteer No-Show Rate (%)': dict_statistics['top_rated']['volunteer_no_show_rate']
        }
        metadata_df = pd.DataFrame(metadata.items(), columns=['Field', 'Value'])
        
        # Write metadata to the sheet without headers
        metadata_df.to_excel(writer, sheet_name='Top Activities', index=False, startrow=5, header=False)
        adjust_sheet_width(worksheet)
        text_cell = worksheet.cell(row=5, column=1, value="Statistics")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=16, column=1, value="Activity Records")
        text_cell.font = Font(bold=True, size=14)
        
        text_cell = worksheet.cell(row=1, column=1, value="Top Activities")
        text_cell.font = Font(bold=True, size=14)
        text_cell = worksheet.cell(row=2, column=1, value="Top 20 activities, based on highest average user ratings.")
        text_cell.font = Font(italic=True)
        text_cell = worksheet.cell(row=3, column=1, value=subheader)
        text_cell.font = Font(italic=True)
        
        # Apply formatting for 'Top Activities'
        for cell in worksheet[17]:  # Header row
            cell.fill = secondary_fill
            cell.font = Font(bold=True)
            cell.border = thin_border
        
        # Bold the metadata keys (first column in the first few rows)
        for row in range(len(metadata_df)):
            cell = worksheet.cell(row=row + 6, column=1)  # +1 to account for 1-based index
            cell.font = Font(bold=True)
            cell.fill = primary_fill
            cell.border = thin_border
        
        # Loop over each activity in dict_activities
        for activity_id, activity_info in dict_activities.items():
            # Create a new sheet for each activity
            sheet_name = activity_id
                        
            # Fetch the activity metadata
            metadata = {
                'ID': activity_id,
                'Location': activity_info['location'],
                'Tags': activity_info['tags'],
                'Start Date': activity_info['startdate'],
                'Start Time': activity_info['starttime'],
                'End Date': activity_info['enddate'],
                'End Time': activity_info['endtime'],
                'Duration': activity_info['duration'],
                'Average Rating': activity_info['rating'],
                'Participant Capacity': activity_info['participantcapacity'],
                'Total Seniors Reserved': activity_info['reserved'],
                'Total Senior Attendees': activity_info['attended'],
                'Total Senior No-Shows': activity_info['noshow'],
                'Senior Participation Rate (%)': activity_info['participation_rate'],
                'Senior Attendance Rate (%)': activity_info['attendance_rate'],
                'Senior No-Show Rate (%)': activity_info['no_show_rate'],
                'Volunteer Capacity': activity_info['volunteercapacity'],
                'Total Volunteered': activity_info['volunteered'],
                'Total Volunteer Attendees': activity_info['volunteer_attended'],
                'Total Volunteer No-Shows': activity_info['noshow_volunteer'],
                'Volunteer Rate (%)': activity_info['volunteer_rate'],
                'Volunteer Attendance Rate (%)': activity_info['volunteer_attendance_rate'],
                'Volunteer No-Show Rate (%)': activity_info['volunteer_no_show_rate']
            }

            # Convert metadata into a DataFrame for writing into the sheet (without column headers)
            metadata_df = pd.DataFrame(metadata.items(), columns=['Field', 'Value'])
            
            # Write metadata to the sheet without headers
            metadata_df.to_excel(writer, sheet_name=sheet_name, index=False, startrow=4, header=False)
            
            # Fetch the user records DataFrame
            user_records_df = activity_info['records']
            user_records_df.fillna({'rating': 'NA'}, inplace=True)
            
            # Access the worksheet to apply any formatting
            worksheet = writer.sheets[sheet_name]
                        
            # Write user records DataFrame below the metadata
            user_records_start_row = len(metadata_df) + 6
            user_records_df.to_excel(writer, sheet_name=sheet_name, index=False, startrow=user_records_start_row)
            adjust_sheet_width(worksheet)
            
            # Add text
            text_cell = worksheet.cell(row=1, column=1, value=f"Activity Report ({activity_info['name']})")
            text_cell.font = Font(bold=True, size=14)
            text_cell = worksheet.cell(row=2, column=1, value=subheader)
            text_cell.font = Font(italic=True)
            text_cell = worksheet.cell(row=4, column=1, value="Activity Info")
            text_cell.font = Font(bold=True, size=14)
            text_cell = worksheet.cell(row=user_records_start_row, column=1, value="User Records")
            text_cell.font = Font(bold=True, size=14)
            
            # Bold the metadata keys (first column in the first few rows)
            for row in range(len(metadata_df)):
                cell = worksheet.cell(row=row + 5, column=1)  # +1 to account for 1-based index
                cell.font = Font(bold=True)
                cell.fill = primary_fill
                cell.border = thin_border
                
            # Bold the user records headers and highlight
            user_records_header_row = user_records_start_row + 1
            for cell in worksheet[user_records_header_row]:  # User records headers below metadata
                cell.font = Font(bold=True)
                cell.fill = secondary_fill
                cell.border = thin_border
    
    """ Update response """
    with open(export_filename, 'rb') as file:
        encoded_string = base64.b64encode(file.read()).decode('utf-8')
    with open(image_file_path, 'rb') as img_file:
        encoded_image = base64.b64encode(img_file.read()).decode('utf-8')

    response['status'] = True
    response['data'] = encoded_string
    response['statistics'] = dict_statistics
    response['wordcloud'] = encoded_image
    response['legend'] = legend
    response['message'] = "Successfully generated insights"
    
    # Email organisation
    subject = "JioTogether Insights Report"
    message = f"Hi {org_username},<br><br>Attached is your organisation's user engagement and activity insights report!<br><br>Cheers,<br>JioTogether (Team 343)"
    # send_email(recipient_email, subject, message, attachment_file=export_filename, file_name=excel_file_name)
    send_email_async(recipient_email, subject, message, export_filename, excel_file_name)
    
    # Return response
    # print(json.dumps(response, indent=4))
    return jsonify(response)

if __name__ == '__main__':
  # Start Flask app
  # app.run(port=FLASK_PORT, host=FLASK_HOST)
  app.run(host=FLASK_HOST, port=FLASK_PORT, threaded=FLASK_THREADED, debug=FLASK_DEBUG)
