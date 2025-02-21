package utils

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"jiotogether-user/core/errors"
	"net/http"

	"github.com/skip2/go-qrcode"
)

func GenerateQR(userId string, userName string) (string, []byte, string, errors.IErrorObject) {
	// Create SHA256 hash
	hash := sha256.New()
	hash.Write([]byte(userId + userName))
	hashBytes := hash.Sum(nil)
	hashString := hex.EncodeToString(hashBytes)

	// Define file name and path for the QR code
	fileName := fmt.Sprintf("%s.png", hashString)

	// Generate the QR code as an in-memory buffer
	var buf []byte
	buf, err := qrcode.Encode(hashString, qrcode.Medium, 256)
	if err != nil {
		// Return error if QR code creation fails
		return "", nil, "", errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.QRGenerateErr,
		}
	}

	// Return hash and file path
	return fileName, buf, hashString, nil
}
