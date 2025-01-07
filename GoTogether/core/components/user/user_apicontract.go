package user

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

type CreateUserRequest struct {
	UserName    string   `json:"userName" bson:"userName" binding:"required"`
	FirstName   string   `json:"firstName" bson:"firstName" binding:"required"`
	LastName    string   `json:"lastName" bson:"lastName" binding:"required"`
	Dob         string   `json:"dob" bson:"dob" binding:"required"`
	Email       string   `json:"email" bson:"email" binding:"required"`
	Contact     int32    `json:"contact" bson:"contact" binding:"required"`
	Password    string   `json:"password" bson:"password" binding:"required"`
	Role        int32    `json:"role" bson:"role" binding:"required"`
	Points      int32    `json:"points" bson:"points" binding:"required"`
	ReferralId  string   `json:"referralId" bson:"referralId" binding:"required"`
	Interests   []string `json:"interests" bson:"interests" binding:"required"`
	QrHash      string   `json:"qrHash" bson:"qrHash"`
	QrFile      string   `json:"qrFile" bson:"qrFile"`
	Description string   `json:"description" bson:"description" binding:"required"`
}

type FindRequest struct {
	Username string `json:"username" binding:"required"`
	Password string `json:"password" binding:"required"`
}
