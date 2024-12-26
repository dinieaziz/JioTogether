package reward

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
)

type RewardQueryRequest struct {
	common.QueryRequest
}

type RewardQueryResponse struct {
	Page       int             `json:"page"`
	Limit      int             `json:"limit"`
	TotalRows  int             `json:"total_rows"`
	TotalPages int             `json:"total_pages"`
	Rewards    []models.Reward `json:"data"`
}

