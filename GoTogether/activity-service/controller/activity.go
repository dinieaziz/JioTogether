package controller

import (
	"github.com/gin-gonic/gin"
)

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
func (c *Controller) CreateActivity(ctx *gin.Context) {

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
func (c *Controller) FindActivity(ctx *gin.Context) {

}

// UpdateActivity godoc
// @Summary      Update activity
// @Description  Update activity in the database
// @Tags         activity
// @Accept       json
// @Produce      json
// @Param 		 organiser_id query string false "organiser_id" example("")
// @Param 		 name query string false "name" example("")
// @Param 		 description query string false "description" example("")
// @Param 		 no_participants query string false "noparticipants" example("")
// @Param 		 no_volunteers query string false "no_volunteers" example("")
// @Param 		 start_date query string false "start_date" example("")
// @Param 		 end_date query string false "end_date" example("")
// @Param 		 start_time query string false "start_time" example("")
// @Param 		 end_time query string false "end_time" example("")
// @Param 		 duration query string false "duration" example("")
// @Param 		 location_name query string false "location_name" example("")
// @Param 		 location_line1 query string false "location_line1" example("")
// @Param 		 location_line2 query string false "location_line2" example("")
// @Param 		 location_postal query string false "location_postal" example("")
// @Param 		 media query string false "media" example("")
// @Param 		 tags query string false "tags" example("")
// @Success      200  {object}  models.Activity     "Activity updated successfully"
// @Failure      400  {object}  httputil.HTTPError
// @Failure      404  {object}  httputil.HTTPError
// @Failure      500  {object}  httputil.HTTPError
// @Router       /activity [put]
func (c *Controller) UpdateActivity(ctx *gin.Context) {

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
func (c *Controller) DeleteActivity(ctx *gin.Context) {

}
