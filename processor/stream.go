package processor

import (
	"log"
	"psdb-cdc/config"
	"psdb-cdc/db"
	"psdb-cdc/offset"

	psdb "psdb-cdc/psdb/v1alpha1"
)

func Process(stream psdb.Connect_SyncClient, cfg config.Config) {

	db.Init(cfg.TargetDSN)

	var buffer []*RowEvent

	for {
		resp, err := stream.Recv()
		if err != nil {
			log.Fatal(err)
		}

		for _, ev := range resp.Events {

			switch ev.Type.String() {

			case "BEGIN":
				buffer = nil

			case "ROW":
				rows := ParseRow(ev)
				buffer = append(buffer, rows...)

			case "COMMIT":
				Apply(buffer)
				offset.Save(resp.Vgtid)
			}
		}
	}
}
