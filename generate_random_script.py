import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_sqlite_script():
    """Create a Python script that creates a SQLite table."""
    # Generate a random filename for the script
    script_filename = generate_random_filename()
    
    # Content of the SQLite script
    sqlite_script_content = '''import sqlite3
import random
import string

def create_sqlite_table():
    """Create a SQLite database and table with sample data."""
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f"""
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    """)
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    cursor.executemany(f'INSERT INTO {table_name} (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{{db_name}}' created successfully with table '{{table_name}}'")
    print(f"Sample data inserted into the table.")

if __name__ == "__main__":
    create_sqlite_table()
'''
    
    # Write the script to the randomly named file
    with open(script_filename, 'w') as file:
        file.write(sqlite_script_content)
    
    print(f"SQLite table creation script saved to: {script_filename}")
    return script_filename

if __name__ == "__main__":
    created_file = create_sqlite_script()