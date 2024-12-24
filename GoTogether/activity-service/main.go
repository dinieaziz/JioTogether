package main

import (
	"github.com/gin-gonic/gin"

	controller "activity-service/controller"

	swaggerFiles "github.com/swaggo/files"
	ginSwagger "github.com/swaggo/gin-swagger"

	_ "activity-service/docs"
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

// @host      localhost:5002
// @BasePath  /api/v1

// @securityDefinitions.basic  BasicAuth

// @externalDocs.description  OpenAPI
// @externalDocs.url          https://swagger.io/resources/open-api/
func main() {
	r := gin.Default()

	c := controller.NewController()

	v1 := r.Group("/api/v1")
	{
		activity := v1.Group("/activity")
		{
			activity.POST("", c.CreateActivity)
			activity.GET("", c.FindActivity)
			activity.PUT("", c.UpdateActivity)
			activity.DELETE("", c.DeleteActivity)
		}
		userActivity := v1.Group("/user-activity")
		{
			userActivity.POST("", c.CreateUserActivity)
			userActivity.GET("", c.FindUserActivity)
			userActivity.PUT("", c.UpdateUserActivity)
			userActivity.DELETE("", c.DeleteUserActivity)
		}
	}
	r.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))
	r.Run(":5002")
}
