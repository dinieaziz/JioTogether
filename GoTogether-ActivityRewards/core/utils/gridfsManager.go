package utils

import (
	"bytes"
	"fmt"
	"io"
	"jiotogether-activity-rewards/core/configuration"
	"jiotogether-activity-rewards/core/database"
	"jiotogether-activity-rewards/core/errors"
	"log"
	"net/http"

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

func UploadFileToGridFS(fileBytes []byte, fileName string) errors.IErrorObject {
	// Create an in-memory reader from the byte slice
	fileReader := bytes.NewReader(fileBytes)

	// Define upload options
	uploadOpts := options.GridFSUpload()

	// Upload file to GridFS
	uploadStream, err := gridFSBucket.OpenUploadStream(fileName, uploadOpts)
	if err != nil {
		fmt.Printf("Failed to open upload stream: %v", err)
		return errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.OpenUploadStreamErr,
		}
	}
	defer uploadStream.Close()

	// Copy file to GridFS
	_, err = io.Copy(uploadStream, fileReader)
	if err != nil {
		fmt.Printf("Failed to copy file to GridFS: %v", err)
		return errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.UploadFileErr,
		}
	}

	return nil
}

func DownloadFileFromGridFS(fileName string) ([]byte, errors.IErrorObject) {
	downloadStream, err := gridFSBucket.OpenDownloadStreamByName(fileName)
	if err != nil {
		fmt.Printf("Failed to open download stream: %v", err)
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.OpenDownloadStreamErr,
		}
	}
	defer downloadStream.Close()

	// Hold file content in memory
	var buf bytes.Buffer

	// Copy content from GridFS to buffer
	_, err = io.Copy(&buf, downloadStream)
	if err != nil {
		fmt.Printf("Failed to copy content from GridFS: %v", err)
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.DownloadFileErr,
		}
	}

	// Return buffer as byte slice
	return buf.Bytes(), nil
}
