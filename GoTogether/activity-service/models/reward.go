package models

type Reward struct {
	Name              string `json:"name" binding:"required"`
	Description       string `json:"description" binding:"required"`
	Quantity          int32  `json:"quantity" binding:"required"`
	AvailableQuantity int32  `json:"available_quantity" binding:"required"`
	Points            string `json:"points" binding:"required"`
}
