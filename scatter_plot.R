# Генерация случайных данных для диаграммы рассеяния
n_points <- 100
x <- rnorm(n_points)
y <- rnorm(n_points)

# Создание диаграммы рассеяния
plot(x, y, 
     main="Scatter Plot", 
     xlab="X values", 
     ylab="Y values", 
     pch=19, 
     col="blue", 
     alpha=0.7)

# Генерация случайного имени файла
random_name <- paste(sample(c(letters, LETTERS, 0:9), 10, replace=TRUE), collapse="")
filename <- paste0(random_name, ".png")

# Сохранение диаграммы в файл
png(filename)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X values", 
     ylab="Y values", 
     pch=19, 
     col="blue", 
     alpha=0.7)
dev.off()

cat("Scatter plot saved as", filename, "\n")