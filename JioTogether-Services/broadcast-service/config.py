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

# Flask
FLASK_HOST = os.environ.get('SERVER_IP')                            # Flask host
FLASK_PORT = 8080                                                   # Flask port
FLASK_THREADED = True                                               # Flask threaded option
FLASK_DEBUG = False                                                  


# # Redis
# REDIS_HOST = "redis"
# REDIS_PORT = 6379
# REDIS_PASSWORD = "sF4pUOTxatAB41uv"

# # MongoDB
# CONN_URL = "mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net"
# DATABASE = "tanzu"

# # Email
# SOURCE_EMAIL = "teamjiotogether@gmail.com"
# SOURCE_EMAIL_NAME = "JioTogether (Team 343)"
# SOURCE_EMAIL_PASSWORD = os.environ.get('SOURCE_EMAIL_PASSWORD')

# # Flask
# FLASK_HOST = '0.0.0.0'                                                # Flask host
# FLASK_PORT = 8080                                                   # Flask port
# FLASK_THREADED = True                                               # Flask threaded option
# FLASK_DEBUG = False                                                  