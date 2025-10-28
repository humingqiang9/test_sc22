import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Save the API call script to a randomly named .py file"""
    
    # The content of our API call script
    script_content = '''import requests
import json

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    try:
        # Using JSONPlaceholder as a sample API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    # Write the script content to the randomly named file
    with open(filepath, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    save_script_to_random_file()