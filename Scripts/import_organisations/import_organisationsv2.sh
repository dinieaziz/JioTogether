#!/bin/bash

# Script to import starting organisations into MongoDB

# Configurations
CONNECTION_URL="mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net"
DATABASE="tanzu"
CONNECTION_URL="$CONNECTION_URL/$DATABASE"

# Read the JSON file
json_file="active_ageing_centresv2.json"

# Check if the file exists
if [[ ! -f "$json_file" ]]; then
  echo "File not found!"
  exit 1
fi


# Loop through each user in the JSON file
jq -c '.[]' "$json_file" | while read -r user; do
  # Extract fields from the JSON object
  name=$(echo "$user" | jq -r '.name')
  address=$(echo "$user" | jq -r '.address')
  contact_number=$(echo "$user" | jq -r '.contact_number')
  contact_email=$(echo "$user" | jq -r '.contact_email')
  website=$(echo "$user" | jq -r '.website')
  description=$(echo "$user" | jq -r '.description')
  operating_hours=$(echo "$user" | jq -r '.operating_hours | join(", ")')

  # Initialize an empty description
  description="Description: $description"

  # Add the website to the description if it's not empty
  if [ -n "$website" ]; then
      [ -n "$description" ] && description+="\n"
      description+="Website: $website"
  fi
  
  # Add the address to the description if it's not empty
  if [ -n "$address" ]; then
      [ -n "$description" ] && description+="\n"
      description+="Address: $address"
  fi
  
  # Add the operating hours to the description if it's not empty
  if [ -n "$operating_hours" ]; then
      [ -n "$description" ] && description+="\n"
      description+="Operating Hours: $operating_hours"
  fi

  username="${name//[^a-zA-Z0-9_]/}"
  username=$(echo "$username" | tr '[:upper:]' '[:lower:]')
  
  # Default password is "password"
  hashed_password=$(echo -n "password" | openssl dgst -sha256 | awk '{print $2}')

  # Prepare JSON data for MongoDB
  json_data=$(cat <<EOF
{
  "username": "$username",
  "firstname": "$name",
  "lastname": "",
  "dob": "",
  "email": "$contact_email",
  "contact": $contact_number,
  "password": "$hashed_password",
  "role": 2,
  "points": 0,
  "referralid": "$username",
  "interests": [],
  "qrhash": "",
  "qrfile": "",
  "description": "$description"
}
EOF
)
  # echo $json_data
  # Insert the user into MongoDB
  mongo $CONNECTION_URL --eval "db.User.insertOne($json_data)"
  echo "User $username added successfully!"

done