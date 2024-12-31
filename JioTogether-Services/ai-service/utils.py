import pickle, random, sys, json, hashlib, datetime, re, natsort, pymongo, time, easyocr
import pandas as pd
import numpy as np
from config import * 

""" Initialisations """
# Database
db_client = pymongo.MongoClient(DB_URI)
db = db_client[DB_NAME]

# EasyOCR
english_reader = easyocr.Reader(['en'])             # Only one language can be used at any one time
chinese_reader = easyocr.Reader(['en', 'ch_sim'])   # Use simplified chinese instead of traditional chinese (ch_tra)
malay_reader = easyocr.Reader(['en', 'ms'])         # Only one language can be used at any one time
tamil_reader = easyocr.Reader(['en', 'ta'])         # Only one language can be used at any one time

""" OCR """
# Function to extract text from a single image using EasyOCR
def extract_text_from_image(image_path, language="en"):
    # Get reader based on language
    if(language == "ch"):
        easyocr_reader = chinese_reader
    elif(language == "ms"):
        easyocr_reader = malay_reader
    elif(language == "ta"):
        easyocr_reader = tamil_reader
    else:
        easyocr_reader = english_reader
    
    # Extract text from image
    try:
        text_results = easyocr_reader.readtext(image_path, detail=0)
        ocr_text = " ".join(text_results)
        return ocr_text
    except Exception as e:
        print(f"Error extracting text from {image_path}: {e}")
        return ""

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