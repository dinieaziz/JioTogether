package user

import (
	"context"
	"encoding/json"
	"jiotogether-user/core/utils"
	"jiotogether-user/models"
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"go.mongodb.org/mongo-driver/bson"
	"go.mongodb.org/mongo-driver/bson/primitive"
	"go.mongodb.org/mongo-driver/mongo"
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
// @Router /user/login [post]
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
		UserId:    user.ObjectId,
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
// @Param   user body models.User true "User object"
// @Param   jt-access-token header string false "Access Token"
// @Param   jt-user-id      header string false "User Object ID"
// @Param   jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param   jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param   jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success 200 {object} CreateUserResponse "Created user object"
// @Failure 400 {object} map[string]string "error"
// @Failure 500 {object} map[string]string "error"
// @Router /user [post]
func (uc *UserController) CreateUser(ctx *gin.Context) {
	var user models.User
	if err := ctx.ShouldBindJSON(&user); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// Get user collection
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

	// Create new user
	insertResult, err := collection.InsertOne(context.Background(), user)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Get user ID
	userId := insertResult.InsertedID.(primitive.ObjectID).Hex()

	// Create unique QR
	qrFile, qrBytes, qrHash, err := utils.GenerateQR(userId, user.Username)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Upload QR to GridFS directly as a buffer
	err = utils.UploadFileToGridFS(qrBytes, qrFile)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Failed to upload QR code"})
		return
	}

	userIdObjectID, err := primitive.ObjectIDFromHex(userId)
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Invalid user ID format"})
		return
	}

	// Perform update
	_, err = collection.UpdateOne(context.Background(), bson.M{"_id": userIdObjectID}, bson.M{"$set": bson.M{"qrHash": qrHash, "qrFile": qrFile}})
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	user.ObjectId = insertResult.InsertedID.(primitive.ObjectID).Hex()
	response := CreateUserResponse{
		ObjectId: insertResult.InsertedID.(primitive.ObjectID).Hex(),
		Object:   user,
		Message:  "User created successfully",
	}

	ctx.JSON(http.StatusOK, response)
}

// FindUser godoc
// @Summary Find a user
// @Description Search for a user based on userId and QR
// @Tags User Controller
// @Accept json
// @Produce json
// @Param   _id query     string false    "User id"
// @Param   qrHash query  string false    "QR hash"
// @Param   jt-access-token header string false "Access Token"
// @Param   jt-user-id      header string false "User Object ID"
// @Param   jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param   jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param   jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success 200 {object} models.User "User object"
// @Failure 400 {object} map[string]string "error"
// @Failure 500 {object} map[string]string "error"
// @Router /user/search [get]
func (uc *UserController) FindUser(ctx *gin.Context) {
	type RequestParams struct {
		UserID string `form:"_id"`
		QrHash string `form:"qrHash"`
	}

	// Bind incoming query parameters to RequestParams struct
	var params RequestParams
	if err := ctx.ShouldBindQuery(&params); err != nil {
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid query parameters: " + err.Error()})
		return
	}

	// Convert UserID to ObjectID
	var userIdObjectID primitive.ObjectID
	var err error
	if params.UserID != "" {
		userIdObjectID, err = primitive.ObjectIDFromHex(params.UserID)
		if err != nil {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": "Invalid user ID format"})
			return
		}
	}

	// Get user collection
	collection, err := utils.GetCollection(ctx, "user_collection")
	if err != nil {
		ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	// Construct query to search UserID or QrHash
	filter := bson.M{}
	if params.UserID != "" || params.QrHash != "" {
		// Build the filter with the available parameters
		if params.UserID != "" {
			filter["_id"] = userIdObjectID
		}
		if params.QrHash != "" {
			filter["qrHash"] = params.QrHash
		}
	} else {
		// If both not provided, return error
		ctx.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Either UserID or QRHash must be provided"})
		return
	}

	// Attempt to find the user in the collection
	var user models.User
	err = collection.FindOne(ctx, filter).Decode(&user)
	if err != nil {
		if err == mongo.ErrNoDocuments {
			ctx.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User not found"})
		} else {
			ctx.AbortWithStatusJSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		}
		return
	}

	ctx.JSON(http.StatusOK, user)
}

// GetQr godoc
// @Summary Get QR code
// @Description Get QR code buffer from query
// @ID      getQr
// @Tags    User Controller
// @Produce image/png
// @Param   qrFile          path   string true    "QR File"
// @Param   jt-access-token header string false "Access Token"
// @Param   jt-user-id      header string false "User Object ID"
// @Param   jt-user-roles   header string false "ADMIN, USER" default(ADMIN)
// @Param   jt-agency-id    header string false "Agency Object ID (unimplemented)"
// @Param   jt-token-bypass header string false "Set to true to bypass access token verification" default(true)
// @Success 200 {file}   file              "QR buffer"
// @Failure 400 {object} map[string]string "error"
// @Failure 500 {object} map[string]string "error"
// @Router /user/qr/{qrFile} [get]
func (uc *UserController) GetQR(c *gin.Context) {
	qrFile := c.Param("qrFile")
	qrBuffer, err := utils.DownloadFileFromGridFS(qrFile)
	if err != nil || qrBuffer == nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to retrieve QR buffer"})
		return
	}

	// Serve buffer directly as an image
	c.Data(http.StatusOK, "image/png", qrBuffer)
}
