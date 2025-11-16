package utils

import (
	"fmt"
	"log"
	"os/exec"
)

func RemoveImage(path string) error {

	path = "../../static" + path
	fmt.Println(path)
	command := exec.Command("rm", path)
	err := command.Run()
	if err != nil {
		log.Println(err)
	}
	return nil
}
