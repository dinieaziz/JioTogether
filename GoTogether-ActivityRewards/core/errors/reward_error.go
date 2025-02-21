package errors

/* Reserved Reward Error Code range: 12001 - 12999 */
var (
	/* Reward collection errors with arg range: 12001 - 12100 */
	UserNotFoundErr = NewErrorResponse("12248", "User not found")
	UserFindErr     = NewErrorResponse("12249", "Failed to find user")
	UserUpdateErr   = NewErrorResponse("12250", "Failed to update user")

	/* Reward collection errors with arg range: 12101 - 12300 */
	RewardNotFoundErr = NewErrorResponse("12001", "Reward not found")
	RewardInsertErr   = NewErrorResponse("12002", "Failed to insert reward")
	RewardFindErr     = NewErrorResponse("12003", "Failed to find reward")
	RewardUpdateErr   = NewErrorResponse("12004", "Failed to update reward")
	RewardDeleteErr   = NewErrorResponse("12005", "Failed to delete reward")

	/* User reward collection errors with arg range: 12301 - 12500 */
	UserRewardNotFoundErr = NewErrorResponse("12251", "User reward not found")
	UserRewardInsertErr   = NewErrorResponse("12252", "Failed to insert user reward")
	UserRewardFindErr     = NewErrorResponse("12253", "Failed to find user reward")
	UserRewardUpdateErr   = NewErrorResponse("12254", "Failed to update user reward")
	UserRewardDeleteErr   = NewErrorResponse("12255", "Failed to delete user reward")

	/* Reward validation errors with arg range: 12551 - 12750 */
	CreateRewardMissingFieldErr = NewErrorReponseWithArg("12551", "One or more required fields for reward are missing: %s")
	UpdateRewardMissingFieldErr = NewErrorReponseWithArg("12552", "One or more required fields for update reward are missing: %s")
	NegativeQuantityValueErr    = NewErrorResponse("12553", "Quantity cannot be negative")
	PointsConversionErr         = NewErrorResponse("12554", "Error converting points to integer")
	PositivePointsValueErr      = NewErrorResponse("12555", "Points cannot be postitive")
	QuantityExceedErr           = NewErrorResponse("12556", "Available quantity cannot be greater than quantity")

	/* User reward validation errors with arg range: 12751 - 12999 */
	CreateUserRewardMissingFieldErr = NewErrorReponseWithArg("12751", "One or more required fields for redeem user reward are missing: %s")
	UpdateUserRewardMissingFieldErr = NewErrorReponseWithArg("12752", "One or more required fields for update user reward are missing: %s")
	MissingPointsErr                = NewErrorResponse("12753", "Points cannot be empty")
	UnsupportedStatusErr            = NewErrorResponse("12754", "Status must be either PENDING or CLAIMED")
	InsufficientPointsErr           = NewErrorResponse("12755", "User does not have enough points")
	AlreadyClaimedErr               = NewErrorResponse("12756", "User reward has already been claimed")
)
