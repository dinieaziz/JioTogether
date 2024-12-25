package main

import (
	"fmt"

	"github.com/gin-gonic/gin"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	_ "jiotogether/docs"

	"jiotogether/core/components"
	"jiotogether/core/configuration"
	"jiotogether/core/database"
)

// @title           Swagger Example API
// @version         1.0
// @description     This is a sample server celler server.
// @termsOfService  http://swagger.io/terms/

// @contact.name   API Support
// @contact.url    http://www.swagger.io/support
// @contact.email  support@swagger.io

// @license.name  Apache 2.0
// @license.url   http://www.apache.org/licenses/LICENSE-2.0.html

// @host      localhost:5002
// @BasePath  /api/v1

// @securityDefinitions.basic  BasicAuth

// @externalDocs.description  OpenAPI
// @externalDocs.url          https://swagger.io/resources/open-api/
func main() {
	appEnv := configuration.GetConfig().AppEnv

	if appEnv == "" {
		fmt.Println("APP_ENV is not set. Using default value.")
		appEnv = "stg"
	}

	if appEnv == "prd" {
		gin.SetMode(gin.ReleaseMode)
	}

	r := gin.Default()

	// #region Middleware
	// Inject MongoDB connection and database name into context
	client := database.InitDB()
	r.Use(database.MongoDBMiddleWare(client))
	r.Use(database.DBConfigMiddleWare())

	// #endregion Middleware

	// Create routes
	components.CreateRoutes(r)

	// Swagger API documentation
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))

	// Run server
	port := configuration.GetConfig().Port
	if port == "" {
		fmt.Println("PORT is not set. Using default value.")
		port = "5002"
	}

	err := r.Run(":" + port)
	if err != nil {
		fmt.Println("Error starting server: ", err)
	}
}
