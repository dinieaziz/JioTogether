package activity

import (
	"context"
	"fmt"
	"jiotogether/models"
	"net/http"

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
// @Tags         activity
// @Accept       json
// @Produce      json
// @Param        activity body 	models.Activity true  "Activity to upload"
// @Success      200  {object}  models.Activity     "Activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [post]
func (c *ActivityController) CreateActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		fmt.Printf("Failed to create mongo client")
		return
	}

	// Get database and collection names from context
	database_name, _ := ctx.Get("database_name")
	activity_collection, _ := ctx.Get("activity_collection")
	db := client.Database(database_name.(string))
	collection := db.Collection(activity_collection.(string))

	// Variable to bind incoming JSON request
	var activity models.Activity

	// Bind JSON request body to activity struct
	if err := ctx.ShouldBindJSON(&activity); err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid data"})
		return
	}

	// Create a MongoDB document for the activity
	data_for_mongo := bson.M{
		"organiserid":    activity.OrganiserID,
		"name":           activity.Name,
		"description":    activity.Description,
		"noparticipants": activity.NoParticipants,
		"novolunteers":   activity.NoVolunteers,
		"startdate":      activity.StartDate,
		"enddate":        activity.EndDate,
		"starttime":      activity.StartTime,
		"endtime":        activity.EndTime,
		"duration":       activity.Duration,
		"locationname":   activity.LocationName,
		"locationline1":  activity.LocationLine1,
		"locationline2":  activity.LocationLine2,
		"locationpostal": activity.LocationPostal,
		"media":          activity.Media,
		"tags":           activity.Tags,
	}

	// Insert activity into MongoDB
	insertResult, err := collection.InsertOne(context.TODO(), data_for_mongo)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Return ObjectID of inserted activity
	objectID := insertResult.InsertedID.(primitive.ObjectID) // Cast to ObjectID

	ctx.JSON(http.StatusCreated, gin.H{
		"message":  "Activity created successfully!",
		"objectID": objectID.Hex(), // Return ObjectID as a string
	})
}

// FindActivity godoc
// @Summary      Get activity/activities
// @Description  Get activities based on dynamic filtering
// @Tags         activity
// @Accept       json
// @Produce      json
// @Param 		 organiser_id query string false "organiser_id" example("")
// @Param 		 name query string false "name" example("")
// @Param 		 no_participants query string false "no_participants" example("")
// @Param 		 no_volunteers query string false "no_volunteers" example("")
// @Param 		 start_date query string false "start_date" example("")
// @Param 		 end_date query string false "end_date" example("")
// @Param 		 start_time query string false "start_time" example("")
// @Param 		 end_time query string false "end_time" example("")
// @Param 		 location_name query string false "location_name" example("")
// @Success      200  {array}   models.Activity
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [get]
func (c *ActivityController) FindActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create mongo client"})
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	activityCollection, _ := ctx.Get("activity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(activityCollection.(string))

	// Build dynamic filter for MongoDB query
	filter := bson.M{}

	// Get query parameters from incoming JSON request
	organiserID := ctx.DefaultQuery("organiser_id", "")
	name := ctx.DefaultQuery("name", "")
	noParticipants := ctx.DefaultQuery("no_participants", "")
	noVolunteers := ctx.DefaultQuery("no_volunteers", "")
	startDate := ctx.DefaultQuery("start_date", "")
	endDate := ctx.DefaultQuery("end_date", "")
	startTime := ctx.DefaultQuery("start_time", "")
	endTime := ctx.DefaultQuery("end_time", "")
	locationName := ctx.DefaultQuery("location_name", "")

	// Add conditions to the filter based on provided query params
	if organiserID != "" {
		filter["organiserid"] = organiserID
	}
	if name != "" {
		filter["name"] = bson.M{"$regex": name, "$options": "i"} // Case-insensitive search
	}
	if noParticipants != "" {
		filter["noparticipants"] = noParticipants
	}
	if noVolunteers != "" {
		filter["novolunteers"] = noVolunteers
	}
	if startDate != "" {
		filter["startdate"] = startDate
	}
	if endDate != "" {
		filter["enddate"] = endDate
	}
	if startTime != "" {
		filter["starttime"] = startTime
	}
	if endTime != "" {
		filter["endtime"] = endTime
	}
	if locationName != "" {
		filter["locationname"] = bson.M{"$regex": locationName, "$options": "i"} // Case-insensitive search
	}

	// // Define options for pagination if needed. Eg: limit to 10 results and skip 0
	// limit := ctx.DefaultQuery("limit", "10")
	// skip := ctx.DefaultQuery("skip", "0")

	// // Convert limit and skip to integers
	// limitInt, err := strconv.Atoi(limit)
	// if err != nil {
	// 	ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid limit value"})
	// 	return
	// }
	// skipInt, err := strconv.Atoi(skip)
	// if err != nil {
	// 	ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid skip value"})
	// 	return
	// }

	// Prepare find options with limit and skip for pagination
	findOptions := options.Find()
	// findOptions.SetLimit(int64(limitInt))
	// findOptions.SetSkip(int64(skipInt))

	// Perform query to find activities
	cursor, err := collection.Find(context.TODO(), filter, findOptions)
	if err != nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	defer cursor.Close(context.TODO())

	// Fetch results into a slice
	var activities []models.Activity
	for cursor.Next(context.TODO()) {
		var activity models.Activity
		if err := cursor.Decode(&activity); err != nil {
			ctx.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
			return
		}
		activities = append(activities, activity)
	}

	// Check if any activities were found
	if len(activities) == 0 {
		ctx.JSON(http.StatusNotFound, gin.H{"message": "No activities found"})
		return
	}

	// Return the activities
	ctx.JSON(http.StatusOK, activities)
}

