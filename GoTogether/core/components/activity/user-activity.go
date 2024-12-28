package activity

import (
	"context"
	"jiotogether/core/utils"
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
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param        activity body 	models.UserActivity true  "User activity to upload"
// @Success      200  {object}  models.UserActivity       "User activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [post]
func (c *UserActivityController) CreateUserActivity(ctx *gin.Context) {
	var body models.UserActivity
	err := ctx.ShouldBindJSON(&body)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for user activity are missing: " + err.Error()})
		return
	}

	// Set to current time if datetime is zero or invalid
	if body.DateTime.IsZero() {
		body.DateTime = time.Now().UTC()
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Create a MongoDB document for the user activity
	dataForMongo := bson.M{
		"userID":     body.UserID,
		"activityID": body.ActivityID,
		"dateTime":   body.DateTime,
		"status":     body.Status,
		"rating":     body.Rating,
	}

	// Insert into MongoDB with necessary timestamps
	body.CreatedAt = time.Now()
	body.UpdatedAt = time.Now()
	insertResult, err := collection.InsertOne(context.TODO(), dataForMongo)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	ctx.JSON(http.StatusCreated, gin.H{
		"message":  "User activity created successfully!",
		"objectID": insertResult.InsertedID,
		"object":   body,
	})
}

// FindUserActivity godoc
// @Summary      Get user activity/activities
// @Description  Get user activities based on dynamic filtering
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 query  body    QueryUserActivityRequest  true  "Query parameters"
// @Success      200  {object}  QueryUserActivityResponse
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity/search [post]
func (c *UserActivityController) FindUserActivity(ctx *gin.Context) {
	var query QueryUserActivityRequest

	// Allowed keys for filtering
	var allowedKeys = map[string]bool{
		"userID":     true,
		"activityID": true,
		"dateTime":   true,
		"status":     true,
		"rating":     true,
	}

	// Bind query parameters to the struct
	err := ctx.ShouldBindJSON(&query)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// Get limit and page query parameters
	limit := query.Limit
	page := query.Page

	if page == 0 {
		page = 1
	}

	if limit == 0 {
		limit = 20
	}

	skip := (page - 1) * limit

	// Check if query parameters are allowed
	err = utils.ValidateKeys(query.FilterParams, allowedKeys)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Build query based on filter parameters
	queryParams, err := utils.BuildQuery(query.FilterParams)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	findOptions := options.Find()
	findOptions.SetLimit(int64(limit))
	findOptions.SetSkip(int64(skip))

	total, _ := collection.CountDocuments(ctx, queryParams)
	cursor, err := collection.Find(ctx, queryParams, findOptions)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	var userActivities []models.UserActivity
	if err = cursor.All(ctx, &userActivities); err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := QueryUserActivityResponse{
		Page:           page,
		Limit:          limit,
		TotalRows:      int(total),
		TotalPages:     int(int(total)/limit) + 1,
		UserActivities: userActivities,
	}

	ctx.JSON(http.StatusOK, response)
}

// UpdateUserActivity godoc
// @Summary      Update user-activity
// @Description  Get user-activity in the database
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param        userActivity  body  models.UpdateUserActivity true "User activity data to update"
// @Success      200  {object}  models.UpdateUserActivity  "User activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [put]
func (c *UserActivityController) UpdateUserActivity(ctx *gin.Context) {
	var body models.UpdateUserActivity

	// Bind JSON body
	if err := ctx.ShouldBindJSON(&body); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid input, please check the data"})
		return
	}

	// Convert objectId from string to ObjectId
	objectID, err := primitive.ObjectIDFromHex(body.ObjectID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectID format"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Update updatedAt timestamp
	// Build update data using to only include provided fields
	body.UpdatedAt = time.Now()
	updateData := utils.BuildUpdateData(body)

	// Get objectID from incoming JSON request and filter based on it
	filter := bson.M{"_id": objectID}

	// Perform update
	updateResult, err := collection.UpdateOne(context.Background(), filter, bson.M{"$set": updateData})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document was modified
	if updateResult.MatchedCount == 0 {
		ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"message": "User activity not found"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "User activity updated successfully"})
}

// DeleteUserActivity godoc
// @Summary      Delete user activity
// @Description  Delete user activity from the database
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}  models.UserActivity  "User activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [delete]
func (c *UserActivityController) DeleteUserActivity(ctx *gin.Context) {
	// Get object_id from query string
	objectID := ctx.DefaultQuery("object_id", "")
	if objectID == "" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "object_id is required"})
		return
	}

	// Convert object_id from string to ObjectID
	objectIDHex, err := primitive.ObjectIDFromHex(objectID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists before deleting
	filter := bson.M{"_id": objectIDHex, "deletedAt": bson.M{"$exists": false}}
	result := collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User activity not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform soft delete by adding deletedAt timestamp
	_, err = collection.UpdateOne(context.Background(), filter, bson.M{"$set": bson.M{"deletedAt": time.Now()}})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete user activity"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "User activity deleted successfully"})
}
