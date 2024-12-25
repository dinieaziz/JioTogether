package models

type Activity struct {
	OrganiserID    string   `json:"organiser_id" binding:"required"`
	Name           string   `json:"name" binding:"required"`
	Description    string   `json:"description" binding:"required"`
	NoParticipants *int32   `json:"no_participants" binding:"required"`
	NoVolunteers   *int32   `json:"no_volunteers" binding:"required"`
	StartDate      string   `json:"start_date" binding:"required"`
	EndDate        string   `json:"end_date" binding:"required"`
	StartTime      string   `json:"start_time" binding:"required"`
	EndTime        string   `json:"end_time" binding:"required"`
	Duration       string   `json:"duration" binding:"required"`
	LocationName   string   `json:"location_name" binding:"required"`
	LocationLine1  string   `json:"location_line1" binding:"required"`
	LocationLine2  string   `json:"location_line2" binding:"required"`
	LocationPostal string   `json:"location_postal" binding:"required"`
	Media          []string `json:"media" binding:"required"`
	Tags           []string `json:"tags" binding:"required"`
}
