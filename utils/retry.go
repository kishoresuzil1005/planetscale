package utils

import (
	"log"
	"time"
)

func Retry(fn func() error) {
	for {
		err := fn()
		if err == nil {
			return
		}
		log.Println("Retrying...", err)
		time.Sleep(5 * time.Second)
	}
}
