import os

# Redis
REDIS_HOST = os.environ.get('REDIS_HOST')
REDIS_PORT = os.environ.get('REDIS_PORT')
REDIS_PASSWORD = os.environ.get('REDIS_PASSWORD')

# MongoDB
CONN_URL = os.environ.get('DB_URL')
DATABASE = os.environ.get('DATABASE')

# Email
SOURCE_EMAIL = os.environ.get('SOURCE_EMAIL')
SOURCE_EMAIL_NAME = os.environ.get('SOURCE_EMAIL_NAME')
SOURCE_EMAIL_PASSWORD = os.environ.get('SOURCE_EMAIL_PASSWORD')