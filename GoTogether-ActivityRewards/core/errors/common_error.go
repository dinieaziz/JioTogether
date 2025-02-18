package errors

/* Reserved Common Error Code range: 10001 - 10999 */
var (
	// DB Errors
	ContainsInNumbersErr = NewErrorResponse("10001", "Contains operation is not supported for numbers")
	DbClientErr		     = NewErrorResponse("10002", "Failed to create database client")

	/* Errors with arg range: 10501 - 10999 */
	// DB Errors
	InvalidOperationString = NewErrorReponseWithArg("10501", "Operation not supported for string values: %s")
	InvalidValueString     = NewErrorReponseWithArg("10502", "Invalid value type: %T")
	UnsupportedOperation   = NewErrorReponseWithArg("10503", "Operation not supported: %s, , allowed operations: equal, contains, gte, lte, gt, lt")
	InvalidKeyString       = NewErrorReponseWithArg("10504", "Invalid key: %s, allowed keys: %v")	
)