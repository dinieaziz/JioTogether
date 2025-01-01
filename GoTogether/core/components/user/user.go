package user

import (
	"context"
	"encoding/json"
	"jiotogether/core/utils"
	"jiotogether/models"
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
)

type UserController struct {
}

func NewUserController() *UserController {
	return &UserController{}
}

// Login godoc
// @Summary User login
// @Description Authenticates a user and returns a JWE token upon successful login.
// @Tags User Controller
// @Accept json
// @Produce json
// @Param loginRequest body LoginRequest true "Login request payload"
// @Success 200 {object} map[string]string "authToken"
// @Failure 400 {object} map[string]string "error"
// @Failure 500 {object} map[string]string "error"
// @Router /login [post]
func (uc *UserController) Login(ctx *gin.Context) {
	var loginRequest LoginRequest
	if err := ctx.ShouldBindJSON(&loginRequest); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	collection, err := utils.GetCollection(ctx, "user_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	filter := bson.M{"username": loginRequest.Username}

	var user models.User
	err = collection.FindOne(context.Background(), filter).Decode(&user)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid username"})
		return
	}

	// Verify password
	if !utils.VerifyPassword(loginRequest.Password, user.Password) {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid password"})
		return
	}

	// Generate JWE token
	var userRoles UserRoles

	if user.Role == 2 {
		userRoles = ADMIN
	} else {
		userRoles = USER
	}

	userInfo := UserInfo{
		UserId:    user.ObjectID.(primitive.ObjectID).Hex(),
		UserRoles: userRoles,
		AgencyId:  "123",
	}

	tokenObj := AccessToken{
		UserInfo: userInfo,
		Exp:      time.Now().Add(15 * time.Minute).Unix(),
	}

	// Marshal the user info into a byte slice
	marshalledUserInfo, err := json.Marshal(tokenObj)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to marshal user info: " + err.Error()})
		return
	}

	token, err := utils.EncryptJWE(marshalledUserInfo)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to generate JWE token: " + err.Error()})
		return
	}

	ctx.JSON(http.StatusOK, gin.H{"authToken": token})
}

// CreateUser godoc
// @Summary Create a new user
// @Description Creates a new user
// @Tags User Controller
// @Accept json
// @Produce json
// @Param   user body CreateUserRequest true "User object"
// @Param   jt-access-token header string false "Access Token"
// @Param   jt-user-id      header string true "User Object ID"
// @Param   jt-user-roles   header string true "ADMIN, USER" default(ADMIN)
// @Param   jt-agency-id    header string true "Agency Object ID (unimplemented)"
// @Param   jt-token-bypass header string true "Set to true to bypass access token verification" default(true)
// @Success 200 {object} map[string]string "message"
// @Failure 400 {object} map[string]string "error"
// @Failure 500 {object} map[string]string "error"
// @Router /user [post]
func (uc *UserController) CreateUser(ctx *gin.Context) {
	var user CreateUserRequest
	if err := ctx.ShouldBindJSON(&user); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	collection, err := utils.GetCollection(ctx, "user_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Hash the password
	hashedPassword, err := utils.HashPassword(user.Password)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to hash password"})
		return
	}

	user.Password = hashedPassword

	_, err = collection.InsertOne(context.Background(), user)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	ctx.JSON(http.StatusOK, gin.H{"message": "User created successfully"})
}
