package reward

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
	"time"
)

type CreateRewardResponse struct {
	ObjectID string        `json:"objectID"`
	Object   models.Reward `json:"object"`
	Message  string        `json:"message"`
}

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

type UpdateRewardRequest struct {
	Name              string    `json:"name" bson:"name" binding:"required"`                            // Name of reward
	Description       string    `json:"description" bson:"description" binding:"required"`              // Description of reward
	Quantity          int32     `json:"quantity" bson:"quantity" binding:"required"`                    // Total quantity of reward
	AvailableQuantity int32     `json:"available_quantity" bson:"availableQuantity" binding:"required"` // Available quantity of reward, must be less than or equal to quantity
	Points            string    `json:"points" bson:"points" binding:"required"`                        // Negative points in string to be deducted
	UpdatedAt         time.Time `json:"updated_at" bson:"updatedAt"`
}

type UpdateRewardApiRequest struct {
	ObjectID string              `json:"object_id" bson:"_id" binding:"required"`
	Reward   UpdateRewardRequest `json:"reward" binding:"required"`
}

type UpdateRewardResponse struct {
	ObjectID string              `json:"object_id"`
	Object   UpdateRewardRequest `json:"updated_reward"`
	Message  string              `json:"message"`
}
