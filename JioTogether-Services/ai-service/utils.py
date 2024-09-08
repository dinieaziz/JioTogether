# Functions and variables shared by all programs in the folder
import pickle, os, json, hashlib, re, requests, uuid, zipfile
from config import *

""" Functions """
# Function to serialise an object into a pickle file
def save_to_pickle(file_path, save_data):
    with open(file_path, 'wb') as file:
        pickle.dump(save_data, file)

# Function to deserialise a pickle file
def load_from_pickle(file_path):
    with open(file_path, 'rb') as file:
        loaded_data = pickle.load(file)
    return loaded_data

# Function to calculate the SHA256 hash of a file or string
def get_hash(object):
    # Calculate hash of string
    sha512 = hashlib.sha512()
    sha512.update(object.encode())
    return sha512.hexdigest()

# Function to upload an asset to the NVCF API
def upload_asset(input, description):
    assets_url = "https://api.nvcf.nvidia.com/v2/nvcf/assets"

    headers = {
        "Authorization": f"Bearer {NVAPI}",
        "Content-Type": "application/json",
        "accept": "application/json",
    }

    s3_headers = {
        "x-amz-meta-nvcf-asset-description": description,
        "content-type": f"image/jpeg",
    }

    payload = {"contentType": f"image/jpeg", "description": description}

    response = requests.post(assets_url, headers=headers, json=payload, timeout=30)

    response.raise_for_status()

    asset_url = response.json()["uploadUrl"]
    asset_id = response.json()["assetId"]

    response = requests.put(
        asset_url,
        data=input,
        headers=s3_headers,
        timeout=300,
    )

    response.raise_for_status()
    return uuid.UUID(asset_id)