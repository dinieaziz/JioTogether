package errors

/* Reserved Reward Error Code range: 12001 - 12999 */
var (
	/* Reward collection errors with arg range: 12201 - 12500 */
	RewardNotFoundErr = NewErrorResponse("12201", "Reward not found")
	RewardInsertErr   = NewErrorResponse("12202", "Failed to insert reward")
	RewardFindErr     = NewErrorResponse("12203", "Failed to find reward")
	RewardUpdateErr   = NewErrorResponse("12204", "Failed to update reward")
	RewardDeleteErr   = NewErrorResponse("12205", "Failed to delete reward")

	/* Reward validation errors with arg range: 12501 - 12999 */
	CreateRewardMissingFieldErr = NewErrorReponseWithArg("12501", "One or more required fields for reward are missing: %s")
	UpdateRewardMissingFieldErr = NewErrorReponseWithArg("12502", "One or more required fields for update reward are missing: %s")
	NegativeQuantityValueErr    = NewErrorResponse("11504", "Quantity cannot be negative")
	PointsConversionErr         = NewErrorResponse("12503", "Error converting points to integer")
	PositivePointsValueErr      = NewErrorResponse("11505", "Points cannot be postitive")
	QuantityExceedErr           = NewErrorResponse("11506", "Available quantity cannot be greater than quantity")
)
