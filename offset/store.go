package offset

import (
	"os"
)

func Save(vgtid string) {
	os.WriteFile("offset.txt", []byte(vgtid), 0644)
}

func Load() string {
	data, err := os.ReadFile("offset.txt")
	if err != nil {
		return ""
	}
	return string(data)
}
