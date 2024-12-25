package reward

import (
	"jiotogether/core/utils"
	"jiotogether/models"
	"net/http"
	"strconv"
	"time"

	"github.com/gin-gonic/gin"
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
// @Success      200  {object}  models.Reward       "Reward created successfully"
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
	
	res, insertErr := collection.InsertOne(ctx, body)
	if insertErr != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": insertErr.Error()})
		return
	}

	ctx.JSON(http.StatusCreated, gin.H{
		"message":  "Reward created successfully",
		"objectID": res.InsertedID, 
		"object":   body,
	})
}

// FindReward godoc
// @Summary      Get reward/rewards
// @Description  Get rewards based on dynamic filtering
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 name query string false "name" example("")
// @Param 		 description query string false "description" example("")
// @Param 		 quantity query string false "quantity" example("")
// @Param 		 available_quantity query string false "available_quantity" example("")
// @Param 		 points query string false "points" example("")
// @Success      200  {array}   models.Reward
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [get]
func (c *RewardController) FindReward(ctx *gin.Context) {

}

// UpdateReward godoc
// @Summary      Update reward
// @Description  Update reward in the database
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 name query string false "name" example("")
// @Param 		 description query string false "description" example("")
// @Param 		 quantity query string false "quantity" example("")
// @Param 		 available_quantity query string false "available_quantity" example("")
// @Param 		 points query string false "points" example("")
// @Success      200  {object}  models.Reward       "Reward updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [put]
func (c *RewardController) UpdateReward(ctx *gin.Context) {

}

// DeleteReward godoc
// @Summary      Delete reward
// @Description  Delete reward from the database
// @Tags         reward
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}  models.Reward       "Reward deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /reward [delete]
func (c *RewardController) DeleteReward(ctx *gin.Context) {

}
