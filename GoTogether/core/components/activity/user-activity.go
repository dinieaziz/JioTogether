package activity

import (
	"context"
	"fmt"
	"jiotogether/models"
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"
)

type UserActivityController struct {
}

func NewUserActivityController() *UserActivityController {
	return &UserActivityController{}
}

// CreateUserActivity godoc
// @Summary      Add user-activity
// @Description  Add user-activity to the database
// @Tags         user-activity
// @Accept       json
// @Produce      json
// @Param        activity body 	models.UserActivity true  "User activity to upload"
// @Success      200  {object}  models.UserActivity  "User activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [post]
func (c *UserActivityController) CreateUserActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		fmt.Printf("Failed to create mongo client")
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	userActivityCollection, _ := ctx.Get("userActivity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(userActivityCollection.(string))

	// Variable to bind incoming JSON request
	var userActivity models.UserActivity

	// Bind JSON request body to userActivity struct
	if err := ctx.ShouldBindJSON(&userActivity); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid data"})
		return
	}

	// Handle zero or invalid DateTime (time.Time{})
	if userActivity.DateTime != nil && userActivity.DateTime.IsZero() {
		// Set to current time if datetime is zero (optional)
		now := time.Now().UTC()
		userActivity.DateTime = &now
	}

	// Create a MongoDB document for the activity
	dataForMongo := bson.M{
		"userid":     userActivity.UserID,
		"activityid": userActivity.ActivityID,
		"datetime":   userActivity.DateTime,
		"status":     userActivity.Status,
		"rating":     userActivity.Rating,
	}

	// Insert activity into MongoDB
	insertResult, err := collection.InsertOne(context.TODO(), dataForMongo)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Return ObjectID of inserted activity
	objectID := insertResult.InsertedID.(primitive.ObjectID) // Cast to ObjectID

	ctx.JSON(http.StatusCreated, gin.H{
		"message":  "User activity created successfully!",
		"objectID": objectID.Hex(), // Return ObjectID as a string
	})
}

// FindUserActivity godoc
// @Summary      Get user activity/activities
// @Description  Get user activities based on dynamic filtering
// @Tags         user-activity
// @Accept       json
// @Produce      json
// @Param 		 user_id query string false "user_id" example("")
// @Param 		 activity_id query string false "activity_id" example("")
// @Param 		 datetime query string false "datetime" example("")
// @Param 		 status query string false "status" example("")
// @Param 		 rating query string false "rating" example("")
// @Success      200  {array}   models.UserActivity
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [get]
func (c *UserActivityController) FindUserActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create mongo client"})
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	userActivityCollection, _ := ctx.Get("userActivity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(userActivityCollection.(string))

	// Build dynamic filter for MongoDB query
	filter := bson.M{}

	// Get query parameters from incoming JSON request
	userID := ctx.DefaultQuery("user_id", "")
	activityID := ctx.DefaultQuery("activity_id", "")
	datetime := ctx.DefaultQuery("datetime", "")
	status := ctx.DefaultQuery("status", "")
	rating := ctx.DefaultQuery("rating", "")

	// Add conditions to the filter based on provided query params
	if userID != "" {
		filter["userid"] = userID
	}
	if activityID != "" {
		filter["activityid"] = activityID
	}
	if datetime != "" {
		filter["datetime"] = datetime
	}
	if status != "" {
		filter["status"] = status
	}
	if rating != "" {
		filter["rating"] = rating
	}

	// Prepare find option
	findOptions := options.Find()

	// Perform query to find activities
	cursor, err := collection.Find(context.TODO(), filter, findOptions)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	defer cursor.Close(context.TODO())

	// Fetch results into a slice
	var userActivities []models.UserActivity
	for cursor.Next(context.TODO()) {
		var userActivity models.UserActivity
		if err := cursor.Decode(&userActivity); err != nil {
			ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
			return
		}
		userActivities = append(userActivities, userActivity)
	}

	// Check if any user activities were found
	if len(userActivities) == 0 {
		ctx.JSON(http.StatusNotFound, gin.H{"message": "No user activities found"})
		return
	}

	// Return the activities
	ctx.JSON(http.StatusOK, userActivities)
}

// UpdateUserActivity godoc
// @Summary      Update user-activity
// @Description  Get user-activity in the database
// @Tags         user-activity
// @Accept       json
// @Produce      json
// @Param        userActivity  body  models.UpdateUserActivity true "User activity data to update"
// @Success      200  {object}  models.UpdateUserActivity  "User activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [put]
func (c *UserActivityController) UpdateUserActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create Mongo client"})
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	userActivityCollection, _ := ctx.Get("userActivity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(userActivityCollection.(string))

	// Declare a userActivity model to hold incoming JSON payload
	var userActivity models.UpdateUserActivity

	// Bind JSON body to the userActivity struct
	if err := ctx.ShouldBindJSON(&userActivity); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid input, please check the data"})
		return
	}

	// Convert object_id from string to ObjectID
	objectID, err := primitive.ObjectIDFromHex(userActivity.ObjectID)
	if err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectID format"})
		return
	}

	// Prepare update data using a map to only include provided fields
	updateData := bson.M{}
	if userActivity.UserID != "" {
		updateData["userid"] = userActivity.UserID
	}
	if userActivity.ActivityID != "" {
		updateData["activityid"] = userActivity.ActivityID
	}
	if userActivity.DateTime != nil && !userActivity.DateTime.IsZero() {
		updateData["datetime"] = userActivity.DateTime
	}
	if userActivity.Status != nil && *userActivity.Status > 0 {
		updateData["status"] = userActivity.Status
	}
	if userActivity.Rating != nil && *userActivity.Rating > 0 {
		updateData["rating"] = userActivity.Rating
	}

	// Get objectID from incoming JSON request and filter based on it
	filter := bson.M{
		"_id": objectID,
	}

	// Perform update
	updateResult, err := collection.UpdateOne(context.TODO(), filter, bson.M{
		"$set": updateData,
	})
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document was modified
	if updateResult.MatchedCount == 0 {
		ctx.JSON(http.StatusNotFound, gin.H{"message": "Activity not found"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "Activity updated successfully"})
}

// DeleteUserActivity godoc
// @Summary      Delete user activity
// @Description  Delete user activity from the database
// @Tags         user-activity
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}  models.UserActivity  "User activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [delete]
func (c *UserActivityController) DeleteUserActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create Mongo client"})
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	userActivityCollection, _ := ctx.Get("userActivity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(userActivityCollection.(string))

	// Get object_id from query string
	objectID := ctx.DefaultQuery("object_id", "")
	if objectID == "" {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "object_id is required"})
		return
	}

	// Convert object_id from string to ObjectID
	objectIDHex, err := primitive.ObjectIDFromHex(objectID)
	if err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
		return
	}

	// Check if user activity exists before deleting
	filter := bson.M{"_id": objectIDHex}
	result := collection.FindOne(context.TODO(), filter)
	if result.Err() != nil {
		// Activity not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.JSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		} else {
			ctx.JSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform delete
	deleteResult, err := collection.DeleteOne(context.TODO(), filter)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete activity"})
		return
	}

	// Check if document was deleted
	if deleteResult.DeletedCount == 0 {
		ctx.JSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "Activity deleted successfully"})
}
