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
	"jiotogether/core/middleware"
	"jiotogether/core/utils"
)

// @title           JioTogether Backend APIs
// @version         1.0
// @description     A activity and reward management system that includes creating, updating, deleting, and searching activities and rewards.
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
		port = "5002"
	}

	// Initialize GridFS
	utils.InitGridFS()

	err := r.Run("0.0.0.0:" + port)
	if err != nil {
		fmt.Println("Error starting server: ", err)
	}
}
