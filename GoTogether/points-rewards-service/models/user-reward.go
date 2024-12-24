package models

type UserReward struct {
	UserID   string `json:"user_id" binding:"required"`
	RewardID string `json:"reward_id" binding:"required"`
	DateTime string `json:"datetime" binding:"required"`
	Points   string `json:"points" binding:"required"`
	Status   string `json:"status" binding:"required"`
	Remarks  string `json:"remarks" binding:"required"`
}
