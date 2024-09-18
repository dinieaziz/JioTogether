// Packages
const express = require('express');
const crypto = require('crypto');
const QRCode = require('qrcode');
const fs = require('fs');
const path = require('path');
const mongodb = require('mongodb');
const { MongoClient, ObjectId } = require('mongodb');

// Configurations
const port = 5004;
const mongoURI = 'mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net';
const dbName = 'tanzu';
const collection = 'User';

// Express initialisation
const app = express();
app.use(express.json());

// MongoDB initialisation
const client = new MongoClient(mongoURI);
const db = client.db(dbName);
const userCollection = db.collection(collection);
const bucket = new mongodb.GridFSBucket(db);

/* Routes */
// Route to generate QR code
app.post('/generate-qr', async (req, res) => {
  // Parse request
  const { id, username } = req.body;
  if (!id || !username) {
    return res.status(400).json({ error: 'Missing id or username' });
  }

  try {
    // Basic verifications
    let user = await userCollection.findOne({ _id: new ObjectId(id)})
    if(!user) {
      return res.status(400).json({ error: 'User not found' });
    }
    else if(user.username !== username) {
      return res.status(400).json({ error: 'Username does not match' });
    }

    // Compute simple hash of user
    const hash = crypto.createHash('sha256').update(id + username).digest('hex');
    const file_name = `${hash}.png`
    const temp_file = path.join(__dirname, file_name);

    // Generate QR code
    await QRCode.toFile(temp_file, hash);
    const readStream = fs.createReadStream(temp_file);

    // Upload generated QR code image to GridFS
    const uploadStream = bucket.openUploadStream(file_name);
    readStream.pipe(uploadStream);
    uploadStream.on('finish', () => {
      // Remove temporary file
      fs.unlink(temp_file, (err) => {
        if (err) {
          console.error('Error deleting file:', err);
        }
      });

      // Update user details
      // const filter = { _id: new ObjectId(id) };
      // const updateDocument = {
      //     $set: {
      //       qrhash: hash,
      //       qrfile: file_name
      //     }
      // };
      // userCollection.updateOne(filter, updateDocument);

      // Update response
      res.json({ filename: file_name });

      // DEBUGGING
      // console.log("Request:", req.body);
      // console.log("Response:", file_name);
    });

    // Check for errors
    uploadStream.on('error', (err) => {
      console.error('Error uploading to GridFS:', err);
      res.status(500).json({ error: 'Failed to upload QR code to GridFS' });
    });
  } 
  catch (err) {
      console.error('Error generating QR code:', err);
      res.status(500).json({ error: err.message });
  }
});

// Program entrypoint
app.listen(port, () => {
  console.log(`Server is not running on http://localhost:${port}`);
});
