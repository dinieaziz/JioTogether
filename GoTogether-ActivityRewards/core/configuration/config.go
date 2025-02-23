package configuration

import (
	"log"

	"github.com/spf13/viper"
)

// Config struct
type Config struct {
	MongoUrl    string `mapstructure:"MONGODB_URL"`
	DBName      string `mapstructure:"DB_NAME"`
	AppEnv      string `mapstructure:"APP_ENV"`
	Port        string `mapstructure:"ACTIVITY_REWARD_PORT"`
}

var config Config

func loadConfig() {
	// viper.SetConfigFile(".env")
	viper.AutomaticEnv()
	log.Printf("MongoDB URL: %s", config.MongoUrl)
	log.Printf("Database Name: %s", config.DBName)
}

func GetConfig() Config {
	loadConfig()
	// err := viper.ReadInConfig()
	// if err != nil {
	// 	log.Printf("Error reading config file: %v", err)
	// }
	
	err := viper.Unmarshal(&config)
	if err != nil {
		log.Printf("Unable to construct configuration object with error: , %v", err)
	}

	return config
}
