from flask import Flask, request, jsonify
from openai import OpenAI
from flask_cors import CORS
from utils import *

app = Flask(__name__)
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
CORS(app)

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

@app.route('/')
def index():
  return "HELLO LIONEL SIM! This is the AI service for JioTogether."

if __name__ == '__main__':
  # Start Flask app
  app.run(port=FLASK_PORT, host=FLASK_HOST)
  # app.run(host=FLASK_HOST, port=FLASK_PORT, threaded=FLASK_THREADED, debug=FLASK_DEBUG)