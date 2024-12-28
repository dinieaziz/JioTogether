package activity

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
)

// Activity API Contract
type CreateActivityResponse struct {
	ObjectId string          `json:"objectId"`
	Message  string          `json:"message"`
	Object   models.Activity `json:"object"`
}

type QueryActivityRequest struct {
	ObjectId string `json:"objectId" bson:"_id"`
	common.QueryRequest
}

type QueryActivityResponse struct {
	Page       int               `json:"page"`
	Limit      int               `json:"limit"`
	TotalRows  int               `json:"totalRows"`
	TotalPages int               `json:"totalPages"`
	Activities []models.Activity `json:"data"`
}

type UpdateActivityRequest struct {
	ObjectId string                `json:"objectId" bson:"_id" binding:"required"`
	Activity models.UpdateActivity `json:"activity" binding:"required"`
}

type UpdateActivityResponse struct {
	ObjectId string                `json:"objectId"`
	Message  string                `json:"message"`
	Object   models.UpdateActivity `json:"data"`
}

// UserActivity API Contract
type QueryUserActivityRequest struct {
	common.QueryRequest
}

type QueryUserActivityResponse struct {
	Page           int                   `json:"page"`
	Limit          int                   `json:"limit"`
	TotalRows      int                   `json:"totalRows"`
	TotalPages     int                   `json:"totalPages"`
	UserActivities []models.UserActivity `json:"data"`
}
