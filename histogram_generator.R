# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", prefix = "histogram_", file_ext = "png") {
  # Se não for fornecido um conjunto de dados, gerar um aleatório
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 15)
  }
  
  # Gerar um nome de arquivo aleatório
  random_suffix <- paste(sample(c(0:9, letters, LETTERS), 10, replace = TRUE), collapse = "")
  filename <- paste0(prefix, random_suffix, ".", file_ext)
  filepath <- file.path(output_dir, filename)
  
  # Criar o histograma e salvar no arquivo
  if (file_ext == "png") {
    png(filepath, width = 800, height = 600)
  } else if (file_ext == "pdf") {
    pdf(filepath, width = 8, height = 6)
  } else {
    stop("Extensão de arquivo não suportada. Use 'png' ou 'pdf'.")
  }
  
  hist(data, 
       main = "Histograma Gerado", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o caminho do arquivo salvo
  cat("Histograma salvo em:", filepath, "\n")
  return(filepath)
}

# Exemplo de uso:
# generate_histogram()