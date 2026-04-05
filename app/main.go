package main

import (
	"fmt"
	"net/http"
)

func reply(w http.ResponseWriter, r *http.Request, message string) {
	if _, err := fmt.Fprintf(w, message); err != nil {
		fmt.Printf("Failed to write response: %v\n", err)
	}
}

func hello(w http.ResponseWriter, r *http.Request) {
	reply(w, r, "Hello, World!")
}

func health(w http.ResponseWriter, r *http.Request) {
	reply(w, r, "OK")
}

func main() {
	http.HandleFunc("/", hello)
	http.HandleFunc("/healthz", health)

	if err := http.ListenAndServe(":8080", nil); err != nil {
		fmt.Printf("Failed to start server: %v\n", err)
	}
}
