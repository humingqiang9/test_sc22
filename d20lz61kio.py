import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would typically come from environment variables or config
        connection_params = {
            'host': 'localhost',      # Replace with your host
            'database': 'postgres',   # Replace with your database name
            'user': 'postgres',       # Replace with your username
            'password': 'password',   # Replace with your password
            'port': '5432'            # Default PostgreSQL port
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Test the connection with a simple query
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database!")
        print(f"Database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error occurred: {e}")
        return False

if __name__ == "__main__":
    success = connect_to_postgresql()
    if success:
        print("PostgreSQL connection test completed successfully.")
    else:
        print("PostgreSQL connection test failed.")
        sys.exit(1)