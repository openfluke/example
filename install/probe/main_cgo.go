//go:build cgo

package main

import (
	"encoding/json"
	"fmt"
	"os"

	"github.com/openfluke/welvet/runtime/accel"
)

func main() {
	fmt.Printf("WELVET_INSTALL_PROFILE=%s\n", os.Getenv("WELVET_INSTALL_PROFILE"))
	fmt.Printf("CGO_ENABLED=%s GOFLAGS=%s\n", os.Getenv("CGO_ENABLED"), os.Getenv("GOFLAGS"))
	enc := json.NewEncoder(os.Stdout)
	enc.SetIndent("", "  ")
	if err := enc.Encode(accel.Probe()); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}