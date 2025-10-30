package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, count int) {
	for i := 1; i <= count; i++ {
		message := fmt.Sprintf("Message %d from goroutine", i)
		ch <- message
		fmt.Printf("Sent: %s\n", message)
		time.Sleep(time.Millisecond * 100) // Small delay to see the effect
	}
	close(ch) // Close the channel when done
}

func consumer(ch <-chan string, fileName string) {
	file, err := os.Create(fileName)
	if err != nil {
		fmt.Printf("Error creating file: %v\n", err)
		return
	}
	defer file.Close()

	for message := range ch { // Read from channel until it's closed
		fmt.Printf("Received: %s\n", message)
		_, err := file.WriteString(message + "\n")
		if err != nil {
			fmt.Printf("Error writing to file: %v\n", err)
			return
		}
	}
	fmt.Printf("Data saved to file: %s\n", fileName)
}

func generateRandomFileName() string {
	rand.Seed(time.Now().UnixNano())
	b := make([]byte, 10)
	for i := range b {
		b[i] = byte('a' + rand.Intn(26)) // Random lowercase letters
	}
	return fmt.Sprintf("output_%s.txt", string(b))
}

func main() {
	// Create a channel for communication between goroutines
	ch := make(chan string, 5) // Buffered channel with capacity 5

	// Generate a random file name
	fileName := generateRandomFileName()

	// Start the producer goroutine
	go producer(ch, 10)

	// Start the consumer goroutine
	go consumer(ch, fileName)

	// Give some time for goroutines to finish
	time.Sleep(time.Second * 2)
	fmt.Println("Program finished")
}