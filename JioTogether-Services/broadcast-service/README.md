# Broadcast Service
The broadcast service is used to send out email broadcasts to users on the JioTogether platform. The microservice is constantly polling the Redis database for new email requests, and will spawn new threads to handle each request respectively.
    

### Directory Structure
```
Dockerfile

run.py (main  program)

config.py (configuration file)

utils.py (utility functions)

requirements.txt (Python dependencies)

README.md (this file)
```

### Program Usage
| Note: Running this service on a Docker container is **preferred**.

#### Manual Installation
1. Install all necessary programs and libraries (`Python` and `Pip`)
    ```
    # Debian-based Linux Installation (perform your own form of installations if installing on another type of device)
    sudo apt update
    sudo apt-get -y install python3 python3-pip python3-venv
    ```
2. Create a `virtualenv` for the project
    ```
    python3 -m venv .venv
    source .venv/bin/activate
    ```
3. Install the necessary project dependencies
    ```
    # Ensure you are within the directory with requirements.txt
    pip3 install -r requirements.txt 
    ```
4. Run the program
    ```
    sudo python3 run.py
    ```
5. Start testing!

#### Docker Installation
1. Ensure you have Docker installed on your machine. Click [here](https://docs.docker.com/engine/install/) for installation instructions.

2. Build the `broadcast-service` Docker image by running the following command:
    ```
    sudo docker build -t broadcast-service .
    ```
3. Run the `broadcast-service` container using the following command:
    ```
    # For an interactive terminal to view output
    sudo docker run -it --name broadcaster --rm broadcast-service

    # Detached mode
    sudo docker run -d --name broadcaster --rm broadcast-service
    ```

4. Start testing!