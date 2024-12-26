package activity

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
)

type ActivityQueryRequest struct {
	common.QueryRequest
}

type UserActivityQueryRequest struct {
	common.QueryRequest
}

type ActivityQueryResponse struct {
	Page       int               `json:"page"`
	Limit      int               `json:"limit"`
	TotalRows  int               `json:"total_rows"`
	TotalPages int               `json:"total_pages"`
	Activities []models.Activity `json:"data"`
}

type UserActivityQueryResponse struct {
	Page           int                   `json:"page"`
	Limit          int                   `json:"limit"`
	TotalRows      int                   `json:"total_rows"`
	TotalPages     int                   `json:"total_pages"`
	UserActivities []models.UserActivity `json:"data"`
}
