package common

type QueryRequest struct {
	Page         int     `json:"page,omitempty" binding:"omitempty,gt=0"`            // Page number, minimum 1
	Limit        int     `json:"limit,omitempty" binding:"omitempty,gt=0,lte=20000"` // Limit the number of records, minimum 1 and maximum 20000
	FilterParams []Block `json:"filterParams" binding:"omitempty"`                   // Filter blocks
}

type Block struct {
	Key       string      `json:"key" binding:"required"`       // Key to compare (e.g. "name", "created_at")
	Value     interface{} `json:"value" binding:"required"`     // Value to compare, can be string, int, or time string
	Operation string      `json:"operation" binding:"required"` // Operation to perform, list of operations include "equal" and "contains" (for strings); "gte", "lte", "gt", "lt" (for integers or time strings)
}
