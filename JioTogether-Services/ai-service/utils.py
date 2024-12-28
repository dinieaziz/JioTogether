import pickle, random, sys, json, hashlib, datetime, re, natsort, pymongo, time
import pandas as pd
import numpy as np
from config import * 

""" Initialisations """
db_client = pymongo.MongoClient(DB_URI)
db = db_client[DB_NAME]

""" Miscellaneous """
# Function to generate a hash for a string
def get_hash(object):
    # Calculate hash of string
    hash = hashlib.sha1()
    hash.update(object.encode())
    return hash.hexdigest()

# Function to pickle an object
def pickle_object (pickle_object, filepath):
    file_pickle = open (filepath, 'wb')
    pickle.dump (pickle_object, file_pickle)
    file_pickle.close ()

# Function to load pickled object
def load_pickle (filepath):
    file_pickle = open (filepath, 'rb')
    pickled_object = pickle.load (file_pickle)
    file_pickle.close ()
    return pickled_object