package offset

import (
	"os"
	"time"
)

func LoadOffset() time.Time {
	data, err := os.ReadFile("offset.txt")
	if err != nil {
		return time.Now().Add(-1 * time.Hour)
	}
	t, _ := time.Parse(time.RFC3339, string(data))
	return t
}

func SaveOffset(t time.Time) {
	os.WriteFile("offset.txt", []byte(t.Format(time.RFC3339)), 0644)
}
