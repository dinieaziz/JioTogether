package models

import (
	"time"
)

type UserActivity struct {
	UserId     string `json:"userId" bson:"userId" binding:"required"`
	ActivityId string `json:"activityId" bson:"activityId" binding:"required"`
	// DateTime   time.Time `json:"dateTime" bson:"dateTime" binding:"required"`
	Status    *int32    `json:"status" bson:"status" binding:"required"`
	Rating    *int32    `json:"rating" bson:"rating" binding:"required"`
	CreatedAt time.Time `json:"createdAt" bson:"createdAt"`
	UpdatedAt time.Time `json:"updatedAt" bson:"updatedAt"`
}

type UpdateUserActivity struct {
	UserId     string `json:"userId" bson:"userId"`
	ActivityId string `json:"activityId" bson:"activityId"`
	// DateTime   time.Time `json:"dateTime" bson:"dateTime"`
	Status    *int32    `json:"status" bson:"status"`
	Rating    *int32    `json:"rating" bson:"rating"`
	CreatedAt time.Time `json:"createdAt" bson:"createdAt"`
	UpdatedAt time.Time `json:"updatedAt" bson:"updatedAt"`
}
