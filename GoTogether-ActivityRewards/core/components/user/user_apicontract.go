package user

type UserRoles string

const (
	UserContextKey = "currentUser"

	ADMIN UserRoles = "ADMIN"
	USER  UserRoles = "USER"
)
