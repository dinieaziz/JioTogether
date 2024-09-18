#!/bin/bash

# Script to add a new user into MongoDB

# Configurations
CONNECTION_URL="mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net"
DATABASE="tanzu"
CONNECTION_URL="$CONNECTION_URL/$DATABASE"

# Prompt for User Information
echo -n "Enter username: "
read username

echo -n "Enter first name: "
read firstname

echo -n "Enter last name: "
read lastname

echo -n "Enter date of birth (DD-MM-YYYY): "
read dob

echo -n "Enter email: "
read email

echo -n "Enter contact number: "
read contact

echo "Enter password: "
read -s password
hashed_password=$(echo -n "$password" | openssl dgst -sha256 | awk '{print $2}')

echo -n "Enter role (1 for Normal, 2 for Organisation): "
read role

echo -n "Enter starting points: "
read points

echo -n "Enter referral ID (or leave empty to use username): "
read referralid
if [ -z "$referralid" ]; then
  referralid=$username
fi

echo -n "Enter interests (comma-separated values): "
read interests
if [ -z "$interests" ]; then
  interests=[]
else
  interests="[\"$(echo -n $interests | sed 's/,/","/g')\"]"
fi

echo -n "Enter description (optional): "
read description

# Prepare JSON data
json_data=$(cat <<EOF
{
  "username": "$username",
  "firstname": "$firstname",
  "lastname": "$lastname",
  "dob": "$dob",
  "email": "$email",
  "contact": $contact,
  "password": "$hashed_password",
  "role": $role,
  "points": $points,
  "referralid": "$referralid",
  "interests": $interests,
  "qrhash": "",
  "qrfile": "",
  "description": "$description"
}
EOF
)

echo $json_data

echo "Inserting user into MongoDB..."
mongo $CONNECTION_URL --eval "db.User.insertOne($json_data)"
echo "User $username added successfully!"
