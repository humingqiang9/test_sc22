# R script to create a scatter plot and save with a random filename

# Generate sample data
set.seed(123)  # for reproducible results
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(filename = random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue")
abline(lm(y ~ x), col = "red")  # add regression line
dev.off()

cat("Scatter plot saved as:", random_name, "\n")