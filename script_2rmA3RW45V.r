# Load CSV file and print summary statistics

# Replace 'data.csv' with your actual CSV file path
csv_file <- "data.csv"

# Load the CSV file
data <- read.csv(csv_file, stringsAsFactors = FALSE)

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))
