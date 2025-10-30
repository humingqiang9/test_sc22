# Load CSV file and print summary statistics
# This script assumes the CSV file path will be provided as an argument or hardcoded

# Function to load CSV and print summary statistics
analyze_csv <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  cat("Summary Statistics for:", file_path, "\n")
  cat("==========================================\n")
  
  # Print basic information about the dataset
  cat("Dimensions:", dim(data), "\n")
  cat("Column names:", names(data), "\n\n")
  
  # Print summary statistics
  print(summary(data))
  
  # Print structure of the data
  cat("\nData structure:\n")
  str(data)
  
  # Print first few rows
  cat("\nFirst 6 rows:\n")
  print(head(data))
  
  return(data)
}

# Example usage (uncomment and modify the path as needed):
# analyze_csv("your_file.csv")