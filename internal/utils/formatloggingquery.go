package utils

import (
	"fmt"
	"strings"
)

func FormatLoggingQuery(q string, args ...any) (result string) {
	result = q

	for _, arg := range args {
		result = strings.Replace(result, "?", fmt.Sprintf("%v", arg), 1)
	}
	return result + "\n"
}
