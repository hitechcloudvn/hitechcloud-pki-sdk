// Example: credentials come from HITECHCLOUD_PKI_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	pki "github.com/hitechcloudvn/hitechcloud-pki-sdk/go"
)

func main() {
	client, err := pki.NewClient(pki.Options{})
	if err != nil {
		log.Fatal(err)
	}
	_ = context.Background()
	fmt.Println("client ready:", client.Transport.BaseURL)
}
