package reward

import (
	"jiotogether/core/components/common"
	"jiotogether/models"
	"time"
)

// #region Reward API Contract
type CreateRewardResponse struct {
	ObjectID string        `json:"objectId"` // Mongo ObjectID of the reward as string
	Object   models.Reward `json:"object"`   // Reward object
	Message  string        `json:"message"`  // Success message
}

type RewardQueryRequest struct {
	ObjectID string `json:"objectId" bson:"_id"` // Mongo ObjectID of reward as string
	common.QueryRequest
}

type RewardQueryResponse struct {
	Page       int             `json:"page"`       // Current page
	Limit      int             `json:"limit"`      // Number of items per page
	TotalRows  int             `json:"totalRows"`  // Total number of rows
	TotalPages int             `json:"totalPages"` // Total number of pages
	Rewards    []models.Reward `json:"data"`       // List of rewards
}

type UpdateRewardRequest struct {
	Name              string    `json:"name" bson:"name" binding:"required"`                           // Name of reward
	Description       string    `json:"description" bson:"description" binding:"required"`             // Description of reward
	Quantity          int32     `json:"quantity" bson:"quantity" binding:"required"`                   // Total quantity of reward
	AvailableQuantity int32     `json:"availableQuantity" bson:"availableQuantity" binding:"required"` // Available quantity of reward, must be less than or equal to quantity
	Points            string    `json:"points" bson:"points" binding:"required"`                       // Negative points in string to be deducted
	UpdatedAt         time.Time `json:"updatedAt" bson:"updatedAt"`
}

type UpdateRewardApiRequest struct {
	ObjectID string              `json:"objectId" bson:"_id" binding:"required"` // Mongo ObjectID of reward as string
	Reward   UpdateRewardRequest `json:"reward" binding:"required"`              // Reward object
}

type UpdateRewardResponse struct {
	ObjectID string              `json:"objectId"`      // Mongo ObjectID of reward as string
	Object   UpdateRewardRequest `json:"updatedReward"` // Updated reward object
	Message  string              `json:"message"`       // Success message
}

// #endregion Reward API Contract

// #region User Reward API Contract
type RedeemRewardRequest struct {
	UserID   string `json:"userId" binding:"required"`  // User ID
	RewardID string `json:"rewardId"`                   // Reward ID if redeeming a reward
	Points   string `json:"points" binding:"required"`  // Points to redeem, format of string should include either minus or plus sign (e.g. "-10" or "+10")
	Status   string `json:"status" binding:"required"`  // Status of user reward, either "PENDING" or "CLAIMED"
	Remarks  string `json:"remarks" binding:"required"` // Remarks of user reward in json string
}

type RedeemRewardResponse struct {
	ObjectID string            `json:"objectId"` // Mongo ObjectID of the user reward as string
	Object   models.UserReward `json:"object"`   // User reward object
	Message  string            `json:"message"`  // Success message
}

type SingleUserRewardRequest struct {
	UserRewardID string `json:"userRewardId" bson:"userRewardId" binding:"required"` // User reward ID
}

type ClaimRewardResponse struct {
	ObjectID string            `json:"objectId"` // Mongo ObjectID of the user reward as string
	Object   models.UserReward `json:"object"`   // User reward object
	Message  string            `json:"message"`  // Success message
}

type UserRewardQueryRequest struct {
	ObjectID string `json:"objectId" bson:"_id"` // Mongo ObjectID of user reward as string
	common.QueryRequest
}

type UserRewardQueryResponse struct {
	Page        int                 `json:"page"`       // Current page
	Limit       int                 `json:"limit"`      // Number of items per page
	TotalRows   int                 `json:"totalRows"`  // Total number of rows
	TotalPages  int                 `json:"totalPages"` // Total number of pages
	UserRewards []models.UserReward `json:"data"`       // List of user rewards
}

type FindByIdRequest struct {
	ObjectID string `json:"objectId" bson:"_id" binding:"required"`      // Mongo ObjectID of user reward as string
	UserID   string `json:"userId" bson:"userId" binding:"required"`     // User ID
	RewardID string `json:"rewardId" bson:"rewardId" binding:"required"` // Reward ID
}
