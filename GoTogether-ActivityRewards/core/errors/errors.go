package errors

import "fmt"

/**
* Initialise errors in core/errors
* Each error is an ErrorResponse object with an error code and error message
* In controllers, the error object is returned as a response to the client
* eg if you have an InvalidTime error initialised as an error, you can throw an error in the controller in the following way:
* ctx.abortWithJson(http.StatusBadRequest, errors.InvalidTime)
* If the error is thrown from a service/util function, you can return the error object as a IErrorObject response to the controller
* Controller will abort with ctx.abortWithJson(err.GetErrorStatus(), err.GetErrorResponse())
**/

type ErrorResponse struct {
	ErrorCode    string `json:"errorCode"`    // Error code to return in api response
	ErrorMessage string `json:"errorMessage"` // Error message to return in api response
}

type IErrorObject interface {
	GetErrorStatus() int 
	GetErrorResponse() ErrorResponse 
}

type ErrorObject struct {
	ErrorStatus   int           // http error status codes (e.g. 400, 403, 500)
	ErrorResponse ErrorResponse // error response object see ErrorResponse struct
}

func (e ErrorObject) GetErrorStatus() int {
	return e.ErrorStatus
}

func (e ErrorObject) GetErrorResponse() ErrorResponse {
	return e.ErrorResponse
}

func NewErrorResponse(errorCode string, errorMessage string) ErrorResponse {
	return ErrorResponse{
		ErrorCode:    errorCode,
		ErrorMessage: errorMessage,
	}
}

type ErrorResponseInitializer func(args ...interface{}) ErrorResponse

func NewErrorReponseWithArg(errorCode string, errorMessage string, args ...interface{}) ErrorResponseInitializer {
	return func(args ...interface{}) ErrorResponse {
		return ErrorResponse{
			ErrorCode:    errorCode,
			ErrorMessage: fmt.Sprintf(errorMessage, args...),
		}
	}
}
