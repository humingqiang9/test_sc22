import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    Note: This example assumes MongoDB is running locally
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_database"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_with_random_name():
    """Save this script with a randomly generated name"""
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Attempting to insert document into MongoDB...")
    inserted_id = insert_document()
    
    if inserted_id:
        print("Document successfully inserted!")
    else:
        print("Failed to insert document (likely because MongoDB is not running).")
        print("However, we'll still create a randomly named Python file with this script.")
    
    # Generate a random filename and save this script with that name
    random_filename = save_script_with_random_name()