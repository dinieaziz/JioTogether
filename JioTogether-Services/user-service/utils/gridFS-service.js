import fs from 'fs';
import mongodb from 'mongodb';
import { MongoClient } from 'mongodb';

// Establish a MongoDB connection using Mongoose
const MONGOURI = 'mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net';
const DBNAME = 'tanzu';

// MongoDB initialisation
const client = new MongoClient(MONGOURI);
const db = client.db(DBNAME);
const bucket = new mongodb.GridFSBucket(db); // For qr image upload

// DB Upload Image
export async function bucket_uploadImage(file, file_name) {
    try {
        // Create a readable stream from the file
        const readStream = fs.createReadStream(file);

        // Create an upload stream to GridFS
        const uploadStream = bucket.openUploadStream(file_name);

        // Pipe the read stream to the upload stream
        readStream.pipe(uploadStream);

        // Return a promise that resolves when the upload is finished
        await new Promise((resolve, reject) => {
            uploadStream.on('finish', () => {
                // Remove temporary file
                fs.unlink(file, (err) => {
                    if (err) {
                        console.error('Error deleting file:', err);
                        reject(err); // Reject the promise if deletion fails
                    } else {
                        resolve(); // Resolve the promise if deletion is successful
                    }
                });
            });

            uploadStream.on('error', (err) => {
                console.error('Error uploading to GridFS:', err);
                reject(err); // Reject the promise if upload fails
            });
        });

        console.log('File uploaded and deleted successfully');
    } catch (err) {
        console.error('Failed to upload image:', err);
        throw new Error('Failed to upload image'); // Re-throwing the error for upstream handling
    }
}

export async function bucket_downloadImageToBuffer(file_name) {
    try {
        const chunks = [];

        // Open a download stream using the file name
        const downloadStream = bucket.openDownloadStreamByName(file_name);

        return await new Promise((resolve, reject) => {
            downloadStream.on('data', (chunk) => {
                chunks.push(chunk);
            });

            downloadStream.on('end', () => {
                resolve(Buffer.concat(chunks)); // Return the entire file as a Buffer
            });

            downloadStream.on('error', (err) => {
                console.error('Error downloading from GridFS:', err);
                reject(err);
            });
        });
    } catch (err) {
        console.error('Failed to download image:', err);
        throw new Error('Failed to download image');
    }
}
