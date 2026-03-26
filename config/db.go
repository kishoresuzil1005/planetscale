package config

import (
	"crypto/tls"
	"database/sql"
	"log"

	_ "github.com/go-sql-driver/mysql"
	"github.com/go-sql-driver/mysql"
)

// PlanetScale connection
func ConnectPlanetScale(dsn string) *sql.DB {

	mysql.RegisterTLSConfig("pscale", &tls.Config{
		InsecureSkipVerify: true, // ✅ bypass cert issue
	})

	db, err := sql.Open("mysql", dsn+"?tls=pscale")
	if err != nil {
		log.Fatal("PlanetScale connection error:", err)
	}

	return db
}

// Local MySQL connection
func ConnectMySQL(dsn string) *sql.DB {

	db, err := sql.Open("mysql", dsn)
	if err != nil {
		log.Fatal("MySQL connection error:", err)
	}

	return db
}
