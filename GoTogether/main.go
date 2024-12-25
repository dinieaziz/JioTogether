package main

import (
	"context"
	"fmt"
	"os"

	"github.com/gin-gonic/gin"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"

	_ "jiotogether/docs"

	"jiotogether/core/components"
)

// Define database name, collection name and API keys
const MONGODB_URL = "mongodb+srv://teamjiotogether:UeBjjsewJ9GzPG06@tanzu.nw1cb.mongodb.net/"
const database_name = "tanzu"
const activity_collection = "Activity"
const userActivity_collection = "UserActivity"
const reward_collection = "Reward"
const userReward_collection = "UserReward"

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
	appEnv := os.Getenv("APP_ENV")

	if appEnv == "" {
		fmt.Println("APP_ENV is not set. Using default value.")
		appEnv = "stg"
	}

	r := gin.Default()

	serverAPI := options.ServerAPI(options.ServerAPIVersion1)
	opts := options.Client().ApplyURI(MONGODB_URL).SetServerAPIOptions(serverAPI)

	// Create a client and connect to MongoDB server
	client, err := mongo.Connect(context.TODO(), opts)
	if err != nil {
		panic(err)
	}
	defer func() {
		if err = client.Disconnect(context.TODO()); err != nil {
			panic(err)
		}
	}()

	// Send a ping to confirm successful connection
	var result bson.M
	if err := client.Database("admin").RunCommand(context.TODO(), bson.D{{Key: "ping", Value: 1}}).Decode(&result); err != nil {
		panic(err)
	}
	fmt.Println("Successfully connected and pinged MongoDB server!")

	// Inject MongoDB connection and database name into context
	r.Use(MongoDBMiddleWare(client))
	r.Use(DBConfigMiddleWare(appEnv))


	// Create routes
	components.CreateRoutes(r)

	// Swagger API documentation
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))
	r.Run(":5002")
}

// MongoDBMiddleWare injects MongoDB connection into context
func MongoDBMiddleWare(mongodb_connection *mongo.Client) gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Set("mongodb", mongodb_connection)
		c.Next()
	}
}

// DBConfigMiddleWare injects database name into context
func DBConfigMiddleWare(appEnv string) gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Set("database_name", database_name)
		c.Set("activity_collection", activity_collection)
		c.Set("userActivity_collection", userActivity_collection)
		c.Set("reward_collection", reward_collection)
		c.Set("userReward_collection", userReward_collection)
		c.Next()
	}
}
