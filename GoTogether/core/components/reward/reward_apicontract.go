package reward

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
	"time"
)

type CreateRewardResponse struct {
	ObjectID string        `json:"objectID"` // Mongo ObjectID of the reward as string
	Object   models.Reward `json:"object"`   // Reward object
	Message  string        `json:"message"`  // Success message
}

type RewardQueryRequest struct {
	common.QueryRequest
}

type RewardQueryResponse struct {
	Page       int             `json:"page"`        // Current page
	Limit      int             `json:"limit"`       // Number of items per page
	TotalRows  int             `json:"total_rows"`  // Total number of rows
	TotalPages int             `json:"total_pages"` // Total number of pages
	Rewards    []models.Reward `json:"data"`        // List of rewards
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
	ObjectID string              `json:"object_id" bson:"_id" binding:"required"` // Mongo ObjectID of reward as string
	Reward   UpdateRewardRequest `json:"reward" binding:"required"`               // Reward object
}

type UpdateRewardResponse struct {
	ObjectID string              `json:"object_id"`      // Mongo ObjectID of reward as string
	Object   UpdateRewardRequest `json:"updated_reward"` // Updated reward object
	Message  string              `json:"message"`        // Success message
}
