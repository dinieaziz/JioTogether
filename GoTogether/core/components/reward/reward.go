package reward

import (
	"context"
	"jiotogether/core/utils"
	"jiotogether/models"
	"net/http"
	"strconv"
	"time"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"
)

type RewardController struct {
}

func NewRewardController() *RewardController {
	return &RewardController{}
}

// CreateReward godoc
// @Summary      Add reward
// @Description  Add reward to the database
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param        reward body 	models.Reward true  "Reward to upload"
// @Success      201  {object}  models.Reward       "Reward created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [post]
func (c *RewardController) CreateReward(ctx *gin.Context) {
	var body models.Reward
	err := ctx.ShouldBindJSON(&body)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for rewards are missing: " + err.Error()})
		return
	}

	if body.Quantity <= 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Quantity cannot be negative"})
		return
	}

	pointsInt, convErr := strconv.Atoi(body.Points)
	if convErr != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Error converting points to integer"})
		return
	}

	if pointsInt >= 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Points cannot be postitive"})
		return
	}

	if body.AvailableQuantity == nil {
		body.AvailableQuantity = &body.Quantity
	} else if *body.AvailableQuantity > body.Quantity {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Available quantity cannot be greater than quantity"})
		return
	}

	collection, err := utils.GetCollection(ctx, "reward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Insert reward into database
	// Add created_at and updated_at timestamps
	body.CreatedAt = time.Now()
	body.UpdatedAt = time.Now()

	res, insertErr := collection.InsertOne(context.Background(), body)
	if insertErr != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": insertErr.Error()})
		return
	}

	response := CreateRewardResponse{
		ObjectID: res.InsertedID.(primitive.ObjectID).Hex(),
		Object:   body,
		Message:  "Reward created successfully",
	}

	ctx.JSON(http.StatusCreated, response)
}

// FindReward godoc
// @Summary      Get reward/rewards
// @Description  Get rewards based on dynamic filtering
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 query  body     RewardQueryRequest  true  "Query parameters"
// @Success      200   {object}  RewardQueryResponse
// @Failure      400   {object}  httputil.HTTPError
// @Failure      404   {object}  httputil.HTTPError
// @Failure      500   {object}  httputil.HTTPError
// @Router       /reward/search [post]
func (c *RewardController) FindReward(ctx *gin.Context) {
	var query RewardQueryRequest

	var allowedKeys = map[string]bool{
		"name":              true,
		"points":            true,
		"description":       true,
		"availableQuantity": true,
		"quantity":          true,
		"createdAt":         true,
		"updatedAt":         true,
	}

	// Bind query parameters to the struct
	err := ctx.ShouldBindJSON(&query)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// Get limit and skip query parameters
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

	collection, err := utils.GetCollection(ctx, "reward_collection")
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

	total, err := collection.CountDocuments(context.Background(), queryParams)
	cursor, err := collection.Find(context.Background(), queryParams, findOptions)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	var rewards []models.Reward
	if err = cursor.All(ctx, &rewards); err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := RewardQueryResponse{
		Page:       page,
		Limit:      limit,
		TotalRows:  int(total),
		TotalPages: int(int(total)/limit) + 1,
		Rewards:    rewards,
	}

	ctx.JSON(http.StatusOK, response)
}

// UpdateReward godoc
// @Summary      Update reward
// @Description  Update reward in the database
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 reward  body   UpdateRewardRequest  true  "Reward data to update"
// @Success      200  {object}  UpdateRewardResponse       "Reward updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [put]
func (c *RewardController) UpdateReward(ctx *gin.Context) {
	var body UpdateRewardApiRequest
	err := ctx.ShouldBindJSON(&body)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for update reward are missing: " + err.Error()})
		return
	}

	requestBody := body.Reward

	if requestBody.Quantity <= 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Quantity cannot be negative"})
		return
	}

	pointsInt, convErr := strconv.Atoi(requestBody.Points)
	if convErr != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Error converting points to integer"})
		return
	}

	if pointsInt >= 0 {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Points cannot be postitive"})
		return
	}

	if requestBody.AvailableQuantity > requestBody.Quantity {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Available quantity cannot be greater than quantity"})
		return
	}

	collection, err := utils.GetCollection(ctx, "reward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Get reward from database
	id, err := primitive.ObjectIDFromHex(body.ObjectID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
		return
	}

	result := collection.FindOne(context.Background(), bson.M{"_id": id})
	if result.Err() != nil {
		// Reward not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Reward not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Update reward in database
	// Add updated_at timestamp by overwriting the existing one
	requestBody.UpdatedAt = time.Now()

	// Update the reward
	_, err = collection.UpdateOne(context.Background(), bson.M{"_id":id}, bson.M{"$set": requestBody})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	response := UpdateRewardResponse{
		ObjectID: body.ObjectID,
		Message:  "Reward updated successfully",
		Object:   requestBody,
	}

	ctx.JSON(http.StatusOK, response)
}

// DeleteReward godoc
// @Summary      Delete reward
// @Description  Delete reward from the database
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      204  {object}  models.Reward       
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [delete]
func (c *RewardController) DeleteReward(ctx *gin.Context) {
	// TODO: Should look into soft delete instead of hard delete
	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "reward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Get object_id from the query string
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

	// Check if reward exists before deleting
	filter := bson.M{"_id": objectIDHex}
	result := collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		// Reward not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Reward not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform delete
	deleteResult, err := collection.DeleteOne(context.Background(), filter)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete reward"})
		return
	}

	// Check if document was deleted
	if deleteResult.DeletedCount == 0 {
		ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Reward not found"})
		return
	}

	ctx.JSON(http.StatusNoContent, nil)
}
