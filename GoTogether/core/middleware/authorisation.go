package middleware

import (
	"encoding/json"
	"fmt"
	"jiotogether/core/components/user"
	"jiotogether/core/configuration"
	"jiotogether/core/utils"
	"net/http"
	"path"
	"time"

	"github.com/gin-gonic/gin"
)

var bypassRoutes = []string{"/api/v1/user/login", "/swagger/*"}

// JWEAuthMiddleware validates and decrypts JWE tokens
func JWEAuthMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Check if the route is in the bypass list
		fmt.Println(c.Request.URL.Path)
		for _, route := range bypassRoutes {
			if matched, _ := path.Match(route, c.Request.URL.Path); matched {
				c.Next()
				return
			}
		}

		var authHeaders user.AuthHeaders

		checkAuthHeaderErr := c.ShouldBindHeader(&authHeaders)
		if checkAuthHeaderErr != nil {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Missing or invalid Authorization header"})
			return
		}

		// Check if token bypass is enabled
		if authHeaders.TokenBypass && configuration.GetConfig().TokenBypass {
			if authHeaders.UserId == "" || authHeaders.UserRoles == "" || authHeaders.AgencyId == "" {
				c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Missing or invalid Authorization header"})
				return
			}

			c.Set(user.UserContextKey, user.UserInfo{
				UserRoles: authHeaders.UserRoles,
				UserId:    authHeaders.UserId,
				AgencyId:  authHeaders.AgencyId,
			})
			c.Next()
			return
		}

		// Extract the JTAccessToken header
		if authHeaders.AccessToken == "" {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Missing or invalid Authorization header"})
			return
		}

		// Decrypt the token
		decryptedPayload, err := utils.DecryptJWE(authHeaders.AccessToken)
		if err != nil {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Invalid token"})
			return
		}

		// Bind the decrypted payload to a struct
		var accessToken user.AccessToken
		if err := json.Unmarshal(decryptedPayload, &accessToken); err != nil {
			c.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Failed to bind decrypted payload"})
			return
		}

		// Check if the token is expired
		if accessToken.Exp < time.Now().Unix() {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Token has expired"})
			return
		}

		c.Set(user.UserContextKey, accessToken.UserInfo)
		c.Next()
	}
}

func ReadHeaders() gin.HandlerFunc {
	return func(c *gin.Context) {
		for key, values := range c.Request.Header {
			for _, value := range values {
				c.Set(key, value)
			}
		}
		c.Next()
	}
}
