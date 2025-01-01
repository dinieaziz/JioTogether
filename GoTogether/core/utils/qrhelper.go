package utils

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"path/filepath"

	"github.com/skip2/go-qrcode"
)

func GenerateQR(userId string) (string, string, error) {
	// Create SHA256 hash of the userId
	hash := sha256.New()
	hash.Write([]byte(userId))
	hashBytes := hash.Sum(nil)
	hashString := hex.EncodeToString(hashBytes)

	// Define file name and path for the QR code
	fileName := fmt.Sprintf("%s.png", hashString)
	filePath := filepath.Join("temp", fileName)

	// Create QR code file
	err := qrcode.WriteFile(hashString, qrcode.Medium, 256, filePath)
	if err != nil {
		// Return error if QR code creation fails
		return "", "", fmt.Errorf("error generating QR code: %v", err)
	}

	// Return hash and file path
	return hashString, filePath, nil
}
