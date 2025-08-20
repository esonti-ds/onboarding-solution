package config

import (
	"os"
	"strconv"
)

type Config struct {
	Port      int
	DB        DatabaseConfig
	VideoPath string
}

type DatabaseConfig struct {
	Host     string
	Port     int
	User     string
	Password string
	Name     string
}

func Load() (*Config, error) {
	port := getEnvAsInt("PORT", 8080)
	dbPort := getEnvAsInt("DB_PORT", 5432)

	return &Config{
		Port: port,
		DB: DatabaseConfig{
			Host:     getEnv("DB_HOST", "localhost"),
			Port:     dbPort,
			User:     getEnv("DB_USER", "questuser"),
			Password: getEnv("DB_PASSWORD", "questpass"),
			Name:     getEnv("DB_NAME", "video_streaming_db"),
		},
		VideoPath: getEnv("VIDEO_PATH", "./videos"),
	}, nil
}

func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}

func getEnvAsInt(key string, defaultValue int) int {
	if value := os.Getenv(key); value != "" {
		if intValue, err := strconv.Atoi(value); err == nil {
			return intValue
		}
	}
	return defaultValue
}
