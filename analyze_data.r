# R script to load CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Load CSV file - replace 'data.csv' with your actual file name
# You can also use file.choose() to select a file interactively
data <- read.csv("data.csv", header = TRUE, stringsAsFactors = FALSE)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure of the dataset
cat("\nDataset Structure:\n")
str(data)

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional Statistics for Numeric Columns:\n")
  numeric_data <- data[numeric_cols]
  print(sapply(numeric_data, function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}