import os

# API Keys
NVAPI = os.environ.get('NVAPI')
OCR_URL = os.environ.get('OCR_URL')
LLM_URL = os.environ.get('LLM_URL')

# Configurations
FLASK_HOST = os.environ.get('SERVER_IP')                            # Flask host
FLASK_PORT = os.environ.get('AI_PORT')                              # Flask port
FLASK_THREADED = True                                               # Flask threaded option
FLASK_DEBUG = True                                                  # Flask debug option

# MongoDB
# CONN_URL = "mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net"
CONN_URL = os.environ.get('DB_URL')
DATABASE = os.environ.get('DATABASE')

# Email
SOURCE_EMAIL = os.environ.get('SOURCE_EMAIL')
SOURCE_EMAIL_NAME = os.environ.get('SOURCE_EMAIL_NAME')
SOURCE_EMAIL_PASSWORD = os.environ.get('SOURCE_EMAIL_PASSWORD')

# Folders
UPLOAD_FOLDER = './uploads'