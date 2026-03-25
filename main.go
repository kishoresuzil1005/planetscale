package main

import (
	"log"
	"psdb-cdc/config"
	"psdb-cdc/connector"
	"psdb-cdc/offset"
	"psdb-cdc/processor"
)

func main() {
	cfg := config.Load()

	vgtid := offset.Load()
	log.Println("Starting from offset:", vgtid)

	stream := connector.Connect(cfg, vgtid)

	processor.Process(stream, cfg)
}
