package models

import (
	"time"
)

type Activity struct {
	ObjectId   string        `json:"objectId" bson:"_id,omitempty"`
	OrganiserId    string    `json:"organiserId" bson:"organiserId" binding:"required"`       // ID of organiser
	Name           string    `json:"name" bson:"name" binding:"required"`                     // Name of activity
	Description    string    `json:"description" bson:"description" binding:"required"`       // Description of activity
	NoParticipants *int32    `json:"noParticipants" bson:"noParticipants" binding:"required"` // Number of participants for the activity, must be zero or more
	NoVolunteers   *int32    `json:"noVolunteers" bson:"noVolunteers" binding:"required"`     // Number of volunteers for the activity, must be zero or more
	StartDate      string    `json:"startDate" bson:"startDate" binding:"required"`           // Start date of activity in DD-MM-YYYY format
	EndDate        string    `json:"endDate" bson:"endDate" binding:"required"`               // End date of activity in DD-MM-YYYY format
	StartTime      string    `json:"startTime" bson:"startTime" binding:"required"`           // Start time of activity in 24-hour format
	EndTime        string    `json:"endTime" bson:"endTime" binding:"required"`               // End time of activity in 24-hour format
	Duration       string    `json:"duration" bson:"duration" binding:"required"`             // Duration of activity in hours and minutes
	LocationName   string    `json:"locationName" bson:"locationName" binding:"required"`     // Name of location
	LocationLine1  string    `json:"locationLine1" bson:"locationLine1" binding:"required"`   // Street address
	LocationLine2  string    `json:"locationLine2" bson:"locationLine2" binding:"required"`   // Unit number (if any)
	LocationPostal string    `json:"locationPostal" bson:"locationPostal" binding:"required"` // Postal code of location
	Media          []string  `json:"media" bson:"media"`                                      // Images for the activity
	Tags           []string  `json:"tags" bson:"tags"`                                        // Tags to categorise the activity
	CreatedAt      time.Time `json:"createdAt" bson:"createdAt"`                              // Created at time
	UpdatedAt      time.Time `json:"updatedAt" bson:"updatedAt"`                              // Updated at time
}

type UpdateActivity struct {
	OrganiserId    string    `json:"organiserId" bson:"organiserId"`
	Name           string    `json:"name" bson:"name"`
	Description    string    `json:"description" bson:"description"`
	NoParticipants *int32    `json:"noParticipants" bson:"noParticipants"`
	NoVolunteers   *int32    `json:"noVolunteers" bson:"noVolunteers"`
	StartDate      string    `json:"startDate" bson:"startDate"`
	EndDate        string    `json:"endDate" bson:"endDate"`
	StartTime      string    `json:"startTime" bson:"startTime"`
	EndTime        string    `json:"endTime" bson:"endTime"`
	Duration       string    `json:"duration" bson:"duration"`
	LocationName   string    `json:"locationName" bson:"locationName"`
	LocationLine1  string    `json:"locationLine1" bson:"locationLine1"`
	LocationLine2  string    `json:"locationLine2" bson:"locationLine2"`
	LocationPostal string    `json:"locationPostal" bson:"locationPostal"`
	Media          []string  `json:"media" bson:"media"`
	Tags           []string  `json:"tags" bson:"tags"`
	UpdatedAt      time.Time `json:"updatedAt" bson:"updatedAt"`
}
