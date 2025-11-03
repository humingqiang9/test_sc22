package main

import (
	"fmt"
	"math/rand"
	"os"
	"strconv"
	"time"
)

func worker(id int, jobs <-chan int, results chan<- string) {
	for job := range jobs {
		// Simula algum trabalho
		time.Sleep(time.Millisecond * time.Duration(rand.Intn(1000)))
		result := fmt.Sprintf("Goroutine %d processou o trabalho %d", id, job)
		results <- result
	}
}

func main() {
	rand.Seed(time.Now().UnixNano())
	
	// Cria canais
	jobs := make(chan int, 100)
	results := make(chan string, 100)

	// Inicia 3 goroutines trabalhadoras
	for w := 1; w <= 3; w++ {
		go worker(w, jobs, results)
	}

	// Envia trabalhos para as goroutines
	go func() {
		for i := 1; i <= 5; i++ {
			jobs <- i
		}
		close(jobs)
	}()

	// Coleta os resultados
	var allResults []string
	for a := 1; a <= 5; a++ {
		result := <-results
		allResults = append(allResults, result)
		fmt.Println(result)
	}

	// Gera nome aleatório para o arquivo
	randomName := "resultado_" + strconv.Itoa(rand.Intn(10000)) + ".txt"
	
	// Escreve os resultados no arquivo
	file, err := os.Create(randomName)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	for _, result := range allResults {
		_, err := file.WriteString(result + "\n")
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}

	fmt.Printf("Resultados salvos no arquivo: %s\n", randomName)
}