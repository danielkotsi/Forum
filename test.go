package main

import (
	"fmt"
	"forum/internal/utils"
)

func main() {
	q := "hello ?,?,?"

	args := []any{1, 2, 3}
	result := utils.FormatLoggingQuery(q, args...)
	fmt.Println(result)
}
