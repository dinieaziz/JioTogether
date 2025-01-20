package components

import (
	activity "jiotogether/core/components/activity"
	reward "jiotogether/core/components/reward"
	"jiotogether/core/components/user"

	"github.com/gin-gonic/gin"
)

func CreateRoutes(r *gin.Engine) {

	v1 := r.Group("/api/v1")
	{
		activityApi := v1.Group("/activity")
		{
			activityController := activity.NewActivityController()

			activityApi.POST("/upload", activityController.CreateActivity)
			activityApi.POST("/search", activityController.FindActivity)
			activityApi.PUT("/edit", activityController.UpdateActivity)
			activityApi.DELETE("/remove", activityController.DeleteActivity)
			activityApi.GET("/media/:mediaFile", activityController.GetMedia)
		}
		userActivityApi := v1.Group("/user-activity")
		{
			userActivityController := activity.NewUserActivityController()

			userActivityApi.POST("/sign-up", userActivityController.CreateUserActivity)
			userActivityApi.POST("/search", userActivityController.FindUserActivity)
			userActivityApi.PUT("", userActivityController.UpdateUserActivity)
			userActivityApi.DELETE("/cancel", userActivityController.DeleteUserActivity)
		}
		rewardApi := v1.Group("/reward")
		{
			rewardController := reward.NewRewardController()

			rewardApi.POST("", rewardController.CreateReward)
			rewardApi.POST("/search", rewardController.FindReward)
			rewardApi.PUT("", rewardController.UpdateReward)
			rewardApi.DELETE("", rewardController.DeleteReward)
		}
		userRewardApi := v1.Group("/user-reward")
		{
			userRewardController := reward.NewUserRewardController()

			userRewardApi.POST("/redeem", userRewardController.RedeemReward)
			userRewardApi.POST("/search", userRewardController.SearchUserReward)
			userRewardApi.PATCH("/collect", userRewardController.CollectReward)
			userRewardApi.DELETE("", userRewardController.DeleteUserReward)
		}
		userApi := v1.Group("/user")
		{
			userController := user.NewUserController()

			userApi.POST("/login", userController.Login)
			userApi.POST("", userController.CreateUser)
			userApi.GET("/search", userController.FindUser)
			userApi.GET("/qr/:qrFile", userController.GetQR)
		}
	}
}
