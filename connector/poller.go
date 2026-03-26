package connector

import (
	"database/sql"
	"time"
)

type Row map[string]interface{}

func FetchChanges(db *sql.DB, table string, lastSync time.Time) ([]Row, error) {

	query := `
	SELECT * FROM ` + table + `
	LIMIT 10
	`

	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	columns, _ := rows.Columns()
	results := []Row{}

	for rows.Next() {
		values := make([]interface{}, len(columns))
		ptrs := make([]interface{}, len(columns))

		for i := range values {
			ptrs[i] = &values[i]
		}

		rows.Scan(ptrs...)

		row := Row{}
		for i, col := range columns {
			row[col] = values[i]
		}

		results = append(results, row)
	}

	return results, nil
}
