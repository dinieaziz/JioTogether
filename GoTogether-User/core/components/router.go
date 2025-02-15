package components

import (
	"jiotogether-user/core/components/user"

	"github.com/gin-gonic/gin"
)

func CreateRoutes(r *gin.Engine) {

	v1 := r.Group("/api/v1")
	{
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
