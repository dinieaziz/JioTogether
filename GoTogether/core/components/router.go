package components

import (
	activity "jiotogether/core/components/activity"
	reward "jiotogether/core/components/reward"

	"github.com/gin-gonic/gin"
)

func CreateRoutes(r *gin.Engine) {

	v1 := r.Group("/api/v1")
	{
		activityApi := v1.Group("/activity")
		{
			activityController := activity.NewActivityController()

			activityApi.POST("", activityController.CreateActivity)
			activityApi.GET("", activityController.FindActivity)
			activityApi.PUT("", activityController.UpdateActivity)
			activityApi.DELETE("", activityController.DeleteActivity)
		}
		userActivityApi := v1.Group("/user-activity")
		{
			userActivityController := activity.NewUserActivityController()

			userActivityApi.POST("", userActivityController.CreateUserActivity)
			userActivityApi.GET("", userActivityController.FindUserActivity)
			userActivityApi.PUT("", userActivityController.UpdateUserActivity)
			userActivityApi.DELETE("", userActivityController.DeleteUserActivity)
		}
		rewardApi := v1.Group("/reward")
		{
			rewardController := reward.NewRewardController()

			rewardApi.POST("", rewardController.CreateReward)
			rewardApi.POST("/search", rewardController.FindReward)
			rewardApi.PUT("", rewardController.UpdateReward)
			rewardApi.DELETE("", rewardController.DeleteReward)
		}
		UserRewardApi := v1.Group("/user-reward")
		{
			userRewardController := reward.NewUserRewardController()

			UserRewardApi.POST("", userRewardController.CreateUserReward)
			UserRewardApi.GET("", userRewardController.FindUserReward)
			UserRewardApi.PUT("", userRewardController.UpdateUserReward)
			UserRewardApi.DELETE("", userRewardController.DeleteUserReward)
		}
	}
}
