package utils

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"os"
	"path/filepath"

	"github.com/skip2/go-qrcode"
)

func GenerateQR(userId string, userName string) (string, string, string, error) {
	// Create SHA256 hash
	hash := sha256.New()
	hash.Write([]byte(userId + userName))
	hashBytes := hash.Sum(nil)
	hashString := hex.EncodeToString(hashBytes)

	// Define file name and path for the QR code
	fileName := fmt.Sprintf("%s.png", hashString)
	filePath := filepath.Join("temp", fileName)

	// Creat temp directory if it does not
	err := os.MkdirAll("temp", os.ModePerm)
	if err != nil {
		// Return error if folder creation fails
		return "", "", "", fmt.Errorf("Error creating temp directory: %w", err)
	}

	// Create QR code file
	err = qrcode.WriteFile(hashString, qrcode.Medium, 256, filePath)
	if err != nil {
		// Return error if QR code creation fails
		return "", "", "", fmt.Errorf("Error generating QR code: %w", err)
	}

	// Return hash and file path
	return fileName, filePath, hashString, nil
}
