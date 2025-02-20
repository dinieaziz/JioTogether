package errors

/* Reserved Common Error Code range: 10001 - 10999 */
var (
	/* Database errors with arg range: 10001 - 10100 */
	ContainsInNumbersErr = NewErrorResponse("10001", "Contains operation is not supported for numbers")
	DbClientErr          = NewErrorResponse("10002", "Failed to create database client")
	DbCursorErr          = NewErrorResponse("10007", "Failed to decode database query result")

	/* Validation errors with arg range: 10501 - 10999 */
	InvalidJSONErr         = NewErrorResponse("10501", "Invalid JSON format")
	InvalidOperationString = NewErrorReponseWithArg("10502", "Operation not supported for string values: %s")
	InvalidValueString     = NewErrorReponseWithArg("10503", "Invalid value type: %T")
	UnsupportedOperation   = NewErrorReponseWithArg("10504", "Operation not supported: %s, , allowed operations: equal, contains, gte, lte, gt, lt")
	InvalidKeyString       = NewErrorReponseWithArg("10505", "Invalid key: %s, allowed keys: %v")
	InvalidObjectId        = NewErrorResponse("10506", "Invalid ObjectId format")
	MissingObjectIdErr     = NewErrorResponse("10507", "ObjectId is required")
)
