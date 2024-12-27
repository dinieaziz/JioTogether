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

type ActivityController struct {
}

func NewActivityController() *ActivityController {
	return &ActivityController{}
}

// CreateActivity godoc
// @Summary      Add activity
// @Description  Add activity to the database
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param        activity body 	models.Activity true  "Activity to upload"
// @Success      200  {object}  models.Activity     "Activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [post]
func (c *ActivityController) CreateActivity(ctx *gin.Context) {
	var body models.Activity
	err := ctx.ShouldBindJSON(&body)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for activity are missing: " + err.Error()})
		return
	}

	if *body.NoParticipants <= 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of participants cannot be zero or negative"})
		return
	}

	if *body.NoVolunteers < 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of volunteers cannot be negative"})
		return
	}

	if body.Duration == "0" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Duration is cannot be zero"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Create a MongoDB document for the activity
	data_for_mongo := bson.M{
		"organiserID":    body.OrganiserID,
		"name":           body.Name,
		"description":    body.Description,
		"noParticipants": body.NoParticipants,
		"noVolunteers":   body.NoVolunteers,
		"startDate":      body.StartDate,
		"endDate":        body.EndDate,
		"startTime":      body.StartTime,
		"endTime":        body.EndTime,
		"duration":       body.Duration,
		"locationName":   body.LocationName,
		"locationLine1":  body.LocationLine1,
		"locationLine2":  body.LocationLine2,
		"locationPostal": body.LocationPostal,
		"media":          body.Media,
		"tags":           body.Tags,
	}

	// Insert into MongoDB with necessary timestamps
	body.CreatedAt = time.Now()
	body.UpdatedAt = time.Now()
	insertResult, err := collection.InsertOne(context.TODO(), data_for_mongo)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	ctx.JSON(http.StatusCreated, gin.H{
		"message":  "Activity created successfully!",
		"objectID": insertResult.InsertedID,
		"object":   body,
	})
}

// FindActivity godoc
// @Summary      Get activity/activities
// @Description  Get activities based on dynamic filtering
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 query  body    ActivityQueryRequest  true  "Query parameters"
// @Success      200  {object}  ActivityQueryResponse
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/search [post]
func (c *ActivityController) FindActivity(ctx *gin.Context) {
	var query ActivityQueryRequest

	// Allowed keys for filtering
	var allowedKeys = map[string]bool{
		"organiserID":    true,
		"name":           true,
		"noParticipants": true,
		"noVolunteers":   true,
		"startDate":      true,
		"endDate":        true,
		"startTime":      true,
		"endTime":        true,
		"locationName":   true,
		"locationLine1":  true,
		"locationLine2":  true,
		"locationPostal": true,
		"media":          true,
		"tags":           true,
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
	collection, err := utils.GetCollection(ctx, "activity_collection")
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

	var activities []models.Activity
	if err = cursor.All(ctx, &activities); err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := ActivityQueryResponse{
		Page:       page,
		Limit:      limit,
		TotalRows:  int(total),
		TotalPages: int(int(total)/limit) + 1,
		Activities: activities,
	}

	ctx.JSON(http.StatusOK, response)
}

// UpdateActivity godoc
// @Summary      Update activity
// @Description  Update activity in the database
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param        activity  body  models.UpdateActivity true "Activity data to update"
// @Success      200  {object}  models.UpdateActivity     "Activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [put]
func (c *ActivityController) UpdateActivity(ctx *gin.Context) {
	var activity models.UpdateActivity

	// Bind JSON body to the Activity struct
	if err := ctx.ShouldBindJSON(&activity); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid input, please check the data"})
		return
	}

	// Convert object_id from string to ObjectID
	objectID, err := primitive.ObjectIDFromHex(activity.ObjectID)
	if err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectID format"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Build update data using to only include provided fields
	updateData := utils.BuildUpdateData(activity)

	// Get objectID from incoming JSON request and filter based on it
	filter := bson.M{
		"_id": objectID,
	}

	// TO DO: Update updatedAt timestamp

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

// DeleteActivity godoc
// @Summary      Delete activity
// @Description  Delete activity from the database
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}   models.Activity     "Activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [delete]
func (c *ActivityController) DeleteActivity(ctx *gin.Context) {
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

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists before deleting
	filter := bson.M{"_id": objectIDHex}
	result := collection.FindOne(context.TODO(), filter)
	if result.Err() != nil {
		if result.Err() == mongo.ErrNoDocuments {
			ctx.JSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		} else {
			ctx.JSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// TO DO: Soft delete by adding deletedAt timestamp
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
