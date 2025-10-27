import psycopg2
from psycopg2 import sql

def connect_to_postgres():
    """
    Function to connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_db',    # Database name
            'user': 'your_username',  # Database user
            'password': 'your_password', # Database password
            'port': '5432'            # Port number (default is 5432)
        }
        
        print("Attempting to connect to PostgreSQL database...")
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print("Successfully connected to PostgreSQL!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        print("Connection closed.")
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        
        # Close connection if it was partially established
        if 'conn' in locals():
            conn.close()
            print("Connection closed due to error.")

if __name__ == "__main__":
    connect_to_postgres()
