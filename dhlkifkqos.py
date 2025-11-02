import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if .env file exists
load_dotenv()

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = os.getenv('DB_PORT', 3306)
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query - replace with your actual table and columns
            select_query = "SELECT * FROM your_table_name LIMIT 10;"  # Modify this query as needed
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            print(f"Total records: {cursor.rowcount}")
            
            # Print the records
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()