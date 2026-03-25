package config

import (
	"os"
)

type Config struct {
	Host      string
	User      string
	Password  string
	Database  string
	Tables    []string
	TargetDSN string
}

func Load() Config {
	return Config{
		Host:     os.Getenv("DB_HOST"),
		User:     os.Getenv("DB_USER"),
		Password: os.Getenv("DB_PASSWORD"),
		Database: os.Getenv("DB_NAME"),
		Tables:   []string{"your_table"},
		TargetDSN: os.Getenv("TARGET_DSN"),
	}
}
