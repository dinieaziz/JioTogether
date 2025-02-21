package utils

import (
	"jiotogether-user/core/errors"
	"net/http"

	"golang.org/x/crypto/bcrypt"
)

// HashPassword hashes a password using bcrypt
func HashPassword(password string) (string, errors.IErrorObject) {
	hash, err := bcrypt.GenerateFromPassword([]byte(password), bcrypt.DefaultCost)
	if err != nil {
		return "", errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.PasswordHashErr,
		}
	}
	return string(hash), nil
}

// CompareHashAndPassword compares a password with its hash
func VerifyPassword(password string, hash string) bool {
	err := bcrypt.CompareHashAndPassword([]byte(hash), []byte(password))
	return err == nil
}
