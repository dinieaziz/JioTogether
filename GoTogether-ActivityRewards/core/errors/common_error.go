package errors

/* Reserved Common Error Code range: 10001 - 10999 */
var (
	/* Database errors with arg range: 10001 - 10250 */
	ContainsInNumbersErr = NewErrorResponse("10001", "Contains operation is not supported for numbers")
	DbClientErr          = NewErrorResponse("10002", "Failed to create database client")
	DbCursorErr          = NewErrorResponse("10007", "Failed to decode database query result")

	/* GridFS errors with arg range: 10251 - 10500 */
	OpenUploadStreamErr   = NewErrorResponse("10251", "Failed to open upload stream")
	UploadFileErr         = NewErrorResponse("10252", "Failed to copy file to GridFS")
	OpenDownloadStreamErr = NewErrorResponse("10253", "Failed to open download stream")
	DownloadFileErr       = NewErrorResponse("10254", "Failed to copy content from GridFS")

	/* Validation errors with arg range: 10501 - 10999 */
	InvalidJSONErr         = NewErrorResponse("10501", "Invalid JSON format")
	InvalidOperationString = NewErrorReponseWithArg("10502", "Operation not supported for string values: %s")
	InvalidValueString     = NewErrorReponseWithArg("10503", "Invalid value type: %T")
	UnsupportedOperation   = NewErrorReponseWithArg("10504", "Operation not supported: %s, , allowed operations: equal, contains, gte, lte, gt, lt")
	InvalidKeyString       = NewErrorReponseWithArg("10505", "Invalid key: %s, allowed keys: %v")
	InvalidObjectId        = NewErrorResponse("10506", "Invalid ObjectId format")
	MissingObjectIdErr     = NewErrorResponse("10507", "ObjectId is required")
)
