package reward

import (
	"context"
	"jiotogether-activity-rewards/core/utils"
	"jiotogether-activity-rewards/models"
	"net/http"
	"strconv"
	"time"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
	"go.mongodb.org/mongo-driver/mongo"
	"go.mongodb.org/mongo-driver/mongo/options"
)

type UserRewardController struct {
}

func NewUserRewardController() *UserRewardController {
	return &UserRewardController{}
}

// RedeemReward godoc
// @Summary      Redeem user reward
// @Description  Validate points, deduct or add from user's account, and store user reward mapping
// @Description  In current use case, user can earn points through rating and participating in activities
// @Description  User can deduct points through redeeming rewards, in such case will need to send in rewardId
// @Tags         User Reward Controller
// @Accept       json
// @Produce      json
// @Param        user-reward body 	RedeemRewardRequest true  "User reward request"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      201  {object}  RedeemRewardResponse  "User reward created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward/redeem [post]
func (c *UserRewardController) RedeemReward(ctx *gin.Context) {
	var body RedeemRewardRequest
	err := ctx.ShouldBindJSON(&body)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for redeem user reward are missing: " + err.Error()})
		return
	}

	if body.Points == "" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Points cannot be empty"})
		return
	}

	pointsInt, convErr := strconv.Atoi(body.Points)
	if convErr != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Error converting points to integer"})
		return
	}

	// Status must be either PENDING or CLAIMED
	if body.Status != "PENDING" && body.Status != "CLAIMED" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Status must be either PENDING or CLAIMED"})
		return
	}

	user_collection, err := utils.GetCollection(ctx, "user_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if reward exists
	if body.RewardID != "" {
		rewardIdObjectId, err := primitive.ObjectIDFromHex(body.RewardID)
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
			return
		}

		reward_collection, err := utils.GetCollection(ctx, "reward_collection")
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
			return
		}

		result := reward_collection.FindOne(context.Background(), bson.M{"_id": rewardIdObjectId, "deletedAt": bson.M{"$exists": false}})
		if result.Err() != nil {
			// Reward not found
			if result.Err() == mongo.ErrNoDocuments {
				ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "Reward not found"})
			} else {
				ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
			}
			return
		}
	}

	// Find user
	userIdObjectId, err := primitive.ObjectIDFromHex(body.UserID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
		return
	}

	result := user_collection.FindOne(context.Background(), bson.M{"_id": userIdObjectId, "deletedAt": bson.M{"$exists": false}})
	if result.Err() != nil {
		// User not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	user := models.User{}
	err = result.Decode(&user)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Check if user has enough points
	if int(user.Points) < pointsInt {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "User does not have enough points"})
		return
	}

	// Deduct or add points from user
	user.Points += int32(pointsInt)
	_, err = user_collection.UpdateOne(context.Background(), bson.M{"_id": userIdObjectId}, bson.M{"$set": bson.M{"points": user.Points}})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Create user reward
	userReward_collection, err := utils.GetCollection(ctx, "userReward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Create user reward object
	userReward := models.UserReward{
		UserID:    body.UserID,
		RewardID:  body.RewardID,
		Points:    body.Points,
		Status:    body.Status,
		Remarks:   body.Remarks,
		CreatedAt: time.Now(),
		UpdatedAt: time.Now(),
	}

	// Insert user reward
	res, err := userReward_collection.InsertOne(context.Background(), userReward)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	response := RedeemRewardResponse{
		ObjectID: res.InsertedID.(primitive.ObjectID).Hex(),
		Object:   userReward,
		Message:  "User Reward created successfully",
	}

	ctx.JSON(http.StatusCreated, response)
}

