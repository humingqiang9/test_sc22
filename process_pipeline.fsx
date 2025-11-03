open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String.init 10 (fun _ -> 
        let num = random.Next(0, 36)
        if num < 10 then char (num + int '0') else char (num - 10 + int 'a'))
    sprintf "/workspace/%s%s" randomPart extension

// Função principal com pipeline para processar dados
let processDataWithPipeline data =
    data
    |> List.map (fun x -> x * 2)  // Dobra cada elemento
    |> List.filter (fun x -> x > 10)  // Mantém apenas valores maiores que 10
    |> List.sort  // Ordena os valores
    |> List.rev  // Inverte a ordem

// Função para salvar os dados processados em um arquivo com nome aleatório
let saveToRandomFile data =
    let fileName = generateRandomFileName ".txt"
    let processedData = processDataWithPipeline data
    let content = String.concat "\n" (List.map string processedData)
    File.WriteAllText(fileName, content)
    printfn "Dados salvos no arquivo: %s" fileName
    fileName

// Exemplo de uso
let sampleData = [1; 5; 3; 8; 2; 9; 4; 7; 6; 10]
let savedFileName = saveToRandomFile sampleData

printfn "Dados originais: %A" sampleData
let processed = processDataWithPipeline sampleData
printfn "Dados processados: %A" processed