package utils

import (
	"fmt"
	"net/smtp"
)

func SendVerificationEmail(to, link string) error {
	from := "jay23061984@gmail.com"
	password := "huvx apns smrh smrq" // App Password από Gmail

	subject := "Subject: Confirm your Forum account\r\n\r\n"
	body := fmt.Sprintf("Welcome!\nClick the link to verify your account:\n%s", link)
	msg := []byte(subject + body)

	auth := smtp.PlainAuth("", from, password, "smtp.gmail.com")
	return smtp.SendMail("smtp.gmail.com:587", auth, from, []string{to}, msg)
}
