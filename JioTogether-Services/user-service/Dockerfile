# # Use a lightweight base image
# FROM alpine:latest

# # Run the command
# CMD ["echo", "Hello, User2!"]

# Step 1: Choose base image
FROM node:bookworm-slim

# Step 2: Set the working directory in the Docker container
WORKDIR /usr/src/app

# Step 3: Update dependencies
RUN apt-get update -y

# Step 4: Copy package files and install dependencies
COPY package*.json ./

# Step 5: Copy the utils folder
COPY ../utils ./utils

# Step 6: Install dependencies
RUN npm install

# Step 7: Copy the rest of the code
COPY . .

# Step 8: Expose the port
EXPOSE 5001

# Step 7: Define entrypoint
CMD ["node", "user-service.js"]