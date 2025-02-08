package models

import (
	"time"
)

type Reward struct {
	ObjectId          string    `json:"objectId" bson:"_id,omitempty"`
	Name              string    `json:"name" bson:"name" binding:"required"`               // Name of reward
	Description       string    `json:"description" bson:"description" binding:"required"` // Description of reward
	Quantity          int32     `json:"quantity" bson:"quantity" binding:"required"`       // Total quantity of reward
	AvailableQuantity *int32    `json:"availableQuantity" bson:"availableQuantity"`        // Available quantity of reward, must be less than or equal to quantity
	Points            string    `json:"points" bson:"points" binding:"required"`           // Negative points in string to be deducted
	CreatedAt         time.Time `json:"createdAt" bson:"createdAt"`                        // Created at time
	UpdatedAt         time.Time `json:"updatedAt" bson:"updatedAt"`                        // Updated at time
}
