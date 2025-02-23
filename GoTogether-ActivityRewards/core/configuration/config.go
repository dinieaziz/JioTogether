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
	
	// Explicitly bind environment variables
	viper.BindEnv("MONGODB_URL")
	viper.BindEnv("DB_NAME")
	viper.BindEnv("APP_ENV")
	viper.BindEnv("ACTIVITY_REWARD_PORT")

	// Debug: Print all environment variables
	for _, env := range []string{"MONGODB_URL", "DB_NAME", "APP_ENV", "ACTIVITY_REWARD_PORT"} {
		value := viper.GetString(env)
		log.Printf("%s: %s", env, value)
	}
	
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
