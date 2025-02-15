package user

import "jiotogether-user/models"

type UserRoles string

const (
	UserContextKey = "currentUser"

	ADMIN UserRoles = "ADMIN"
	USER  UserRoles = "USER"
)

type LoginRequest struct {
	Username string `json:"username" binding:"required"`
	Password string `json:"password" binding:"required"`
}

type UserInfo struct {
	UserRoles UserRoles `json:"userRoles"`
	UserId    string    `json:"userId"`
	AgencyId  string    `json:"agencyId"`
}

type AccessToken struct {
	UserInfo UserInfo `json:"userInfo"`
	Exp      int64    `json:"exp"`
}

type AuthHeaders struct {
	AccessToken string    `header:"JTAccessToken"`   // JWE token
	UserRoles   UserRoles `header:"jt-user-roles"`   // Will not be used in production
	UserId      string    `header:"jt-user-id"`      // Will not be used in production
	AgencyId    string    `header:"jt-agency-id"`    // Will not be used in production
	TokenBypass bool      `header:"jt-token-bypass"` // Will not be used in production
}

type FindUserRequest struct {
	UserID string `form:"_id"`
	QrHash string `form:"qrHash"`
}

type CreateUserResponse struct {
	ObjectId string      `json:"objectId"` // ID of created object in MongoDB
	Message  string      `json:"message"`  // Success message
	Object   models.User `json:"user"`     // Updated object
}
