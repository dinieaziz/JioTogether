package models

import (
	"time"
)

type Activity struct {
	OrganiserID    string    `json:"organiser_id" binding:"required"`
	Name           string    `json:"name" binding:"required"`
	Description    string    `json:"description" binding:"required"`
	NoParticipants *int32    `json:"no_participants" binding:"required"`
	NoVolunteers   *int32    `json:"no_volunteers"`
	StartDate      string    `json:"start_date" binding:"required"`
	EndDate        string    `json:"end_date" binding:"required"`
	StartTime      string    `json:"start_time" binding:"required"`
	EndTime        string    `json:"end_time" binding:"required"`
	Duration       string    `json:"duration" binding:"required"`
	LocationName   string    `json:"location_name" binding:"required"`
	LocationLine1  string    `json:"location_line1" binding:"required"`
	LocationLine2  string    `json:"location_line2" binding:"required"`
	LocationPostal string    `json:"location_postal" binding:"required"`
	Media          []string  `json:"media"`
	Tags           []string  `json:"tags"`
	CreatedAt      time.Time `json:"created_at"`
	UpdatedAt      time.Time `json:"updated_at"`
}

type UpdateActivity struct {
	ObjectID       string    `json:"object_id" bson:"_id" binding:"required"`
	OrganiserID    string    `json:"organiser_id" bson:"organiserID"`
	Name           string    `json:"name" bson:"name"`
	Description    string    `json:"description" bson:"description"`
	NoParticipants *int32    `json:"no_participants" bson:"noParticipants"`
	NoVolunteers   *int32    `json:"no_volunteers" bson:"noVolunteers"`
	StartDate      string    `json:"start_date" bson:"startDate"`
	EndDate        string    `json:"end_date" bson:"endDate"`
	StartTime      string    `json:"start_time" bson:"startTime"`
	EndTime        string    `json:"end_time" bson:"endTime"`
	Duration       string    `json:"duration" bson:"duration"`
	LocationName   string    `json:"location_name" bson:"locationName"`
	LocationLine1  string    `json:"location_line1" bson:"locationLine1"`
	LocationLine2  string    `json:"location_line2" bson:"locationLine2"`
	LocationPostal string    `json:"location_postal" bson:"locationPostal"`
	Media          []string  `json:"media" bson:"media"`
	Tags           []string  `json:"tags" bson:"tags"`
	CreatedAt      time.Time `json:"created_at" bson:"createdAt"`
	UpdatedAt      time.Time `json:"updated_at" bson:"updatedAt"`
}
