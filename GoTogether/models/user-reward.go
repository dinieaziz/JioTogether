package models

import "time"

type UserReward struct {
	ObjectId   string   `json:"objectId" bson:"_id,omitempty"`
	UserID    string    `json:"userId" bson:"userID" binding:"required"`
	RewardID  string    `json:"rewardId" bson:"rewardID"`
	Points    string    `json:"points" bson:"points" binding:"required"`
	Status    string    `json:"status" bson:"status" binding:"required"`
	Remarks   string    `json:"remarks" bson:"remarks" binding:"required"`
	CreatedAt time.Time `json:"createdAt" bson:"createdAt"`
	UpdatedAt time.Time `json:"updatedAt" bson:"updatedAt"`
}
