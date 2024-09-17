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
export async function bucket_uploadImage(files) {
    try {
        const uploadPromises = files.map(({ base64String, file_name }) => {
            return new Promise((resolve, reject) => {
                // Convert the base64 string to a buffer
                const fileBuffer = Buffer.from(base64String, 'base64');

                // Create an upload stream to GridFS
                const uploadStream = bucket.openUploadStream(file_name);

                // Write the buffer data directly to the upload stream
                uploadStream.end(fileBuffer);

                // Handle stream events
                uploadStream.on('finish', () => {
                    console.log(`File ${file_name} uploaded successfully`);
                    resolve();
                });

                uploadStream.on('error', (err) => {
                    console.error(`Error uploading ${file_name} to GridFS:`, err);
                    reject(err);
                });
            });
        });

        // Wait for all files to upload
        await Promise.all(uploadPromises);

        console.log('File uploaded successfully');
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