// RedeemReward godoc
// @Summary      Claim user reward
// @Description  Update existing user reward to set their status to 'CLAIMED'
// @Tags         User Reward Controller
// @Accept       json
// @Produce      json
// @Param        body body 	SingleUserRewardRequest true  "User reward to update"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      204
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward/collect [patch]
func (c *UserRewardController) CollectReward(ctx *gin.Context) {
	var body SingleUserRewardRequest
	err := ctx.ShouldBindJSON(&body)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "One or more required fields for user reward are missing: " + err.Error()})
		return
	}

	userReward_collection, err := utils.GetCollection(ctx, "userReward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Convert object_id from string to ObjectID
	objectID, err := primitive.ObjectIDFromHex(body.UserRewardID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectID format"})
		return
	}

	// Get objectID from incoming JSON request and filter based on it
	filter := bson.M{
		"_id":       objectID,
		"deletedAt": bson.M{"$exists": false},
	}

	// Check if user reward exists
	result := userReward_collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		// User reward not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User reward not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Check if status is PENDING
	userReward := models.UserReward{}
	err = result.Decode(&userReward)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	if userReward.Status == "CLAIMED" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "User reward has already been claimed"})
		return
	}

	// Perform update
	updateResult, err := userReward_collection.UpdateOne(context.Background(), filter, bson.M{
		"$set": bson.M{
			"status":    "CLAIMED",
			"updatedAt": time.Now(),
		},
	})

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	if updateResult.ModifiedCount == 0 {
		ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User reward not found"})
		return
	}

	ctx.JSON(http.StatusNoContent, nil)
}

// SearchUserReward godoc
// @Summary      Search user reward
// @Description  Search user rewards based on dynamic filtering
// @Tags         User Reward Controller
// @Accept       json
// @Produce      json
// @Param 		 query           body   UserRewardQueryRequest  true  "Query parameters"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      200  {object}  UserRewardQueryResponse
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward/search [post]
func (c *UserRewardController) SearchUserReward(ctx *gin.Context) {
	var query UserRewardQueryRequest

	var allowedKeys = map[string]bool{
		"points":    true,
		"status":    true,
		"remarks":   true,
		"createdAt": true,
		"updatedAt": true,
		"userID":    true,
		"rewardID":  true,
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

	collection, err := utils.GetCollection(ctx, "userReward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	filterQuery := bson.M{}

	// If objectid is provided, filter by objectid
	if query.ObjectID != "" {
		objectID, err := primitive.ObjectIDFromHex(query.ObjectID)
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
			return
		}

		filterQuery["_id"] = objectID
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

	total, _ := collection.CountDocuments(context.Background(), queryParams)
	cursor, err := collection.Find(context.Background(), queryParams, findOptions)

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	var userRewards []models.UserReward
	if err = cursor.All(ctx, &userRewards); err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Formulate response
	response := UserRewardQueryResponse{
		Page:        page,
		Limit:       limit,
		TotalRows:   int(total),
		TotalPages:  int(int(total)/limit) + 1,
		UserRewards: userRewards,
	}

	ctx.JSON(http.StatusOK, response)
}

// DeleteUserReward godoc
// @Summary      Delete user reward
// @Description  Delete user reward from the database
// @Tags         User Reward Controller
// @Accept       json
// @Produce      json
// @Param 		 objectId        query  string false "objectId"
// @Param        jt-access-token header string false "Access Token"
// @Param        jt-user-id      header string false "User Object ID"
// @Param        jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param        jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param        jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success      204
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward [delete]
func (c *UserRewardController) DeleteUserReward(ctx *gin.Context) {
	// Get collection and connection
	collection, err := utils.GetCollection(ctx, "userReward_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Get objectid from the query string
	objectID := ctx.DefaultQuery("objectId", "")
	if objectID == "" {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "objectId is required"})
		return
	}

	// Convert objectid from string to ObjectID
	objectIDHex, err := primitive.ObjectIDFromHex(objectID)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid ObjectId format"})
		return
	}

	// Check if reward exists before deleting
	filter := bson.M{"_id": objectIDHex, "deletedAt": bson.M{"$exists": false}}
	result := collection.FindOne(context.Background(), filter)
	if result.Err() != nil {
		// Reward not found
		if result.Err() == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User reward not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": result.Err().Error()})
		}
		return
	}

	// Perform soft delete
	_, err = collection.UpdateOne(context.Background(), filter, bson.M{"$set": bson.M{"deletedAt": time.Now()}})

	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete user reward"})
		return
	}

	ctx.JSON(http.StatusNoContent, nil)
}
