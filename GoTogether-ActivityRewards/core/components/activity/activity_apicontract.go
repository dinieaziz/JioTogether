package activity

import (
	"jiotogether-activity-rewards/core/components/common"
	"jiotogether-activity-rewards/models"
)

// Activity API Contract
type CreateActivityResponse struct {
	ObjectId string          `json:"objectId"` // ID of created object in MongoDB
	Message  string          `json:"message"`  // Success message
	Object   models.Activity `json:"object"`   // Updated object
}

type QueryActivityRequest struct {
	ObjectId string `json:"objectId" bson:"_id"` // ID of object in MongoDB
	common.QueryRequest
}

type QueryActivityResponse struct {
	Page       int               `json:"page"`       // Current page number
	Limit      int               `json:"limit"`      // Number of rows per page
	TotalRows  int               `json:"totalRows"`  // Total number of rows
	TotalPages int               `json:"totalPages"` // Total number of pages
	Activities []models.Activity `json:"data"`       // List of object or objects found
}

type UpdateActivityRequest struct {
	ObjectId string                `json:"objectId" bson:"_id" binding:"required"` // ID of object in MongoDB
	Activity models.UpdateActivity `json:"activity" binding:"required"`
}

type UpdateActivityResponse struct {
	ObjectId string                `json:"objectId"` // ID of updated object in MongoDB
	Message  string                `json:"message"`  // Success message
	Object   models.UpdateActivity `json:"data"`     // Updated object
}

// UserActivity API Contract
type CreateUserActivityRequest struct {
	UserId     string `json:"userId"`     // ID of user
	ActivityId string `json:"activityId"` // ID of activity in MongoDB
}

type CreateUserActivityResponse struct {
	ObjectId string              `json:"objectId"` // ID of created object in MongoDB
	Message  string              `json:"message"`  // Success message
	Object   models.UserActivity `json:"object"`   // Updated object
}

type QueryUserActivityRequest struct {
	ObjectId string `json:"objectId" bson:"_id"` // ID of object in MongoDB
	common.QueryRequest
}

type QueryUserActivityResponse struct {
	Page           int                   `json:"page"`       // Current page number
	Limit          int                   `json:"limit"`      // Number of rows per page
	TotalRows      int                   `json:"totalRows"`  // Total number of rows
	TotalPages     int                   `json:"totalPages"` // Total number of pages
	UserActivities []models.UserActivity `json:"data"`       // List of object or objects found
}

type UpdateUserActivityRequest struct {
	ObjectId     string                    `json:"objectId" bson:"_id" binding:"required"` // ID of object in MongoDB
	UserActivity models.UpdateUserActivity `json:"userActivity" binding:"required"`
}

type UpdateUserActivityResponse struct {
	ObjectId string                    `json:"objectId"` // ID of updated object in MongoDB
	Message  string                    `json:"message"`  // Success message
	Object   models.UpdateUserActivity `json:"data"`     // Updated object
}
