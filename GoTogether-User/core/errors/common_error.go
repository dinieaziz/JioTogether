package errors

/* Reserved Common Error Code range: 10001 - 10999 */
var (
	/* Database errors with arg range: 10001 - 10200 */
	ContainsInNumbersErr = NewErrorResponse("10001", "Contains operation is not supported for numbers")
	DbClientErr          = NewErrorResponse("10002", "Failed to create database client")
	DbCursorErr          = NewErrorResponse("10007", "Failed to decode database query result")

	/* GridFS errors with arg range: 10201 - 10300 */
	OpenUploadStreamErr   = NewErrorResponse("10201", "Failed to open upload stream")
	UploadFileErr         = NewErrorResponse("10202", "Failed to copy file to GridFS")
	OpenDownloadStreamErr = NewErrorResponse("10203", "Failed to open download stream")
	DownloadFileErr       = NewErrorResponse("10204", "Failed to copy content from GridFS")

	/* Hasher errors with arg range: 10401 - 10500 */
	PasswordHashErr = NewErrorResponse("10401", "Failed to hash password")

	/* JWE errors with arg range: 10501 - 10600 */
	RSAPublicKeyErr        = NewErrorResponse("10501", "Failed to load RSA public key")
	MissingRSAPublicKeyErr = NewErrorResponse("10502", "RSA public key is nil")
	RSAPrivateKeyErr       = NewErrorResponse("10501", "Failed to load RSA private key")
	JWEEncryptErr          = NewErrorResponse("10503", "Failed to encrypt JWE")
	JWEDecryptErr          = NewErrorResponse("10504", "Failed to decrypt JWE")
	DecodePEMErr           = NewErrorResponse("10505", "Failed to decode PEM block containing private key")
	ParsePEMErr            = NewErrorResponse("10506", "Failed to parse PEM block containing private key")

	/* QR generator errors with arg range: 10601 - 10700 */
	QRGenerateErr = NewErrorResponse("10601", "Failed to generate QR code")

	/* Validation errors with arg range: 10701 - 10999 */
	InvalidJSONErr         = NewErrorResponse("10701", "Invalid JSON format")
	InvalidOperationString = NewErrorReponseWithArg("10702", "Operation not supported for string values: %s")
	InvalidValueString     = NewErrorReponseWithArg("10703", "Invalid value type: %T")
	UnsupportedOperation   = NewErrorReponseWithArg("10704", "Operation not supported: %s, , allowed operations: equal, contains, gte, lte, gt, lt")
	InvalidKeyString       = NewErrorReponseWithArg("10705", "Invalid key: %s, allowed keys: %v")
	InvalidObjectId        = NewErrorResponse("10706", "Invalid ObjectId format")
	MissingObjectIdErr     = NewErrorResponse("10707", "ObjectId is required")
	MarshalErr             = NewErrorReponseWithArg("10708", "Failed to marshal: %s")
)
