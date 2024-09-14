# AI Service
The AI service provides a suite of machine learning enabled services, including:
- Activity Parsing
    - Automated extraction of activity fields from an image of an event invitation
- User Parsing (TO BE ADDED)
    - Automated extraction of user fields from an image of an identity document
- Analytics
    - Provides insights on organised activities, user rates and rewards to organisations

This microservice is deployed using a Python Flask server, with the following exposed endpoints:
- `/parse-activity` 
    - Endpoint used to parse an activity
- `/parse-user`
    - Endpoint used to parse a user
- `/get-insights` 
    - Endpoint used to get insights for activities, users and rewards
    
<ins>Activity Parsing Function</ins>

This function is responsible for extracting the details of an activity, from a given image. It comprises of both an OCR (Optical Character Recognition) and Natural Language Processing (NLP) component, used to extract text from images, and identify/parse relevant information from the extracted text respectively.

It accepts an image as its input, and returns an output in the following format:
```
{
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
    "tags": ["", ""]
}
```

We utilise NVIDIA's Inference Microservices (NIM) to leverage pre-trained state-of-the-art (SOTA) models, namely `OCRNet` and `llama-3.1`. Pre-trained models were used over custom models due to the lack of suitable datasets for training, as well as the difficulty of the tasks required, as image and content formats are expected to vary. Additionally, local deployment of the `OCRNet` model is not supported at this stage. As such, we leverage on the work of SOTA models to streamline this process, to enable speedy development and cost effectiveness in terms of model training.

`OCRNet` is first used to extract all text from the input image, which may include activity details such as its name, duration, and location. Subsequently, basic preprocessing is performed on the extracted text, from which `llama-3.1` is used to perform information extraction to parse the relevant information to the required format. The language model is also used to perform topic modelling to generate **five** relevant tags for the event. 

We utilise *few-shot learning* of `llama-3.1` with the following prompt to retrieve the fields of interest from the textual data extracted by `OCRNet`:

<blockquote>
Given the following event invitation text, extract and format the relevant information into the specified fields. Ensure that any non-relevant information is ignored and that missing fields are left blank.

The input is: "..."

The required fields are:
- `name`: The name of the event.
- `description`: A brief description of the event.
- `startdate`: The start date of the event (in DD-MM-YYYY format).
- `enddate`: The end date of the event (in DD-MM-YYYY format), if applicable.
- `starttime`: The start time of the event (in HH:MM format, 24-hour clock).
- `endtime`: The end time of the event (in HH:MM format, 24-hour clock), if applicable.
- `duration`: The duration of the event (in hours or days).
- `locationname`: The name of the venue where the event will take place.
- `locationline1`: The first line of the venue’s address.
- `locationline2`: The second line of the venue’s address, if applicable.
- `locationpostal`: The postal code of the venue.

Additionally, automatically add the top five most relevant tags to categorise the event.

Your output should be given in the following format:
```
{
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
    "tags": ["", ""]
}
```

Do not give any other output or explanations other than the information in the json format.

Examples of expected input-output pairs are:

Input:
```
"You are invited to the Annual Charity Gala at The Grand Ballroom on October 5, 2024, from 6 PM to 11 PM. Address: 123 Main St, Suite 200, New York, NY, 10001."
```

Expected Output:
```
{ "name": "Annual Charity Gala", "description": "", "startdate": "05-10-2024", "enddate": "05-10-2024", "starttime": "18:00", "endtime": "23:00", "duration": "5 hours", "locationname": "The Grand Ballroom", "locationline1": "123 Main St", "locationline2": "Suite 200, New York, NY", "locationpostal": "10001", "tags": ["Charity", "Gala", "Fundraising", "Social", "Philanthropy"] }
```

Input:
```
JOIN US! LION BEFRIENDERS SINGAPORE Connecting Seniors, Enriching Lives UNDERSTANDING AGEING PROCESS THROUGH EXPERIENTIAL LEARNING GERT Suit Workshop 17 July 2024, 10am - 1pm 20 July 2024, 10am - 1pm www.lionsbefrienders.org.sg/workshops-and-trainings
```

