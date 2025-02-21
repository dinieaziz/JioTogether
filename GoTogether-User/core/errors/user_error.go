package errors

/* Reserved User Error Code range: 11001 - 11999 */
var (
	/* User collection errors with arg range: 11001 - 11500 */
	UserNotFoundErr = NewErrorResponse("11001", "User not found")
	UserInsertErr   = NewErrorResponse("11002", "Failed to insert user")
	UserFindErr     = NewErrorResponse("11002", "Failed to find user")
	UserUpdateErr   = NewErrorResponse("11003", "Failed to update user")
	UserDeleteErr   = NewErrorResponse("11004", "Failed to delete user")

	/* User validation errors with arg range: 11501 - 11999 */
	InvalidUsernameErr    = NewErrorResponse("11501", "Invalid username")
	InvalidPasswordErr    = NewErrorResponse("11502", "Invalid password")
	InvalidQueryParamsErr = NewErrorReponseWithArg("11503", "Invalid query parameters: %s")
	InvalidParamsErr      = NewErrorResponse("11504", "Either UserID or QRHash must be provided")
)
