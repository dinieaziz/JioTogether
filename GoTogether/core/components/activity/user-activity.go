package activity

import (
	"github.com/gin-gonic/gin"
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
// @Param        activity body 	models.UserActivity true  "Activity to upload"
// @Success      200  {object}  models.UserActivity  "User activity created successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [post]
func (c *UserActivityController) CreateUserActivity(ctx *gin.Context) {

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

}

// UpdateUserActivity godoc
// @Summary      Update user-activity
// @Description  Get user-activity in the database
// @Tags         user-activity
// @Accept       json
// @Produce      json
// @Param 		 user_id query string false "user_id" example("")
// @Param 		 activity_id query string false "activity_id" example("")
// @Param 		 datetime query string false "datetime" example("")
// @Param 		 status query string false "status" example("")
// @Param 		 rating query string false "rating" example("")
// @Success      200  {object}  models.UserActivity  "User activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /user-activity [put]
func (c *UserActivityController) UpdateUserActivity(ctx *gin.Context) {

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

}
