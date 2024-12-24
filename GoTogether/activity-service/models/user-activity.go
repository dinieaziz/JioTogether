package models

type UserActivity struct {
	UserID     string `json:"user_id" binding:"required"`
	ActivityID string `json:"activity_id" binding:"required"`
	DateTime   int32  `json:"datetime" binding:"required"`
	Status     int32  `json:"status" binding:"required"`
	Rating     int32  `json:"rating" binding:"required"`
}
