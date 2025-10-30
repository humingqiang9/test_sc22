# R script to load CSV file and print summary statistics

# Load required libraries
library(readr)

# Function to load CSV and print summary statistics
load_and_summarize_csv <- function(file_path) {
  # Load the CSV file
  data <- read_csv(file_path)
  
  cat("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns\n\n")
  
  # Print basic information about the dataset
  cat("Column names:\n")
  print(names(data))
  cat("\n")
  
  # Print structure of the dataset
  cat("Dataset structure:\n")
  str(data)
  cat("\n")
  
  # Print summary statistics
  cat("Summary statistics:\n")
  print(summary(data))
  cat("\n")
  
  # Print first few rows
  cat("First 6 rows:\n")
  print(head(data))
  
  return(data)
}

# Example usage (uncomment and modify the file path as needed)
# my_data <- load_and_summarize_csv("your_file.csv")