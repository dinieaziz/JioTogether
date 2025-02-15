package main

import (
	"fmt"

	"github.com/gin-gonic/gin"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	_ "jiotogether-activity-rewards/docs"

	"jiotogether-activity-rewards/core/components"
	"jiotogether-activity-rewards/core/configuration"
	"jiotogether-activity-rewards/core/database"
	"jiotogether-activity-rewards/core/utils"
)

// @title           JioTogether Activity Reward management APIs
// @version         1.0
// @description     An activity and reward management system that includes creating, updating, deleting, and searching activities and rewards.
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

	// Inject MongoDB connection and database name into context
	client := database.InitDB()
	r.Use(database.MongoDBMiddleWare(client))
	r.Use(database.DBConfigMiddleWare())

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
