package main

import (
	"log"
	"os"
	"time"

	"github.com/joho/godotenv"

	"psdb-cdc/config"
	"psdb-cdc/connector"
	"psdb-cdc/db"
	"psdb-cdc/offset"
)

func main() {

	godotenv.Load()

	sourceDSN := os.Getenv("SOURCE_DB_DSN")
	targetDSN := os.Getenv("TARGET_DB_DSN")

	sourceDB := config.ConnectPlanetScale(sourceDSN)
	targetDB := config.ConnectMySQL(targetDSN)

	table := "users" // change this

	for {
		lastSync := offset.LoadOffset()

		log.Println("🔄 Syncing from:", lastSync)

		rows, err := connector.FetchChanges(sourceDB, table, lastSync)
		if err != nil {
			log.Println("Error:", err)
			time.Sleep(3 * time.Second)
			continue
		}

		if len(rows) > 0 {
			err = db.BatchUpsert(targetDB, table, rows)
			if err != nil {
				log.Println("Upsert error:", err)
				continue
			}

			if t, ok := rows[len(rows)-1]["updated_at"].(time.Time); ok {
				offset.SaveOffset(t)
			}
		}

		time.Sleep(2 * time.Second)
	}
}
