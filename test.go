package main

import (
	"fmt"
	"os/exec"
)

func main() {
	command := exec.Command("cp", "forum.db", "back-up.db")
	err := command.Run()
	if err != nil {
		fmt.Println(err)
	}
}
