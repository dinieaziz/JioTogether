package activity

import (
	"context"
	"jiotogether-activity-rewards/core/utils"
	"jiotogether-activity-rewards/models"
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
// @Summary      Create a user activity
// @Description  Sign up a user to an activity based on the option they selected
// @Description  Status accepted are: 1 - RSVPed, 2 - Volunteer, 3 - Registered
// @Description  Only activities that are posted can be signed up
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param        activity body 	models.UserActivity true    "User activity to upload"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  CreateUserActivityResponse  "User activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity/sign-up [post]
func (c *UserActivityController) CreateUserActivity(ctx *gin.Context) {
	var body models.UserActivity
	err := ctx.ShouldBindJSON(&body)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for user activity are missing: " + err.Error()})
		return
	}

	// Get collection and connection
	activityCollection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Convert activityId from string to objectId
	activityId, err := primitive.ObjectIDFromHex(body.ActivityId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid activityId"})
		return
	}

	// Check if activity exists
	checkResult := activityCollection.FindOne(context.Background(), bson.M{"_id": activityId, "deletedAt": bson.M{"$exists": false}})
	if checkResult.Err() != nil {
		// Activity not found
		if checkResult.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": checkResult.Err().Error()})
		}
		return
	}

	if *body.Status < 1 || *body.Status > 3 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Status must be 1, 2, or 3"})
		return
	}

	if *body.Rating < 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Rating cannot be negative"})
		return
	}

	// Get collection and connection
	userActivityCollection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Insert into MongoDB with necessary timestamps
	body.CreatedAt = time.Now()
	body.UpdatedAt = time.Now()

	insertResult, err := userActivityCollection.InsertOne(context.TODO(), body)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	body.ObjectId = insertResult.InsertedID.(primitive.ObjectID).Hex()

	response := CreateUserActivityResponse{
		ObjectId: insertResult.InsertedID.(primitive.ObjectID).Hex(),
		Message:  "User activity created successfully",
		Object:   body,
	}

	ctx.JSON(http.StatusCreated, response)
}

// FindUserActivity godoc
// @Summary      Get a user activity/activities
// @Description  Find user activities and filter dynamically
// @Description  To get all user activities, send an empty JSON object {}
// @Description  To filter dynamically, either send an objectId or filterParams accordingly
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 query  body    QueryUserActivityRequest   true  "Query parameters"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  QueryUserActivityResponse
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity/search [post]
func (c *UserActivityController) FindUserActivity(ctx *gin.Context) {
	var query QueryUserActivityRequest

	// Allowed keys for filtering
	var allowedKeys = map[string]bool{
		"userId":     true,
		"activityId": true,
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

	filterQuery := bson.M{}

	// If objectId is provided, filter by objectId
	if query.ObjectId != "" {
		ObjectId, err := primitive.ObjectIDFromHex(query.ObjectId)
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid objectId"})
			return
		}

		filterQuery["_id"] = ObjectId
	}

	// Build query based on filter parameters
	queryParams, err := utils.BuildQuery(query.FilterParams)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// Merge queryParams into filterQuery
	for key, value := range queryParams {
		filterQuery[key] = value
	}

	filterQuery["deletedAt"] = bson.M{"$exists": false}

	findOptions := options.Find()
	findOptions.SetLimit(int64(limit))
	findOptions.SetSkip(int64(skip))

	total, _ := collection.CountDocuments(ctx, filterQuery)
	cursor, err := collection.Find(ctx, filterQuery, findOptions)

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
// @Summary      Update a user activity
// @Description  Update a user activity for fields that are required
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param        userActivity  body  UpdateUserActivityRequest true "User activity data to update"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}       UpdateUserActivityResponse     "User activity updated successfully"
// @Failure      400  {object}       httputil.HTTPError
// @Failure      404  {object}       httputil.HTTPError
// @Failure      500  {object}       httputil.HTTPError
// @Router       /user-activity [put]
func (c *UserActivityController) UpdateUserActivity(ctx *gin.Context) {
	var body UpdateUserActivityRequest

	// Bind JSON body
	if err := ctx.ShouldBindJSON(&body); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid input, please check the data"})
		return
	}

	requestBody := body.UserActivity
	// Get collection and connection
	activityCollection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Convert activityId from string to objectId
	activityId, err := primitive.ObjectIDFromHex(requestBody.ActivityId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid activityId"})
		return
	}

	// Check if activity exists
	checkResult := activityCollection.FindOne(context.Background(), bson.M{"_id": activityId, "deletedAt": bson.M{"$exists": false}})
	if checkResult.Err() != nil {
		// Activity not found
		if checkResult.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": checkResult.Err().Error()})
		}
		return
	}

	if requestBody.Status != nil {
		if *requestBody.Status < 1 || *requestBody.Status > 3 {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Status must be 1, 2, or 3"})
			return
		}
	}

	if requestBody.Rating != nil {
		if *requestBody.Rating < 0 {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Rating cannot be negative"})
			return
		}
	}

	// Convert objectId from string to objectId
	objectId, err := primitive.ObjectIDFromHex(body.ObjectId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid objectId"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists
	result := collection.FindOne(context.Background(), bson.M{"_id": objectId, "deletedAt": bson.M{"$exists": false}})
	if result.Err() != nil {
		// User activity not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User activity not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Update updatedAt timestamp
	// Build update data using to only include provided fields
	requestBody.UpdatedAt = time.Now()
	updateBody := utils.BuildUpdateData(requestBody)

	// Perform update
	_, err = collection.UpdateOne(context.Background(), bson.M{"_id": objectId}, bson.M{"$set": updateBody})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := UpdateUserActivityResponse{
		ObjectId: body.ObjectId,
		Message:  "User activity updated successfully",
		Object:   requestBody,
	}

	ctx.JSON(http.StatusOK, response)
}

// DeleteUserActivity godoc
// @Summary      Delete user activity
// @Description  Delete user activity
// @Tags         User Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 objectId query string false         "objectId"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  models.UserActivity  "User activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity/cancel [delete]
func (c *UserActivityController) DeleteUserActivity(ctx *gin.Context) {
	objectId := ctx.DefaultQuery("objectId", "")
	if objectId == "" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "objectId is required"})
		return
	}

	// Convert objectId from string to MongoDB objectId format
	objectIdHex, err := primitive.ObjectIDFromHex(objectId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid objectId"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userActivity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists before deleting
	filter := bson.M{"_id": objectIdHex, "deletedAt": bson.M{"$exists": false}}
	result := collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User activity not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform soft delete
	_, err = collection.UpdateOne(context.Background(), filter, bson.M{"$set": bson.M{"deletedAt": time.Now()}})

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete user activity"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "User activity deleted successfully"})
}
