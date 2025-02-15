package main

import (
	"fmt"

	"github.com/gin-gonic/gin"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	_ "jiotogether-user/docs"

	"jiotogether-user/core/components"
	"jiotogether-user/core/configuration"
	"jiotogether-user/core/database"
	"jiotogether-user/core/middleware"
	"jiotogether-user/core/utils"
)

// @title           JioTogether User Management APIs
// @version         1.0
// @description     A user management system that includes login and registering of users.
// @query.collectionFormat multi
// @BasePath  /api/v1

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
	r.Use(middleware.JWEAuthMiddleware())

	// #endregion Middleware

	// Create routes
	components.CreateRoutes(r)

	// Swagger API documentation
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))

	// Run server
	port := configuration.GetConfig().Port
	if port == "" {
		fmt.Println("PORT is not set. Using default value.")
		port = "5001"
	}

	// Initialize GridFS
	utils.InitGridFS()

	err := r.Run("0.0.0.0:" + port)
	if err != nil {
		fmt.Println("Error starting server: ", err)
	}
}
