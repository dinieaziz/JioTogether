package models

import (
	"time"
)

type UserActivity struct {
	UserID     string    `json:"user_id" binding:"required"`
	ActivityID string    `json:"activity_id" binding:"required"`
	DateTime   time.Time `json:"datetime" binding:"required"`
	Status     *int32    `json:"status" binding:"required"`
	Rating     *int32    `json:"rating" binding:"required"`
	CreatedAt  time.Time `json:"created_at"`
	UpdatedAt  time.Time `json:"updated_at"`
}

type UpdateUserActivity struct {
	ObjectID   string    `json:"object_id" bson:"_id" binding:"required"`
	UserID     string    `json:"user_id" bson:"userID"`
	ActivityID string    `json:"activity_id" bson:"activityID"`
	DateTime   time.Time `json:"datetime" bson:"dateTime"`
	Status     *int32    `json:"status" bson:"status"`
	Rating     *int32    `json:"rating" bson:"rating"`
	CreatedAt  time.Time `json:"created_at" bson:"createdAt"`
	UpdatedAt  time.Time `json:"updated_at" bson:"updatedAt"`
}
