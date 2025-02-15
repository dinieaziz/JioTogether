package utils

import (
	"crypto/rsa"
	"crypto/x509"
	"encoding/pem"
	"errors"
	"jiotogether-activity-rewards/core/configuration"

	"github.com/lestrrat-go/jwx/v2/jwa"
	"github.com/lestrrat-go/jwx/v2/jwe"
)

// Encrypt encrypts a payload using JWE
func EncryptJWE(payload []byte) (string, error) {
	// Load the RSA public key
	aesKey := configuration.GetConfig().JweAESKey
	rsaPublicKey, err := loadRSAPublicKey(aesKey)

	if err != nil {
		return "", err
	}

	// Ensure the RSA public key is not nil
	if rsaPublicKey == nil {
		return "", errors.New("RSA public key is nil")
	}

	// Encrypt the payload
	encrypted, err := jwe.Encrypt(payload, jwe.WithKey(jwa.RSA_OAEP, rsaPublicKey))
	if err != nil {
		return "", err
	}

	// Convert the encrypted payload to a string
	return string(encrypted), nil
}

// Decrypt decrypts a JWE
func DecryptJWE(encrypted string) ([]byte, error) {
	aesKey := configuration.GetConfig().JweAESKey
	rsaPrivateKey, err := loadRSAPrivateKey(aesKey)
	if err != nil {
		return nil, err
	}

	// Decrypt the JWE
	decrypted, err := jwe.Decrypt([]byte(encrypted), jwe.WithKey(jwa.RSA_OAEP, rsaPrivateKey))
	if err != nil {
		return nil, err
	}

	return decrypted, nil
}

func loadRSAPrivateKey(keyData string) (*rsa.PrivateKey, error) {
	block, _ := pem.Decode([]byte(keyData))
	if block == nil || block.Type != "RSA PRIVATE KEY" {
		return nil, errors.New("failed to decode PEM block containing private key")
	}

	priv, err := x509.ParsePKCS1PrivateKey(block.Bytes)
	if err != nil {
		return nil, err
	}

	return priv, nil
}

func loadRSAPublicKey(keyData string) (*rsa.PublicKey, error) {
	// Load the RSA private key
	priv, err := loadRSAPrivateKey(keyData)
	if err != nil {
		return nil, err
	}

	// Extract the public key from the private key
	pub := &priv.PublicKey
	return pub, nil
}
