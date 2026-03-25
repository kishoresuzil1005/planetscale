package db

import "log"

func Exec(query string) {
	_, err := DB.Exec(query)
	if err != nil {
		log.Println("DB error:", err)
	}
}
