package models

import (
	"time"
)

type Reward struct {
	Name              string    `json:"name" bson:"name" binding:"required"`
	Description       string    `json:"description" bson:"description" binding:"required"`
	Quantity          int32     `json:"quantity" bson:"quantity" binding:"required"`
	AvailableQuantity *int32    `json:"available_quantity" bson:"availableQuantity"`
	Points            string    `json:"points" bson:"points" binding:"required"`
	CreatedAt         time.Time `json:"created_at" bson:"createdAt"`
	UpdatedAt         time.Time `json:"updated_at" bson:"updatedAt"`
}
