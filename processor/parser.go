package processor

import (
	"fmt"

	binlogdata "vitess.io/vitess/go/vt/proto/binlogdata"
)

type RowEvent struct {
	Table  string
	Before map[string]interface{}
	After  map[string]interface{}
}

func ParseRow(ev *binlogdata.VEvent) []*RowEvent {

	var results []*RowEvent

	rowEvent := ev.GetRowEvent()

	for _, change := range rowEvent.RowChanges {

		results = append(results, &RowEvent{
			Table:  rowEvent.TableName,
			Before: extract(change.Before),
			After:  extract(change.After),
		})
	}

	return results
}

func extract(row interface{}) map[string]interface{} {
	if row == nil {
		return nil
	}

	return map[string]interface{}{
		"data": fmt.Sprintf("%v", row),
	}
}
