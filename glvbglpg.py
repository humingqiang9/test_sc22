import pandas as pd

# Sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 45],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin', 'Sydney'],
    'Salary': [50000, 60000, 75000, 55000, 65000, 80000]
}
df = pd.DataFrame(data)

# Filter DataFrame
filtered_df = df[df['Age'] > 30]

print("Filtered DataFrame:")
print(filtered_df)
