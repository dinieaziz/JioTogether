## QR Generation Service
| TO BE COMBINED WITH USER-MANAGEMENT SERVICE

The QR generation service is responsible for the automatic generation of a unique QR code for each user. It first generates a unique SHA256 hash based on the request received, in the following format: `{_id: documentid, username: username}`. 

Subsequently, a unique QR code is created from the generated hash, and uploaded to the configured MongoDB database. The filename of the saved file on GridFS will then be returned by the server

Its exposed endpoint is listed below:
- `/generate-qr` 
    - Main endpoint used to generate a unique QR code for a user.

### Directory Structure
```
Dockerfile

package.json (Node Modules required for this project)

package-lock.json (Dependencies of each node module)

app.js (Main server)

README.md (this file)
```

### Program Usage
| Note: Running this service on a Docker container is **preferred**.

#### Manual Usage
1. Ensure NodeJS is installed on your machine. Click [here](https://nodejs.org/en/download/package-manager) for installation instructions.

2. Install the necessary project dependencies
    ```
    npm install
    ```

3. Ensure that the server is configured correctly. Modify the `app.js` file to set your desired configurations.
    ```
    const port = 5003;
    const mongoURI = 'xxx';
    const dbName = 'tanzu';
    const collection = 'User';
    ```

4. Start the server using the following command:
    ```
    node app.js
    ```

    You can now proceed to send requests to the server by browsing to its configured IP and port.

#### Docker Usage
1. Ensure that you have Docker installed on your machine. Click [here](https://docs.docker.com/engine/install/) for installation instructions.

2. Ensure that the server is configured correctly. Modify the `app.js` file to set your desired configurations.
    ```
    const port = 5003;
    const mongoURI = 'xxx';
    const dbName = 'tanzu';
    const collection = 'User';
    ```
3. Build the `qr-service` Docker image by running the following command:
    ```
    sudo docker build -t qr-service .
    ```
4. Run the `qr-service` container using the following command:
    ```
    # For an interactive terminal to view output
    sudo docker run -it --name qrserver --rm -p 5003:5003 qr-service

    # Detached mode
    sudo docker run -d --name qrserver --rm -p 5003:5003 qr-service
    ```

    Ensure that the `host:container` exposed port is configured as desired. You need to take note of which port is exposed by the host and the address of the host machine, for communications with the edge client devices. 
    
    This final `host:port` address of the qrserver should be correctly configured on the mobile application so that it is able to communicate with the qr-service.

5. Start sending requests to the server!