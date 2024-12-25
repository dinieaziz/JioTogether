package utils

import (
	"errors"
	"fmt"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/mongo"
)

func GetCollection(ctx *gin.Context, collectionName string) (*mongo.Collection, error) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		fmt.Printf("Failed to create mongo client")
		return nil, errors.New("Failed to create mongo client")
	}

	// Get database and collection names from context
	database_name, _ := ctx.Get("database_name")
	reward_collection, _ := ctx.Get(collectionName)
	db := client.Database(database_name.(string))
	collection := db.Collection(reward_collection.(string))

	return collection, nil
}