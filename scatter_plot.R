#!/usr/bin/env Rscript

# Генерация случайных данных для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости результатов
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # y линейно зависит от x с добавлением шума

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X переменная", 
     ylab = "Y переменная",
     pch = 19,  # тип точки (закрашенный круг)
     col = "blue",  # цвет точек
     cex = 0.8)  # размер точек

# Добавление линии тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Генерация случайного имени для файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Сохранение графика в файл
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X переменная", 
     ylab = "Y переменная",
     pch = 19, 
     col = "blue", 
     cex = 0.8)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("График сохранен в файл:", random_name, "\n")