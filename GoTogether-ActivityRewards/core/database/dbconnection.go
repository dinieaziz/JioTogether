package database

import (
	"context"
	"fmt"
	"sync"

	"jiotogether-activity-rewards/core/configuration"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"
)

var (
	database_name = configuration.GetConfig().DBName
	mongoUrl      = configuration.GetConfig().MongoUrl
	client        *mongo.Client
	err           error
	once          sync.Once
)

func InitDB() *mongo.Client {
	once.Do(func() {
		serverAPI := options.ServerAPI(options.ServerAPIVersion1)
		opts := options.Client().ApplyURI(mongoUrl).SetServerAPIOptions(serverAPI)

		// Create a client and connect to MongoDB server
		client, err = mongo.Connect(context.TODO(), opts)
		if err != nil {
			panic(err)
		}

		// Send a ping to confirm successful connection
		var result bson.M
		if err := client.Database("admin").RunCommand(context.TODO(), bson.D{{Key: "ping", Value: 1}}).Decode(&result); err != nil {
			panic(err)
		}
		fmt.Println("Successfully connected and pinged MongoDB server!")
	})

	if client == nil {
		panic("MongoDB client is nil")
	}

	return client
}

// MongoDBMiddleWare injects MongoDB connection into context
func MongoDBMiddleWare(mongodb_connection *mongo.Client) gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Set("mongodb", mongodb_connection)
		c.Next()
	}
}

// DBConfigMiddleWare injects database name into context
func DBConfigMiddleWare() gin.HandlerFunc {
	const activity_collection = "Activity"
	const userActivity_collection = "UserActivity"
	const reward_collection = "Reward"
	const userReward_collection = "UserReward"
	const user_collection = "User"

	return func(c *gin.Context) {
		c.Set("database_name", database_name)
		c.Set("activity_collection", activity_collection)
		c.Set("userActivity_collection", userActivity_collection)
		c.Set("reward_collection", reward_collection)
		c.Set("userReward_collection", userReward_collection)
		c.Set("user_collection", user_collection)
		c.Next()
	}
}
