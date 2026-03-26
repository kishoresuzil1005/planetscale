package db

import (
	"database/sql"
	"fmt"
	"strings"

	"psdb-cdc/connector"
)

// BatchUpsert inserts or updates multiple rows efficiently
func BatchUpsert(db *sql.DB, table string, rows []connector.Row) error {

	if len(rows) == 0 {
		return nil
	}

	// Extract column names from first row
	columns := []string{}
	for col := range rows[0] {
		columns = append(columns, col)
	}

	var values []interface{}
	var placeholders []string

	// Build VALUES (?, ?, ?), (?, ?, ?)
	for _, row := range rows {
		var rowPlaceholders []string

		for _, col := range columns {
			rowPlaceholders = append(rowPlaceholders, "?")
			values = append(values, row[col])
		}

		placeholders = append(placeholders, "("+strings.Join(rowPlaceholders, ",")+")")
	}

	// Build ON DUPLICATE KEY UPDATE
	var updates []string
	for _, col := range columns {
		updates = append(updates, fmt.Sprintf("%s = VALUES(%s)", col, col))
	}

	query := fmt.Sprintf(`
		INSERT INTO %s (%s)
		VALUES %s
		ON DUPLICATE KEY UPDATE %s
	`,
		table,
		strings.Join(columns, ","),
		strings.Join(placeholders, ","),
		strings.Join(updates, ","),
	)

	// Execute query
	_, err := db.Exec(query, values...)
	if err != nil {
		return fmt.Errorf("batch upsert failed: %w", err)
	}

	return nil
}
