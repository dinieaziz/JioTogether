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
2. Ensure that the Flask server is configured correctly. Modify the `config.py` file to set the desired configurations.
    ```
    # Configurations
    FLASK_HOST = "0.0.0.0"                              # Flask host (listen on all network interfaces to accept incoming connections from any IP address, change to your intended IP address if any)
    FLASK_PORT = "8080"                                 # Flask port (change this to your intended exposed port)
    FLASK_THREADED = True                               # Flask threaded option (should be enabled for better performance)
    FLASK_DEBUG = True                                  # Flask debug option (should set to False on production environments)
    ```
3. Build the `broadcast-service` Docker image by running the following command:
    ```
    sudo docker build -t broadcast-service .
    ```
4. Run the `broadcast-service` container using the following command:
    ```
    # For an interactive terminal to view output
    sudo docker run -it --name classifier --rm broadcast-service

    # Detached mode
    sudo docker run -d --name classifier --rm broadcast-service
    ```

5. Start testing!