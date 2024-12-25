package models

import (
	"time"
)

type Reward struct {
	Name              string    `json:"name" binding:"required"`
	Description       string    `json:"description" binding:"required"`
	Quantity          int32     `json:"quantity" binding:"required"`
	AvailableQuantity *int32    `json:"available_quantity"`
	Points            string    `json:"points" binding:"required"`
	CreatedAt         time.Time `json:"created_at"`
	UpdatedAt         time.Time `json:"updated_at"`
}
