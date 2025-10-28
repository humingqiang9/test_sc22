# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "your_file.csv" with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Column names:")
print(names(data))

print("Data structure:")
str(data)

print("Dimensions:")
print(dim(data))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Mean values for numeric columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  
  print("Standard deviations for numeric columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}