import pandas as pd
import random
import string
import os

def generate_random_filename(length=8):
    """Generate a random filename with .py extension."""
    characters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(characters) for _ in range(length))
    return f"{random_name}.py"

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 45],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin', 'Sydney'],
        'Salary': [50000, 60000, 75000, 55000, 65000, 80000]
    }
    return pd.DataFrame(data)

def filter_dataframe(df, column, condition, value):
    """
    Filter DataFrame based on a condition.
    
    Args:
        df: Input DataFrame
        column: Column name to filter on
        condition: Condition operator ('>', '<', '==', '>=', '<=', '!=')
        value: Value to compare against
    
    Returns:
        Filtered DataFrame
    """
    if condition == '>':
        filtered_df = df[df[column] > value]
    elif condition == '<':
        filtered_df = df[df[column] < value]
    elif condition == '==':
        filtered_df = df[df[column] == value]
    elif condition == '>=':
        filtered_df = df[df[column] >= value]
    elif condition == '<=':
        filtered_df = df[df[column] <= value]
    elif condition == '!=':
        filtered_df = df[df[column] != value]
    else:
        raise ValueError(f"Unsupported condition: {condition}")
    
    return filtered_df

def save_script_to_random_file(script_content):
    """Save the script content to a randomly named .py file."""
    filename = generate_random_filename()
    filepath = os.path.join(os.getcwd(), filename)
    
    with open(filepath, 'w') as f:
        f.write(script_content)
    
    return filepath

# Main execution
if __name__ == "__main__":
    # Create sample DataFrame
    df = create_sample_dataframe()
    print("Original DataFrame:")
    print(df)
    print("\n" + "="*50 + "\n")
    
    # Filter DataFrame (example: filter where Age > 30)
    filtered_df = filter_dataframe(df, 'Age', '>', 30)
    print("Filtered DataFrame (Age > 30):")
    print(filtered_df)
    print("\n" + "="*50 + "\n")
    
    # Create a script that includes the filtering logic
    script_content = '''import pandas as pd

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
'''
    
    # Save to randomly named file
    saved_filepath = save_script_to_random_file(script_content)
    print(f"Script saved to: {saved_filepath}")
    print(f"Filename: {os.path.basename(saved_filepath)}")
