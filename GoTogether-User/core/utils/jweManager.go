package utils

import (
	"crypto/rsa"
	"crypto/x509"
	"encoding/pem"
	"jiotogether-user/core/configuration"
	"jiotogether-user/core/errors"
	"net/http"

	"github.com/lestrrat-go/jwx/v2/jwa"
	"github.com/lestrrat-go/jwx/v2/jwe"
)

// Encrypt encrypts a payload using JWE
func EncryptJWE(payload []byte) (string, errors.IErrorObject) {
	// Load the RSA public key
	aesKey := configuration.GetConfig().JweAESKey
	rsaPublicKey, err := loadRSAPublicKey(aesKey)

	if err != nil {
		return "", errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.RSAPublicKeyErr,
		}
	}

	// Ensure the RSA public key is not nil
	if rsaPublicKey == nil {
		return "", errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.MissingRSAPublicKeyErr,
		}
	}

	// Encrypt the payload
	encrypted, jweErr := jwe.Encrypt(payload, jwe.WithKey(jwa.RSA_OAEP, rsaPublicKey))
	if jweErr != nil {
		return "", errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.JWEEncryptErr,
		}
	}

	// Convert the encrypted payload to a string
	return string(encrypted), nil
}

// Decrypt decrypts a JWE
func DecryptJWE(encrypted string) ([]byte, errors.IErrorObject) {
	aesKey := configuration.GetConfig().JweAESKey
	rsaPrivateKey, err := loadRSAPrivateKey(aesKey)
	if err != nil {
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.RSAPrivateKeyErr,
		}
	}

	// Decrypt the JWE
	decrypted, jweErr := jwe.Decrypt([]byte(encrypted), jwe.WithKey(jwa.RSA_OAEP, rsaPrivateKey))
	if jweErr != nil {
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.JWEDecryptErr,
		}
	}

	return decrypted, nil
}

func loadRSAPrivateKey(keyData string) (*rsa.PrivateKey, errors.IErrorObject) {
	block, _ := pem.Decode([]byte(keyData))
	if block == nil || block.Type != "RSA PRIVATE KEY" {
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.DecodePEMErr,
		}
	}

	priv, err := x509.ParsePKCS1PrivateKey(block.Bytes)
	if err != nil {
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.ParsePEMErr,
		}
	}

	return priv, nil
}

func loadRSAPublicKey(keyData string) (*rsa.PublicKey, errors.IErrorObject) {
	// Load the RSA private key
	priv, err := loadRSAPrivateKey(keyData)
	if err != nil {
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.RSAPrivateKeyErr,
		}
	}

	// Extract the public key from the private key
	pub := &priv.PublicKey
	return pub, nil
}
