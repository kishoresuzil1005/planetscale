package processor

func Apply(events []*RowEvent) {

	for _, e := range events {

		if e.Before == nil {
			insert(e)
		} else if e.After == nil {
			delete(e)
		} else {
			update(e)
		}
	}
}
