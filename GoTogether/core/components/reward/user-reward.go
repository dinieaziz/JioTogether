package reward

import (
	"github.com/gin-gonic/gin"
)

type UserRewardController struct {
}

func NewUserRewardController() *UserRewardController {
	return &UserRewardController{}
}

// CreateUserReward godoc
// @Summary      Add user-reward
// @Description  Add user-reward to the database
// @Tags         user-reward
// @Accept       json
// @Produce      json
// @Param        user-reward body 	models.UserReward true  "User reward to upload"
// @Success      200  {object}  models.UserReward  "User reward created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward [post]
func (c *UserRewardController) CreateUserReward(ctx *gin.Context) {

}

// FindUserReward godoc
// @Summary      Get user reward/rewards
// @Description  Get user rewards based on dynamic filtering
// @Tags         user-reward
// @Accept       json
// @Produce      json
// @Param 		 user_id query string false "user_id" example("")
// @Param 		 reward_id query string false "reward_id" example("")
// @Param 		 datetime query string false "datetime" example("")
// @Param 		 points query string false "points" example("")
// @Param 		 status query string false "status" example("")
// @Param 		 remarks query string false "remarks" example("")
// @Success      200  {array}   models.UserReward
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward [get]
func (c *UserRewardController) FindUserReward(ctx *gin.Context) {

}

// UpdateUserReward godoc
// @Summary      Update user-reward
// @Description  Get user-reward in the database
// @Tags         user-reward
// @Accept       json
// @Produce      json
// @Param 		 user_id query string false "user_id" example("")
// @Param 		 reward_id query string false "reward_id" example("")
// @Param 		 datetime query string false "datetime" example("")
// @Param 		 points query string false "points" example("")
// @Param 		 status query string false "status" example("")
// @Param 		 remarks query string false "remarks" example("")
// @Success      200  {object}  models.UserReward  "User reward updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward [put]
func (c *UserRewardController) UpdateUserReward(ctx *gin.Context) {

}

// DeleteUserReward godoc
// @Summary      Delete user reward
// @Description  Delete user reward from the database
// @Tags         user-reward
// @Accept       json
// @Produce      json
// @Param 		 object_id query string false "object_id" example("")
// @Success      200  {object}  models.UserReward  "User reward deleted successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-reward [delete]
func (c *UserRewardController) DeleteUserReward(ctx *gin.Context) {

}
