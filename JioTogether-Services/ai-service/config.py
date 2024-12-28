import os
from dotenv import load_dotenv

""" Configurations """
# General settings
RANDOM_SEED = 1012025
TEST_SIZE = 0.2

""" Environment Variables """
# Load environment variables
load_dotenv()

# Parse environment variables
DB_URI = os.getenv("DB_URI")
DB_NAME = os.getenv("DB_NAME")