# Função para gerar um histograma e salvá-lo em um arquivo com nome aleatório
plot_histogram <- function(data = NULL, output_dir = ".") {
  # Se não for fornecido um conjunto de dados, gere um aleatório
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 10)  # Exemplo: distribuição normal
  }
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0("histogram_", sample(10000:99999, 1), ".png")
  file_path <- file.path(output_dir, random_name)
  
  # Criar o histograma e salvá-lo
  png(file_path, width = 800, height = 600)
  hist(data, 
       main = "Histograma Gerado", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  dev.off()
  
  cat("Histograma salvo em:", file_path, "\n")
  return(file_path)
}

# Exemplo de uso:
# plot_histogram()