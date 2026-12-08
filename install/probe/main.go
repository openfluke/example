//go:build !cgo

package main

import (
	"fmt"
	"os"
)

func main() {
	fmt.Println("install/probe requires cgo (Welvet links native/webgpu bindings).")
	fmt.Println("Source a native env first, e.g.:")
	fmt.Println("  source ../scripts/activate.sh nativecpu")
	fmt.Println("  source ../scripts/activate.sh pure-go   # only for go build ./... with CGO_ENABLED=0 elsewhere")
	fmt.Printf("CGO_ENABLED=%s\n", os.Getenv("CGO_ENABLED"))
	os.Exit(2)
}