package models

type User struct {
	ObjectId    string      `json:"objectId" bson:"_id,omitempty"`
	UserName    string      `json:"userName" bson:"userName" binding:"required"`
	FirstName   string      `json:"firstName" bson:"firstName" binding:"required"`
	LastName    string      `json:"lastName" bson:"lastName" binding:"required"`
	Dob         string      `json:"dob" bson:"dob" binding:"required"`
	Email       string      `json:"email" bson:"email" binding:"required"`
	Contact     int32       `json:"contact" bson:"contact" binding:"required"`
	Password    string      `json:"password" bson:"password" binding:"required"`
	Role        int32       `json:"role" bson:"role" binding:"required"`
	Points      int32       `json:"points" bson:"points" binding:"required"`
	ReferralId  string      `json:"referralId" bson:"referralId" binding:"required"`
	Interests   []string    `json:"interests" bson:"interests" binding:"required"`
	QrHash      string      `json:"qrHash" bson:"qrHash,omitempty"`
	QrFile      string      `json:"qrFile" bson:"qrFile,omitempty"`
	Description string      `json:"description" bson:"description" binding:"required"`
}