Expected Output:
```
{"name": "GERT Suit Workshop", "description": "Understanding Ageing Process through Experiential Learning", "startdate": "17-07-2024", "enddate": "20-07-2024", "starttime": "10:00", "endtime": "13:00", "duration": "3 hours (per session), 2 sessions", "locationname": "Lion Befrienders", "locationline1": "", "locationline2": "", "locationpostal": "", "tags": ["Ageing", "Experiential Learning", "Seniors", "Workshop", "Elderly Care"]
}
```
</blockquote>

<ins> Analytics Service </ins>

The analytics service is used to provide insights to organisations on activities, users, and rewards. It serves to fill the gaps in existing workflows of care organisations, as there is a lack in visibility on activities that seniors are interested in. Activity attendance tracking is also performed manually (e.g for KPI fulfillments) by centre staff, which places added administrative burden on these care centres.

This microservice is deployed using a Python Flask server, with the following exposed endpoint:

It accepts a request containing the organisation's `username` and returns the following output:
```
{
    ???
}
```

### Directory Structure
```
Dockerfile

data/ (contains exported models and serialised files)

uploads/ (contains user-uploaded images)

app.py (main Flask program)

config.py (configuration file)

utils.py (utility functions)

requirements.txt (Python dependencies for the Flask server)

README.md (this file)
```

### Program Usage
| Note: Running this service on a Docker container is **preferred**.

#### Manual Installation
1. Install all necessary programs and libraries (`Python` and `Pip`)
    ```
    # Debian-based Linux Installation (perform your own form of installations if installing on another type of device)
    sudo apt update
    sudo apt-get -y install python3 python3-pip python3-venv
    ```
2. Create a `virtualenv` for the project
    ```
    python3 -m venv .venv
    source .venv/bin/activate
    ```
3. Install the necessary project dependencies
    ```
    # Ensure you are within the directory with requirements.txt
    pip3 install -r requirements.txt 
    ```
4. Ensure that the Flask server is configured correctly. Modify the `config.py` file to set the desired configurations.
    ```
    # Configurations
    FLASK_HOST = "0.0.0.0"                              # Flask host (listen on all network interfaces to accept incoming connections from any IP address, change to your intended IP address if any)
    FLASK_PORT = "5005"                                 # Flask port (change this to your intended exposed port)
    FLASK_THREADED = True                               # Flask threaded option (should be enabled for better performance)
    FLASK_DEBUG = True                                  # Flask debug option (should set to False on production environments)
    ```
5. Run the Flask server
    ```
    sudo python3 app.py
    ```
6. Start testing!

#### Docker Installation
1. Ensure you have Docker installed on your machine. Click [here](https://docs.docker.com/engine/install/) for installation instructions.
2. Ensure that the Flask server is configured correctly. Modify the `config.py` file to set the desired configurations.
    ```
    # Configurations
    FLASK_HOST = "0.0.0.0"                              # Flask host (listen on all network interfaces to accept incoming connections from any IP address, change to your intended IP address if any)
    FLASK_PORT = "5005"                                 # Flask port (change this to your intended exposed port)
    FLASK_THREADED = True                               # Flask threaded option (should be enabled for better performance)
    FLASK_DEBUG = True                                  # Flask debug option (should set to False on production environments)
    ```
3. Build the `ai-service` Docker image by running the following command:
    ```
    sudo docker build -t ai-service .
    ```
4. Run the `ai-service` container using the following command:
    ```
    # For an interactive terminal to view output
    sudo docker run -it --name classifier --rm -p 5005:5005 ai-service

    # Detached mode
    sudo docker run -d --name classifier --rm -p 5005:5005 ai-service
    ```

    Ensure that the `host:container` exposed port is configured as desired. You need to take note of which port is exposed by the host and the address of the host machine, for communications with the edge client devices. 

5. Start testing!