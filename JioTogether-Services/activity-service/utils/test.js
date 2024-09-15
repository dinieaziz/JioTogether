import fs from 'fs';
import path from 'path';
import { bucket_uploadImage } from './gridFS-service.js';

// Test function to download a file from GridFS
async function testUploadFile() {
    try {

        // const file_name = 'Dockerfile'; // Replace with the name of the file in GridFS
        // const base64String = fs.readFileSync(path.join('../', 'Dockerfile'), 'base64');
        // await bucket_uploadImage(base64String, file_name);
        const filesToUpload = [
            { base64String: fs.readFileSync(path.join('../', 'Dockerfile'), 'base64'), file_name: 'Dockerfile' },
            { base64String: fs.readFileSync(path.join('../', 'Dockerfile'), 'base64'), file_name: 'Dockerfile2' }
        ];
        
        bucket_uploadImage(filesToUpload)
            .then(() => {
                console.log('Files uploaded successfully');
                process.exit(0); // Exit only after the files are uploaded
            })
            .catch(err => {
                console.error('Upload error:', err);
                process.exit(1); // Exit with error code if the upload fails
            });
    } catch (err) {
        console.error('Error during test download:', err);
    }
}

// Run the test
testUploadFile();