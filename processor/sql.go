package processor

import (
	"fmt"
	"psdb-cdc/db"
)

func insert(e *RowEvent) {
	query := fmt.Sprintf("INSERT INTO %s (data) VALUES ('%v')", e.Table, e.After)
	db.Exec(query)
}

func update(e *RowEvent) {
	query := fmt.Sprintf("UPDATE %s SET data='%v'", e.Table, e.After)
	db.Exec(query)
}

func delete(e *RowEvent) {
	query := fmt.Sprintf("DELETE FROM %s", e.Table)
	db.Exec(query)
}
