package errors

/* Reserved Activity Error Code range: 11001 - 11999 */
var (
	/* GridFS errors with arg range: 11001 - 11100 */
	OpenUploadStreamErr   = NewErrorResponse("11001", "Failed to open upload stream")
	UploadFileErr         = NewErrorResponse("11002", "Failed to copy file to GridFS")
	OpenDownloadStreamErr = NewErrorResponse("11003", "Failed to open download stream")
	DownloadFileErr       = NewErrorResponse("11004", "Failed to copy content from GridFS")

	/* Activity collection errors with arg range: 11101 - 11300 */
	ActivityNotFoundErr = NewErrorResponse("11101", "Activity not found")
	ActivityInserErr    = NewErrorResponse("11102", "Failed to insert activity")
	ActivityFindErr     = NewErrorResponse("11103", "Failed to find activity")
	ActivityUpdateErr   = NewErrorResponse("11104", "Failed to update activity")
	ActivityDeleteErr   = NewErrorResponse("11105", "Failed to delete activity")

	/* User activity collection errors with arg range: 11301 - 11500 */
	UserActivityNotFoundErr = NewErrorResponse("11301", "User activity not found")
	UserActivityInsertErr   = NewErrorResponse("11302", "Failed to insert user activity")
	UserActivityFindErr     = NewErrorResponse("11303", "Failed to find user activity")
	UserActivityUpdateErr   = NewErrorResponse("11304", "Failed to update user activity")
	UserActivityDeleteErr   = NewErrorResponse("11305", "Failed to delete user activity")

	/* Activity validation errors with arg range: 11501 - 11750 */
	CreateActivityMissingFieldErr = NewErrorReponseWithArg("11501", "One or more required fields for activity are missing: %s")
	UpdateActivityMissingFieldErr = NewErrorReponseWithArg("11502", "One or more required fields for update activity are missing: %s")
	NegativeParticipantsValueErr  = NewErrorResponse("11503", "Number of participants cannot be negative")
	NegativeVolunteersValueErr    = NewErrorResponse("11504", "Number of volunteers cannot be negative")
	ZeroValueDurationErr          = NewErrorResponse("11505", "Duration cannot be zero")
	FileSizeExceedErr             = NewErrorReponseWithArg("11506", "File %s exceeds the maximum size of %dMB")
	FileOpenErr                   = NewErrorReponseWithArg("11507", "Failed to open file: %s")
	FileReadErr                   = NewErrorReponseWithArg("11508", "Failed to read file content: %s")

	/* User activity validation errors with arg range: 11751 - 11999 */
	CreateUserActivityMissingFieldErr = NewErrorReponseWithArg("11751", "One or more required fields for user activity are missing: %s")
	UpdateUserActivityMissingFieldErr = NewErrorReponseWithArg("11752", "One or more required fields for update user activity are missing: %s")
	UnsupportedValueErr               = NewErrorResponse("11753", "Status must be 1, 2, or 3")
	NegativeRatingValueErr            = NewErrorResponse("11754", "Rating cannot be negative")
)
