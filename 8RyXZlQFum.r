# Randomly named R script to generate a bar chart

# Create sample data for the bar chart
data_labels <- c("Product A", "Product B", "Product C", "Product D", "Product E")
data_values <- c(34, 67, 55, 89, 42)

# Generate the bar chart
barplot(data_values,
        names.arg = data_labels,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales (in thousands)",
        col = "steelblue",
        border = "black")

# Optional: Save the chart as a PNG file
# png("sales_chart.png", width = 800, height = 600)
# barplot(data_values,
#         names.arg = data_labels,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales (in thousands)",
#         col = "steelblue",
#         border = "black")
# dev.off()