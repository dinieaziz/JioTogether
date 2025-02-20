package errors

/* Reserved Activity Error Code range: 11001 - 11999 */
var (
	/* GridFS errors with arg range: 11001 - 11500 */
	OpenUploadStreamErr   = NewErrorResponse("11001", "Failed to open upload stream")
	UploadFileErr         = NewErrorResponse("11002", "Failed to copy file to GridFS")
	OpenDownloadStreamErr = NewErrorResponse("11003", "Failed to open download stream")
	DownloadFileErr       = NewErrorResponse("11004", "Failed to copy content from GridFS")

	/* Activity collection errors with arg range: 11201 - 11500 */
	ActivityNotFoundErr = NewErrorResponse("11201", "Activity not found")
	ActivityInserErr    = NewErrorResponse("11202", "Failed to insert activity")
	ActivityFindErr     = NewErrorResponse("11203", "Failed to find activity")
	ActivityUpdateErr   = NewErrorResponse("11204", "Failed to update activity")
	ActivityDeleteErr   = NewErrorResponse("11205", "Failed to delete activity")

	/* Activity validation errors with arg range: 11501 - 11999 */
	CreateActivityMissingFieldErr = NewErrorReponseWithArg("11501", "One or more required fields for activity are missing: %s")
	UpdateActivityMissingFieldErr = NewErrorReponseWithArg("11502", "One or more required fields for update activity are missing: %s")
	NegativeParticipantsValueErr  = NewErrorResponse("11503", "Number of participants cannot be negative")
	NegativeVolunteersValueErr    = NewErrorResponse("11504", "Number of volunteers cannot be negative")
	ZeroValueDurationErr          = NewErrorResponse("11505", "Duration cannot be zero")
	FileSizeExceedErr             = NewErrorReponseWithArg("11506", "File %s exceeds the maximum size of %dMB")
	FileOpenErr                   = NewErrorReponseWithArg("11507", "Failed to open file: %s")
	FileReadErr                   = NewErrorReponseWithArg("11508", "Failed to read file content: %s")
)
