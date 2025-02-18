package errors

import "fmt"

type ErrorResponse struct {
	ErrorCode    string `json:"errorCode"`
	ErrorMessage string `json:"errorMessage"`
}

type IErrorObject interface {
	GetErrorStatus() int
	GetErrorResponse() ErrorResponse
}

type ErrorObject struct {
	ErrorStatus   int
	ErrorResponse ErrorResponse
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
