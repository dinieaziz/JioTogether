import os

# Redis
REDIS_HOST = "redis"
REDIS_PORT = 6379
REDIS_PASSWORD = os.environ.get('REDIS_PASSWORD')

# MongoDB
CONN_URL = os.environ.get('DB_URL')
DATABASE = os.environ.get('DATABASE')

# Email
SOURCE_EMAIL = os.environ.get('SOURCE_EMAIL')
SOURCE_EMAIL_NAME = os.environ.get('SOURCE_EMAIL_NAME')
SOURCE_EMAIL_PASSWORD = os.environ.get('SOURCE_EMAIL_PASSWORD')

# Flask
FLASK_HOST = os.environ.get('SERVER_IP')                            # Flask host
FLASK_PORT = 8080                                                   # Flask port
FLASK_THREADED = True                                               # Flask threaded option
FLASK_DEBUG = True                                                  