package utils

import (
	"bytes"
	"fmt"
	"io"
	"jiotogether-activity-rewards/core/configuration"
	"jiotogether-activity-rewards/core/database"
	"log"

	"go.mongodb.org/mongo-driver/mongo/gridfs"
	"go.mongodb.org/mongo-driver/mongo/options"
)

var gridFSBucket *gridfs.Bucket

func InitGridFS() {
	// Initialize MongoDB client
	client := database.InitDB()

	// Get the database name from config
	databaseName := configuration.GetConfig().DBName

	// Create the GridFS bucket
	var err error
	gridFSBucket, err = gridfs.NewBucket(client.Database(databaseName))
	if err != nil {
		log.Fatalf("Failed to create GridFS bucket: %v", err)
	}
	fmt.Println("GridFS bucket initialized successfully")
}

func UploadFileToGridFS(fileBytes []byte, fileName string) error {
	// Create an in-memory reader from the byte slice
	fileReader := bytes.NewReader(fileBytes)

	// Define upload options
	uploadOpts := options.GridFSUpload()

	// Upload file to GridFS
	uploadStream, err := gridFSBucket.OpenUploadStream(fileName, uploadOpts)
	if err != nil {
		return fmt.Errorf("failed to open upload stream: %v", err)
	}
	defer uploadStream.Close()

	// Copy file to GridFS
	_, err = io.Copy(uploadStream, fileReader)
	if err != nil {
		return fmt.Errorf("failed to copy file to GridFS: %v", err)
	}

	return nil
}

func DownloadFileFromGridFS(fileName string) ([]byte, error) {
	downloadStream, err := gridFSBucket.OpenDownloadStreamByName(fileName)
	if err != nil {
		return nil, fmt.Errorf("failed to open download stream: %v", err)
	}
	defer downloadStream.Close()

	// Hold file content in memory
	var buf bytes.Buffer

	// Copy content from GridFS to buffer
	_, err = io.Copy(&buf, downloadStream)
	if err != nil {
		return nil, fmt.Errorf("failed to copy content from GridFS: %v", err)
	}

	// Return buffer as byte slice
	return buf.Bytes(), nil
}