// UpdateActivity godoc
// @Summary      Update activity
// @Description  Update activity in the database
// @Tags         activity
// @Accept       json
// @Produce      json
// @Param        activity  body  models.UpdateActivity true "Activity data to update"
// @Success      200  {object}  models.UpdateActivity     "Activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [put]
func (c *ActivityController) UpdateActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create Mongo client"})
		return
	}

	// Get database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	activityCollection, _ := ctx.Get("activity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(activityCollection.(string))

	// Declare an Activity model to hold the incoming JSON payload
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

	// Prepare update data using a map to only include provided fields
	updateData := bson.M{}
	if activity.OrganiserID != "" {
		updateData["organiserid"] = activity.OrganiserID
	}
	if activity.Name != "" {
		updateData["name"] = activity.Name
	}
	if activity.Description != "" {
		updateData["description"] = activity.Description
	}
	if activity.NoParticipants != nil && *activity.NoParticipants > 0 {
		updateData["noparticipants"] = activity.NoParticipants
	}
	if activity.NoVolunteers != nil && *activity.NoVolunteers > 0 {
		updateData["novolunteers"] = activity.NoVolunteers
	}
	if activity.StartDate != "" {
		updateData["startdate"] = activity.StartDate
	}
	if activity.EndDate != "" {
		updateData["enddate"] = activity.EndDate
	}
	if activity.StartTime != "" {
		updateData["starttime"] = activity.StartTime
	}
	if activity.EndTime != "" {
		updateData["endtime"] = activity.EndTime
	}
	if activity.Duration != "" {
		updateData["duration"] = activity.Duration
	}
	if activity.LocationName != "" {
		updateData["locationname"] = activity.LocationName
	}
	if activity.LocationLine1 != "" {
		updateData["locationline1"] = activity.LocationLine1
	}
	if activity.LocationLine2 != "" {
		updateData["locationline2"] = activity.LocationLine2
	}
	if activity.LocationPostal != "" {
		updateData["locationpostal"] = activity.LocationPostal
	}
	if len(activity.Media) > 0 {
		updateData["media"] = activity.Media
	}
	if len(activity.Tags) > 0 {
		updateData["tags"] = activity.Tags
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

// DeleteActivity godoc
// @Summary      Delete activity
// @Description  Delete activity from the database
// @Tags         activity
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}   models.Activity     "Activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [delete]
func (c *ActivityController) DeleteActivity(ctx *gin.Context) {
	// Get MongoDB client from context
	client, ok := ctx.MustGet("mongodb").(*mongo.Client)
	if !ok {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create Mongo client"})
		return
	}

	// Extract the database and collection names from context
	databaseName, _ := ctx.Get("database_name")
	activityCollection, _ := ctx.Get("activity_collection")
	db := client.Database(databaseName.(string))
	collection := db.Collection(activityCollection.(string))

	// Get object_id from the query string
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

	// Check if activity exists before deleting it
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
