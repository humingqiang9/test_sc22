#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these can be modified as needed
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'postgres'),
            user=os.getenv('DB_USER', 'postgres'),
            password=os.getenv('DB_PASSWORD', 'password'),
            port=os.getenv('DB_PORT', '5432')
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        print("Connection closed.")
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None
    
    return conn


def execute_query(connection, query):
    """
    Execute a SQL query using the provided connection
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        result = cursor.fetchall()
        cursor.close()
        return result
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        return None


if __name__ == "__main__":
    # Connect to PostgreSQL
    connection = connect_to_postgres()
    
    if connection:
        print("PostgreSQL connection successful!")
    else:
        print("Failed to connect to PostgreSQL.")