import fs from 'fs';
import mongodb from 'mongodb';
import { MongoClient } from 'mongodb';
import crypto from 'crypto';

// Establish a MongoDB connection using Mongoose
// const MONGOURI = process.env.DB_URL;
// const DBNAME = process.env.DATABASE;
const MONGOURI = 'mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net';
const DBNAME = 'tanzu';

// MongoDB initialisation
const client = new MongoClient(MONGOURI);
const db = client.db(DBNAME);
const bucket = new mongodb.GridFSBucket(db); // For qr image upload

// DB Upload Image
export async function bucket_uploadImage(media, organiserid, name) {
    try {
        const uploadPromises = media.map((file, index) => {
            return new Promise((resolve, reject) => {
                // Create file name
                const hash = crypto.createHash('sha256').update(organiserid + name).digest('hex');
                const file_name = `${hash}_${index}}.png`;

                // Create an upload stream to GridFS
                const uploadStream = bucket.openUploadStream(file_name);

                // Write the buffer data directly to the upload stream
                uploadStream.end(file);

                // Handle stream events
                uploadStream.on('finish', () => {
                    console.log(`File ${file_name} uploaded successfully`);
                    resolve(file_name);
                });

                uploadStream.on('error', (err) => {
                    console.error(`Error uploading ${file_name} to GridFS:`, err);
                    reject(err);
                });
                
            });
        });

        // Wait for all files to upload
        const uploadedFileNames = await Promise.all(uploadPromises);

        console.log('File uploaded successfully');
        return uploadedFileNames;
    } catch (err) {
        console.error('Failed to upload image:', err);
        throw new Error('Failed to upload image'); // Re-throwing the error for upstream handling
    }
}


export async function bucket_downloadImageToBuffer(fileNames) {
    try {
        const downloadPromises = fileNames.map((file_name) => {
            return new Promise((resolve, reject) => {
                const chunks = [];
                // Open a download stream using the file name
                const downloadStream = bucket.openDownloadStreamByName(file_name);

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
        });
        
        // Wait for all files to download
        const downloadedFiles = await Promise.all(downloadPromises);
        console.log('File downloaded successfully');
        console.log(downloadedFiles);

        return downloadedFiles;
    } catch (err) {
        console.error('Failed to download images:', err);
        throw new Error('Failed to download images');
    }
}
