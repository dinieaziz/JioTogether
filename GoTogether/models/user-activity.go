package models

import (
	"time"
)

type UserActivity struct {
	UserID     string    `json:"userId" binding:"required"`
	ActivityID string    `json:"activityId" binding:"required"`
	DateTime   time.Time `json:"dateTime" binding:"required"`
	Status     *int32    `json:"status" binding:"required"`
	Rating     *int32    `json:"rating" binding:"required"`
	CreatedAt  time.Time `json:"createdAt"`
	UpdatedAt  time.Time `json:"updatedAt"`
}

type UpdateUserActivity struct {
	ObjectID   string    `json:"objectId" bson:"_id" binding:"required"`
	UserID     string    `json:"userId" bson:"userId"`
	ActivityID string    `json:"activityId" bson:"activityId"`
	DateTime   time.Time `json:"dateTime" bson:"dateTime"`
	Status     *int32    `json:"status" bson:"status"`
	Rating     *int32    `json:"rating" bson:"rating"`
	CreatedAt  time.Time `json:"createdAt" bson:"createdAt"`
	UpdatedAt  time.Time `json:"updatedAt" bson:"updatedAt"`
}
