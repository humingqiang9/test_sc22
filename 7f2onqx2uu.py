import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
    
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example connection parameters (these would need to be updated with actual values)
    host = "localhost"  # or your database host
    database = "your_database_name"
    user = "your_username"
    password = "your_password"
    port = 5432  # default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        # Create a cursor object
        cursor = conn.cursor()
        
        # Example query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        print("Connection closed.")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(f"/workspace/{random_filename}", 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: /workspace/{random_filename}")

if __name__ == "__main__":
    main()