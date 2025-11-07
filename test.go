package main

import (
	"fmt"
)

func test() {
	x := 0
	x++
	x--
	if x == 0 {
		fmt.Println("hello")
	}
}
