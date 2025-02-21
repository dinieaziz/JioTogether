package utils

import (
	"fmt"
	"net/http"
	"reflect"
	"strings"
	"time"

	"jiotogether-activity-rewards/core/components/common"
	"jiotogether-activity-rewards/core/errors"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/mongo"
)

func GetCollection(ctx *gin.Context, collectionName string) (*mongo.Collection, errors.IErrorObject) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		fmt.Printf("Failed to create mongo client")
		return nil, errors.ErrorObject{
			ErrorStatus:   http.StatusInternalServerError,
			ErrorResponse: errors.DbClientErr,
		}
	}

	// Get database and collection names from context
	database_name, _ := ctx.Get("database_name")
	collection_name, _ := ctx.Get(collectionName)
	db := client.Database(database_name.(string))
	collection := db.Collection(collection_name.(string))

	return collection, nil
}

func BuildQuery(filterParams []common.Block) (bson.M, errors.IErrorObject) {
	query := bson.M{}

	for _, block := range filterParams {
		switch block.Value.(type) {
		case int:
		case float64:
			if block.Operation == "contains" {
				return nil, errors.ErrorObject{
					ErrorStatus:   http.StatusBadRequest,
					ErrorResponse: errors.ContainsInNumbersErr,
				}
			}
		case string:
			// Escape special characters
			block.Value = EscapeRegex(block.Value.(string))

			if block.Operation == "gte" || block.Operation == "lte" || block.Operation == "gt" || block.Operation == "lt" {
				// Check if value is a time string
				if _, err := time.Parse(time.RFC3339, block.Value.(string)); err != nil {
					return nil, errors.ErrorObject{
						ErrorStatus:   http.StatusBadRequest,
						ErrorResponse: errors.InvalidOperationString(block.Operation),
					}
				} else {
					block.Value, _ = time.Parse(time.RFC3339, block.Value.(string))
				}
			}

		default:
			return nil, errors.ErrorObject{
				ErrorStatus:   http.StatusBadRequest,
				ErrorResponse: errors.InvalidValueString(block.Value),
			}
		}

		switch block.Operation {
		case "equal":
			query[block.Key] = block.Value
		case "contains":
			query[block.Key] = bson.M{"$regex": fmt.Sprintf(".*%s.*", block.Value), "$options": "i"}
		case "gte":
			query[block.Key] = bson.M{"$gte": block.Value}
		case "lte":
			query[block.Key] = bson.M{"$lte": block.Value}
		case "gt":
			query[block.Key] = bson.M{"$gt": block.Value}
		case "lt":
			query[block.Key] = bson.M{"$lt": block.Value}
		default:
			// Handle unsupported operations
			return nil, errors.ErrorObject{
				ErrorStatus:   http.StatusBadRequest,
				ErrorResponse: errors.UnsupportedOperation(block.Operation),
			}
		}
	}

	return query, nil
}

func EscapeRegex(input string) string {
	// List of special regex characters that need escaping
	specialChars := `.*+?^${}()|[\]\`

	// Create a replacer for each special character
	var replacer []string
	for _, char := range specialChars {
		replacer = append(replacer, string(char), `\`+string(char))
	}

	// Replace all special characters with their escaped versions
	return strings.NewReplacer(replacer...).Replace(input)
}

func ValidateKeys(filterParams []common.Block, allowedKeys map[string]bool) errors.IErrorObject {
	for _, block := range filterParams {
		if !allowedKeys[block.Key] {
			var keys []string
			for key := range allowedKeys {
				keys = append(keys, key)
			}
			return errors.ErrorObject{
				ErrorStatus:   http.StatusBadRequest,
				ErrorResponse: errors.InvalidKeyString(block.Key, keys),
			}
		}
	}
	return nil
}

func BuildUpdateData(data interface{}) bson.M {
	updateData := bson.M{}

	// Use reflection to dynamically inspect the struct fields
	val := reflect.ValueOf(data)
	typ := reflect.TypeOf(data)

	// Iterate over struct fields
	for i := 0; i < val.NumField(); i++ {
		field := val.Field(i)
		fieldType := typ.Field(i)

		// Get bson tag value
		bsonTag := fieldType.Tag.Get("bson")

		// Skip field if no bson tag or if "_id" field
		if bsonTag == "" || bsonTag == "_id" {
			continue
		}

		// Check if field is zero value (empty or nil) and skip it
		if field.IsZero() {
			continue
		}

		// Add field value to updateData with the bson tag value
		updateData[bsonTag] = field.Interface()
	}

	return updateData
}

func GenerateUniqueFilename() string {
	return uuid.New().String()
}
