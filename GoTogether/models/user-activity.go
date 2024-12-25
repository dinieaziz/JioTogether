package models

import "time"

type UserActivity struct {
	UserID     string     `json:"user_id" binding:"required"`
	ActivityID string     `json:"activity_id" binding:"required"`
	DateTime   *time.Time `json:"datetime" binding:"required"`
	Status     *int32     `json:"status" binding:"required"`
	Rating     *int32     `json:"rating" binding:"required"`
}

type UpdateUserActivity struct {
	ObjectID   string     `json:"object_id" binding:"required"`
	UserID     string     `json:"user_id"`
	ActivityID string     `json:"activity_id"`
	DateTime   *time.Time `json:"datetime"`
	Status     *int32     `json:"status"`
	Rating     *int32     `json:"rating"`
}
