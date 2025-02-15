package activity

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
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

type ActivityController struct {
}

func NewActivityController() *ActivityController {
	return &ActivityController{}
}

// CreateActivity godoc
// @Summary      Create an activity
// @Description  Post an activity
// @Description  Currently only verified organisations are able to post activities
// @Tags         Activity Controller
// @Accept       multipart/form-data
// @Produce      json
// @Param        data          formData  string  true  "Activity JSON data (stringified JSON)"
// @Param        media         formData  []file  false  "Activity media files (can upload multiple files)"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  CreateActivityResponse  "Activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/upload [post]
func (c *ActivityController) CreateActivity(ctx *gin.Context) {
	var body models.Activity
	err := ctx.ShouldBind(&body)

	// Extract JSON from form-data
	jsonData := ctx.PostForm("data") // Get "data" field as a string
	if err := json.Unmarshal([]byte(jsonData), &body); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid JSON format"})
		return
	}

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for activity are missing: " + err.Error()})
		return
	}

	if *body.NoParticipants < 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of participants cannot be negative"})
		return
	}

	if *body.NoVolunteers < 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of volunteers cannot be negative"})
		return
	}

	if body.Duration == "0" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Duration cannot be zero"})
		return
	}

	// Handle media upload only if files are present
	var mediaFilenames []string
	form, err := ctx.MultipartForm()
	if err == nil {
		// Check if there are files uploaded
		if files, exists := form.File["media"]; exists && len(files) > 0 {
			const maxFileSizeMB = 25 // File size limit
			const maxFileSize = maxFileSizeMB * 1024 * 1024

			// Loop through each file
			for _, file := range files {
				if file.Size > maxFileSize {
					ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": fmt.Sprintf("File %s exceeds the maximum size of %dMB", file.Filename, maxFileSizeMB)})
					return
				}

				fileContent, err := file.Open()
				if err != nil {
					ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to open file: " + err.Error()})
					return
				}
				defer fileContent.Close()

				fileBytes, err := io.ReadAll(fileContent)
				if err != nil {
					ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to read file content: " + err.Error()})
					return
				}

				fileName := utils.GenerateUniqueFilename()

				err = utils.UploadFileToGridFS(fileBytes, fileName)
				if err != nil {
					ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to upload file to GridFS: " + err.Error()})
					return
				}

				mediaFilenames = append(mediaFilenames, fileName)
			}
		}
	}

	// Update media field
	body.Media = mediaFilenames

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Insert into MongoDB with necessary timestamps
	body.CreatedAt = time.Now()
	body.UpdatedAt = time.Now()

	insertResult, err := collection.InsertOne(context.Background(), body)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	response := CreateActivityResponse{
		ObjectId: insertResult.InsertedID.(primitive.ObjectID).Hex(),
		Message:  "Activity created successfully",
		Object:   body,
	}

	ctx.JSON(http.StatusCreated, response)
}

// FindActivity godoc
// @Summary      Search for 1 or more activity
// @Description  Find activities and filter dynamically
// @Description  To get all activities, send an empty JSON object {}
// @Description  To filter dynamically, either send an objectId or filterParams accordingly
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 query  body    QueryActivityRequest  true  "Query parameters"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  QueryActivityResponse
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/search [post]
func (c *ActivityController) FindActivity(ctx *gin.Context) {
	var query QueryActivityRequest

	// Allowed keys for filtering
	var allowedKeys = map[string]bool{
		"organiserId":    true,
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

	var activities []models.Activity
	if err = cursor.All(ctx, &activities); err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := QueryActivityResponse{
		Page:       page,
		Limit:      limit,
		TotalRows:  int(total),
		TotalPages: int(int(total)/limit) + 1,
		Activities: activities,
	}

	ctx.JSON(http.StatusOK, response)
}

// UpdateActivity godoc
// @Summary      Update an activity
// @Description  Update an activity for fields that are required
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param        activity  body UpdateActivityRequest true  "Activity data to update"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  UpdateActivityResponse      "Activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/edit [put]
func (c *ActivityController) UpdateActivity(ctx *gin.Context) {
	var body UpdateActivityRequest

	// Bind JSON body
	if err := ctx.ShouldBindJSON(&body); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for update activity are missing: " + err.Error()})
		return
	}

	requestBody := body.Activity
	if requestBody.NoParticipants != nil {
		if *requestBody.NoParticipants < 0 {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of participants cannot be negative"})
			return
		}
	}

	if requestBody.NoVolunteers != nil {
		if *requestBody.NoVolunteers < 0 {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Number of volunteers cannot be negative"})
			return
		}
	}

	if requestBody.Duration == "0" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Duration is cannot be zero"})
		return
	}

	// Convert objectId from string to MongoDB objectId format
	objectId, err := primitive.ObjectIDFromHex(body.ObjectId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid objectId"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists
	result := collection.FindOne(context.Background(), bson.M{"_id": objectId, "deletedAt": bson.M{"$exists": false}})
	if result.Err() != nil {
		// Activity not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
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
	response := UpdateActivityResponse{
		ObjectId: body.ObjectId,
		Message:  "Activity updated successfully",
		Object:   requestBody,
	}

	ctx.JSON(http.StatusOK, response)
}

// DeleteActivity godoc
// @Summary      Delete an activity
// @Description  Delete an activity
// @Tags         Activity Controller
// @Accept       json
// @Produce      json
// @Param 		 objectId query string false 		"objectId"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  models.Activity     "Activity deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/remove [delete]
func (c *ActivityController) DeleteActivity(ctx *gin.Context) {
	objectId := ctx.DefaultQuery("objectId", "")
	if objectId == "" {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "objectId is required"})
		return
	}

	// Convert objectId from string to MongoDB objectId format
	objectIdHex, err := primitive.ObjectIDFromHex(objectId)
	if err != nil {
		ctx.JSON(http.StatusBadRequest, gin.H{"error": "Invalid objectId"})
		return
	}

	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "activity_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if document exists before deleting
	filter := bson.M{"_id": objectIdHex, "deletedAt": bson.M{"$exists": false}}
	result := collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		if result.Err() == mongo.ErrNoDocuments {
			ctx.JSON(http.StatusNotFound, gin.H{"error": "Activity not found"})
		} else {
			ctx.JSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform soft delete
	_, err = collection.UpdateOne(context.Background(), filter, bson.M{"$set": bson.M{"deletedAt": time.Now()}})

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete activity"})
		return
	}

	// Respond with success message
	ctx.JSON(http.StatusOK, gin.H{"message": "Activity deleted successfully"})
}

// GetMedia      godoc
// @Summary      Get media file
// @Description  Get media file from query param
// @ID		     getMedia
// @Tags         Activity Controller
// @Produce      image/png
// @Param 		 mediaFile       path   string false "mediaFile"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {file}    file    "Media buffer"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity/media/{mediaFile} [get]
func (c *ActivityController) GetMedia(ctx *gin.Context) {
	mediaFile := ctx.Param("mediaFile")
	mediaBuffer, err := utils.DownloadFileFromGridFS(mediaFile)
	if err != nil || mediaBuffer == nil {
		ctx.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to retrieve media buffer"})
		return
	}

	// Serve buffer directly as an image
	ctx.Data(http.StatusOK, "image/png", mediaBuffer)
}
