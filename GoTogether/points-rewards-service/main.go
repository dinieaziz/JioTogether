package main

import (
	"github.com/gin-gonic/gin"

	controller "points-rewards-service/controller"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	_ "points-rewards-service/docs"
)

// @title           Swagger Example API
// @version         1.0
// @description     This is a sample server celler server.
// @termsOfService  http://swagger.io/terms/

// @contact.name   API Support
// @contact.url    http://www.swagger.io/support
// @contact.email  support@swagger.io

// @license.name  Apache 2.0
// @license.url   http://www.apache.org/licenses/LICENSE-2.0.html

// @host      localhost:5003
// @BasePath  /api/v1

// @securityDefinitions.basic  BasicAuth

// @externalDocs.description  OpenAPI
// @externalDocs.url          https://swagger.io/resources/open-api/
func main() {
	r := gin.Default()

	c := controller.NewController()

	v1 := r.Group("/api/v1")
	{
		reward := v1.Group("/points")
		{
			reward.POST("", c.CreateReward)
			reward.GET("", c.FindReward)
			reward.PUT("", c.UpdateReward)
			reward.DELETE("", c.DeleteReward)
		}
		UserReward := v1.Group("/user-reward")
		{
			UserReward.POST("", c.CreateUserReward)
			UserReward.GET("", c.FindUserReward)
			UserReward.PUT("", c.UpdateUserReward)
			UserReward.DELETE("", c.DeleteUserReward)
		}
	}
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))
	r.Run(":5003")
}
